---
id: knitty-bb554081-rotate-signer-before-migrating
format: 2
title: Whitelisted mints stop if the Knitty signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A whitelisted mint needs the stored signer's ECDSA signature; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb554081601493f017a08ac1cccbea6124443684'
  name: Knitty
  code: verified
  code_url: https://etherscan.io/address/0xc422a5b39f09e4437b3d8e03e7881f078e58f1f1#code
  proxy_of: '0xc422a5b39f09e4437b3d8e03e7881f078e58f1f1'
  copies: 2
  family: 21fb0d4db613255a1575eda36304edfa
  upgradeable: 'yes'
  admin: '0xffe7d4d5ad2297cba8c63c1f7c051697dd3bbb0b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the designated signer with setDesignatedSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc422a5b39f09e4437b3d8e03e7881f078e58f1f1'
  file: contracts/utils/WhiteListSigner.sol
  lines:
  - 52
  - 55
  has: return ECDSAUpgradeable.recover(digest, _whitelist.signature);
  says: the whitelist signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xc422a5b39f09e4437b3d8e03e7881f078e58f1f1'
  file: contracts/Knitty.sol
  line: 144
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: the mint requires the recovery to equal the stored designated signer
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc422a5b39f09e4437b3d8e03e7881f078e58f1f1'
  file: contracts/Knitty.sol
  lines:
  - 230
  - 233
  has: function setDesignatedSigner(address _signer) external onlyOwner {
  says: the owner replaces the designated signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-now
  call: '0xbb554081601493f017a08ac1cccbea6124443684'
  fn: designatedSigner()(address)
  is: '0x26e7bcabc0513b910584bcf1651c1ed75fdb8a5e'
  says: the designated signer set at the block
  for:
  - evidence-2
- id: owner
  call: '0xbb554081601493f017a08ac1cccbea6124443684'
  fn: owner()(address)
  is: '0xe0bd91e6e26df3443ba50a4c50c66c808b3447b2'
  says: the owner that can rotate the key
  for:
  - action
  - justification
- id: wl-window
  call: '0xbb554081601493f017a08ac1cccbea6124443684'
  fn: WL()(uint256,uint256)
  is:
  - 1675962000
  - 1675969200
  says: the whitelist window ran from 2023-02-09 17:00 to 19:00 UTC and is closed at the block
  for:
  - what
- id: set-wl
  source: '0xc422a5b39f09e4437b3d8e03e7881f078e58f1f1'
  file: contracts/Knitty.sol
  lines:
  - 245
  - 251
  has: function setWLconditions(
  says: the owner can set a new whitelist window
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bb554081, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: whitelisted mints are already refused for everyone, not only after a signer takes code
    - the WL window closed at 2023-02-09 19:00 UTC (WL.endTime 1675969200; block 26,438,999 is 2026-11-18) and Knitty.sol
    148 rejects every WLmint with ''WL sale not active''.; what-2 and action: setting a new designated signer alone
    would not restore a single whitelisted mint; the card must say the sale is dormant and that only the owner''s
    setWLconditions can reopen it.; what-2: the dormancy has to be state (the card was edited after this answer)'
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Knitty requires getSigner(_whitelist) == designatedSigner, and getSigner recovers the whitelist
    signature with ECDSAUpgradeable; setDesignatedSigner replaces the key under onlyOwner. PQ-17 migration notice,
    severity moved from the study''s LOW to INFORMATIONAL. Correction from the refuter: the whitelist window ended
    on 2023-02-09, so the card now says the path is dormant, carries a call check for the window, names setWLconditions
    as the reopening path, and links the implementation the bullets quote.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the mint requires the whitelist recovery to equal the stored designated signer, which setDesignatedSigner replaces under a live owner; the card states the window closed in 2023"
  claims: "29fcfeda8a60b07f34076eb4d8e77236f512c8103367921a491216eb085e4a92"
related: []
---

## What happens

Knitty checks a whitelist signature with ECDSA and requires the recovered address to equal the stored designated signer. If that key takes real code the recovery returns nothing; the whitelist window closed in February 2023, and the owner must reopen it and set a new signer.

## Evidence

- [getSigner](https://etherscan.io/address/0xc422a5b39f09e4437b3d8e03e7881f078e58f1f1#code) recovers the whitelist signature and the mint requires it to equal the stored designated signer.
- [setDesignatedSigner](https://etherscan.io/address/0xc422a5b39f09e4437b3d8e03e7881f078e58f1f1#code) lets the owner replace the key; at the block it is 0x26E7…8a5e.

## Reviewer notes

### Mechanism

Knitty (implementation 0xc422a5b39f09e4437b3d8e03e7881f078e58f1f1, this proxy runs it) requires getSigner(_whitelist) == designatedSigner at Knitty.sol line 144. getSigner calls _verify (utils/WhiteListSigner.sol lines 52-55), which returns ECDSAUpgradeable.recover(digest, signature). designatedSigner is a public storage address (Knitty.sol line 64) replaced by setDesignatedSigner under onlyOwner (lines 230-233).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the comparison is ECDSA recovery against the stored address, with no signature check on that address.
- Ruled out: no way to rotate: setDesignatedSigner (lines 230-233) writes it under onlyOwner, and owner() is a live address at the block.
- Ruled out: a closed path: the whitelist window ended on 2023-02-09, but setWLconditions (lines 245-251) lets the owner set a new one, so the path is dormant.
- Ruled out: a retired implementation: this address is the proxy the users call, and it runs the implementation above.
- Ruled out: a fault usable today: the signer is a plain account at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
