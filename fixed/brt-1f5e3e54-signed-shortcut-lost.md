---
id: brt-1f5e3e54-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit but can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f5e3e54d7098136c72f7358a9b2fd56a1ec174b'
  name: BRT
  code: verified
  code_url: https://etherscan.io/address/0x1f5e3e54d7098136c72f7358a9b2fd56a1ec174b#code
  copies: 5
  family: 1f005f8131c854d07545234377dfc420
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to approve spenders directly instead of by permit.
evidence_level: source
checks:
- id: name
  source: '0x1f5e3e54d7098136c72f7358a9b2fd56a1ec174b'
  file: src/BRT.sol
  line: 9
  has: contract BRT is Ownable, ERC20Permit {
  says: the contract is named BRT
  for:
  - name
- id: permit
  source: '0x1f5e3e54d7098136c72f7358a9b2fd56a1ec174b'
  file: src/OpenZeppelin/ERC20Permit.sol
  lines:
  - 44
  - 67
  has: function permit(
  says: the whole permit function body is in these lines
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1f5e3e54d7098136c72f7358a9b2fd56a1ec174b'
  file: src/OpenZeppelin/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with the ECDSA library
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x1f5e3e54d7098136c72f7358a9b2fd56a1ec174b'
  file: src/OpenZeppelin/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with ecrecover
  for:
  - notes
- id: zero
  source: '0x1f5e3e54d7098136c72f7358a9b2fd56a1ec174b'
  file: src/OpenZeppelin/ECDSA.sol
  line: 149
  has: if (signer == address(0)) {
  says: a zero recovery is refused as an invalid signature
  for:
  - what
- id: cmp
  source: '0x1f5e3e54d7098136c72f7358a9b2fd56a1ec174b'
  file: src/OpenZeppelin/ERC20Permit.sol
  line: 62
  has: if (signer != owner) {
  says: permit reverts unless the recovered address equals the owner
  for:
  - evidence-1
  - what
- id: appr
  source: '0x1f5e3e54d7098136c72f7358a9b2fd56a1ec174b'
  file: src/OpenZeppelin/ERC20Permit.sol
  line: 66
  has: _approve(owner, spender, value);
  says: permit then approves the spender
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x1f5e3e54d7098136c72f7358a9b2fd56a1ec174b'
  has: 1626ba7e
  absent: true
  says: the runtime code does not carry the ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: dhead
  source: '0x1f5e3e54d7098136c72f7358a9b2fd56a1ec174b'
  file: src/OpenZeppelin/ERC20.sol
  line: 127
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: downer
  source: '0x1f5e3e54d7098136c72f7358a9b2fd56a1ec174b'
  file: src/OpenZeppelin/ERC20.sol
  line: 128
  has: address owner = _msgSender();
  says: approve takes the caller as owner
  for:
  - action
  - evidence-2
  - what
- id: dact
  source: '0x1f5e3e54d7098136c72f7358a9b2fd56a1ec174b'
  file: src/OpenZeppelin/ERC20.sol
  line: 129
  has: _approve(owner, spender, value);
  says: approve approves the spender for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x1f5e3e54d7098136c72f7358a9b2fd56a1ec174b'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: total supply reads 1e27 base units
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x1f5e3e54, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses permit but can still approve
    directly.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:44-67) recovers via ECDSA.recover, reverts unless signer == owner (l.62), then _approve; selector 1626ba7e absent; approve (ERC20.sol:127-129) uses _msgSender()."
  claims: "5b65d03cfd2139dd7ff2484518d1bc86aa46c6331fbc69d887d31db13433f568"
related: []
---

## What happens

The token's permit recovers the signer with ECDSA, requires it to equal the owner, then approves the spender. The code has no ERC-1271 branch, so permit fails for an owner account that takes real code; that holder can still call approve itself.

## Evidence

- [permit](https://etherscan.io/address/0x1f5e3e54d7098136c72f7358a9b2fd56a1ec174b#code) recovers the signer with ECDSA, requires it to equal the owner, then approves the spender.
- [approve](https://etherscan.io/address/0x1f5e3e54d7098136c72f7358a9b2fd56a1ec174b#code) approves the spender for the caller with no signature.
- [Total supply](https://etherscan.io/address/0x1f5e3e54d7098136c72f7358a9b2fd56a1ec174b#readContract) reads 1000000000000000000000000000.

## Reviewer notes

### Mechanism

permit (check permit) recovers with ECDSA (recover), compares the recovered address with the owner (cmp) and approves (appr); a zero recovery is refused (zero). The runtime code has no ERC-1271 selector (no1271). approve (dhead) takes the caller as owner (downer) and approves (dact).

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 branch: the runtime code does not carry the selector (no1271).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
