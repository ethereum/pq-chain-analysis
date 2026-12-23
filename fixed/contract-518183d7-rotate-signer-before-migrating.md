---
id: contract-518183d7-rotate-signer-before-migrating
format: 2
title: Quote signer key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Quotes stop verifying if the signer takes real code; the owner can replace the key with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x518183d78d6e67b6495f5cadc27db2b10c6c70ab'
  code: bytecode
  code_url: https://etherscan.io/address/0x518183d78d6e67b6495f5cadc27db2b10c6c70ab#code
  copies: 1
  upgradeable: 'no'
  admin: '0x10bcd478374d9a0905583b8047e42f9afa976b6e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner call setSigner with a new key before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x518183d78d6e67b6495f5cadc27db2b10c6c70ab'
  has: 60015afa15610a70575f516001600160a01b03169081156110d5576001600160a01b0316036110d5
  says: the code calls precompile 1, rejects a zero result and rejects a result that differs from another address
    on the stack
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x518183d78d6e67b6495f5cadc27db2b10c6c70ab'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
- id: no1271b
  bytecode: '0x518183d78d6e67b6495f5cadc27db2b10c6c70ab'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the code either
  for:
  - what
- id: signer
  call: '0x518183d78d6e67b6495f5cadc27db2b10c6c70ab'
  fn: signer()(address)
  is: '0xbA394571E2a0ce723cdeDF296361567AfCeCf851'
  says: the stored signer
  for:
  - evidence-2
  - justification
  - what
- id: slot2
  storage: '0x518183d78d6e67b6495f5cadc27db2b10c6c70ab'
  slot: 2
  is: '0x000000000000000000000000ba394571e2a0ce723cdedf296361567afcecf851'
  says: slot 2 holds the signer address and nothing above it
  for:
  - what
- id: signercode
  code: '0xba394571e2a0ce723cdedf296361567afcecf851'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: signernonce
  nonce: '0xba394571e2a0ce723cdedf296361567afcecf851'
  is: 0
  says: the signer has never sent a transaction
  for:
  - notes
- id: selset
  selector: '0x518183d78d6e67b6495f5cadc27db2b10c6c70ab'
  fn: setSigner(address)
  says: setSigner exists to replace the signer
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x518183d78d6e67b6495f5cadc27db2b10c6c70ab'
  fn: owner()(address)
  is: '0x10Bcd478374D9a0905583b8047E42f9AFa976b6E'
  says: the owner
  for:
  - justification
- id: ownercode
  code: '0x10bcd478374d9a0905583b8047e42f9afa976b6e'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: ownerlive
  nonce: '0x10bcd478374d9a0905583b8047e42f9afa976b6e'
  min: 11
  says: the owner has sent transactions, so it is live
  for:
  - action
  - what
- id: nonowner
  call: '0x518183d78d6e67b6495f5cadc27db2b10c6c70ab'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x30cd7471'
  says: an address that is not the owner cannot call setSigner (NotOwner)
  for:
  - action
  - what
- id: settx
  tx: '0x238e8ca9347b041cc4913568859b7e36227d03a38d5f9e6da80ed3e4121fc212'
  to: '0x518183d78d6e67b6495f5cadc27db2b10c6c70ab'
  ok: true
  says: the owner's setSigner transaction succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-518183d7, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording: the card never says what the quotes are for nor that its only call in 90 days was setSigner
    (dormancy could not be checked past the gateway''s 2,000-block log limit)'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Quote signer key must be replaced before its account takes real code. The contract''s signed-quote
    functions refuse a quote unless ECDSA recovers the stored signer''s address. If the signer''s account takes
    real code, its quotes are refused; an EIP-7702 delegation keeps working. The owner, an ordinary account, replaces
    the signer with setSigner. Have the owner call setSigner with a new key before the signer''s account takes real
    code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

The contract's signed-quote functions refuse a quote unless ECDSA recovers the stored signer's address. If the signer's account takes real code, its quotes are refused; an EIP-7702 delegation keeps working. The owner, an ordinary account, replaces the signer with setSigner.

## Evidence

- The [contract's code](https://etherscan.io/address/0x518183d78d6e67b6495f5cadc27db2b10c6c70ab#code) recovers the signature with ECDSA, rejects the zero address and compares the result.
- The owner [set the current signer](https://etherscan.io/tx/0x238e8ca9347b041cc4913568859b7e36227d03a38d5f9e6da80ed3e4121fc212) with setSigner.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. The dispatcher entries for selectors 0x545d600f and 0x1429f1d0 hash the quote, prefix it with the personal-sign header, call the ecrecover precompile (address 1) with memory word 0 pre-zeroed, and send to the BadSignature error (0x5cd5d233) when the result is zero or differs from the address in the low 160 bits of storage slot 2 (traced: the compared word is the SLOAD of slot 2). setSigner (0x6c19e783) requires caller == slot 0 (the owner), rejects the zero address and writes the low 160 bits of slot 2, keeping the byte above it. Under EIP-8151 a signer with real code recovers nothing, so the zero-result branch rejects. Neither the signed functions' names nor their purpose are known: no source, no decompilation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode.
- Ruled out: an unset key: slot 2 holds an address with no code and nonce 0 at the block.
- Ruled out: no one able to replace the key: the owner is an account without code that sent setSigner in October 2026.
- Ruled out: a closed path: the contract's paused() reads false at the block; use of the signed functions was not shown either way (the dossier lists one call in 90 days, the setSigner above).

### Questions

- The code is unverified: what do the two signed-quote functions do, who holds the signer key, and is the contract in use? A reader with the team can settle it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
