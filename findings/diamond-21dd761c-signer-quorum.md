---
id: diamond-21dd761c-signer-quorum
format: 2
title: "Teleport bridge can be upgraded on two of three members' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys install any code on the bridge and take its tokens; a majority of members can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x21dd761cac8461a68344f40d2f12e172a18a297f"
  name: "Diamond"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x21dd761cac8461a68344f40d2f12e172a18a297f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 12354
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Sign an upgrade that checks post-quantum member signatures for governance."
evidence_level: source
checks:
- id: "recover"
  source: "0x21186dea2b79890170e9d66a785373574f9b9c60"
  file: "contracts/Governable.sol"
  line: 27
  has: "address signer = ECDSA.recover(_ethHash, _signatures[i]);"
  says: "each governance signature is recovered with ECDSA"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "member"
  source: "0x21186dea2b79890170e9d66a785373574f9b9c60"
  file: "contracts/Governable.sol"
  lines: [29, 31]
  has: "if (!gs.isMember(signer)) {"
  says: "the recovered address must be in the stored member set, else the call reverts"
  for:
  - what
  - evidence-1
- id: "majority"
  source: "0x21186dea2b79890170e9d66a785373574f9b9c60"
  file: "contracts/Governable.sol"
  lines: [20, 23]
  has: "_signatures.length <= (members / 2)"
  says: "more than half of the members must sign"
  for:
  - what
  - evidence-1
  - justification
- id: "count"
  call: "0x21dd761cac8461a68344f40d2f12e172a18a297f"
  fn: "membersCount()(uint256)"
  is: "3"
  says: "the diamond has three members at the block"
  for:
  - what
  - evidence-3
  - justification
- id: "cut"
  source: "0x762f8276744629209694b5dde905b8d47998b684"
  file: "contracts/facets/DiamondCutGovernableFacet.sol"
  lines: [24, 28]
  has: "onlyConsensusNonce(computeDiamondCutMessage(_diamondCut, _init, _calldata), _signatures)"
  says: "an upgrade (diamondCut) needs the members' consensus"
  for:
  - what
  - evidence-2
  - justification
  - action
  - upgradeable
- id: "cut-route"
  call: "0x21dd761cac8461a68344f40d2f12e172a18a297f"
  fn: "facetAddress(bytes4)(address)"
  args: ["0x41ea4fdb"]
  is: "0x762f8276744629209694b5dde905b8d47998b684"
  says: "the diamond routes the signed diamondCut to DiamondCutGovernableFacet"
  for:
  - what
  - evidence-2
- id: "update"
  source: "0x422347ca3ead4290b60b8e50124da72337a4c2b7"
  file: "contracts/facets/GovernanceFacet.sol"
  lines: [35, 42]
  has: "LibGovernance.updateMember(account_, status_);"
  says: "updateMember adds or removes a member when the consensus signs"
  for:
  - what
- id: "update-set"
  source: "0x422347ca3ead4290b60b8e50124da72337a4c2b7"
  file: "contracts/facets/GovernanceFacet.sol"
  line: 36
  has: "onlyConsensusNonce(computeMemberUpdateMessage(account_, status_), signatures_)"
  says: "updateMember is guarded by the members' majority signature"
  for:
  - what
- id: "gov-route"
  call: "0x21dd761cac8461a68344f40d2f12e172a18a297f"
  fn: "facetAddress(bytes4)(address)"
  args: ["0x9b6af648"]
  is: "0x422347ca3ead4290b60b8e50124da72337a4c2b7"
  says: "the diamond routes updateMember to GovernanceFacet"
  for:
  - notes
- id: "lock"
  source: "0x740b67c47b64536f4ef1d3054c8faf84ef3e94ce"
  file: "contracts/facets/RouterFacet.sol"
  line: 304
  has: "IERC20(tokenAddress_).safeTransferFrom(msg.sender, address(this), amount_);"
  says: "the bridge holds the tokens users lock to send to another chain"
  for:
  - what
  - evidence-3
  - whose
- id: "agent-sig"
  source: "0x740b67c47b64536f4ef1d3054c8faf84ef3e94ce"
  file: "contracts/facets/RouterFacet.sol"
  lines: [368, 375]
  has: "if (signer != rs.deliveryAgent) {"
  says: "the delivery fee signature is recovered with ECDSA and must come from the stored delivery agent"
  for:
  - notes
- id: "fee-branch"
  source: "0x740b67c47b64536f4ef1d3054c8faf84ef3e94ce"
  file: "contracts/facets/RouterFacet.sol"
  lines: [154, 164]
  has: "if (deliveryFeeData_.fee > 0) {"
  says: "a transfer out checks the agent's signature when it pays a delivery fee"
  for:
  - notes
- id: "agent"
  call: "0x21dd761cac8461a68344f40d2f12e172a18a297f"
  fn: "deliveryAgent()(address)"
  is: "0x9e98e5fa52d496b4216b5405edec31476370665a"
  says: "the stored delivery agent at the block"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: onlyConsensusNonce recovers each member signature with ECDSA and needs more than half of three members, and diamondCut and updateMember route through it"
  claims: "cf7739ad65af084c3768e21e7109870fc410f3fb39f6341aa2ced7b3c5c1b289"
related:
- diamond-21dd761c-rotate-signer-before-migrating
---

## What happens

This bridge holds tokens users lock to send to another chain. Any change to its code or members needs ECDSA signatures from two of its three members. A quantum attacker who derives two keys can install code that takes the locked tokens.

## Evidence

- [The bridge's check](https://etherscan.io/address/0x21186dea2b79890170e9d66a785373574f9b9c60#code) recovers each member's signature with ECDSA and needs more than half of the members.
- [diamondCut](https://etherscan.io/address/0x762f8276744629209694b5dde905b8d47998b684#code), which replaces the bridge's code, runs on those signatures alone.
- The [bridge](https://etherscan.io/address/0x21dd761cac8461a68344f40d2f12e172a18a297f) has three members and holds the tokens users lock.

## Reviewer notes

### Mechanism

A diamond proxy without an owner. diamondCut(...,bytes[]), updateMember and the settings use onlyConsensusNonce (Governable.sol 19-41): ECDSA.recover, isMember, ascending signers, more than half of membersCount(). A cut can add a facet that transfers every token. A stored delivery agent also signs fee quotes with ECDSA; it gates only transfers that pay a fee. Rated MEDIUM (exposure rubric, step 3): an upgrade the members sign.

### Checks

- eth_getCode at block 26,700,000: 3,872 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x21dd761cac8461a68344f40d2f12e172a18a297f: verified, name Diamond
- value at block 26,700,000: 1.34 ETH + 8 priced tokens = $12,354
- Ruled out: an owner or another admin of the diamond: none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; MEDIUM kept (exposure rubric, step 3: an upgrade the members sign).
