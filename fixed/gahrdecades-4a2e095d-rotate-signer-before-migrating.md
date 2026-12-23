---
id: gahrdecades-4a2e095d-rotate-signer-before-migrating
format: 2
title: GahrDecades mint voucher signers must rotate keys before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a voucher signer moves to real code; the owner can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a2e095dc2737d18c2a7ad9a49dc8e1fe15b3f5e'
  name: GahrDecades
  code: verified
  code_url: https://etherscan.io/address/0x4a2e095dc2737d18c2a7ad9a49dc8e1fe15b3f5e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb6d9774842a298456596e6344c742d2990875243'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 39
impact: liveness
action: Replace each voucher signer key with its setter before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4a2e095dc2737d18c2a7ad9a49dc8e1fe15b3f5e'
  file: GahrDecades.sol
  line: 1656
  has: return _signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);
  says: the stored signer is compared with the ECDSA-recovered address
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x4a2e095dc2737d18c2a7ad9a49dc8e1fe15b3f5e'
  file: GahrDecades.sol
  line: 235
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: mint1
  source: '0x4a2e095dc2737d18c2a7ad9a49dc8e1fe15b3f5e'
  file: GahrDecades.sol
  line: 1592
  has: require(_verifySignature(Wave1Tsigner, hash, _voucher), "Invalid voucher");
  says: a presale mint requires a valid voucher from the stored signer
  for:
  - what
- id: set-t
  source: '0x4a2e095dc2737d18c2a7ad9a49dc8e1fe15b3f5e'
  file: GahrDecades.sol
  lines:
  - 1659
  - 1661
  has: function setWave1TSigner(address _signer) external onlyOwner {
  says: the owner can replace a voucher signer
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x4a2e095dc2737d18c2a7ad9a49dc8e1fe15b3f5e'
  fn: owner()(address)
  is: '0xb6D9774842A298456596e6344c742D2990875243'
  says: the owner is this address at the block
  for:
  - action
  - justification
  - what
- id: wave1
  call: '0x4a2e095dc2737d18c2a7ad9a49dc8e1fe15b3f5e'
  fn: isWave1Active()(bool)
  is: false
  says: wave 1 is off at the block
  for:
  - what
- id: wave2
  call: '0x4a2e095dc2737d18c2a7ad9a49dc8e1fe15b3f5e'
  fn: isWave2Active()(bool)
  is: false
  says: wave 2 is off at the block
  for:
  - what
- id: wave3
  call: '0x4a2e095dc2737d18c2a7ad9a49dc8e1fe15b3f5e'
  fn: isWave3Active()(bool)
  is: false
  says: wave 3 is off at the block
  for:
  - what
- id: three-signers
  source: '0x4a2e095dc2737d18c2a7ad9a49dc8e1fe15b3f5e'
  file: GahrDecades.sol
  lines:
  - 1539
  - 1541
  has: address private Wave2signer
  says: three signer variables are stored, the third being Wave2signer
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4a2e095d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''three stored keys'' is not read by any check; add three-signers (the card was edited
    after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter disagree; what-1: ''three stored keys'' is stated but no check reads all three signers;
    lines 1539-1541 hold them. Resolved: the card was corrected with the refuter''s checks and wording.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWave1TRUTH/COMMUNITY/Wave2 require _verifySignature(stored signer) via ECDSA.recover (GahrDecades.sol:1592,1656); owner setters replace signers; no ERC-1271; waves off"
  claims: "de76a97650cea7ca0133013ffb8e23c3783174b957e1319e7f369fe5fd3c7fc3"
related: []
---

## What happens

Presale mints need a voucher signed by one of three stored keys, checked with ECDSA. A signer whose account takes real code stops working; the owner can replace it. All sale waves are off at the block.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x4a2e095dc2737d18c2a7ad9a49dc8e1fe15b3f5e#code) compares a stored signer with the ECDSA-recovered address.

## Reviewer notes

### Mechanism

mintWave1TRUTH, mintWave1COMMUNITY and mintWave2 hash the buyer address and call _verifySignature(stored signer, hash, voucher), which compares the stored signer with ECDSA.recover; there is no ERC-1271 path. The three signer addresses are plain accounts (no code) in storage slots 14-16. Owner-only setWave1TSigner, setWave1CSigner and setWave2Signer replace them; the owner is an account with no code. Owner-only setWave1/2/3 can reopen the sale.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: _verifySignature has none.
- Ruled out: a direct-call alternative for the signer: none; vouchers are the only presale path, owner airdrop is separate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
