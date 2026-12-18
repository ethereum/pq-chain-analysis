---
id: contract-b0813fad-fixed-signer
format: 2
title: Pool's cosigned admin call stops for good if its stored signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its own account to real code; no live path replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0813fadbb418503fe6b23f410cf27572e74948b'
  code: bytecode
  code_url: https://etherscan.io/address/0xb0813fadbb418503fe6b23f410cf27572e74948b#code
  copies: 152
  family: fd568f63de97a4b5e0aba1caf3c51028
value:
  usd: 22557
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep key 0xaa0afc85 without real code (an EIP-7702 delegation keeps working), or run any cosigned admin
  call first.
evidence_level: bytecode
checks:
- id: wrap
  bytecode: '0xb0813fadbb418503fe6b23f410cf27572e74948b'
  has: 73ed0b1e03c99df844aeaeecba21455b94689f5ff6
  says: the pool calls library 0xed0b1e03
  for:
  - notes
- id: slot14
  storage: '0xb0813fadbb418503fe6b23f410cf27572e74948b'
  slot: '0x14'
  is: '0x000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d8777'
  says: the stored key is 0xaa0afc85
  for:
  - action
  - evidence-1
  - justification
- id: slot18
  storage: '0xb0813fadbb418503fe6b23f410cf27572e74948b'
  slot: '0x18'
  is: '0x00000000000000000000000097aff5d9b20bb43da4635e08f58804bc4679b7ee'
  says: the setter's allowed caller is the factory
  for:
  - evidence-1
  - what
- id: setguard
  bytecode: '0xb0813fadbb418503fe6b23f410cf27572e74948b'
  has: 5b60185433600160a060020a0390811691161461099f57600080fd5b
  says: the setter requires caller == slot 0x18
  for:
  - evidence-1
  - justification
  - what
- id: libset
  bytecode: '0xed0b1e03c99df844aeaeecba21455b94689f5ff6'
  has: 5b601482018054600160a060020a031916600160a060020a03831617905
  says: the library's setter writes slot 0x14
  for:
  - notes
- id: factory
  bytecode: '0x97aff5d9b20bb43da4635e08f58804bc4679b7ee'
  has: f08015156101db57600080fd5b600154909150600160a060020a03808316916356e28135911660
  says: after CREATE, the factory calls 56e28135 on the created address with its slot 1
  for:
  - justification
  - what
- id: adminonly
  bytecode: '0xed0b1e03c99df844aeaeecba21455b94689f5ff6'
  has: 5b600160a060020a033316600090815260078201602052604090206002015460ff1615156107b557600080fd5b5056
  says: 148b9557 first requires the caller to be flagged in the admins map (base+7)
  for:
  - what
- id: verify
  bytecode: '0xed0b1e03c99df844aeaeecba21455b94689f5ff6'
  has: 5b6107c187610789565b6014870154600160a060020a0316158015906107ee5750600083815260158801602052604090205460ff16155b80156107fa5750814311155b80156108b7575060148701546108b790
  says: '148b9557: admin check, then signer (slot 0x14) set, nonce unused, expiry, verify(signer, this, ...)'
  for:
  - what
- id: onlysite
  bytecode: '0xed0b1e03c99df844aeaeecba21455b94689f5ff6'
  has: 2083612b1a565b15156108c257600080fd
  says: the one call of the recovery routine 0x2b1a, inside 148b9557
  for:
  - what
  - whose
- id: deposit
  bytecode: '0xed0b1e03c99df844aeaeecba21455b94689f5ff6'
  has: 5b6000806000611f5c846000610c50565b60003411611f6957600080fd
  says: the deposit body requires state 0 and msg.value > 0, no recovery
  for:
  - what
- id: setst1
  bytecode: '0xed0b1e03c99df844aeaeecba21455b94689f5ff6'
  has: 60016135f956
  says: setState(1)
  for:
  - notes
- id: setst2
  bytecode: '0xed0b1e03c99df844aeaeecba21455b94689f5ff6'
  has: 60026135f956
  says: setState(2)
  for:
  - notes
- id: setst3
  bytecode: '0xed0b1e03c99df844aeaeecba21455b94689f5ff6'
  has: 60036135f956
  says: setState(3)
  for:
  - notes
- id: state3
  storage: '0xb0813fadbb418503fe6b23f410cf27572e74948b'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the pool is in state 3 (refund)
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb0813fadbb418503fe6b23f410cf27572e74948b'
  is: '12500061121421557554'
  says: the pool holds 12.5 ETH
  for:
  - whose
- id: signer
  code: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: empty
  says: the key has no code
  for:
  - action
  - justification
- id: signernonce
  nonce: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: 223
  says: the key has sent 223 transactions
  for:
  - action
- id: no1271lib
  bytecode: '0xed0b1e03c99df844aeaeecba21455b94689f5ff6'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 in the library
  for:
  - notes
- id: no1271pool
  bytecode: '0xb0813fadbb418503fe6b23f410cf27572e74948b'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 in the pool
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b0813fad-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified pool: the only signature check is the admin-only call co-signed by key 0xaa0afc85; only
    the factory replaces the key, and only on a fresh pool; deposits are unsigned and closed for good (state 3,
    refunds). The 12.5 ETH is investors'' refund, withdrawn with no signature. Moved to fixed-signer, PQ-17, INFORMATIONAL.
    The first refuter''s objections (what-1, whose) were applied by the author; a second refuter agreed.'
related: []
---

## What happens

This pool's admin-only arbitrary call needs an ECDSA cosignature from the stored key 0xaa0afc85; deposits and refunds need none. Only the creating factory could replace the key, at creation. Once its account takes real code, that call stops for good.

## Evidence

- [The pool](https://etherscan.io/address/0xb0813fadbb418503fe6b23f410cf27572e74948b#code) stores signer 0xaa0afc85; its setter answers only factory 0x97aff5d9.

## Reviewer notes

### Mechanism

The pool delegatecalls the constant library 0xed0b1e03 for each function. The library's one recovery (routine 0x2b1a, called once at 0x8b3) sits in 148b9557, which the pool reaches by 1fb75dbf: it first requires the caller to be in the admins map, then a set signer in struct slot 0x14, an unused nonce, an unexpired deadline and a signature from that signer over a hash with the pool's ADDRESS (Ethereum Signed Message prefix). Deposits (cc135813) need only state 0 and msg.value. Slot 0x14 holds 0xaa0afc85, with no code and nonce 223. The setter 56e28135 requires CALLER == slot 0x18 (factory 0x97aff5d9); the factory calls it only on the address it has just created (after CREATE at 0x1cf and 0x42a). The pool is in state 3 (refund); it holds 12.5 ETH, the investors' unclaimed refund, released by withdrawAll (853828b6) without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 152 addresses run this code.
- Ruled out: a rotate path: the setter answers only the factory, which calls it only right after creating a pool, so the old issue rotate-signer-before-migrating does not fit; filed as fixed-signer.
- Ruled out: an upgrade: the library address is a constant in the pool's code.
- Ruled out: an ERC-1271 route: neither the pool nor the library has the 0x1626ba7e selector.
- Ruled out: signed deposits: the deposit body has no recovery, and the pool is in state 3, which never returns to 0.
- Ruled out: funds locked: the library's only recovery is in the admin call, so the refund of the 12.5 ETH needs no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
