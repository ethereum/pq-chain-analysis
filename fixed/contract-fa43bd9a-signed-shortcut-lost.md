---
id: contract-fa43bd9a-signed-shortcut-lost
format: 2
title: Smart account owner loses signed operations if its address takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa43bd9ac7f580382dc9d9f29ee5bbc303066e40'
  code: bytecode
  code_url: https://etherscan.io/address/0xfa43bd9ac7f580382dc9d9f29ee5bbc303066e40#code
  proxy_of: '0x1b642bb0ac81adbd0ad7cd37a0f5a642d6427537'
  copies: 2
  family: 20f84b834743d7bc7045452eb3d5cfcb
  upgradeable: 'yes'
  admin: '0x33e98fdcf6fb3a5142374cac5bde06ab1bcdb7df'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before moving the owner's address to real code, call the account directly from it, or upgrade the account
  to ask it through ERC-1271.
evidence_level: bytecode
checks:
- id: owner
  call: '0xfa43bd9ac7f580382dc9d9f29ee5bbc303066e40'
  fn: owner()(address)
  is: '0x33e98fdcf6fb3a5142374cac5bde06ab1bcdb7df'
  says: the account's owner is 0x33e9…b7df
  for:
  - whose
- id: owner-eoa
  code: '0x33e98fdcf6fb3a5142374cac5bde06ab1bcdb7df'
  is: empty
  says: 'the owner holds no code at the block: an ordinary key'
  for:
  - whose
- id: entrypoint
  call: '0xfa43bd9ac7f580382dc9d9f29ee5bbc303066e40'
  fn: entryPoint()(address)
  is: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  says: the account trusts ERC-4337 EntryPoint v0.7
  for:
  - what
- id: validate-sel
  selector: '0x1b642bb0ac81adbd0ad7cd37a0f5a642d6427537'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the account code has the ERC-4337 v0.7 validation function
  for:
  - what
- id: recover
  bytecode: '0x1b642bb0ac81adbd0ad7cd37a0f5a642d6427537'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: validate-other-key
  call: '0xfa43bd9ac7f580382dc9d9f29ee5bbc303066e40'
  from: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)
  args:
  - - '0xfa43bd9ac7f580382dc9d9f29ee5bbc303066e40'
    - 1
    - 0x
    - 0x
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0x
    - '0xa01fd9343bce99b2865d4f63e8ece20ca5b741772ead1069e28cc878bf52015f4b8b089c65f5f24b8ca8d3a987c2392a4ea7b379c457f85d7b91cab609d39c441c'
  - '0xabababababababababababababababababababababababababababababababab'
  - 0
  is: 1
  says: an operation with a valid ECDSA signature from a key other than the owner fails validation (1)
  for:
  - evidence-1
  - justification
  - what
- id: direct-owner
  call: '0xfa43bd9ac7f580382dc9d9f29ee5bbc303066e40'
  from: '0x33e98fdcf6fb3a5142374cac5bde06ab1bcdb7df'
  data: '0xb61d27f600000000000000000000000033e98fdcf6fb3a5142374cac5bde06ab1bcdb7df000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: execute called directly by the owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0xfa43bd9ac7f580382dc9d9f29ee5bbc303066e40'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0xb61d27f600000000000000000000000033e98fdcf6fb3a5142374cac5bde06ab1bcdb7df000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'account: not Owner or EntryPoint'
  says: execute from anyone but the owner or the entry point reverts
  for:
  - evidence-2
  - justification
- id: upgrade-owner
  call: '0xfa43bd9ac7f580382dc9d9f29ee5bbc303066e40'
  from: '0x33e98fdcf6fb3a5142374cac5bde06ab1bcdb7df'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x1b642bb0ac81adbd0ad7cd37a0f5a642d6427537'
  - 0x
  is: []
  says: the owner can upgrade the account's code directly
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfa43bd9ac7f580382dc9d9f29ee5bbc303066e40'
  is: 0
  says: the account holds no ETH
  for:
  - what
- id: deposit
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfa43bd9ac7f580382dc9d9f29ee5bbc303066e40'
  is: 0
  says: the account has no deposit at the entry point
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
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
- who: r-fa43bd9a, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An ERC-4337 smart account proxy (unverified implementation 0x1b642bb0, whose own row was removed
    as code never used alone), EntryPoint v0.7: validateUserOp recovers the signer with one ecrecover and accepts
    only the owner, no ERC-1271 path; the owner can also execute, batch and upgrade by direct call. Moved from signer-upgrade-only
    (LOW) to signed-shortcut-lost, INFORMATIONAL, PQ-19. A candidate on bytecode. The refuter agreed with every
    part.'
- who: "reader-10"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at the block: validateUserOp rejects a non-owner ECDSA key (1), the owner EOA calls execute directly and can upgrade, others revert; no other card."
  claims: "5ef132446aa5b9b0ea110e3adfaa12a30f1cb65abaf854b79db8b9e042746e20"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the signature and compares it with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "70ccba1a576934bca6db1f967e8da51548f50ab6c7dca61461f0ec762b2bc05c"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "d8c6952c3e0ff25bbd5ce2ba7a2000ab23daadc2dbf142185671288cb851b9d3"
related: []
---

## What happens

This account runs operations from its entry point that carry the owner's ECDSA signature; the owner can also call the account directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The account's [code](https://etherscan.io/address/0x1b642bb0ac81adbd0ad7cd37a0f5a642d6427537#code) recovers the operation's signer with ECDSA and rejects any key but the owner's.
- The [account](https://etherscan.io/address/0xfa43bd9ac7f580382dc9d9f29ee5bbc303066e40) accepts direct calls to execute from its owner and refuses them from anyone else.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code with the ERC-4337 account selectors (validateUserOp, execute, executeBatch, upgradeToAndCall, initialize(address), owner()). entryPoint() returns EntryPoint v0.7. validateUserOp is callable only from the entry point; it recovers the signature through the ecrecover precompile, forwarding all remaining gas (PUSH1 1, GAS, STATICCALL), and compares the recovered address with the owner in storage slot 0, returning 1 (validation failed) on mismatch. execute and executeBatch accept msg.sender equal to the entry point or the owner (revert text 'account: not Owner or EntryPoint'); upgradeToAndCall and withdrawDepositTo accept the owner or the account itself ('only owner'). So every act a signed operation can do, the owner can do by a direct call. The owner is an EOA (no code, nonce 6). The account ran one operation through the entry point (getNonce key 0 is 1) and holds no ETH and no deposit.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: validateUserOp only compares the ECDSA-recovered address with the stored owner (a signature from another key returns 1).
- Ruled out: a fixed gas amount to the recovery: the precompile call forwards all gas (60015afa); a tight verification gas limit in a user's own operation is the sender's, not this contract's.
- Ruled out: an unused implementation: this address is the initialized proxy (initialize reverts, owner set, one operation run); the implementation itself has its initializers disabled.
- Ruled out: signer-upgrade-only: the owner keeps every act by direct call, so the signed path is a shortcut, not the only way.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
