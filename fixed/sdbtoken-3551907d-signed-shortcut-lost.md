---
id: sdbtoken-3551907d-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code is not recovered by ecrecover; the holder's approve call needs
  no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3551907d5b05bc48edc35466db0eba2dd5e18709'
  name: SDBToken
  code: verified
  code_url: https://etherscan.io/address/0x3551907d5b05bc48edc35466db0eba2dd5e18709#code
  copies: 2
  family: 808198a784f8064015c021011b7c10ac
  upgradeable: 'no'
  admin: '0x407d0fe8cd1828d92f021a7e0f2e41b90318b906'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x3551907d5b05bc48edc35466db0eba2dd5e18709'
  file: src/SDBToken.sol
  has: contract SDBToken is OFT, ERC20Votes, ERC20Permit {
  says: the contract is declared SDBToken
  line: 24
  for:
  - name
- id: p-hdr
  source: '0x3551907d5b05bc48edc35466db0eba2dd5e18709'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  has: function permit(
  says: header of permit
  line: 42
  for:
  - what
- id: p-body
  source: '0x3551907d5b05bc48edc35466db0eba2dd5e18709'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  has: ECDSA.recover(hash, v, r, s)
  says: the whole permit body recovers the signer with ECDSA.recover
  lines:
  - 42
  - 65
  for:
  - evidence-1
  - justification
  - what
- id: p-cmp
  source: '0x3551907d5b05bc48edc35466db0eba2dd5e18709'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer equals owner
  line: 60
  for:
  - evidence-1
  - what
- id: p-act
  source: '0x3551907d5b05bc48edc35466db0eba2dd5e18709'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  has: _approve(owner, spender, value);
  says: permit then calls _approve for owner
  line: 64
  for:
  - evidence-1
  - what
- id: ecd
  source: '0x3551907d5b05bc48edc35466db0eba2dd5e18709'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover ends in the ecrecover precompile
  line: 148
  for:
  - justification
  - what
- id: a-hdr
  source: '0x3551907d5b05bc48edc35466db0eba2dd5e18709'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  has: function approve(address spender, uint256 value)
  says: header of approve
  line: 120
  for:
  - justification
  - what
- id: a-act
  source: '0x3551907d5b05bc48edc35466db0eba2dd5e18709'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  has: _approve(owner, spender, value);
  says: approve calls _approve
  line: 122
  for:
  - justification
  - what
- id: no1271
  bytecode: '0x3551907d5b05bc48edc35466db0eba2dd5e18709'
  has: 1626ba7e
  absent: true
  says: selector 1626ba7e is absent from the runtime code
  for:
  - justification
  - what
- id: supply
  call: '0x3551907d5b05bc48edc35466db0eba2dd5e18709'
  fn: totalSupply()(uint256)
  is: '60000000000000000000000000000'
  says: totalSupply reads 60000000000000000000000000000
  for:
  - notes
- id: live
  call: '0x3551907d5b05bc48edc35466db0eba2dd5e18709'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '1000000000000000'
  - '28'
  - '0xad42a204ca55722b947c1c1d7624c59d3780f945770715f733239dee3398975f'
  - '0x2d8728e51dac39bbf34b5a4db441d5c5bdc385a237fe1810164c5d042edde863'
  is: ''
  says: permit with a valid signature from a throwaway key returns without reverting
  for:
  - what
- id: bad
  call: '0x3551907d5b05bc48edc35466db0eba2dd5e18709'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '1000000000000000'
  - '28'
  - '0xad42a204ca55722b947c1c1d7624c59d3780f945770715f733239dee3398975f'
  - '0x2d8728e51dac39bbf34b5a4db441d5c5bdc385a237fe1810164c5d042edde863'
  reverts_with: '0x4b800e46'
  says: permit with the same signature and another owner reverts with ERC2612InvalidSigner's selector
  for:
  - what
- id: d-hdr
  source: '0x3551907d5b05bc48edc35466db0eba2dd5e18709'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  has: function delegateBySig(
  says: header of delegateBySig
  line: 143
  for:
  - what
- id: d-body
  source: '0x3551907d5b05bc48edc35466db0eba2dd5e18709'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  has: ECDSA.recover(
  says: the whole delegateBySig body recovers the signer with ECDSA.recover
  lines:
  - 143
  - 162
  for:
  - what
- id: d-nonce
  source: '0x3551907d5b05bc48edc35466db0eba2dd5e18709'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  has: _useCheckedNonce(signer, nonce);
  says: delegateBySig uses the nonce of the recovered signer
  line: 160
  for:
  - notes
- id: d-act
  source: '0x3551907d5b05bc48edc35466db0eba2dd5e18709'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  has: _delegate(signer, delegatee);
  says: delegateBySig then calls _delegate for the recovered signer
  line: 161
  for:
  - what
- id: dl-hdr
  source: '0x3551907d5b05bc48edc35466db0eba2dd5e18709'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  has: function delegate(address delegatee)
  says: header of delegate
  line: 135
  for:
  - what
- id: dl-act
  source: '0x3551907d5b05bc48edc35466db0eba2dd5e18709'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  has: _delegate(account, delegatee);
  says: delegate calls _delegate
  line: 137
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
- who: r-0x3551907d, the row's refuter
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
    holder''s approve call needs no signature.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit whole-body ECDSA.recover + signer != owner + _approve, ecrecover line, approve header and _approve line (no override of approve/permit/delegate in SDBToken or its bases), selector 1626ba7e absent, live/bad permit differential changing only owner, delegateBySig whole-body recover + _delegate and its direct twin delegate."
  claims: "a9f1a2d2bb8b20fd26eff5363f552359b3f597d5f7192e07549534e3c8a2c1a0"
related: []
---

## What happens

permit recovers the signer with ECDSA, requires it to equal owner, then approves. Selector 1626ba7e is absent. approve is declared at line 120. permit takes a valid throwaway signature. delegateBySig (line 143) uses ECDSA.recover then _delegate (161); delegate (135) calls _delegate (137).

## Evidence

- [permit](https://etherscan.io/address/0x3551907d5b05bc48edc35466db0eba2dd5e18709#code) compares the ECDSA-recovered signer with owner before approving.

## Reviewer notes

### Mechanism

p-hdr, p-body, p-cmp and p-act show the signed path: ECDSA.recover, compared with owner, then _approve; ecd shows ecrecover underneath. a-hdr and a-act show approve reaching _approve. no1271 shows the selector absent. live and bad differ in the owner argument only. d-hdr, d-body, d-nonce and d-act show delegateBySig: ECDSA.recover, nonce use, then _delegate; dl-hdr and dl-act show delegate reaching _delegate.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: no1271 reads selector 1626ba7e absent from the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
