---
id: contract-149e280c-rotate-signer-before-migrating
format: 2
title: Contract stops approving signatures if its operator key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the operator key's account takes real code; the live owner Safe can flag another first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  code: decompiled
  code_url: code/0x3f68a3572b50fe72e79cb0c484c10b64dba8ebbcd3f90685e1bc770c0c8c1353.sol
  copies: 1
  admin: '0xdfe83a7d87c0c5f3839acf114b1b9b006844c43d'
value:
  usd: 138857
  whose: operator
  basis: held
activity:
  txs_90d: 7068
impact: liveness
action: Have owner Safe 0xdfe83a7d flag a new operator with setOperator before 0x26979b49 moves its account to real
  code.
evidence_level: bytecode
checks:
- id: rec1
  bytecode: '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  has: 7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a060843511610944575f5260a4355f1a6020526064356040526084356060525f6080526020608060805f60015afa
  says: the 130-byte form refuses a high s, then recovers r, s and v with a STATICCALL to address 1 given all remaining
    gas
  for:
  - evidence-1
  - what
- id: flag
  bytecode: '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  has: 73ffffffffffffffffffffffffffffffffffffffff167ffc00000000000000000000000000000000000000000000000000000000000000015415610a8257631626ba7e60e01b5f5260205ff3
  says: the recovered address must have its operator flag set (map at 0xfc00..00 plus address) for 0x1626ba7e; else
    0xffffffff
  for:
  - evidence-1
  - what
- id: rec2
  bytecode: '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  has: 7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a060843511610a1d575f5260a4355f1a6020526064356040526084356060525f6080526020608060805f60015afa
  says: the 66-byte form recovers the signer of keccak(hash, 0x01) the same way, followed by the same flag check
  for:
  - evidence-1
  - what
- id: gate
  bytecode: '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  has: 336e04444c5dc75cb358380d2e3de08a90146107075733735035d128ef482276aa3bcce4307fff8961ba30f9146107135733739ab772204a845ae7192fc433b87055dc158a985e1461071357335f5414
  says: other contracts reach the function table only as 0x5035d128...30f9, 0x9ab77220...985e or the slot-0 owner
  for:
  - notes
- id: setop-code
  bytecode: '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  has: 335f541461132d575f5ffd
  says: setOperator (0x558a7297) reverts unless the caller is the owner in slot 0
  for:
  - admin
  - what
- id: setop-write
  bytecode: '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  has: 5b805f528173ffffffffffffffffffffffffffffffffffffffff167ffc0000000000000000000000000000000000000000000000000000000000000001557f1a594081ae893ab78e67d9b9e843547318164322d32c65369d78a96172d9dc8f60205fa2
  says: setOperator writes the operator flag and emits OperatorSet
  for:
  - what
- id: slot0
  storage: '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  slot: '0x0'
  is: '0x000000000000000000000000dfe83a7d87c0c5f3839acf114b1b9b006844c43d'
  says: the owner in slot 0 is 0xdfe83a7d87c0c5f3839acf114b1b9b006844c43d
  for:
  - action
  - admin
  - evidence-2
  - what
  - whose
- id: threshold
  call: '0xdfe83a7d87c0c5f3839acf114b1b9b006844c43d'
  fn: getThreshold()(uint256)
  args: []
  is: '3'
  says: the owner Safe needs three owner signatures
  for:
  - action
  - what
- id: safe-version
  call: '0xdfe83a7d87c0c5f3839acf114b1b9b006844c43d'
  fn: VERSION()(string)
  args: []
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - notes
- id: safe-nonce
  call: '0xdfe83a7d87c0c5f3839acf114b1b9b006844c43d'
  fn: nonce()(uint256)
  args: []
  is: '27'
  says: the owner Safe has executed 27 transactions, so it is in use
  for:
  - justification
