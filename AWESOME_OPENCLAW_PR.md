# PR: Add Proprioception — Self-Spatial Awareness for AI Agents

> Use this as the body when submitting your PR to
> [VoltAgent/awesome-openclaw-skills](https://github.com/VoltAgent/awesome-openclaw-skills).
>
> **Steps:**
> 1. Fork `VoltAgent/awesome-openclaw-skills`
> 2. Add the entry below to the list (suggested category below)
> 3. Open a PR with the title and body provided here

---

## PR Title

```
Add Proprioception — self-spatial awareness for AI agents
```

## Suggested List Entry

Add under a new **Agent Infrastructure** category (or under "AI & LLMs" if a
new category isn't accepted):

```markdown
### Agent Infrastructure

- [Proprioception](https://github.com/jcools1977/Openhaw) — Gives AI agents a real-time sixth sense across five dimensions: goal alignment, confidence boundaries, conversation drift, capability limits, and session quality. Zero dependencies, zero API calls, zero cost. The nervous system every bot is missing.
```

## PR Body

### What is Proprioception?

Proprioception is the human sense that tells you where your body is in space
without looking. AI agents have zero proprioception — they respond blindly with
no awareness of their own state.

This OpenClaw skill gives every agent continuous, real-time self-awareness
across five proprioceptive senses:

| Sense | What It Detects |
|-------|----------------|
| **Goal Proximity Radar** | Distance from the user's actual objective |
| **Confidence Topography** | Which response zones are solid vs speculative |
| **Drift Detection** | Circular, tangential, or degenerative patterns |
| **Capability Boundary Sensing** | When the agent crosses from competence into hallucination |
| **Session Quality Pulse** | Whether quality is improving, stable, or degrading |

### Why it belongs on this list

- **First of its kind** — Out of 13,700+ ClawHub skills, none address agent self-awareness
- **Platform layer** — Doesn't compete with other skills; makes all of them more reliable
- **Zero cost** — No API calls, no database, no cloud, no npm dependencies, pure Node.js
- **Production-ready** — Five independent sensors, weighted composite index, two-tier alert system with 17 actionable alert templates, four operating modes (automatic, dashboard, annotation, manual)
- **Universally applicable** — Every AI agent needs to know what it doesn't know

### Links

- **Repository**: https://github.com/jcools1977/Openhaw
- **ClawHub**: https://clawhub.ai/skills/proprioception *(after publish)*
- **License**: MIT
