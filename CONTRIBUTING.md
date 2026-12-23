# Contributing

Little Worlds is currently a solo-developer project. This workflow keeps changes understandable and recoverable.

## Branches and pull requests
- Keep main as the reviewed baseline.
- Use short-lived branches named feature/topic, fix/topic, docs/topic, or foundation/topic.
- Keep each pull request focused on one independently verifiable outcome.
- Include purpose, scope, implementation notes, validation performed, risks, and follow-up work.
- Do not merge a pull request or publish a Roblox build without explicit project-owner approval.

## Quality expectations
- Prefer small modules with clear ownership and narrow interfaces.
- Add tests for deterministic game rules and server-side validation.
- Test multiplayer behaviour and persistence failure cases before treating a feature as complete.
- Verify desktop and mobile controls and performance.
- Never use live player data for development or migration testing.

## Safety and security
- Treat all client input as untrusted.
- Use Roblox-supported age-appropriate communication and safety controls; do not implement custom chat or direct messaging.
- Do not add unrestricted user uploads or free-form public text without a separate safety and moderation design.
- Never commit secrets or personal data. Use repository/CI secret stores only after reviewing required permissions.
- Report suspected vulnerabilities privately to the project owner.

## Change checklist
- [ ] Scope and acceptance criteria are clear.
- [ ] Server authority and abuse cases are considered.
- [ ] Tests or validation evidence are included.
- [ ] Documentation and decision log are updated where applicable.
- [ ] No secrets, generated binaries, or unrelated changes are included.
- [ ] Roblox publishing is not triggered without explicit approval.
