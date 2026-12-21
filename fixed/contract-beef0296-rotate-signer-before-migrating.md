---
id: contract-beef0296-rotate-signer-before-migrating
format: 2
title: Account's ERC-1271 signer key must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbeef02961503351625926ea9a11ae13b29f5c555'
  code: decompiled
  code_url: code/0x0fa1f3e5c08c34c763c762fd1197adb38d8d0964f8ce84dd178cabfdd5b67c94.sol
  copies: 2
  family: dad22242de6516a695e4d52facbc1d60
  admin: '0x6b83e72afca54d814d8326334c5feea8ec129577'
value:
  usd: 244786
  whose: operator
  basis: held
activity:
  txs_90d: 14976
impact: liveness
action: Have the owner replace the signer with setSigner before the signer key's account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xbeef02961503351625926ea9a11ae13b29f5c555'
  is: delegation
  target: '0x5f3cbfbd7b449ac8bcdb7c9caaf8096a6a055624'
  says: the account's code is an EIP-7702 delegation to the unverified logic
  for:
  - evidence-3
  - what
- id: anon
  nonce: '0xbeef02961503351625926ea9a11ae13b29f5c555'
  is: 224
  says: the account has nonce 224
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbeef02961503351625926ea9a11ae13b29f5c555'
  is: '32001246602463165413'
  says: the account holds 32.001 ETH
  for:
  - evidence-3
  - whose
- id: rec
  bytecode: '0x5f3cbfbd7b449ac8bcdb7c9caaf8096a6a055624'
  has: 60015afa
  says: the logic calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x5f3cbfbd7b449ac8bcdb7c9caaf8096a6a055624'
  has: 5b6007546001600160a01b03918216911614159050
  says: isValidSignature compares the recovered address with the signer in slot 7
  for:
  - evidence-1
  - justification
  - what
- id: r1271
  call: '0xbeef02961503351625926ea9a11ae13b29f5c555'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xcfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query signed by a key other than the signer is refused
  for:
  - evidence-1
  - what
- id: signer
  call: '0xbeef02961503351625926ea9a11ae13b29f5c555'
  fn: signer()(address)
  is: '0xbee1980e338cd5e41cdda97b12cafba09c451617'
  says: the stored signer is 0xbee1...1617
  for:
  - what
- id: slot7
  storage: '0xbeef02961503351625926ea9a11ae13b29f5c555'
  slot: '0x7'
  is: '0x000000000000000000000000bee1980e338cd5e41cdda97b12cafba09c451617'
  says: slot 7 holds the signer
  for:
  - notes
- id: scode
  code: '0xbee1980e338cd5e41cdda97b12cafba09c451617'
  is: empty
  says: the signer key's account has no code
  for:
  - notes
- id: snon
  nonce: '0xbee1980e338cd5e41cdda97b12cafba09c451617'
  is: 0
  says: the signer key's account has nonce 0
  for:
  - notes
- id: set
  bytecode: '0x5f3cbfbd7b449ac8bcdb7c9caaf8096a6a055624'
  has: 5b610654610da9565b600780546001600160a01b039283166001600160a01b031982168117909255
  says: setSigner runs the owner check, then writes its argument to slot 7
  for:
  - action
  - evidence-2
  - justification
  - what
- id: selset
  selector: '0x5f3cbfbd7b449ac8bcdb7c9caaf8096a6a055624'
  fn: setSigner(address)
  says: the logic has setSigner(address)
  for:
  - action
- id: owngate
  bytecode: '0x5f3cbfbd7b449ac8bcdb7c9caaf8096a6a055624'
  has: 5b5f546001600160a01b03163303610dbc5756
  says: the owner check compares the caller with the owner in slot 0
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xbeef02961503351625926ea9a11ae13b29f5c555'
  fn: owner()(address)
  is: '0x6b83e72afca54d814d8326334c5feea8ec129577'
  says: the owner is 0x6b83...9577
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: ocode
  code: '0x6b83e72afca54d814d8326334c5feea8ec129577'
  is: empty
  says: the owner has no code
  for:
  - evidence-2
  - justification
- id: onon
  nonce: '0x6b83e72afca54d814d8326334c5feea8ec129577'
  is: 184
  says: the owner has nonce 184
  for:
  - evidence-2
- id: setok
  call: '0xbeef02961503351625926ea9a11ae13b29f5c555'
  data: '0x6c19e7830000000000000000000000001111111111111111111111111111111111111111'
  from: '0x6b83e72afca54d814d8326334c5feea8ec129577'
  is: 0x
  says: setSigner called by the owner succeeds
  for:
  - action
  - evidence-2
  - justification
