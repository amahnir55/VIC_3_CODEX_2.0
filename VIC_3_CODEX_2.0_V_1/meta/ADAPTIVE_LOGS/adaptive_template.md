# Adaptive Log Template (Codex 2.0)
1. Paste GPT-provided blocks into GPT_FIX_LOG.txt (append-only).
2. After testing, write human notes in GPT_FEEDBACK_LOG.txt.
3. Periodically, feed both back to GPT for consolidation.
Block example:
=== FIX_SESSION_YYYY-MM-DD_N ===
ai_chance>ai_will_do | ok | 12 files | 1.11.0
infamy_threshold | ok | new=5.0 | balance++
journal_scope | fail | duplicate key persists
#END
