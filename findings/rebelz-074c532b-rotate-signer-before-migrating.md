---
id: rebelz-074c532b-rotate-signer-before-migrating
format: 2
title: Presale signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Presale minting works until the signer takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x074c532b1659bc47065a6c4e784f8965971c3e7c'
  name: REBELZ
  code: verified
  code_url: https://etherscan.io/address/0x074c532b1659bc47065a6c4e784f8965971c3e7c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x156b1fd8be08047782e46cd82d083ec0cde56a96'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signer with setValidator before the signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x074c532b1659bc47065a6c4e784f8965971c3e7c'
  file: contracts/REBELZ.sol
  line: 31
  has: contract REBELZ is
  says: the contract is named REBELZ
  for:
  - name
- id: ecdsa
  source: '0x074c532b1659bc47065a6c4e784f8965971c3e7c'
  file: contracts/REBELZ.sol
  line: 128
  has: require(ecrecover(_hash, v, r, s) == validator_, "Invalid sign");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x074c532b1659bc47065a6c4e784f8965971c3e7c'
  file: contracts/REBELZ.sol
  line: 198
  has: verify(msg.sender, _sign)
  says: mintPresale runs the signature check
  for:
  - evidence-1
  - what
- id: setter
  source: '0x074c532b1659bc47065a6c4e784f8965971c3e7c'
  file: contracts/REBELZ.sol
  line: 85
  has: function setValidator(address validator) public onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - justification
- id: owner
  call: '0x074c532b1659bc47065a6c4e784f8965971c3e7c'
  fn: owner()(address)
  is: '0x156B1fD8bE08047782e46CD82d083ec0cDE56A96'
  says: the owner address
  for:
  - action
- id: presale
  call: '0x074c532b1659bc47065a6c4e784f8965971c3e7c'
  fn: presaleOpen()(bool)
  is: true
  says: presale is open
  for:
  - justification
  - what
- id: signer-slot
  storage: '0x074c532b1659bc47065a6c4e784f8965971c3e7c'
  slot: '0xb'
  is: '0x0000000000000000000000003f9e77520c7b7a03c7a5b34189f68066c00bc20d'
  says: the stored signer
  for:
  - action
  - what
- id: signer-code
  code: '0x3f9e77520c7b7a03c7a5b34189f68066c00bc20d'
  is: empty
  says: the signer's account has no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x3f9e77520c7b7a03c7a5b34189f68066c00bc20d'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x074c532b, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a stored signer checked by bare ecrecover (no ERC-1271 branch) that only
    the owner can replace; the signer''s account state and the live/dormant state are stated from checks; refuter
    agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every sentence is backed: ecrecover==validator_ (REBELZ.sol:128), mintPresale uses verify (198), owner-only setValidator (85), presaleOpen true, signer slot 0xb has no code, nonce 0; no isValidSignature"
  claims: "35bf0eb249eb4c1bcf7b2e2568663f50c6d7bebae5384a7a89d2eebaa26ce13c"
related: []
---

## What happens

The presale mint accepts a buyer only if ECDSA recovers the stored signer from the signature. Presale is open; the signer has code none and has sent no transaction. If it takes real code, presale minting stops.

## Evidence

- [REBELZ](https://etherscan.io/address/0x074c532b1659bc47065a6c4e784f8965971c3e7c#code) compares the ECDSA recovery with the stored signer and has no ERC-1271 branch.

## Reviewer notes

### Mechanism

ecdsa: the verify modifier compares ecrecover with the stored signer. gate: mintPresale uses it. setter: setValidator replaces the signer, owner-only; owner shows the owner. signer-slot shows the stored signer; signer-code and signer-nonce show its account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the verify modifier has none (ecdsa).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
