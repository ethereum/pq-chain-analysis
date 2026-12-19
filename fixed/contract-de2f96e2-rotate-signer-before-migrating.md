---
id: contract-de2f96e2-rotate-signer-before-migrating
format: 2
title: Hashflow pool's quote signer must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer moves to real code; the operator, the same account, can set a new key by a
  direct call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde2f96e2324f235ce69a906a75523e69affb5b08'
  code: bytecode
  code_url: https://etherscan.io/address/0xde2f96e2324f235ce69a906a75523e69affb5b08#code
  proxy_of: '0x86cd871dee303c177cdc993522861b23d00c442d'
  copies: 1
  upgradeable: 'no'
value:
  usd: 361
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new quote-signing key with updateSigner before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: name
  bytecode: '0x86cd871dee303c177cdc993522861b23d00c442d'
  has: 48617368666c6f7750726976506f6f6c3a20496e76616c6964207369676e6572
  says: the implementation's revert strings name it HashflowPrivPool and include "Invalid signer"
  for:
  - what
- id: signer
  call: '0xde2f96e2324f235ce69a906a75523e69affb5b08'
  fn: getSigner()(address)
  is: '0x39794c3171d4d82eb9c6fbb764749eb7ed92881d'
  says: the stored quote signer is 0x39794c31
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ops
  call: '0xde2f96e2324f235ce69a906a75523e69affb5b08'
  fn: getOperations()(address)
  is: '0x39794c3171d4d82eb9c6fbb764749eb7ed92881d'
  says: the operations address is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: router
  call: '0xde2f96e2324f235ce69a906a75523e69affb5b08'
  fn: _authorizedRouter(address)(bool)
  args:
  - '0x6ad3dac99c9a4a480748c566ce7b3503506e3d71'
  is: true
  says: router 0x6ad3dac9 may call trade on this pool
  for:
  - evidence-1
  - what
- id: badsig
  call: '0xde2f96e2324f235ce69a906a75523e69affb5b08'
  from: '0x6ad3dac99c9a4a480748c566ce7b3503506e3d71'
  data: '0x58ca9a580000000000000000000000000000000000000000000000000000000000000020000000000000000000000000de2f96e2324f235ce69a906a75523e69affb5b08000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'HashflowPrivPool: Invalid signer'
  says: 'trade from the router with a valid signature by another key (private key 1) reverts: not the signer'
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  call: '0xde2f96e2324f235ce69a906a75523e69affb5b08'
  from: '0x39794c3171d4d82eb9c6fbb764749eb7ed92881d'
  data: '0xa7ecd37e0000000000000000000000001111111111111111111111111111111111111111'
  is: ''
  says: updateSigner called directly by the operations account succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-denied
  call: '0xde2f96e2324f235ce69a906a75523e69affb5b08'
  from: '0xe7b1df0526dccc9bb2532ecef7faa89d2949ecf2'
  fn: updateSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  reverts_with: Account not authorized
  says: updateSigner reverts for another caller, here the pool's governance contract
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0x86cd871dee303c177cdc993522861b23d00c442d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 path for a signer with code
  for:
  - what
- id: delegation
  code: '0x39794c3171d4d82eb9c6fbb764749eb7ed92881d'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer account holds an EIP-7702 delegation, not real code, at the block
  for:
  - notes
- id: creator
  call: '0x832d47faa5414612787a80afae1a525ea4ed66ff'
  fn: getPools(address)(address[])
  args:
  - '0x39794c3171d4d82eb9c6fbb764749eb7ed92881d'
  is:
  - '0xde2f96e2324f235ce69a906a75523e69affb5b08'
  says: the pool factory lists this pool as created by 0x39794c31
  for:
  - evidence-3
- id: funded
  tx: '0x3f4f552f60d93c1c59f7683901b64db323863914d792885e124f1c4350af5964'
  to: '0x6ad3dac99c9a4a480748c566ce7b3503506e3d71'
  ok: true
  says: the transaction that added the pool's liquidity succeeded
  for:
  - evidence-3
  - whose
- id: fundlog
  logs: '0xde2f96e2324f235ce69a906a75523e69affb5b08'
  topic: '0x72411136bbcb3600ee0cf451b719a79fda87fe4a7ef10bcba1edc63ff1fd8132'
  from: 13923554
  to: 13925553
  count: 1
  has: 00000000000000000000000039794c3171d4d82eb9c6fbb764749eb7ed92881d00000000000000000000000000000000000000000000000002c68af0bb140000
  says: the pool logged 0.2 ETH added by 0x39794c31 in its first 2,000 blocks
  for:
  - evidence-3
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xde2f96e2324f235ce69a906a75523e69affb5b08'
  is: 200000000000000000
  says: the pool holds 0.2 ETH at the block
  for:
  - evidence-3
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-de2f96e2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hashflow private pool fills a quote only when its ECDSA signature recovers to the stored signer;
    that same live account can set a new key with updateSigner: INFORMATIONAL under PQ-17 (was LOW). Bytecode evidence,
    stays a candidate. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getSigner and getOperations both return 0x39794c31; trade from the router with another key's quote reverts Invalid signer; updateSigner works from the operator and reverts for others"
  claims: "41bca662cc96d00c99a7b16606e36fafe7dbe33ea982e78c4861d9d3f139b8a6"
related: []
---

## What happens

This Hashflow private pool fills a trade only when the quote is signed with ECDSA by its stored signer key. If that signer moves its account to real code, its quotes are refused; an EIP-7702 delegation keeps working. Its operator can replace the key by a direct call.

## Evidence

- [The pool](https://etherscan.io/address/0xde2f96e2324f235ce69a906a75523e69affb5b08#code), called by its approved router with a quote signed by another key, reverts with "Invalid signer".
- [updateSigner](https://etherscan.io/address/0xde2f96e2324f235ce69a906a75523e69affb5b08#code) succeeds when the operator calls it and reverts for other callers.
- [The operator](https://etherscan.io/tx/0x3f4f552f60d93c1c59f7683901b64db323863914d792885e124f1c4350af5964), which created the pool, added the 0.2 ETH it holds.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of unverified implementation 0x86cd871d, whose revert strings name it HashflowPrivPool. trade (0x58ca9a58) first requires the caller to be an authorized router (router 0x6ad3dac9 is authorized at the block), then recovers the quote signature with ECDSA and reverts with "Invalid signer" unless the recovered address equals the stored signer, which getSigner returns as 0x39794c31. The same account is the pool's operations address and created the pool through factory 0x832d47fa (getPools). updateSigner (0xa7ecd37e) is gated on the operations address by msg.sender, not by a signature: a call from 0x39794c31 succeeds and one from the governance contract reverts with "Account not authorized". So the signer can be replaced by a direct call even after the account takes real code. The signer account holds an EIP-7702 delegation at the block (to 0x63c0c19a), which EIP-8151 still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the implementation's code.
- Ruled out: a fixed gas amount: all four STATICCALLs in the implementation forward GAS, so no recovery has a constant below 6,100.
- Ruled out: an unused implementation: this clone is initialized with its own signer, operations and name (USDT) and holds 0.2 ETH; the implementation 0x86cd871d itself was settled as not affected.
- Ruled out: funds locked: the operator withdraws by direct call (withdraw from 0x39794c31 passes its sender check and stops only at the recipient check; updateHedgingAccount from it succeeds), with no signature.
- Ruled out: how often the pool trades is not established: no study leads for this added row, and a wide log scan was not run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
