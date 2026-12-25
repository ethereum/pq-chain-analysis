---
id: contract-bdcc1ed0-signed-shortcut-lost
format: 2
title: Smart account owner with real code loses signed operations, keeps direct execute
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdcc1ed0f44c8c206fc43c10e3589b1e1889690a'
  code: bytecode
  code_url: https://etherscan.io/address/0xbdcc1ed0f44c8c206fc43c10e3589b1e1889690a#code
  proxy_of: '0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  copies: 1
  upgradeable: 'yes'
  admin: '0xae1efe11efec713305a986991a9771a7314fe81f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Owner 0xae1efe11 should call execute directly, or upgrade the account, before moving its own account to
  real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xbdcc1ed0f44c8c206fc43c10e3589b1e1889690a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000acc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  says: the account runs this implementation
  for:
  - notes
- id: owner
  call: '0xbdcc1ed0f44c8c206fc43c10e3589b1e1889690a'
  fn: owner()(address)
  is: '0xae1efe11efec713305a986991a9771a7314fe81f'
  says: the account's single owner key
  for:
  - action
  - justification
  - what
  - whose
- id: owner-code
  code: '0xae1efe11efec713305a986991a9771a7314fe81f'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xae1efe11efec713305a986991a9771a7314fe81f'
  is: 0
  says: the owner account has nonce 0
  for:
  - notes
- id: ep
  call: '0xbdcc1ed0f44c8c206fc43c10e3589b1e1889690a'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the ERC-4337 EntryPoint that relays signed operations
  for:
  - justification
  - what
- id: used
  call: '0xbdcc1ed0f44c8c206fc43c10e3589b1e1889690a'
  fn: getNonce()(uint256)
  is: '2'
  says: two user operations have run through the EntryPoint
  for:
  - notes
- id: validate
  selector: '0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the implementation validates signed user operations
  for:
  - evidence-1
  - justification
  - what
- id: direct
  call: '0xbdcc1ed0f44c8c206fc43c10e3589b1e1889690a'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xae1efe11efec713305a986991a9771a7314fe81f'
  is: 0x
  says: the owner calls execute directly with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: others
  call: '0xbdcc1ed0f44c8c206fc43c10e3589b1e1889690a'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: anyone else is refused
  for:
  - evidence-1
  - what
- id: upg-owner
  call: '0xbdcc1ed0f44c8c206fc43c10e3589b1e1889690a'
  data: '0x3659cfe6000000000000000000000000acc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  from: '0xae1efe11efec713305a986991a9771a7314fe81f'
  is: 0x
  says: the owner can call upgradeTo directly
  for:
  - action
- id: upg-others
  call: '0xbdcc1ed0f44c8c206fc43c10e3589b1e1889690a'
  data: '0x3659cfe6000000000000000000000000acc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: upgradeTo is owner-only
  for:
  - action
- id: no1271
  bytecode: '0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the implementation
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbdcc1ed0f44c8c206fc43c10e3589b1e1889690a'
  is: '0'
  says: the account holds no ETH at the block
  for:
  - notes
- id: validate-sel
  bytecode: '0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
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
reviews:
- who: r11-bdcc1ed0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC-4337 account proxy of 0xacc9d9d9 (unverified SimpleAccount-style), in use: user operations
    need the owner''s ECDSA signature, no ERC-1271; the owner keeps direct execute and upgrade. PQ-19, INFORMATIONAL
    from HIGH; bytecode, candidate. Same judgment as contract-b6ec4fbe-signed-shortcut-lost. Refuter agrees.'
- who: "reader-11"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode validateUserOp compares ECDSA with the owner, no 1271; owner's direct execute and upgrade succeed, others revert"
  claims: "10f555db12ac144d4e20d2d87c862902c49019077e2b7625e5993eb1dc5d130a"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "2943f7b50ba51cd62c67aac9fe3b249a809eecdb701aa343ef54a11a56ed2396"
related: []
---

## What happens

This ERC-4337 smart account runs a user operation when owner 0xae1efe11 signs it with ECDSA, or when the owner calls execute itself. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [implementation](https://etherscan.io/address/0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4#code) validates user operations, and an execute call from the owner succeeds at the block while others are refused.

## Reviewer notes

### Mechanism

The ERC-1967 proxy runs implementation 0xacc9d9d9, a SimpleAccount-style account read from bytecode. validateUserOp, called by EntryPoint 0x5ff137d4, accepts a user operation signed by the stored owner. execute accepts a call from the EntryPoint or from the owner directly and refuses anyone else with 'account: not Owner or EntryPoint'. upgradeTo is owner-only ('only owner' for others). With no ERC-1271 selector in the implementation, an owner whose account has real code loses relayed operations but can still call execute and upgrade directly. The account is in use: initialized with owner 0xae1efe11 (an account with no code and nonce 0 at the block) and EntryPoint nonce 2, so two user operations have run.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an unused proxy: the owner is set and the account's EntryPoint nonce is 2 at the block.
- Ruled out: an ERC-1271 path for an owner with code: 0x1626ba7e is absent from the implementation.
- Ruled out: a key only an upgrade replaces locking the account: the owner itself can call execute and upgradeTo directly (both eth_calls from the owner return successfully).
- Ruled out: a gas amount fixed in code or a signature checked later: none seen; the account holds no ETH at the block.
- Ruled out: another proxy of the same implementation, 0xb6ec4fbe, is filed separately; this card covers only this address.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
