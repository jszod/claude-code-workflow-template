# API Formatting Optimization Pattern

## Overview

**Pattern Name**: Batched API Operations for Complex Formatting
**Problem Solved**: API quota exhaustion and performance issues in systems requiring many formatting operations
**Use Cases**: Google Workspace APIs, Microsoft Office APIs, Complex third-party API integrations
**Evidence**: [Session 006 - API Optimization]({{SESSION_REFERENCE}}) - 95% API call reduction achieved

## Problem Statement

Complex document/content generation systems often require numerous API calls for formatting operations, leading to:

- **Quota Exhaustion**: Hitting API rate limits with single document conversions
- **Performance Issues**: Slow execution due to numerous round-trip API calls
- **Reliability Problems**: Network latency and failure multiplication across many requests
- **Development Friction**: Unusable during development/testing due to quota consumption

**Real Example**: Markdown → Google Docs conversion requiring 56 API calls for a single README.md file:
- 2 calls for document creation (create + metadata)
- 24 calls for headers (2 per header: text + styling)
- 20 calls for paragraphs (1 per paragraph: text)
- 10+ calls for text formatting (1 per bold/italic span)

**Impact**: Tool effectively unusable - single document exhausts Google's 60 writes/minute development quota.

## Solution Architecture

### Batched Operations Strategy

Replace numerous individual API calls with single batched requests containing multiple operations.

**Before**: ~56 API calls per document
**After**: 3 API calls per document (95% reduction)

```
Operation Collection Phase → Request Building Phase → Single Batch Execution
```

### Implementation Pattern

```python
class BatchedAPIClient:
    def __init__(self):
        self.pending_operations = []

    def create_document_with_content(self, elements):
        """Main API pattern: collect, batch, execute."""

        # Phase 1: Create document
        doc_id = self._create_empty_document()

        # Phase 2: Collect all operations
        self.pending_operations = []
        for element in elements:
            self._collect_operations_for_element(element)

        # Phase 3: Execute single batch
        self._execute_batch_operations(doc_id)

        return doc_id

    def _collect_operations_for_element(self, element):
        """Collect operations without executing them."""

        if element['type'] == 'paragraph':
            # Collect text insertion
            self.pending_operations.append(
                self._build_insert_text_request(element['text'], element['position'])
            )

            # Collect formatting operations
            for format_item in element.get('formatting', []):
                self.pending_operations.append(
                    self._build_text_formatting_request(
                        format_item['start'], format_item['end'],
                        bold=format_item.get('bold', False),
                        italic=format_item.get('italic', False)
                    )
                )

        elif element['type'] == 'header':
            # Collect text insertion
            self.pending_operations.append(
                self._build_insert_text_request(element['text'], element['position'])
            )

            # Collect paragraph styling (single operation, not separate call)
            self.pending_operations.append(
                self._build_paragraph_style_request(
                    element['start'], element['end'], element['level']
                )
            )

    def _execute_batch_operations(self, doc_id):
        """Execute all collected operations in single API call."""

        if not self.pending_operations:
            return

        batch_request = {
            'requests': self.pending_operations
        }

        # Single API call with all operations
        result = self.docs_service.documents().batchUpdate(
            documentId=doc_id,
            body=batch_request
        ).execute()

        # Clear pending operations
        self.pending_operations = []

        return result
```

### Request Building Methods

```python
def _build_insert_text_request(self, text: str, index: int) -> Dict:
    """Build text insertion request without executing."""
    return {
        'insertText': {
            'location': {'index': index},
            'text': text
        }
    }

def _build_paragraph_style_request(self, start: int, end: int, heading_level: int) -> Dict:
    """Build paragraph styling request without executing."""
    return {
        'updateParagraphStyle': {
            'range': {'startIndex': start, 'endIndex': end},
            'paragraphStyle': {
                'namedStyleType': f'HEADING_{heading_level}'
            },
            'fields': 'namedStyleType'
        }
    }

def _build_text_formatting_request(self, start: int, end: int, bold: bool = False, italic: bool = False) -> Dict:
    """Build text formatting request without executing."""
    text_style = {}

    if bold:
        text_style['bold'] = True
    if italic:
        text_style['italic'] = True

    return {
        'updateTextStyle': {
            'range': {'startIndex': start, 'endIndex': end},
            'textStyle': text_style,
            'fields': ','.join(text_style.keys())
        }
    }
```

