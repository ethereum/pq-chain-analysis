---
id: tokencollection-01f049a0-rotate-signer-before-migrating
format: 2
title: Collection owner key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures are checked against the owner with ECDSA only; an owner with real code stops validating.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01f049a06e892288246f45b20d8a61a1207430ce'
  name: TokenCollection
  code: verified
  code_url: https://etherscan.io/address/0x60db359cad86776f213e904c4e303df163fee4b3#code
  proxy_of: '0x60db359cad86776f213e904c4e303df163fee4b3'
  copies: 54
  family: b97c97ec79dcb80265a54edf53d1943e
  upgradeable: 'no'
  admin: '0x7a631b4a6b1d0a6b1e433d92690d7c8aba4f23b4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Hand ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x60db359cad86776f213e904c4e303df163fee4b3'
  file: contracts/Redeemables.sol
  lines:
  - 95
  - 99
  has: .recover(signature) == signer
  says: the signature is recovered with ECDSA and compared to the signer argument
  for:
  - evidence-1
  - justification
  - what
- id: signer
  source: '0x60db359cad86776f213e904c4e303df163fee4b3'
  file: contracts/erc721/TokenCollection.sol
  line: 83
  has: _redeem(redeemableId, quantity, signature, owner());
  says: redeem passes owner() as the signer
  for:
  - evidence-1
  - justification
  - what
- id: xfer
  source: '0x60db359cad86776f213e904c4e303df163fee4b3'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  lines:
  - 67
  - 70
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: the owner can hand ownership to a new address
  for:
  - action
- id: nm
  source: '0x60db359cad86776f213e904c4e303df163fee4b3'
  file: contracts/erc721/TokenCollection.sol
  line: 13
  has: contract TokenCollection is
  says: the contract's name
  for:
  - name
- id: own
  call: '0x01f049a06e892288246f45b20d8a61a1207430ce'
  fn: owner()(address)
  is: '0x7a631b4a6b1d0a6b1e433d92690d7c8aba4f23b4'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ocode
  code: '0x7a631b4a6b1d0a6b1e433d92690d7c8aba4f23b4'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: red
  call: '0x01f049a06e892288246f45b20d8a61a1207430ce'
  fn: redeemableAt(uint256)((string,uint256,uint256,uint256,uint256,uint256,bytes32,bool,uint256))
  args:
  - '0'
  is:
  - ipfs://QmZQonuHgEzt7LJgQkeSBZLCZidBESf9FjE1MW961kSN5A
  - 25000000000000000
  - 420
  - 10
  - 5
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - true
  - 1
  says: redeemable 0 is active with 0 redeemed of 420
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x01f049a0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures are checked against the owner with ECDSA only; an owner with
    real code stops validating.; the refuter was agree with no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem passes owner() (TokenCollection.sol:83) and Redeemables.sol:95-99 only ECDSA-recovers against it; owner has no code; redeemable 0 active, 0 of 420 redeemed."
  claims: "621277d1f9049127915729cf00dbc455b13e82e9950dddb469e3c57d5ae23fc0"
related: []
---

## What happens

Redeem accepts a signature only if it recovers to the owner with ECDSA; no ERC-1271 call is made. The owner is an account with no code; redeemable 0 is active with none redeemed.

## Evidence

- [The check](https://etherscan.io/address/0x60db359cad86776f213e904c4e303df163fee4b3#code) recovers the signature and compares it to the signer argument, which redeem passes as owner().

## Reviewer notes

### Mechanism

recover shows the ECDSA recovery compared to the signer argument; signer shows redeem passes owner() as that argument; xfer shows the owner can hand over ownership; own and ocode read the owner and that it has no code; red reads redeemable 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 54 addresses run this code.
- Ruled out: ERC-1271 branch: recover shows a plain ECDSA recovery compared with the signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
