---
id: elaomnifactory-482dded9-signed-shortcut-lost
format: 2
title: ELA Omni signed launches stop for creators that move to real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed launch stops once a creator has real code; the creator can still call launch itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x482dded923898a73ca6b5b9a24efe6e5a702ce90'
  name: ElaOmniFactory
  code: verified
  code_url: https://etherscan.io/address/0x482dded923898a73ca6b5b9a24efe6e5a702ce90#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have creators submit signed plans, or call launch themselves, before their accounts move to real code.
evidence_level: source
checks:
- id: entry
  source: '0x482dded923898a73ca6b5b9a24efe6e5a702ce90'
  file: src/ElaOmniFactory.sol
  lines:
  - 269
  - 273
  has: function launch(Plan calldata plan, uint256 deadline, bytes calldata signature, bytes32 hookSalt)
  says: launch is an external function that any caller can submit a plan through
  for:
  - action
  - what
- id: direct
  source: '0x482dded923898a73ca6b5b9a24efe6e5a702ce90'
  file: src/ElaOmniFactory.sol
  line: 276
  has: if (msg.sender != plan.creator && ECDSA.recover(authorizationDigest(plan, deadline), signature) != plan.creator)
  says: launch skips the signature when the creator calls, else requires the ECDSA signer to be the creator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x482dded923898a73ca6b5b9a24efe6e5a702ce90'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin ECDSA recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: pairs
  call: '0x482dded923898a73ca6b5b9a24efe6e5a702ce90'
  fn: pairCount()(uint256)
  is: '1'
  says: the factory has recorded one launched market on this chain
  for:
  - evidence-2
- id: push
  source: '0x482dded923898a73ca6b5b9a24efe6e5a702ce90'
  file: src/ElaOmniFactory.sol
  line: 306
  has: pairs.push(Pair(token, hook, engine, plan.creator, uint40(block.timestamp), uint16(ltv), true));
  says: launch records each new market in the pairs list that pairCount counts
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-482dded9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ElaOmniFactory: launch takes the creator''s ECDSA-signed plan or the creator''s own call; one
    market launched. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed
    after one read; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: launch skips the signature for the creator and otherwise recovers with ECDSA (direct, ecdsa); one market launched (pairs, push)"
  claims: "6a97ba8bec9edb3651e5491803e3a3bb16cd120e14c24378eba4c5b026a038e7"
related: []
---

## What happens

This factory launches a creator's token and market when the creator calls launch, or when anyone submits a plan the creator signed with ECDSA. A creator whose account takes real code loses only the signed path; an EIP-7702 delegation keeps working.

## Evidence

- [launch](https://etherscan.io/address/0x482dded923898a73ca6b5b9a24efe6e5a702ce90#code) skips the signature when the creator calls it, and otherwise recovers the signer with ECDSA.
- [pairCount](https://etherscan.io/address/0x482dded923898a73ca6b5b9a24efe6e5a702ce90#readContract) shows the factory has launched one market on this chain.

## Reviewer notes

### Mechanism

launch (ElaOmniFactory.sol, lines 269-309) is external with no caller restriction. It validates the plan (_validate, lines 312-340), requires the deadline not passed and a non-zero creator (line 275), then skips the signature when msg.sender is plan.creator and otherwise requires that OpenZeppelin ECDSA.recover of the EIP-712 digest equals plan.creator (line 276). ECDSA.recover calls the ecrecover precompile with all remaining gas and has no ERC-1271 branch. The rest of launch (token, engine and hook deployment, pool initialisation, peer configuration) runs the same on both paths, so a creator with real code keeps the act by calling launch directly. The guards on the path are the chain id and routes fixed in the constructor (lines 190-226), with no owner, pause or setter in the contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a creator with code: line 276 uses ECDSA.recover only, and the source has no isValidSignature call.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin (ECDSA.sol line 142), which forwards all gas.
- Ruled out: a rated finding for a relayer: the signature is checked in the same call that uses it, and a relayer that launched on another chain acted on another contract.
- Ruled out: an owner, pause or setter that could close or reopen launch: the routes and core are written only in the constructor (lines 201 and 224).
- Ruled out: a permit or other recovery in the token code: ElaOmniToken.sol has no recover or permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
