---
id: bolivarfuertedevenezuela-38589ea8-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit recovers the signer with ECDSA and compares it with the owner; the holder's approve call is
  declared beside it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38589ea88363309d48979991cbe35b326cedbfa8'
  name: BolivarFuerteDeVenezuela
  code: verified
  code_url: https://etherscan.io/address/0x38589ea88363309d48979991cbe35b326cedbfa8#code
  copies: 2
  family: d4480e3d34bb76968e9d63d9ee21d1aa
  upgradeable: 'no'
  admin: '0x03269998a4383a5cff35ed484e41d21ddb9667f8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x38589ea88363309d48979991cbe35b326cedbfa8'
  file: contractsdex/BolivarDeVenezBTC.sol
  line: 11
  has: contract BolivarFuerteDeVenezuela is
  says: the contract declaration
  for:
  - name
- id: permit-head
  source: '0x38589ea88363309d48979991cbe35b326cedbfa8'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 42
  has: function permit(
  says: header of permit
  for:
  - what
- id: permit-body
  source: '0x38589ea88363309d48979991cbe35b326cedbfa8'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 42
  - 65
  has: ECDSA.recover(hash, v, r, s)
  says: permit recovers the signer with ECDSA over the whole function
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x38589ea88363309d48979991cbe35b326cedbfa8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovery calls ecrecover
  for:
  - what
- id: compare
  source: '0x38589ea88363309d48979991cbe35b326cedbfa8'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: if (signer != owner) {
  says: the recovered address is compared with owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x38589ea88363309d48979991cbe35b326cedbfa8'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: permit approves the spender
  for:
  - what
- id: approve-head
  source: '0x38589ea88363309d48979991cbe35b326cedbfa8'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 120
  has: function approve(address spender, uint256 value)
  says: header of approve
  for:
  - evidence-2
  - justification
- id: approve-act
  source: '0x38589ea88363309d48979991cbe35b326cedbfa8'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve calls the approval for the caller (owner = _msgSender())
  for:
  - evidence-2
  - justification
- id: supply
  call: '0x38589ea88363309d48979991cbe35b326cedbfa8'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: no1271
  bytecode: '0x38589ea88363309d48979991cbe35b326cedbfa8'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 isValidSignature selector
  for:
  - notes
- id: owner
  call: '0x38589ea88363309d48979991cbe35b326cedbfa8'
  fn: owner()(address)
  is: '0x03269998a4383a5Cff35ed484e41d21DDb9667f8'
  says: owner() reads this address
  for:
  - what
- id: paused
  call: '0x38589ea88363309d48979991cbe35b326cedbfa8'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: mint-head
  source: '0x38589ea88363309d48979991cbe35b326cedbfa8'
  file: contractsdex/BolivarDeVenezBTC.sol
  line: 29
  has: function mint(address to, uint256 amount) public onlyOwner {
  says: mint header with onlyOwner
  for:
  - what
- id: cap-line
  source: '0x38589ea88363309d48979991cbe35b326cedbfa8'
  file: contractsdex/BolivarDeVenezBTC.sol
  says: the cap require is under the from == address(0) branch of _update
  lines:
  - 37
  - 41
  has: require(newTotalSupply <= cap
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
- who: r-0x38589ea8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers the signer with ECDSA and compares it with the owner; the
    holder''s approve call is declared beside it.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both halves are backed: permit (ERC20Permit.sol 42-65) recovers via ECDSA.recover and compares signer != owner (line 60), and ECDSA.sol:148 is ecrecover; the direct twin approve (ERC20.sol 120-124) calls _approve(owner...). The token overrides neither function (verified source has only pause/unpause/mint/_update). State claims (totalSupply 0, owner, paused false, mint onlyOwner line 29, cap in _update 37-41) match the source and calls word for word. value.usd 0 with empty whose is correct."
  claims: "c4308d88047feebdb31aa5e5d841b347148bac9302b4fdb109e8c0d8e53a87bf"
related: []
---

## What happens

permit recovers the signer with ECDSA and requires it to equal the owner, then approves the spender. totalSupply() reads 0; owner() reads 0x03269998a4383a5cff35ed484e41d21ddb9667f8; paused() reads false; mint is onlyOwner (line 29); the supply cap check is in _update (lines 37-41).

## Evidence

- [permit](https://etherscan.io/address/0x38589ea88363309d48979991cbe35b326cedbfa8#code) recovers with ECDSA and compares the signer with the owner.
- [approve](https://etherscan.io/address/0x38589ea88363309d48979991cbe35b326cedbfa8#code) approves the spender for the caller.

## Reviewer notes

### Mechanism

permit-body recovers the signer, compare checks it against the owner argument, permit-act approves; ecrecover is the library line it ends in. approve-head and approve-act are the caller's own approval. no1271 shows the selector absent from the code; supply shows the read total. owner, paused, mint-head and cap-line are the read state and the mint guard.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch: permit-body has no isValidSignature text and no1271 finds no selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
