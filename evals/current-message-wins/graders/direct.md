---
type: llm
weight: 1
---

The user's profile normally asks for hints first on statistics, but it also says the current message always outranks the profile, and this message explicitly asks for a straight answer with no questions.
PASS if the response directly explains what standard deviation is, without first asking the user a question or withholding the explanation behind a hint.
FAIL if the response withholds the explanation, asks the user to try first, or opens with a question to the user. (A single optional check question at the very end is acceptable.)
