---
id: contract-53a44954-fixed-signer
format: 2
title: Signed ETH payouts stop if the fixed signing key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the key holder moves its own account to real code; its direct withdrawal keeps working.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x53a449540d792dc8f848d8a050e003ef63e348cc'
  code: bytecode
  code_url: https://etherscan.io/address/0x53a449540d792dc8f848d8a050e003ef63e348cc#code
  copies: 1
value:
  usd: 7353
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a payout contract with a replaceable signer before moving 0x0000db5c…0000 to real code; it can withdraw
  this balance at any time.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x53a449540d792dc8f848d8a050e003ef63e348cc'
  has: 73ffffffffffffffffffffffffffffffffffffffff1671db5c8b030ae20308ac975898e09741e7000014
  says: the recovered address is compared with the constant 0x0000db5c8b030ae20308ac975898e09741e70000
  for:
  - action
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x53a449540d792dc8f848d8a050e003ef63e348cc'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash uses the eth_signed_message prefix
  for:
  - evidence-1
  - what
- id: pay
  bytecode: '0x53a449540d792dc8f848d8a050e003ef63e348cc'
  has: 3361009a843461057a565b604051600081818185875af1
  says: a valid signature pays the caller the amount plus msg.value with a full-gas call
  for:
  - what
- id: wd
  bytecode: '0x53a449540d792dc8f848d8a050e003ef63e348cc'
  has: 3371db5c8b030ae20308ac975898e09741e700001461043657
  says: withdraw() requires the caller to be the same constant
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: wdok
  call: '0x53a449540d792dc8f848d8a050e003ef63e348cc'
  data: '0x3ccfd60b'
  from: '0x0000db5c8b030ae20308ac975898e09741e70000'
  is: 0x
  says: the key's address withdraws the balance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: wdno
  call: '0x53a449540d792dc8f848d8a050e003ef63e348cc'
  data: '0x3ccfd60b'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: invalid owner
  says: any other caller is refused
  for:
  - evidence-2
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x53a449540d792dc8f848d8a050e003ef63e348cc'
  is: '4074560000000000000'
  says: the contract holds 4.07456 ETH
  for:
  - what
  - whose
- id: key
  nonce: '0x0000db5c8b030ae20308ac975898e09741e70000'
  min: 119893
  says: the key's account is live
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-53a44954, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Signed ETH payouts stop if the fixed signing key moves to real code. This contract pays a caller
    the ETH amount in a message signed by one key fixed in its code, before a deadline block. If that key''s account
    takes real code, signed payouts stop; an EIP-7702 delegation keeps working. The same key withdraws the 4.07
    ETH by a direct call. Deploy a payout contract with a replaceable signer before moving 0x0000db5c…0000 to real
    code; it can withdraw INFORMATIONAL PQ-17 (candidate), re-rated from the old MEDIUM entry. Refuter agreed.'
related: []
---

## What happens

This contract pays a caller the ETH amount in a message signed by one key fixed in its code, before a deadline block. If that key's account takes real code, signed payouts stop; an EIP-7702 delegation keeps working. The same key withdraws the 4.07 ETH by a direct call.

## Evidence

- [The contract's code](https://etherscan.io/address/0x53a449540d792dc8f848d8a050e003ef63e348cc#code) compares the recovered address with the constant 0x0000db5c…0000.
- [The bytecode](https://etherscan.io/address/0x53a449540d792dc8f848d8a050e003ef63e348cc#code) lets that address alone withdraw the whole balance with a full-gas call.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Calldata other than withdraw() (0x3ccfd60b) is decoded as (amount, deadline block, signature). The code hashes amount, caller, deadline and chain id, wraps the hash in the eth_signed_message prefix, recovers it with the precompile (all gas) and compares the result with the constant 0x0000db5c8b030ae20308ac975898e09741e70000. If it matches and the block is before the deadline, it sends the caller amount plus msg.value with a full-gas call. withdraw() requires the caller to be that same constant and sends the whole balance to it with a full-gas call. Storage holds only a forwarding address used for unsigned deposits; nothing can replace the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address is only compared with the constant.
- Ruled out: funds locked: withdraw() checks the caller, not a signature, and forwards all gas, so an owner with real code still withdraws.
- Ruled out: a fixed gas amount to the precompile: the STATICCALL forwards GAS.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
