
## What I Learned
- strong increases retain count and represents ownership
- weak does not retain and automatically becomes nil
- unowned does not retain but crashes if accessed after deallocation

## Trade-offs
- weak is safe but optional
- unowned is unsafe but avoids optional handling
- choosing wrong reference type leads to leaks or crashes

## Real-World Failures
- Missing weak caused retain cycle between objects
- Incorrect unowned usage caused runtime crash
