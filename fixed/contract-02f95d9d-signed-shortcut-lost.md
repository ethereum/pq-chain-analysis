---
id: contract-02f95d9d-signed-shortcut-lost
format: 2
title: Smart account owner loses user operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x02f95d9d2396cf3d4c6fff5f58ed4c28fb4eb39c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x02f95d9d2396cf3d4c6fff5f58ed4c28fb4eb39c#code
  proxy_of: "0x134ede251322ac66ceaf97dddc0031b2f59f5b88"
  copies: 65
  family: "0xd183a3f690bb1b3d1201a1d71d925b389d17be13c159380cde7c1e2630659751"
  upgradeable: "yes"
  admin: "0xddd6c26449617db919519cd6b39a16f28a855231"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Use execute directly, or upgrade to logic with another signer, before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: validate-foreign
  call: "0x02f95d9d2396cf3d4c6fff5f58ed4c28fb4eb39c"
  data: "0x3a871cdd00000000000000000000000000000000000000000000000000000000000000601111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002f95d9d2396cf3d4c6fff5f58ed4c28fb4eb39c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: a user operation whose signature recovers another address fails validation
  for: [what, evidence-1]
- id: no1271
  selector: "0x134ede251322ac66ceaf97dddc0031b2f59f5b88"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for: [what, evidence-1]
- id: owner
  call: "0x02f95d9d2396cf3d4c6fff5f58ed4c28fb4eb39c"
  fn: owner()(address)
  is: "0xddd6c26449617db919519cd6b39a16f28a855231"
  says: the account's owner
  for: [what, evidence-2]
- id: owner-code
  code: "0xddd6c26449617db919519cd6b39a16f28a855231"
  is: empty
  says: the owner is a plain address
  for: [what, justification]
- id: owner-live
  nonce: "0xddd6c26449617db919519cd6b39a16f28a855231"
  min: 7000
  says: the owner is a live account with over 7,000 transactions
  for: [notes]
- id: exec-owner
  call: "0x02f95d9d2396cf3d4c6fff5f58ed4c28fb4eb39c"
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0xddd6c26449617db919519cd6b39a16f28a855231"
  is: "0x"
  says: the owner can call execute directly
  for: [evidence-2, justification]
- id: exec-other
  call: "0x02f95d9d2396cf3d4c6fff5f58ed4c28fb4eb39c"
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "account: not Owner or EntryPoint"
  says: another address cannot call execute
  for: [evidence-2]
- id: upg-owner
  call: "0x02f95d9d2396cf3d4c6fff5f58ed4c28fb4eb39c"
  data: "0x4f1ef286000000000000000000000000134ede251322ac66ceaf97dddc0031b2f59f5b8800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0xddd6c26449617db919519cd6b39a16f28a855231"
  is: "0x"
  says: the owner can call upgradeToAndCall directly
  for: [action]
- id: upg-other
  call: "0x02f95d9d2396cf3d4c6fff5f58ed4c28fb4eb39c"
  data: "0x4f1ef286000000000000000000000000134ede251322ac66ceaf97dddc0031b2f59f5b8800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "only owner"
  says: another address cannot upgrade the account
  for: [notes]
- id: ep
  call: "0x02f95d9d2396cf3d4c6fff5f58ed4c28fb4eb39c"
  fn: entryPoint()(address)
  is: "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789"
  says: user operations come through the ERC-4337 EntryPoint v0.6
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: a foreign user-op signature is refused, execute accepts the owner directly, the owner has no code and can upgrade."
  claims: "62dcd9af2e2a536b78b3439d976d33b754f9cb8970bc9edded2ca7769cfefcdf"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "85d07322e9992a5ec7331a3b1d6abb771fa8837c7170fa9460d755382e5602fc"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "2993e8347be3cb1c385ef19e3e8387ca72a9330ed50e37153ece8cc1fb67d05f"
related: []
---

## What happens

This account runs user operations signed with ECDSA by its owner, a plain address; the owner can also call execute or upgrade it directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [The account](https://etherscan.io/address/0x02f95d9d2396cf3d4c6fff5f58ed4c28fb4eb39c#code) refuses a user operation whose signature recovers another
  address, and its code has no ERC-1271 branch.
- [The account](https://etherscan.io/address/0x02f95d9d2396cf3d4c6fff5f58ed4c28fb4eb39c#readContract) names its owner, who can call execute directly; anyone
  else is refused.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of `0x134ede25`, unverified, whose selectors, revert strings and EntryPoint v0.6 match
eth-infinitism's SimpleAccount (validateUserOp, execute, executeBatch, upgradeToAndCall, "account: not Owner or
EntryPoint", "only owner"). validateUserOp returns 1 (failed) for a signature that recovers anyone but the owner.
execute accepts the owner's direct call and upgrades need the owner, so the owner keeps every act: a lost signed
shortcut, as on the registry's SimpleAccount cards.

### Checks

- Header facts at block 26,590,000; 65 proxies created in blocks 26,438,000 to 26,588,999 run this implementation (the
  post-snapshot proxy rows of #524), all with the same owner `0xddd6c264`; none holds anything; this is the first.
- Ruled out: a locked balance: the owner's direct execute runs any call.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode and calls (task #554, family 14 of the post-snapshot proxy rows).
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
