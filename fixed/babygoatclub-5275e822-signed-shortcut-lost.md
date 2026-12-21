---
id: babygoatclub-5275e822-signed-shortcut-lost
format: 2
title: Delegation signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code is not recovered by ecrecover; the holder's own delegate call
  needs no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5275e822b529301a5153f3c03881d6b3aaff8a26'
  name: BabyGoatClub
  code: verified
  code_url: https://etherscan.io/address/0x5275e822b529301a5153f3c03881d6b3aaff8a26#code
  copies: 2
  family: f4fa06261ac2fadce057385ebbdbeab9
  upgradeable: 'no'
  admin: '0xe197a093297b423e33f87f58ec9d495c59214221'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x5275e822b529301a5153f3c03881d6b3aaff8a26'
  file: BabyGoatClub.sol
  has: contract BabyGoatClub is ERC20(
  says: the contract is declared BabyGoatClub
  line: 1044
  for:
  - name
- id: d-hdr
  source: '0x5275e822b529301a5153f3c03881d6b3aaff8a26'
  file: BabyGoatClub.sol
  has: function delegateBySig(
  says: header of delegateBySig
  line: 1145
  for:
  - what
- id: d-body
  source: '0x5275e822b529301a5153f3c03881d6b3aaff8a26'
  file: BabyGoatClub.sol
  has: ecrecover(
  says: the whole delegateBySig body recovers the signer with ecrecover
  lines:
  - 1145
  - 1186
  for:
  - evidence-1
  - justification
  - what
- id: d-nonce
  source: '0x5275e822b529301a5153f3c03881d6b3aaff8a26'
  file: BabyGoatClub.sol
  has: 'require(nonce == nonces[signatory]++, "BGC::delegateBySig: invalid nonce");'
  says: delegateBySig requires the nonce to equal the recovered signer's stored nonce
  line: 1183
  for:
  - notes
- id: d-exp
  source: '0x5275e822b529301a5153f3c03881d6b3aaff8a26'
  file: BabyGoatClub.sol
  has: 'require(now <= expiry, "BGC::delegateBySig: signature expired");'
  says: delegateBySig requires the current time not to pass expiry
  line: 1184
  for:
  - notes
- id: d-act
  source: '0x5275e822b529301a5153f3c03881d6b3aaff8a26'
  file: BabyGoatClub.sol
  has: return _delegate(signatory, delegatee);
  says: delegateBySig calls _delegate for the recovered signer
  line: 1185
  for:
  - evidence-1
  - what
- id: dl-hdr
  source: '0x5275e822b529301a5153f3c03881d6b3aaff8a26'
  file: BabyGoatClub.sol
  has: function delegate(address delegatee) external {
  says: header of delegate
  line: 1132
  for:
  - justification
  - what
- id: dl-act
  source: '0x5275e822b529301a5153f3c03881d6b3aaff8a26'
  file: BabyGoatClub.sol
  has: return _delegate(msg.sender, delegatee);
  says: delegate calls _delegate for msg.sender
  line: 1133
  for:
  - justification
  - what
- id: no1271
  bytecode: '0x5275e822b529301a5153f3c03881d6b3aaff8a26'
  has: 1626ba7e
  absent: true
  says: selector 1626ba7e is absent from the runtime code
  for:
  - justification
  - what
- id: supply
  call: '0x5275e822b529301a5153f3c03881d6b3aaff8a26'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: totalSupply reads 1000000000000000000000000000
  for:
  - what
- id: live
  call: '0x5275e822b529301a5153f3c03881d6b3aaff8a26'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0'
  - '99999999999'
  - '28'
  - '0x1275439da04ae9b3e1c4e34b6ce2a59f4d69955329abf071b757bce1c7e433fe'
  - '0x202518b884a64e01d774505040888f3dd7b735a9ae1b700e1f403dc10d8b494d'
  is: ''
  says: delegateBySig with a test signature returns without reverting
  for:
  - what
- id: bad
  call: '0x5275e822b529301a5153f3c03881d6b3aaff8a26'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '99999999999'
  - '28'
  - '0x1275439da04ae9b3e1c4e34b6ce2a59f4d69955329abf071b757bce1c7e433fe'
  - '0x202518b884a64e01d774505040888f3dd7b735a9ae1b700e1f403dc10d8b494d'
  reverts_with: 'BGC::delegateBySig: invalid nonce'
  says: the same call with a changed nonce reverts with the nonce message
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x5275e822, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code is not recovered by ecrecover; the
    holder''s own delegate call needs no signature.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (BabyGoatClub.sol:1145-1186) recovers with ecrecover and calls _delegate(signatory); delegate (1132-1133) does _delegate(msg.sender); 1626ba7e absent."
  claims: "4159857399b90d8aa0b81d68116a3a3ff8d482fba1de1f50f5a9d84e77e5917d"
related: []
---

## What happens

delegateBySig recovers the signer with ecrecover and delegates for that signer. Selector 1626ba7e is absent. delegate calls _delegate for msg.sender. totalSupply() reads 1000000000000000000000000000; delegateBySig with a test signature returns, the same call with a changed nonce reverts.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x5275e822b529301a5153f3c03881d6b3aaff8a26#code) recovers the signer with ecrecover and calls _delegate for it.

## Reviewer notes

### Mechanism

d-hdr, d-body and d-act show delegateBySig: ecrecover, then _delegate for the recovered signer; d-nonce and d-exp are its nonce and expiry guards. dl-hdr and dl-act show delegate reaching _delegate for msg.sender. no1271 reads selector 1626ba7e absent. live and bad differ in the nonce argument only.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: no1271 reads selector 1626ba7e absent from the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
