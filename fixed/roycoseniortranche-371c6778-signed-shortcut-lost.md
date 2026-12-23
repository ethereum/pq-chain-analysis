---
id: roycoseniortranche-371c6778-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers with ecrecover only; the holder's direct approve call needs no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x371c6778d8b52ff46dc2329abe6c7933b8ebf34b'
  name: RoycoSeniorTranche
  code: verified
  code_url: https://etherscan.io/address/0x20806fb74306539e51fa62592ab02dbd08f5b023#code
  proxy_of: '0x20806fb74306539e51fa62592ab02dbd08f5b023'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call from the account instead of a permit signature before moving
  it to real code.
evidence_level: source
checks:
- id: impl
  storage: '0x371c6778d8b52ff46dc2329abe6c7933b8ebf34b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000020806fb74306539e51fa62592ab02dbd08f5b023'
  says: the proxy's implementation slot holds the implementation address
  for:
  - notes
- id: pfn
  source: '0x20806fb74306539e51fa62592ab02dbd08f5b023'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 47
  has: function permit(
  says: the permit function header
  for:
  - action
  - justification
  - what
- id: pall
  source: '0x20806fb74306539e51fa62592ab02dbd08f5b023'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 70
  has: ECDSA.recover(hash, v, r, s)
  says: the whole permit function recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: rec
  source: '0x20806fb74306539e51fa62592ab02dbd08f5b023'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 170
  - 195
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x20806fb74306539e51fa62592ab02dbd08f5b023'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: permit compares the recovered address with the owner
  for:
  - evidence-1
  - what
- id: pap
  source: '0x20806fb74306539e51fa62592ab02dbd08f5b023'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: permit approves the spender for the owner
  for:
  - what
- id: noerc
  bytecode: '0x20806fb74306539e51fa62592ab02dbd08f5b023'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code has no 1626ba7e byte sequence
  for:
  - justification
- id: apf
  source: '0x20806fb74306539e51fa62592ab02dbd08f5b023'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 143
  has: function approve(address spender, uint256 value)
  says: the direct approve function header
  for:
  - action
  - what
- id: ap
  source: '0x20806fb74306539e51fa62592ab02dbd08f5b023'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 144
  has: address owner = _msgSender();
  says: approve acts for the caller
  for:
  - justification
  - what
- id: apa
  source: '0x20806fb74306539e51fa62592ab02dbd08f5b023'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 145
  has: _approve(owner, spender, value);
  says: approve approves the spender for the caller
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x371c6778d8b52ff46dc2329abe6c7933b8ebf34b'
  fn: totalSupply()(uint256)
  is: 106127577630141183
  says: total supply read through the proxy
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
- who: r-0x371c6778, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers with ecrecover only; the holder''s direct approve call needs
    no signature.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:47-70) recovers via ECDSA.recover/ecrecover and compares with owner (line 65); direct approve (ERC20Upgradeable.sol:143-145) acts for _msgSender(); no 1626ba7e"
  claims: "52fea85831e3c7d453e097fb6927f80b2cb9d4fba5c6df55d74fdcf7b76531fe"
related: []
---

## What happens

permit recovers the signer with ecrecover and requires it to equal the owner, then approves the spender. The holder's direct approve call does the same act. Total supply reads 106127577630141183.

## Evidence

- [permit](https://etherscan.io/address/0x20806fb74306539e51fa62592ab02dbd08f5b023#code) recovers with ecrecover and compares the result with the owner.

## Reviewer notes

### Mechanism

pall shows the whole permit body, rec the ecrecover line, cmp the comparison, pap the approving line; noerc shows the implementation's runtime code has no 1626ba7e sequence; apf, ap and apa show the direct approve; impl shows the proxy's implementation slot.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: noerc: the implementation's runtime code has no 1626ba7e sequence.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
