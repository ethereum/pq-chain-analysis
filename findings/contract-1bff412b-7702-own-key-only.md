---
id: contract-1bff412b-7702-own-key-only
format: 2
title: EIP-7702 account checks its own key; plan before real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the holder moves it to real code, which locks what it holds; a delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bff412b4dcacc0bf61b9f18f8cfd45607a5a893'
  code: bytecode
  code_url: https://etherscan.io/address/0x1bff412b4dcacc0bf61b9f18f8cfd45607a5a893#code
  copies: 1
value:
  usd: 52
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move out what the account holds, before it takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x1bff412b4dcacc0bf61b9f18f8cfd45607a5a893'
  is: delegation
  target: '0x03a385856bd5c75b0eaff7a7748a0d00287dcdf7'
  says: the account's code is an EIP-7702 delegation to the delegate
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: sel
  selector: '0x03a385856bd5c75b0eaff7a7748a0d00287dcdf7'
  fn: isValidSignature(bytes32,bytes)
  says: the delegate has the ERC-1271 isValidSignature function
  for:
  - evidence-2
  - what
- id: body
  bytecode: '0x03a385856bd5c75b0eaff7a7748a0d00287dcdf7'
  has: 5b5f6102b48383610503565b6102c6576001600160e01b03196102cf565b630b135d3f60e11b5b939250505056
  says: isValidSignature runs one test and returns the valid value or 0xffffffff, with no other path
  for:
  - evidence-2
  - what
- id: cmp
  bytecode: '0x03a385856bd5c75b0eaff7a7748a0d00287dcdf7'
  has: 5b5f3061050f8484610677565b6001600160a01b0316149392505050565b
  says: that test recovers the signer and compares it with the account's own address
  for:
  - evidence-2
  - justification
  - what
- id: prec
  bytecode: '0x03a385856bd5c75b0eaff7a7748a0d00287dcdf7'
  has: 60019060a0016020604051602081039080840390855afa1580
  says: the delegate calls precompile 1 (ecrecover) with a static call
  for:
  - justification
  - what
- id: own
  call: '0x85f72aab9b60cbe5f527250ca47f9811b287ea54'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000410e46468affcbb5c1a5460f5ece6c54a993a4baacac08e855be4dfe83228bb63e2f8f82d2dd7abc7a059713a1d6ba281664819ed4536f673ee47cc014548ed98f1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  override:
    '0x85f72aab9b60cbe5f527250ca47f9811b287ea54':
      code: '0xef010003a385856bd5c75b0eaff7a7748a0d00287dcdf7'
  says: on a fresh key with this delegation set, a signature by that key gets the valid value
  for:
  - evidence-2
  - what
- id: other
  call: '0x85f72aab9b60cbe5f527250ca47f9811b287ea54'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000415f079264dc0481cbef8a6c5a5372afe8dbbf8dc14059ffe16ca86f138bddc6a4014d25197a7267775adb0ce3cdcf5b6ff7ed8b0f995d82ce90a7d1a92dda7f051c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  override:
    '0x85f72aab9b60cbe5f527250ca47f9811b287ea54':
      code: '0xef010003a385856bd5c75b0eaff7a7748a0d00287dcdf7'
  says: on the same key, a signature by another key gets 0xffffffff
  for:
  - evidence-2
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1bff412b4dcacc0bf61b9f18f8cfd45607a5a893'
  is: '22547999888756853'
  says: the account holds 22547999888756853 wei (0.0225 ETH)
  for:
  - action
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1bff412b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-43, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: an EIP-7702 account delegating to unverified code whose isValidSignature
    compares the recovered signer with the account itself (differential call checks with a throwaway key under the
    delegation designator); a candidate at bytecode level.'
- who: "reader-43"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegation, isValidSignature compare of recovered address to ADDRESS, differential own/other calls and the 0.0225 ETH balance are all re-read; PQ-20 supplies the EIP-3607 lock rationale."
  claims: "936a45e540c4cc956c4f25c170d49c9c43276d590de0610f5c304312a0a87d1d"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: Account code is a delegation to 0x03a385856bd5c75b0eaff7a7748a0d00287dcdf7. All 8 checks re-ran ok on the node at block 26,438,999."
  claims: "7173388dd1031c3167c2327dc5c8a4136b4ede423b0ff54eb11215dbe1983bd8"
related: []
---

## What happens

This EIP-7702 account delegates to code whose ERC-1271 isValidSignature returns the valid value only when ecrecover gives the account's own address. If the holder moves it to real code, ecrecover stops recovering it and those signatures stop counting. It holds 0.0225 ETH.

## Evidence

- [Account code](https://etherscan.io/address/0x1bff412b4dcacc0bf61b9f18f8cfd45607a5a893#code) is a delegation to 0x03a385856bd5c75b0eaff7a7748a0d00287dcdf7.
- [Delegate code](https://etherscan.io/address/0x03a385856bd5c75b0eaff7a7748a0d00287dcdf7#code), unverified: a fresh key given this delegation accepts its own signature and refuses another key's.

## Reviewer notes

### Mechanism

Checks: deleg (account code is the delegation), sel (isValidSignature present), body (its whole body: one test, valid value or 0xffffffff), cmp (recovered address equals ADDRESS), prec (ecrecover precompile), own/other (differential run with the delegation set on a throwaway key), bal (ETH held).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Read from bytecode, not verified source; a decompiler was a lead only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