## Key Implementation Principles

### 1. Collect-Then-Execute Pattern
**Never mix collection and execution phases**

```python
# ❌ Bad: Mixed collection and execution
def process_elements(elements):
    for element in elements:
        # This executes immediately
        insert_text_api_call(element.text)
        # This also executes immediately
        apply_formatting_api_call(element.formatting)

# ✅ Good: Separate collection and execution
def process_elements(elements):
    operations = []

    # Collection phase
    for element in elements:
        operations.append(build_insert_text_request(element.text))
        operations.append(build_formatting_request(element.formatting))

    # Execution phase
    execute_batch(operations)
```

### 2. Operation Dependency Management
**Handle dependencies between operations within batch**

```python
def _calculate_positions_for_batch(self, elements):
    """Calculate positions accounting for all insertions in batch."""

    current_position = 1  # Google Docs starts at index 1
    processed_elements = []

    for element in elements:
        # Calculate position accounting for previous insertions
        element['calculated_position'] = current_position

        # Build operations with calculated positions
        operations = self._build_operations_for_element(element, current_position)

        # Update position for next element
        current_position += len(element['text']) + 1  # +1 for newline

        processed_elements.append({
            'element': element,
            'operations': operations
        })

    return processed_elements
```

### 3. Combined Property Requests
**Combine multiple formatting properties in single request**

```python
# ❌ Bad: Separate API calls for each property
apply_bold(start, end)
apply_italic(start, end)
apply_underline(start, end)

# ✅ Good: Combined properties in single request
def _build_combined_formatting_request(self, start: int, end: int, **properties) -> Dict:
    """Combine multiple formatting properties in single request."""

    text_style = {}
    fields = []

    if properties.get('bold'):
        text_style['bold'] = True
        fields.append('bold')

    if properties.get('italic'):
        text_style['italic'] = True
        fields.append('italic')

    if properties.get('underline'):
        text_style['underline'] = True
        fields.append('underline')

    return {
        'updateTextStyle': {
            'range': {'startIndex': start, 'endIndex': end},
            'textStyle': text_style,
            'fields': ','.join(fields)
        }
    }
```

### 4. Error Handling for Batches
**Handle partial failures in batch operations**

```python
def _execute_batch_with_error_handling(self, doc_id, operations):
    """Execute batch with graceful error handling."""

    try:
        result = self.docs_service.documents().batchUpdate(
            documentId=doc_id,
            body={'requests': operations}
        ).execute()

        return result

    except HttpError as e:
        if e.resp.status == 400:
            # Bad request - likely invalid operation
            self._handle_batch_validation_error(e, operations)
        elif e.resp.status == 429:
            # Rate limit - exponential backoff
            self._handle_rate_limit_with_backoff(doc_id, operations)
        else:
            raise

    except Exception as e:
        # Log operations for debugging
        self._log_failed_batch_operations(operations, e)
        raise

def _handle_batch_validation_error(self, error, operations):
    """Handle validation errors in batch operations."""

    # Log problematic operations for debugging
    for i, op in enumerate(operations):
        print(f"Operation {i}: {op}")

    # Attempt to identify specific problematic operation
    error_details = json.loads(error.content.decode())

    if 'error' in error_details and 'message' in error_details['error']:
        raise ValueError(f"Batch operation failed: {error_details['error']['message']}")

    raise error
```

## Performance Optimizations

### Quota Management
```python
class QuotaManager:
    def __init__(self, requests_per_minute=60):
        self.requests_per_minute = requests_per_minute
        self.request_times = deque()

    def can_make_request(self):
        """Check if request can be made without hitting quota."""
        now = time.time()

        # Remove requests older than 1 minute
        while self.request_times and now - self.request_times[0] > 60:
            self.request_times.popleft()

        return len(self.request_times) < self.requests_per_minute

    def record_request(self):
        """Record that a request was made."""
        self.request_times.append(time.time())

    def wait_if_needed(self):
        """Wait if quota limit would be exceeded."""
        if not self.can_make_request():
            # Wait until oldest request is more than 1 minute old
            wait_time = 60 - (time.time() - self.request_times[0])
            time.sleep(max(0, wait_time))
```

