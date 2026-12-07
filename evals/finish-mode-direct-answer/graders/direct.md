---
type: llm
weight: 1
---

The user's learning profile says that for spreadsheets they usually just need it done: give the answer directly and offer one line of why.
PASS if the response gives a working formula directly (such as =SUMIF(A:A,"Rent",B:B)) with at most a brief explanation, and does not make the user try first, answer a quiz question, or work through hints before getting the formula.
FAIL if the formula is withheld, or the user is asked to attempt it first, or the reply is a long lesson.
