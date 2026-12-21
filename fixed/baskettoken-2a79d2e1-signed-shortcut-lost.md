---
id: baskettoken-2a79d2e1-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; the direct approve call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a79d2e1affb8d7a650a603f8619ee57165c0cd4'
  name: BasketToken
  code: verified
  code_url: https://etherscan.io/address/0x275423f55c872b53f9b0767d830f173fb11ab6c5#code
  proxy_of: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep approving through the direct approve call, not permit, before moving an account to real code.
evidence_level: source
checks:
- id: name
  source: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  file: src/BasketToken.sol
  line: 38
  has: contract BasketToken is
  says: the implementation's contract is BasketToken
  for:
  - name
- id: clone
  bytecode: '0x2a79d2e1affb8d7a650a603f8619ee57165c0cd4'
  has: 275423f55c872b53f9b0767d830f173fb11ab6c5
  says: the address embeds the implementation address in its runtime code
  for:
  - notes
- id: permit
  source: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 49
  has: function permit(
  says: permit header
  for:
  - justification
- id: permit-body
  source: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 49
  - 72
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the whole permit function recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  file: dependencies/@openzeppelin-contracts-5.1.0/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile
  for:
  - justification
  - what
- id: cmp
  source: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: permit refuses a signer that differs from the owner
  for:
  - evidence-1
  - justification
  - what
- id: act
  source: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: permit approves the spender for the owner
  for:
  - justification
  - what
- id: approve
  source: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/ERC20Upgradeable.sol
  line: 150
  has: function approve(address spender, uint256 value)
  says: approve header
  for:
  - action
  - justification
  - what
- id: approve-act
  source: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/ERC20Upgradeable.sol
  line: 152
  has: _approve(owner, spender, value);
  says: approve approves for the caller
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  has: 1626ba7e
  absent: true
  says: the selector 1626ba7e is absent from the implementation's code
  for:
  - what
- id: supply
  call: '0x2a79d2e1affb8d7a650a603f8619ee57165c0cd4'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: diff-plain
  call: '0x2a79d2e1affb8d7a650a603f8619ee57165c0cd4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x6666666666666666666666666666666666666666'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  says: permit with a bad signature reverts with no code at the owner
  for:
  - notes
- id: diff-stub
  call: '0x2a79d2e1affb8d7a650a603f8619ee57165c0cd4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x6666666666666666666666666666666666666666'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  says: permit with a bad signature reverts with code at the owner that returns the magic value
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - notes
- id: sender
  source: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/ERC20Upgradeable.sol
  line: 151
  has: address owner = _msgSender();
  says: approve takes the owner from the caller
  for:
  - action
  - what
- id: permit2
  source: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  file: src/BasketToken.sol
  line: 1140
  has: function permit2(
  says: the token also has a permit2 function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x2a79d2e1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses permit; the direct approve
    call stays open.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover (ECDSA.sol:148), compares signer to owner (line 67), approves (71); approve uses _msgSender (151); no 1271 selector; permit2 cited by header only."
  claims: "a636e5f77e7398b761a9b0119ba8053de8aa49b0d36034b23bbec12a1916028e"
related: []
---

## What happens

Its permit function recovers the signer with ECDSA, requires it to equal the owner, then approves. An owner address that holds code is not asked; the holder's direct approve call approves for the caller. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x275423f55c872b53f9b0767d830f173fb11ab6c5#code) recovers with ECDSA and compares the result with the owner.

## Reviewer notes

### Mechanism

permit-body shows the whole signed function; ecrecover shows the library line; cmp the comparison; act the approval. no1271 and diff-stub show no ERC-1271 branch: the same call reverts with and without code at the owner. The token also has a permit2 function (permit2 check); this card is about permit only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: no1271 reads the selector absent from the implementation's code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
