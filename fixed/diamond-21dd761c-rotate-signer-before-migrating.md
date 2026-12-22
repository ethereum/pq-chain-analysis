---
id: diamond-21dd761c-rotate-signer-before-migrating
format: 2
title: Bridge governance members must be replaced before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if members move to real code; a signed majority can replace a member first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21dd761cac8461a68344f40d2f12e172a18a297f'
  name: Diamond
  code: verified
  code_url: https://etherscan.io/address/0x21dd761cac8461a68344f40d2f12e172a18a297f#code
  copies: 1
value:
  usd: 13089
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace a member (updateMember) or the delivery agent (setDeliveryAgent) by majority vote before that key's
  account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x21186dea2b79890170e9d66a785373574f9b9c60'
  file: contracts/Governable.sol
  line: 27
  has: address signer = ECDSA.recover(_ethHash, _signatures[i]);
  says: each governance signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0x21186dea2b79890170e9d66a785373574f9b9c60'
  file: contracts/Governable.sol
  lines:
  - 29
  - 31
  has: if (!gs.isMember(signer)) {
  says: the recovered address must be in the stored member set, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: majority
  source: '0x21186dea2b79890170e9d66a785373574f9b9c60'
  file: contracts/Governable.sol
  lines:
  - 20
  - 23
  has: _signatures.length <= (members / 2)
  says: more than half of the members must sign
  for:
  - evidence-1
  - what
- id: count
  call: '0x21dd761cac8461a68344f40d2f12e172a18a297f'
  fn: membersCount()(uint256)
  is: '3'
  says: the diamond has three members at the block
  for:
  - what
- id: cut
  source: '0x762f8276744629209694b5dde905b8d47998b684'
  file: contracts/facets/DiamondCutGovernableFacet.sol
  lines:
  - 24
  - 28
  has: onlyConsensusNonce(computeDiamondCutMessage(_diamondCut, _init, _calldata), _signatures)
  says: an upgrade (diamondCut) needs the members' consensus
  for:
  - what
- id: cut-route
  call: '0x21dd761cac8461a68344f40d2f12e172a18a297f'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x41ea4fdb'
  is: '0x762f8276744629209694b5dde905b8d47998b684'
  says: the diamond routes the signed diamondCut to DiamondCutGovernableFacet
  for:
  - what
- id: update
  source: '0x422347ca3ead4290b60b8e50124da72337a4c2b7'
  file: contracts/facets/GovernanceFacet.sol
  lines:
  - 35
  - 42
  has: LibGovernance.updateMember(account_, status_);
  says: updateMember adds or removes a member when the consensus signs
  for:
  - action
  - evidence-2
  - justification
  - what
- id: update-set
  source: '0x422347ca3ead4290b60b8e50124da72337a4c2b7'
  file: contracts/facets/GovernanceFacet.sol
  line: 36
  has: onlyConsensusNonce(computeMemberUpdateMessage(account_, status_), signatures_)
  says: updateMember is guarded by the members' majority signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gov-route
  call: '0x21dd761cac8461a68344f40d2f12e172a18a297f'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x9b6af648'
  is: '0x422347ca3ead4290b60b8e50124da72337a4c2b7'
  says: the diamond routes updateMember to GovernanceFacet
  for:
  - what
- id: lock
  source: '0x740b67c47b64536f4ef1d3054c8faf84ef3e94ce'
  file: contracts/facets/RouterFacet.sol
  line: 304
  has: IERC20(tokenAddress_).safeTransferFrom(msg.sender, address(this), amount_);
  says: the bridge holds the tokens users lock to send to another chain
  for:
  - whose
- id: agent-sig
  source: '0x740b67c47b64536f4ef1d3054c8faf84ef3e94ce'
  file: contracts/facets/RouterFacet.sol
  lines:
  - 368
  - 375
  has: if (signer != rs.deliveryAgent) {
  says: the delivery fee signature is recovered with ECDSA and must come from the stored delivery agent
  for:
  - evidence-3
  - what
- id: fee-branch
  source: '0x740b67c47b64536f4ef1d3054c8faf84ef3e94ce'
  file: contracts/facets/RouterFacet.sol
  lines:
  - 154
  - 164
  has: if (deliveryFeeData_.fee > 0) {
  says: a transfer out checks the agent's signature when it pays a delivery fee
  for:
  - evidence-3
  - what
- id: agent
  call: '0x21dd761cac8461a68344f40d2f12e172a18a297f'
  fn: deliveryAgent()(address)
  is: '0x9e98e5fa52d496b4216b5405edec31476370665a'
  says: the stored delivery agent at the block
  for:
  - what
- id: agent-code
  code: '0x9e98e5fa52d496b4216b5405edec31476370665a'
  is: empty
  says: the delivery agent's account has no code at the block
  for:
  - action
- id: agent-set
  source: '0x21186dea2b79890170e9d66a785373574f9b9c60'
  file: contracts/facets/UtilityFacet.sol
  lines:
  - 364
  - 369
  has: onlyConsensusNonce(computeSetDeliveryAgent(deliveryAgent_), signatures_)
  says: setDeliveryAgent replaces the delivery agent on a member majority
  for:
  - action
  - justification
  - what
- id: agent-route
  call: '0x21dd761cac8461a68344f40d2f12e172a18a297f'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xe82160de'
  is: '0x21186dea2b79890170e9d66a785373574f9b9c60'
  says: the diamond routes setDeliveryAgent to UtilityFacet
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-21dd761c-2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A bridge diamond: admin calls and diamondCut upgrades need ECDSA signatures from a majority of three
    stored members (no code), who can replace one another with updateMember; transfers out that pay a delivery fee
    also need the stored delivery agent''s signature, replaceable by setDeliveryAgent. Members'' signatures move
    no user funds (unlocks come from the Teleport messenger). Moved from wallets-fixed-signers HIGH to rotate-signer-before-migrating,
    INFORMATIONAL (PQ-17), impact liveness. The first refuter showed the card left out the delivery agent; the author
    added it (answer kept as refute-before-edit.json) and a second refuter agrees; it notes the header leaves upgradeable
    not established while the text says upgrades need the members'' signatures.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the majority ECDSA recovery of the members, the stored members and delivery agent and their lack of code, updateMember and setDeliveryAgent under majority signatures, and the agent's check on fee-paying transfers. PQ-17 INFORMATIONAL with liveness fits as a migration notice."
  claims: "198bd9c2bfabb5cbcb754bfcbe9a73eb3560bcce19f6bde26d7790c9c46c7b17"
related: []
---

## What happens

Admin calls and upgrades need ECDSA signatures from two of three stored members; transfers out that pay a delivery fee need the delivery agent's ECDSA signature. A key whose account takes real code stops counting (an EIP-7702 delegation still works); a member majority can replace either key.

## Evidence

- [onlyConsensus](https://etherscan.io/address/0x21186dea2b79890170e9d66a785373574f9b9c60#code) recovers each signature with ECDSA and requires a stored member and more than half of the members.
- [updateMember](https://etherscan.io/address/0x422347ca3ead4290b60b8e50124da72337a4c2b7#code) adds or removes a member when a majority signs.
- [_collectDeliveryFee](https://etherscan.io/address/0x740b67c47b64536f4ef1d3054c8faf84ef3e94ce#code) recovers the fee signature with ECDSA and requires the stored delivery agent.

## Reviewer notes

### Mechanism

EIP-2535 diamond with no owner; its fallback delegatecalls the facet stored per selector. diamondCut(...,bytes[]), updateMember and the UtilityFacet setters use onlyConsensusNonce: onlyConsensus (Governable.sol 19-41) needs more than half of the members to sign, recovers each with ECDSA.recover and requires a stored member, in increasing order. The set holds three EOAs with no code, so two must sign. updateMember (GovernanceFacet.sol 35-43) adds or removes a member on such a majority. If two members take real code before being replaced, no admin call or upgrade can run again. Second stored key: egress (RouterFacet 154-164) calls _collectDeliveryFee when the fee is above zero; it recovers the agent's quote signature (line 368) and reverts unless it equals the stored deliveryAgent (373), an account with no code at the block. setDeliveryAgent (UtilityFacet 364-371) replaces it on a member majority. A zero-fee transfer skips the check. Releases on this chain come from the Teleport messenger (onTeleportMessage checks msg.sender), not from these keys, so funds are not locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for members with code: onlyConsensus has none (Governable.sol lines 19-41).
- Ruled out: a key fixed in code: the members are a stored set that updateMember changes, so this is not a fixed-signer wallet as the row first said.
- Ruled out: an owner bypass: owner() on the diamond reverts with 'Diamond: Function does not exist', and the plain diamondCut selector 0x1f931c1c is not routed.
- Ruled out: a gas amount fixed in code: OpenZeppelin ECDSA.recover calls the precompile with all remaining gas.
- Ruled out: a rated issue for the delivery fee quote: a failed quote check reverts the user's own transfer before anything moves, and a transfer with a zero fee skips it, so nobody loses funds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
