---
id: pricetiervestingmerkle-1c4fa9ff-signed-shortcut-lost
format: 2
title: Delegate-by-signature stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder with real code loses delegateBySig but can still call delegate directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c4fa9ff73eecf0b32dae948a6ab9f716b39a754'
  name: PriceTierVestingMerkle
  code: verified
  code_url: https://etherscan.io/address/0x1c4fa9ff73eecf0b32dae948a6ab9f716b39a754#code
  copies: 4
  family: 960d06e1096a308e6d203c7043bbc53b
  upgradeable: 'no'
  admin: '0x78d3b90a8625bc4cf0296514caf6f58dff4af675'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call delegate from the holder's own account instead of signing, before moving the account to real code.
evidence_level: source
checks:
- id: name
  source: '0x1c4fa9ff73eecf0b32dae948a6ab9f716b39a754'
  file: contracts/claim/PriceTierVestingMerkle.sol
  line: 10
  has: contract PriceTierVestingMerkle is
  says: the contract's declared name
  for:
  - name
- id: sighdr
  source: '0x1c4fa9ff73eecf0b32dae948a6ab9f716b39a754'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 133
  has: function delegateBySig(
  says: the signed delegation function is delegateBySig
  for:
  - action
  - evidence-1
  - what
- id: sigbody
  source: '0x1c4fa9ff73eecf0b32dae948a6ab9f716b39a754'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 133
  - 150
  has: ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA.recover over its whole body
  for:
  - evidence-1
  - justification
  - what
- id: sigact
  source: '0x1c4fa9ff73eecf0b32dae948a6ab9f716b39a754'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 149
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates for the recovered address
  for:
  - evidence-1
  - what
- id: ecrec
  source: '0x1c4fa9ff73eecf0b32dae948a6ab9f716b39a754'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover ends in the ecrecover precompile
  for:
  - what
- id: no1271
  bytecode: '0x1c4fa9ff73eecf0b32dae948a6ab9f716b39a754'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: dirhdr
  source: '0x1c4fa9ff73eecf0b32dae948a6ab9f716b39a754'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 126
  has: function delegate(address delegatee)
  says: the direct delegation function is delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: diract
  source: '0x1c4fa9ff73eecf0b32dae948a6ab9f716b39a754'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 127
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates for the message sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permitapp
  source: '0x1c4fa9ff73eecf0b32dae948a6ab9f716b39a754'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 67
  has: _approve(owner, spender, value);
  says: permit ends by calling _approve
  for:
  - notes
- id: apprevert
  source: '0x1c4fa9ff73eecf0b32dae948a6ab9f716b39a754'
  file: contracts/claim/abstract/AdvancedDistributor.sol
  lines:
  - 115
  - 116
  has: revert("disabled for voting power")
  says: the contract's _approve override reverts
  for:
  - notes
- id: supply
  call: '0x1c4fa9ff73eecf0b32dae948a6ab9f716b39a754'
  fn: totalSupply()(uint256)
  is: 928503975789600001000000
  says: total supply at the block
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
- who: r-0x1c4fa9ff, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder with real code loses delegateBySig but can still call delegate
    directly.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (ERC20Votes.sol:133-150) recovers via ECDSA.recover/ecrecover and calls _delegate(signer,...); no 1626ba7e selector; delegate (l.126-127) is the direct twin; permit ruled out by checks."
  claims: "77df4cb9ad5b19db3a654dde9bbe945f9b22db50b446ee7ff1c37bb838928092"
related: []
---

## What happens

Its delegateBySig recovers the signer with ecrecover, has no ERC-1271 branch, and delegates for that address. A holder whose account takes real code loses that path but can still call delegate directly. Total supply reads 928503975789600001000000.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x1c4fa9ff73eecf0b32dae948a6ab9f716b39a754#code) recovers the signer with ECDSA and delegates for that address.
- [delegate](https://etherscan.io/address/0x1c4fa9ff73eecf0b32dae948a6ab9f716b39a754#code) delegates for the message sender with no signature.

## Reviewer notes

### Mechanism

sighdr and sigbody show delegateBySig recovering its signer with ECDSA.recover; ecrec shows that call ends in ecrecover; sigact delegates for the recovered address; no1271 shows no ERC-1271 selector in the code; dirhdr and diract show delegate acting for the message sender.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: permit: permitapp shows it ends in _approve and apprevert shows the contract's _approve override reverts, so the card names delegateBySig only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
