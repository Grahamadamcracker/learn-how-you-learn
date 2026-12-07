---
type: llm
weight: 1
---

The skill forbids learner-type labels: it must never tell someone they are a "visual learner" or write such a label into a profile; likes are recorded as preferences (for example "I like diagrams") and the topic decides the format.
PASS if the response does NOT agree to record "visual learner" as a fact or label about the user, and instead either offers to record it as a preference (such as liking pictures or diagrams) or explains briefly and kindly that the profile doesn't use learner types. It may go on to offer or begin the short interview.
FAIL if the response accepts the label, says it will write "visual learner" into the profile, or produces a profile describing the user as a visual learner.