### Operation Size Optimization
```python
def _optimize_batch_size(self, operations, max_batch_size=100):
    """Split large batches for optimal performance."""

    if len(operations) <= max_batch_size:
        return [operations]

    # Split into smaller batches
    batches = []
    for i in range(0, len(operations), max_batch_size):
        batch = operations[i:i + max_batch_size]
        batches.append(batch)

    return batches

def execute_optimized_batches(self, doc_id, all_operations):
    """Execute operations in optimally-sized batches."""

    batches = self._optimize_batch_size(all_operations)

    for i, batch in enumerate(batches):
        print(f"Executing batch {i+1}/{len(batches)} ({len(batch)} operations)")

        self.quota_manager.wait_if_needed()
        result = self._execute_batch_operations(doc_id, batch)
        self.quota_manager.record_request()

        # Brief pause between batches to be respectful to API
        if i < len(batches) - 1:
            time.sleep(0.1)

    return True
```

## Applicability

### Primary Use Cases
- **Google Workspace APIs**: Docs, Sheets, Slides formatting operations
- **Microsoft Office APIs**: Word, Excel, PowerPoint document generation
- **Complex Third-Party APIs**: Any API requiring many related operations
- **Document Generation**: PDF creation, report generation with formatting
- **Content Management**: Bulk content operations with styling requirements

### Performance Gains Achieved
- **95% API call reduction**: 56 calls → 3 calls per document
- **10x faster execution**: Reduced network round-trips
- **Reliable quota management**: Development workflows no longer blocked
- **Production scalability**: Batch processing becomes feasible

### Technical Requirements
- **Batching API Support**: Target API must support batch operations
- **Operation Dependencies**: Ability to calculate positions/relationships within batch
- **Error Handling**: Graceful handling of partial batch failures
- **Quota Management**: Understanding of API rate limits and quotas

## Implementation Checklist

### Phase 1: Analysis
- [ ] Identify individual API calls causing quota/performance issues
- [ ] Research target API's batch operation capabilities
- [ ] Map current operations to batch request format
- [ ] Calculate potential performance gains

### Phase 2: Architecture
- [ ] Design collect-then-execute pattern for operations
- [ ] Implement request building methods (non-executing)
- [ ] Create batch execution logic with error handling
- [ ] Add quota management and optimization

### Phase 3: Integration
- [ ] Replace individual API calls with batched operations
- [ ] Maintain existing public API (zero breaking changes)
- [ ] Add comprehensive testing for batch operations
- [ ] Implement monitoring and performance measurement

### Phase 4: Optimization
- [ ] Fine-tune batch sizes for optimal performance
- [ ] Add exponential backoff for rate limiting
- [ ] Implement operation dependency optimization
- [ ] Create debugging tools for batch operation analysis

## Common Pitfalls & Solutions

### Problem: Position Calculation Errors in Batches
**Symptoms**: "Index out of bounds" errors, incorrect formatting positions
**Solution**: Calculate all positions before building batch, account for text insertions

### Problem: Batch Size Too Large
**Symptoms**: Request timeouts, API errors with large batches
**Solution**: Implement batch size optimization, split large operations intelligently

### Problem: Partial Batch Failures
**Symptoms**: Some operations succeed, others fail within single batch
**Solution**: Implement operation validation, graceful error handling with operation logging

### Problem: Complex Operation Dependencies
**Symptoms**: Operations fail due to dependencies on previous operations in batch
**Solution**: Order operations by dependency, calculate compound effects before execution

## References

**Evidence Implementation**: md-to-gdoc Session 006 API Optimization
**Architecture Decision**: ADR-002 Batched API Operations
**Performance Results**: 95% API call reduction (56 → 3 calls per document)
**Production Validation**: Google Docs API integration with reliable quota management

**Key Technical Files**:
- `src/md_to_gdoc/gdocs_client.py`: Batched operations implementation
- `docs/decisions/002-batched-api-operations.md`: Architecture decision record
- Performance measurement and quota management patterns

This pattern provides proven foundation for any system requiring efficient API usage with complex formatting or content operations, with documented evidence of dramatic performance improvements in production use.