- id: set-safe
  call: '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  data: '0x558a729700000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0xdfe83a7d87c0c5f3839acf114b1b9b006844c43d'
  is: 0x
  says: setOperator(0x1111...1111, 1) from the owner Safe succeeds at the block
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  data: '0x558a729700000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: the same call from another address reverts
  for:
  - action
  - admin
- id: unset-safe
  call: '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  data: '0x558a729700000000000000000000000026979b49c7ddaf0cbdc48923f57cec2eaaae65f50000000000000000000000000000000000000000000000000000000000000000'
  from: '0xdfe83a7d87c0c5f3839acf114b1b9b006844c43d'
  is: 0x
  says: setOperator(0x26979b49...65f5, 0) from the owner Safe succeeds at the block
  for:
  - action
- id: op
  call: '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  fn: isOperator(address)(uint256)
  args:
  - '0x26979b49c7ddaf0cbdc48923f57cec2eaaae65f5'
  is: '1'
  says: 0x26979b49c7ddaf0cbdc48923f57cec2eaaae65f5 has the operator flag
  for:
  - evidence-2
  - justification
  - what
- id: op-code
  code: '0x26979b49c7ddaf0cbdc48923f57cec2eaaae65f5'
  is: empty
  says: the operator key has no code at the block
  for:
  - evidence-2
  - justification
- id: op-nonce
  nonce: '0x26979b49c7ddaf0cbdc48923f57cec2eaaae65f5'
  is: 35
  says: the operator key has nonce 35
  for:
  - notes
- id: op-logs-who
  logs: '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  topic: '0x1a594081ae893ab78e67d9b9e843547318164322d32c65369d78a96172d9dc8f'
  from: 25838443
  to: 25838443
  has: 26979b49c7ddaf0cbdc48923f57cec2eaaae65f5
  says: that event names 0x26979b49...65f5
  for:
  - what
- id: zero-op
  call: '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  fn: isOperator(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: the zero address, what a failed recovery gives, has no operator flag
  for:
  - what
- id: zero-refused
  call: '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  data: '0x1626ba7eabababababababababababababababababababababababababababababababab00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000042000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b01000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: a 66-byte signature that recovers no address gets 0xffffffff, not the ERC-1271 value
  for:
  - evidence-1
  - what
- id: sweep
  bytecode: '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  has: 5b335f5414611b4d575f5ffd5b7f70a0823100000000000000000000000000000000000000000000000000000000606052306064526041355b805f10611b8f5760213530315f5f5f5f84865af100
  says: an owner-only routine sends the contract's whole ETH balance with all gas, and listed token balances, to
    an address the owner names
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  is: '102525935071583493'
  says: this address holds 0.102525935071583493 ETH
  for:
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  is: '107405054557'
  says: this address holds 107,405.054557 USDT
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  is: '19833474277'
  says: this address holds 19,833.474277 USDC
  for:
  - notes
- id: owners
  call: '0xdfe83a7d87c0c5f3839acf114b1b9b006844c43d'
  data: '0xa0e67e2b'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000a7522b8c92907f22cab113486b26125fb5caa1910000000000000000000000009af1025d4496b9339f568e6725da42b3acd35f96000000000000000000000000e893e2a572597115b9860a4424ec004b34af9a9c000000000000000000000000544f54b979a4631e1391ec6fad8164cd301114910000000000000000000000002be56f64ce953c173f80c9c38cce8d41050b9bca'
  says: getOwners returns five owners
  for:
  - action
  - what
- id: op-logs
  logs: '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  topic: '0x1a594081ae893ab78e67d9b9e843547318164322d32c65369d78a96172d9dc8f'
  from: 25838443
  to: 26438999
  count: 1
  says: one OperatorSet event since deployment at block 25,838,443
  for:
  - what
