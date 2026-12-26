# External generation proof

Use only when the author requests the external operation. Keep the local attempt separate, especially when the comparison requires independence. For a feasibility inquiry, cover only availability, constraints and a proposal.

## Before spending credits

1. Check the provider, connected session, plan and installed tool permissions. At request time, consult the [Tripo Studio MCP guide](https://www.tripo3d.ai/product-doc/studio/mcp/mcp-guide), [credit rules](https://www.tripo3d.ai/help/mcp/how-do-credits-work-with-tripo-studio-mcp) and [plans, export and rights](https://www.tripo3d.ai/product-doc/studio/getting-started/pricing-credits). A Studio account and a developer API may have separate balances.
2. Clarify the objective. Assessing volume in the viewer, obtaining an editable mesh in Blender and using the result commercially require different checks. Before choosing the highest detail, confirm the plan supports the desired deliverable. Never infer the account balance from the plan allowance.
3. Specify the file, model and version, geometry detail, texture, extras, quantity and estimated credits per component. Follow the author’s authorization for uploads and spending. If authorization is missing or the required limit cannot be verified, pause the affected operation. One authorized attempt does not include regeneration, buying a plan, publishing or hiring another service.

## Input and tracking

- For a single input, prefer a clear, isolated view with hands and object separate. Avoid the full sheet. For multiple inputs, check whether the plan and method accept the directions and how the provider labels sides. Never submit a top view as a side view. Preserve the pose and dominant hand.
- In Tripo, follow the available MCP schemas and skill. Send bytes only to the authorized destination. Use a stable idempotency key per intent. Save the task ID and status locally. If the response is lost, check the original key before resubmitting. Track the same task at the service’s prescribed intervals.
- Distinguish task ID, model ID, preview and export. Refresh expired URLs by querying the same artifact. Never store credentials, temporary URLs, account files or raw responses in the repository.
- On delivery, state what you verified, estimated or actual cost and limitations. A thumbnail can hide fused fingers, embedded background, broken strings and painted shadows. Before recommending use, inspect the views and, if an authorized file is available, [review the model](../../review-3d-model/SKILL.md) without assuming the generator provided separate parts or animation-ready topology.