- id: setno
  call: '0xbeef02961503351625926ea9a11ae13b29f5c555'
  data: '0x6c19e7830000000000000000000000001111111111111111111111111111111111111111'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x118cdaa700000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  says: setSigner from another caller reverts OwnableUnauthorizedAccount
  for:
  - evidence-2
- id: opgate
  call: '0xbeef02961503351625926ea9a11ae13b29f5c555'
  data: '0x64f5e9e700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x27e1f1e5'
  says: execute (0x64f5e9e7) reverts for a caller that is not a listed operator
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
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
- who: r-beef0296, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 delegation to unverified logic 0x5f3c...5624 (bytecode). isValidSignature returns the
    magic value only when ECDSA recovery equals the stored signer in slot 7 (0xbee1...1617, no code, nonce 0); no
    ERC-1271 call to the signer; the signer is not an operator and has no direct route. The owner 0x6b83...9577
    (EOA, nonce 184; the pre-review card misnamed it) can replace the signer with setSigner. Re-rated LOW -> INFORMATIONAL
    PQ-17, liveness; candidate (bytecode only). Refuter agreed with no objection; noted the account acts as a UniswapX
    filler and no counterparty relying on its signatures was found.'
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation. It answers ERC-1271 queries by recovering the signature with ECDSA and comparing it with one signer key kept in storage. If that key's account takes real code, its signatures stop counting here until the owner sets another signer.

## Evidence

- The [account logic](https://etherscan.io/address/0x5f3cbfbd7b449ac8bcdb7c9caaf8096a6a055624#code) accepts an ERC-1271 signature only when it recovers to the stored signer.
- Its owner [0x6b83e72afca54d814d8326334c5feea8ec129577](https://etherscan.io/address/0x6b83e72afca54d814d8326334c5feea8ec129577) can replace the signer; the owner has no code and has nonce 184.
- The [account](https://etherscan.io/address/0xbeef02961503351625926ea9a11ae13b29f5c555) delegates to this logic, has nonce 224 and holds 32 ETH.

## Reviewer notes

### Mechanism

The account is an EOA (nonce 224) delegated by EIP-7702 to unverified logic 0x5f3c...5624. isValidSignature (0x1626ba7e) decodes a 65-byte signature, runs OpenZeppelin-style tryRecover (one STATICCALL to 0x01 with all gas) and returns 0x1626ba7e only when there is no error and the recovered address equals slot 7, the signer; otherwise 0xffffffff. signer() reads slot 7: 0xbee1...1617, no code, nonce 0. setSigner (0x6c19e783) writes slot 7 after an Ownable check against slot 0 (OwnableUnauthorizedAccount 0x118cdaa7 otherwise); owner() is 0x6b83...9577, an EOA with nonce 184, and an eth_call of setSigner from it succeeds. The account's other functions run without signatures: owner-only setters, and execute (0x64f5e9e7), which only listed operators may call (0x27e1f1e5 otherwise) and which delegate-calls a module chosen by selector. Under EIP-8151 a signer key whose account takes real code no longer recovers, so every ERC-1271 reply for this account fails until the owner calls setSigner with a new key; an EIP-7702 delegation at the signer keeps working. Nothing locks: the owner and operators act by direct calls.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: erc1271: isValidSignature has no code-size branch or ERC-1271 call to the signer; the logic has one STATICCALL to 0x01, and a signature from another key returns 0xffffffff.
- Ruled out: key-state: the signer 0xbee1980e338cd5e41cdda97b12cafba09c451617 is set, has no code and has nonce 0; it is not a listed operator (its operator map entry is zero).
- Ruled out: own-key-only: the logic never compares a recovered address with the account itself (no ADDRESS opcode in its disassembly); the account's own key is neither owner nor operator.
- Ruled out: setter: the owner is a live EOA (nonce 184); setSigner from it succeeds in an eth_call and reverts for another caller.
- Ruled out: breaks-by-itself: the recovery forwards all gas, and the dossier lists no replays for this family.
- Ruled out: children: modules that execute and the fallback delegate-call are chosen from selector maps that only logs list; they were not read.
- Ruled out: old card conflict: the filed card rated this LOW and named the owner 0x6b83...7676; the chain gives owner 0x6b83...9577, and a key holder's migration is a notice (INFORMATIONAL).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