- id: op-logs-all
  logs: '0x149e280cc6597a461eab7db69c66a5c09a04caa5'
  topic: '0x1a594081ae893ab78e67d9b9e843547318164322d32c65369d78a96172d9dc8f'
  from: 25838443
  to: 26438999
  has: 26979b49c7ddaf0cbdc48923f57cec2eaaae65f5
  says: that event names 0x26979b49...65f5
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-149e280c, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified RFQ maker contract (bytecode; candidate): isValidSignature (66- and 130-byte forms)
    recovers by ecrecover and answers yes only for a flagged operator (one, 0x2697...65f5, no code; the only OperatorSet
    event is at deployment, reader''s scan); no call to the operator''s account. The signature gates takers'' fills
    of its quotes on two RFQ settlement contracts, so PQ-17. The owner Safe 0xdfe8...c43d (3 of 5) can setOperator
    and sweep all ETH and tokens. Re-rated LOW -> INFORMATIONAL PQ-17, liveness; consistent with contract-8377d393.
    Refuter agreed with no objection.'
related: []
---

## What happens

This contract answers ERC-1271 checks only when an ECDSA signature recovers to a flagged operator, such as 0x26979b49c7ddaf0cbdc48923f57cec2eaaae65f5. If that key's account takes real code, its signatures fail until the owner, a 3-of-5 Safe, flags another operator.

## Evidence

- [Runtime code](https://etherscan.io/address/0x149e280cc6597a461eab7db69c66a5c09a04caa5#code) recovers each signature with ecrecover and gives the ERC-1271 value only to a flagged operator.
- [Operator 0x26979b49](https://etherscan.io/address/0x26979b49c7ddaf0cbdc48923f57cec2eaaae65f5) is flagged and has no code; setOperator from owner Safe 0xdfe83a7d succeeds at the block.

## Reviewer notes

### Mechanism

Unverified; read from my own disassembly, the decompiler only as a lead. isValidSignature (0x1626ba7e, pc 0x7c3) takes a 130- or 66-byte signature. 130 bytes: r, s, v, a type byte 0, a deadline that must not have passed, and an address that must be zero, tx.origin or allowlisted (mapping at 0xfd00..00 plus address, written by operators with 0x9752ea12); it recovers the signer of keccak(hash, 0x00, deadline, address). 66 bytes: r, s, v, type byte 1; it recovers the signer of keccak(hash, 0x01). Both refuse a high s, call the precompile with all gas, and return 0x1626ba7e only if the recovered address has its operator flag (mapping at 0xfc00..00 plus address), else 0xffffffff. A recovery that returns nothing gives zero, which has no flag. setOperator (0x558a7297) requires caller == slot 0 (Safe 0xdfe83a7d, 3 of 5, v1.4.1, nonce 27) and writes the flag. Calls from other contracts reach the function table only from 0x5035d128...30f9, 0x9ab77220...985e (both unverified) or the owner; transactions sent by an account itself reach it too. Five caller addresses fixed in the code drive the trading paths by transaction; that is no recovery. The owner can sweep ETH (all gas) and tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 fallback for an operator with code: the recovered address is only looked up in the operator flag map; no call to the operator follows.
- Ruled out: A direct path for the same approval: the two callers ask isValidSignature for this contract's signature; operators can call 0x7546be62 and 0x9ffae9d9, which send 0x76ef573a(uint64) to those contracts, not an approval of an order.
- Ruled out: Funds locked: the owner in slot 0 sweeps ETH with all gas and tokens without any signature check (pc 0x1b41), so impact is liveness.
- Ruled out: Another operator: one OperatorSet event from deployment (block 25,838,443) to 26,438,999, at the deployment block, naming 0x26979b49...65f5; the five fixed callers and the five Safe owners have no flag.
- Ruled out: Consistency: filed card contract-8377d393-rotate-signer-before-migrating trusts the same operator key 0x26979b49...65f5 under its own owner Safe; this card agrees with it.
- Ruled out: The old LOW rating: the operator holder must move its own account to real code first, so this is a migration notice.
- Ruled out: No verified source on Etherscan or Sourcify (Sourcify returned no match at the block's code).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
