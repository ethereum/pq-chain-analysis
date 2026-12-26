---
id: contract-4376c4d5-signed-shortcut-lost
format: 2
title: Smart account owner loses user operations if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4376c4d5cee8888fed8da8729953c25b7c745e7f'
  code: bytecode
  code_url: https://etherscan.io/address/0x4376c4d5cee8888fed8da8729953c25b7c745e7f#code
  proxy_of: '0x71a54af2c45feba12ceffeb6f9576ea43ff81717'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0f2bc7e892676be5fa2b710ed57d9f8a162c5c07'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use execute directly, or upgrade to logic with another signer, before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: validate-foreign
  call: '0x4376c4d5cee8888fed8da8729953c25b7c745e7f'
  data: '0x3a871cdd0000000000000000000000000000000000000000000000000000000000000060111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000004376c4d5cee8888fed8da8729953c25b7c745e7f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a user operation whose signature recovers another address fails validation
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x71a54af2c45feba12ceffeb6f9576ea43ff81717'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: owner
  call: '0x4376c4d5cee8888fed8da8729953c25b7c745e7f'
  fn: owner()(address)
  is: '0x0f2bc7e892676be5fa2b710ed57d9f8a162c5c07'
  says: the account's owner
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: owner-code
  code: '0x0f2bc7e892676be5fa2b710ed57d9f8a162c5c07'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: exec-owner
  call: '0x4376c4d5cee8888fed8da8729953c25b7c745e7f'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0f2bc7e892676be5fa2b710ed57d9f8a162c5c07'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0x4376c4d5cee8888fed8da8729953c25b7c745e7f'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - evidence-2
- id: upg-owner
  call: '0x4376c4d5cee8888fed8da8729953c25b7c745e7f'
  data: '0x4f1ef28600000000000000000000000071a54af2c45feba12ceffeb6f9576ea43ff8171700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0f2bc7e892676be5fa2b710ed57d9f8a162c5c07'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - what
- id: upg-other
  call: '0x4376c4d5cee8888fed8da8729953c25b7c745e7f'
  data: '0x4f1ef28600000000000000000000000071a54af2c45feba12ceffeb6f9576ea43ff8171700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another address cannot upgrade the account
  for:
  - notes
- id: withdraw-owner
  call: '0x4376c4d5cee8888fed8da8729953c25b7c745e7f'
  data: '0x4d44560d0000000000000000000000000f2bc7e892676be5fa2b710ed57d9f8a162c5c070000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0f2bc7e892676be5fa2b710ed57d9f8a162c5c07'
  is: 0x
  says: the owner can withdraw the EntryPoint deposit directly
  for:
  - notes
- id: ep
  call: '0x4376c4d5cee8888fed8da8729953c25b7c745e7f'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: user operations come through the ERC-4337 EntryPoint v0.6
  for:
  - notes
- id: nonce
  call: '0x4376c4d5cee8888fed8da8729953c25b7c745e7f'
  fn: getNonce()(uint256)
  is: '3'
  says: three user operations have run through the account
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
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
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-4376c4d5, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To signed-shortcut-lost, INFORMATIONAL PQ-19: an ERC-4337 account whose owner, if it takes real
    code, loses only its signed user operations and can still call execute and upgradeToAndCall directly. Author
    and refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passed at the block: validateUserOp returns 1 for a foreign signer, no 1271 selector, owner is a plain address and can call execute and upgradeToAndCall directly"
  claims: "914536837ae59a7171a73f551f3faa56d73b79f030c3eed9e3b3c77e9302b7ca"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "649fbf6dd44c5bdbc1c1df5370b6827f76a7ad2e9afc8e44e86d086eab239d36"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "d6a0335492e061ef4f2bddbd0215aa758e145ae4b3b949e2a66fe40ea96b54a1"
related: []
---

## What happens

This account runs user operations signed with ECDSA by its owner, a plain address; the owner can also call execute or upgrade it directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [The account](https://etherscan.io/address/0x4376c4d5cee8888fed8da8729953c25b7c745e7f#code) refuses a user operation whose signature recovers another address, and its code has no ERC-1271 branch.
- [The account](https://etherscan.io/address/0x4376c4d5cee8888fed8da8729953c25b7c745e7f#readProxyContract) names its owner, who can call execute directly; anyone else is refused.

## Reviewer notes

### Mechanism

The address is a 170-byte ERC-1967 proxy of 0x71a54af2, unverified, whose selectors (validateUserOp, execute, executeBatch, upgradeToAndCall, UPGRADE_INTERFACE_VERSION 5.0.0), revert strings ('account: not Owner or EntryPoint', 'only owner') and EntryPoint v0.6 match eth-infinitism's SimpleAccount on OpenZeppelin 5. validateUserOp, called by the EntryPoint, returns 1 (failed) for a signature that recovers anyone but the stored owner (slot 0). execute and withdrawDepositTo accept the owner's direct call and upgradeToAndCall needs the owner, so the owner keeps every act if its signatures stop recovering: a lost signed shortcut. No function other than an upgrade replaces the owner. The account's EntryPoint nonce is 3: three user operations have run.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the three STATICCALLs in the implementation (offsets 0x7ac, 0xd0e, 0x1159) all forward GAS.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a locked balance: the owner's direct execute runs any call and withdrawDepositTo returns the EntryPoint deposit (about 0.00038 ETH); the account itself holds about 0.00000026 ETH.
- Ruled out: an unused address: the account is initialized (owner set) and its EntryPoint nonce is 3; its implementation 0x71a54af2 was settled not affected on its own.
- Ruled out: the EntryPoint's own re-check of pending operations is the EntryPoint's issue, not this account's.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
