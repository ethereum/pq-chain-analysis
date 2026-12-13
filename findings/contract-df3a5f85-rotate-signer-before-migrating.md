---
id: contract-df3a5f85-rotate-signer-before-migrating
format: 2
title: GardenLockdown mint signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed mints stop working if the signer's account takes real code; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf3a5f8576a6ff359990688d94cf9c74245607f3'
  code: bytecode
  code_url: https://etherscan.io/address/0xdf3a5f8576a6ff359990688d94cf9c74245607f3#code
  proxy_of: '0xd19ec03059176a168767cc1f9456f3fe2583ccf0'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcf6f7310857751ddf63a904bc07fc459abcdbf8d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setSigner with a new key before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: impl-ecrecover
  bytecode: '0xd19ec03059176a168767cc1f9456f3fe2583ccf0'
  has: 5afa
  says: the implementation code contains a STATICCALL to a precompile
  for:
  - justification
  - what
- id: impl-no-1271
  bytecode: '0xd19ec03059176a168767cc1f9456f3fe2583ccf0'
  has: 1626ba7e
  absent: true
  says: the implementation never uses the ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: impl-setsigner
  selector: '0xd19ec03059176a168767cc1f9456f3fe2583ccf0'
  fn: setSigner(address)
  says: the implementation has setSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-set
  call: '0xdf3a5f8576a6ff359990688d94cf9c74245607f3'
  fn: signer()(address)
  is: '0xc610d836992194b658c222a78709ed7eb36aa340'
  says: a signer is stored
  for:
  - what
- id: signer-eoa
  code: '0xc610d836992194b658c222a78709ed7eb36aa340'
  is: empty
  says: the signer is an account with no code
  for:
  - justification
  - what
- id: owner-eoa
  call: '0xdf3a5f8576a6ff359990688d94cf9c74245607f3'
  fn: owner()(address)
  is: '0xcf6f7310857751ddf63a904bc07fc459abcdbf8d'
  says: the owner who can call setSigner is this address
  for:
  - action
  - justification
  - what
- id: supply-now
  call: '0xdf3a5f8576a6ff359990688d94cf9c74245607f3'
  fn: totalSupply()(uint256)
  is: '24104'
  says: supply at the pinned block, cap 25000
  for:
  - what
- id: supply-idle-earlier
  call: '0xdf3a5f8576a6ff359990688d94cf9c74245607f3'
  fn: totalSupply()(uint256)
  is: '24104'
  at: 25438999
  says: 'same supply one million blocks earlier: nothing minted since'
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
- who: r-df3a5f85, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: state: the card must say the sale has been idle (totalSupply 24104 at blocks 25438999 and 26438999;
    896 of 25000 left) with a check at an earlier block (the card was edited after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter objected that the card did not say the sale is idle (supply 24,104 of 25,000 at blocks
    25,438,999 and 26,438,999): the sentence and its checks were added.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 8 checks pass: ecrecover STATICCALL, no 1626ba7e, setSigner present, signer() is a codeless account, owner set; no other card; implementation unverified on Sourcify/Blockscout."
  claims: "61e2eb6592b6e33859457f6029cd6e1ab5179bab8e892cb2ef96c94033532a9c"
related: []
---

## What happens

GardenLockdown (an NFT) accepts a mint signature checked with ecrecover against a stored signer. If that signer's account takes real code, its signatures stop counting. The owner can set a new signer. Supply has not moved since block 25,438,999.

## Evidence

- [Proxy code](https://etherscan.io/address/0xdf3a5f8576a6ff359990688d94cf9c74245607f3#code) runs unverified implementation code that has setSigner and no ERC-1271 call.

## Reviewer notes

### Mechanism

Read from unverified bytecode of the implementation 0xd19ec030...f3: the mint path (selector db7fd408, mint(uint256,bytes)) requires tx.origin == msg.sender, hashes the caller with the Ethereum signed-message prefix, recovers with the ecrecover precompile and compares to storage slot 0x1c9, which signer() returns. setSigner (6c19e783) is guarded by the OpenZeppelin Ownable owner slot 0x33 and writes slot 0x1c9. The selector 0x1626ba7e is absent, so a signer with real code is never asked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 fallback: the selector 0x1626ba7e and 0x0b135d3f are absent from the implementation code, and no code-size branch was seen.
- Ruled out: a second signer or role path for signed mints: only slot 0x1c9 was seen compared.

### Questions

- The implementation is not verified; the reading rests on bytecode, so a second reading should confirm which function uses slot 0x1c9 and the owner-only guard on setSigner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
