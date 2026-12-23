---
id: futureturtles-a4d12642-rotate-signer-before-migrating
format: 2
title: Future Turtles presale signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Presale mints stop if the signer key moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4d12642edc28a7f852b86d788a5b175d853fac4'
  name: futureTurtles
  code: verified
  code_url: https://etherscan.io/address/0xa4d12642edc28a7f852b86d788a5b175d853fac4#code
  copies: 2
  family: 2600dbb45faf1df0baf56895664ca7fd
  upgradeable: 'no'
  admin: '0x29c41b7a4a91a78668d1b45e5c3eea2381d4135b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the presale signer with setSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa4d12642edc28a7f852b86d788a5b175d853fac4'
  file: futureTurtles.sol
  line: 1473
  has: return _hash.recover(_signature) == _account;
  says: the signature is recovered with ECDSA and compared with the given account
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0xa4d12642edc28a7f852b86d788a5b175d853fac4'
  file: futureTurtles.sol
  line: 1589
  has: require(_checkHash(_hash, _signature, SIGNER), "Address is not on Presale List");
  says: presaleMint requires a signature by the stored SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0xa4d12642edc28a7f852b86d788a5b175d853fac4'
  file: futureTurtles.sol
  lines:
  - 1522
  - 1524
  has: function setSigner(address _address) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0xa4d12642edc28a7f852b86d788a5b175d853fac4'
  fn: owner()(address)
  is: '0x29C41b7a4A91A78668d1B45E5c3eea2381D4135B'
  says: the owner is a live address
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x29c41b7a4a91a78668d1b45e5c3eea2381d4135b'
  min: 221
  says: the owner has sent transactions
  for:
  - notes
- id: ispresale
  call: '0xa4d12642edc28a7f852b86d788a5b175d853fac4'
  fn: isPresale()(bool)
  is: 'true'
  says: the presale is on at the block
  for:
  - what
- id: signerslot
  storage: '0xa4d12642edc28a7f852b86d788a5b175d853fac4'
  slot: '0x1d'
  is: '0x00000000000000f0b1ffb154d1d4bdea3a09c35320cfa27884e4ec0100000000'
  says: the stored signer is 0xf0b1ffb154d1d4bdea3a09c35320cfa27884e4ec, set
  for:
  - what
- id: signercode
  code: '0xf0b1ffb154d1d4bdea3a09c35320cfa27884e4ec'
  is: empty
  says: the signer account has no code today
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a4d12642-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: presaleMint requires isPresale and _checkHash(_hash, _signature, SIGNER); _checkHash compares
    _hash with the hash of (contract, msg.sender) and requires _hash.recover(_signature) == SIGNER (OpenZeppelin
    ECDSA, ecrecover with all gas). SIGNER is stored in slot 29 beside the reveal and presale flags and is 0xf0b1ffb154d1d4bdea3a09c35320cfa27884e4ec,
    an account with no code at the block. setSigner (onlyOwner) replaces it; the owner is an account with no code
    and 221 transactions. INFORMATIONAL PQ-17 (was LOW), as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by passing checks (ECDSA recover against the stored SIGNER, the presale is on, the signer has no code, the owner is live and has setSigner). PQ-17 migration-notice at INFORMATIONAL with impact liveness and a setSigner action follows the rules."
  claims: "ccbf602099f2ce4d577f5cb5ab5127597bba45d31736780c70cfe5eaecd414dc"
related: []
---

## What happens

Future Turtles lets an address mint in its presale only with a signature from one stored signer key, checked with ECDSA. The presale is open at this block. If the signer's account takes real code, presale mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [presaleMint](https://etherscan.io/address/0xa4d12642edc28a7f852b86d788a5b175d853fac4#code) requires a signature recovered to the stored signer; the owner replaces it with setSigner.

## Reviewer notes

### Mechanism

presaleMint requires isPresale and _checkHash(_hash, _signature, SIGNER); _checkHash compares _hash with the hash of (contract, msg.sender) and requires _hash.recover(_signature) == SIGNER (OpenZeppelin ECDSA, ecrecover with all gas). SIGNER is stored in slot 29 beside the reveal and presale flags and is 0xf0b1ffb154d1d4bdea3a09c35320cfa27884e4ec, an account with no code at the block. setSigner (onlyOwner) replaces it; the owner is an account with no code and 221 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _checkHash only compares the recovered address.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all gas.
- Ruled out: an unset key: slot 29 holds a nonzero signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
