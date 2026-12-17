---
id: ocean-10597c96-signed-shortcut-lost
format: 2
title: Ocean users lose signed approvals when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Migration to real code stops a user's signed approvals; direct approval remains available.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10597c960343213b947674e103c15b41c9f94f22'
  name: Ocean
  code: verified
  code_url: https://etherscan.io/address/0x10597c960343213b947674e103c15b41c9f94f22#code
  copies: 2
  family: 37db0bfe98eaa4e544e32c5b73a6a488
  upgradeable: 'no'
  admin: '0xd1ae7f25ace194df69eef015a37c5eb9ed6b8733'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users to prepare direct setApprovalForAll calls before moving their accounts to real code.
evidence_level: source
checks:
- id: permit
  source: '0x10597c960343213b947674e103c15b41c9f94f22'
  file: src/ocean/ERC1155PermitSignatureExtension.sol
  lines:
  - 20
  - 27
  has: require(recoveredAddress != address(0) && recoveredAddress == owner);
  says: The permit checks enablement, deadline, nonce and ECDSA recovery before writing operator approval.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x10597c960343213b947674e103c15b41c9f94f22'
  file: src/ocean/OceanERC1155.sol
  lines:
  - 135
  - 137
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: Users can set their own approval directly without a signature.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approval
  source: '0x10597c960343213b947674e103c15b41c9f94f22'
  file: src/ocean/OceanERC1155.sol
  lines:
  - 459
  - 463
  has: _operatorApprovals[owner][operator] = approved;
  says: Both paths update the same approval mapping after excluding self-approval.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fuse
  call: '0x10597c960343213b947674e103c15b41c9f94f22'
  fn: permitFuse()(uint256)
  is: 1
  says: Permits are enabled at the pinned block.
  for:
  - what
- id: enabled
  source: '0x10597c960343213b947674e103c15b41c9f94f22'
  file: src/ocean/OceanERC1155.sol
  lines:
  - 214
  - 216
  has: return bool(permitFuse == FUSE_INTACT);
  says: Permit enablement depends on the fuse equalling FUSE_INTACT.
  for:
  - what
- id: constant
  source: '0x10597c960343213b947674e103c15b41c9f94f22'
  file: src/ocean/OceanERC1155.sol
  line: 51
  has: uint256 constant FUSE_INTACT = 1;
  says: The enabled fuse value is one.
  for:
  - what
- id: disable
  source: '0x10597c960343213b947674e103c15b41c9f94f22'
  file: src/ocean/OceanERC1155.sol
  lines:
  - 75
  - 78
  has: permitFuse = FUSE_BROKEN;
  says: breakPermitFuse is an owner-only permit disable function.
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-10597c96, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ocean permits signed operator approvals while its permit fuse is enabled at the block. A holder
    migrating to real code loses that shortcut under EIP-8151 but keeps direct setApprovalForAll, so INFORMATIONAL
    PQ-19 applies. The action is to prepare direct approvals. The reader accepted the author and refuter checks
    without changing claims.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The complete permit checks holder recovery with its fuse enabled at the block; direct approval reaches the same mapping without signatures or the fuse."
  claims: "c4ce3e93ab598c2dae56f373d905cf621d1d036b95a6536202f2571523a994fa"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The complete permit checks holder recovery with its fuse enabled at the block; direct approval reaches the same mapping without signatures or the fuse."
  claims: "c4ce3e93ab598c2dae56f373d905cf621d1d036b95a6536202f2571523a994fa"
related: []
---

## What happens

Ocean enables signed operator approvals through ECDSA. Under EIP-8151, users whose accounts take real code lose setPermitForAll but retain direct setApprovalForAll calls. An EIP-7702 delegation keeps the signed path.

## Evidence

- [setPermitForAll](https://etherscan.io/address/0x10597c960343213b947674e103c15b41c9f94f22#code) requires ECDSA recovery to match the approval owner.
- [setApprovalForAll](https://etherscan.io/address/0x10597c960343213b947674e103c15b41c9f94f22#code) writes the caller's approval without a signature.

## Reviewer notes

### Mechanism

setPermitForAll checks the permit fuse, deadline and a digest containing the owner's incrementing nonce, then requires a nonzero recovered address equal to the supplied owner. It calls _setApprovalForAll, which rejects self-approval and stores the approval. The direct function calls the same internal function for msg.sender. permitFuse is 1 at the pinned block, equal to FUSE_INTACT. There are no allocation, supply or per-user phase guards on these approval functions. breakPermitFuse can disable permits; it does not affect direct approvals. EIP-8151 rejecting recovery for an owner with real code makes the permit comparison fail; there is no ERC-1271 branch.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: The signed path is not closed: permitFuse equals FUSE_INTACT at block 26438999.
- Ruled out: The recovery is local to this deployed contract, not delegated to an implementation or external verifier.
- Ruled out: The recovered key is supplied per approval, not a stored operator key requiring rotation.
- Ruled out: Direct approval uses the same storage update and does not require ECDSA or the permit fuse.
- Ruled out: The permit is consumed to set approval in the same call, not rechecked later as a payment voucher.
- Ruled out: The dossier provides no replay establishing a separate sender-gas-limit failure. This notice makes no execution claim or claim about all assets held.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
