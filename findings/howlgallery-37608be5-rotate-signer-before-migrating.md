---
id: howlgallery-37608be5-rotate-signer-before-migrating
format: 2
title: Gallery voucher redemptions stop if its signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the key with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37608be52a9c4c2de597942c6e08b3f5f3890223'
  name: HowlGallery
  code: verified
  code_url: https://etherscan.io/address/0x37608be52a9c4c2de597942c6e08b3f5f3890223#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0b1d44776d18f0625ac36eefae17db236f9ab1af'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Set a fresh signer with setSigner before the current signer key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x37608be52a9c4c2de597942c6e08b3f5f3890223'
  file: HowlGallery_flat.sol
  lines:
  - 1412
  - 1414
  has: _signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);
  says: the recovered address must equal the signer passed in
  for:
  - evidence-1
  - justification
  - what
- id: voucher
  source: '0x37608be52a9c4c2de597942c6e08b3f5f3890223'
  file: HowlGallery_flat.sol
  lines:
  - 1379
  - 1382
  has: _verifySignature(signer, hash, _voucher)
  says: a redemption requires the voucher to verify against the stored signer
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x37608be52a9c4c2de597942c6e08b3f5f3890223'
  file: HowlGallery_flat.sol
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered by the ecrecover precompile
  for:
  - what
- id: mint
  source: '0x37608be52a9c4c2de597942c6e08b3f5f3890223'
  file: HowlGallery_flat.sol
  lines:
  - 1388
  - 1390
  has: _safeMint(_address, _tokenIds[i]);
  says: a valid voucher mints the token ids it names
  for:
  - notes
- id: setter
  source: '0x37608be52a9c4c2de597942c6e08b3f5f3890223'
  file: HowlGallery_flat.sol
  lines:
  - 1330
  - 1332
  has: function setSigner(address _signer) external onlyOwner
  says: setSigner replaces the stored key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x37608be52a9c4c2de597942c6e08b3f5f3890223'
  file: HowlGallery_flat.sol
  lines:
  - 360
  - 363
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: only the owner can call setSigner
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x37608be52a9c4c2de597942c6e08b3f5f3890223'
  fn: owner()(address)
  is: '0x0b1d44776d18f0625ac36eefae17db236f9ab1af'
  says: the owner that can replace the signer, at the block
  for:
  - evidence-2
  - what
- id: owner-live
  nonce: '0x0b1d44776d18f0625ac36eefae17db236f9ab1af'
  min: 1
  says: the owner account has sent transactions, so it can still call setSigner
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x37608be52a9c4c2de597942c6e08b3f5f3890223'
  fn: signer()(address)
  is: '0x44a9d5f4b36987edef050dec15202a9db0bd7331'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x44a9d5f4b36987edef050dec15202a9db0bd7331'
  is: empty
  says: the signer is a plain account, not a contract, so its signatures recover today
  for:
  - what
- id: refused
  call: '0x37608be52a9c4c2de597942c6e08b3f5f3890223'
  data: '0xabfa1984000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000520000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'HOWL Gallery: invalid signature'
  says: a well-formed signature that recovers another address is refused at the block
  for:
  - evidence-3
- id: redemption
  tx: '0xbda331acef3301f0f202032f52fdec1f9bce4de9dffa774a17bf3d1dbbb59f8d'
  to: '0x37608Be52a9c4C2dE597942C6E08B3f5F3890223'
  ok: true
  says: a real voucher redemption went through in 2022
  for:
  - evidence-3
- id: address-code
  code: '0x37608be52a9c4c2de597942c6e08b3f5f3890223'
  is: contract
  bytes: 9810
  says: this address runs the contract itself, not a proxy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-37608be5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Howl Gallery''s redeemVoucher accepts only a voucher that recovers the signer it keeps in storage
    (0x44a9...7331, an account with no code), and setSigner is owner-only (owner 0x0b1d..., a codeless account,
    nonce 447). INFORMATIONAL, PQ-17: nothing fails unless that signer''s account takes real code, and the owner
    can replace it first; the voucher is checked in the same call that mints, the redeemer pays there, and the owner
    can void outstanding vouchers, so it is not a re-checked signature. The gallery is still called, though no voucher
    redemption is on record since 2022, which the notes say. Refuter agreed.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeemVoucher requires the voucher's signature to recover the stored signer, and setSigner is owner-only with a codeless owner; the voucher is checked in the same call that mints and the owner can void outstanding vouchers. PQ-17 and INFORMATIONAL fit."
  claims: "b1fe01c586d4f19d3fcca3c591728d8ae472ff841c8497291eabe8517393886e"
related: []
---

## What happens

The gallery mints NFTs against vouchers signed by one stored signer key, recovered with ECDSA. If that key's account takes real code, redemptions fail until the owner sets another key. The key is set and its account has no code at the block.

## Evidence

- The [verified source](https://etherscan.io/address/0x37608be52a9c4c2de597942c6e08b3f5f3890223#code) recovers each voucher with ECDSA and compares it with the stored signer, 0x44a9…7331.
- [setSigner](https://etherscan.io/address/0x37608be52a9c4c2de597942c6e08b3f5f3890223#code) is the owner's, and the owner account 0x0B1D…1aF has sent transactions.
- A voucher [redemption](https://etherscan.io/tx/0xbda331acef3301f0f202032f52fdec1f9bce4de9dffa774a17bf3d1dbbb59f8d) went through in 2022; a signature from another key is refused at the block.

## Reviewer notes

### Mechanism

redeemVoucher (lines 1368-1391) hashes address, token ids, price and nonce, then requires _verifySignature(signer, hash, voucher) (1379-1382). _verifySignature (1407-1415) requires the stored signer to equal ECDSA.recover(toEthSignedMessageHash(hash), signature); the library calls ecrecover (line 173). signer is storage (line 1305) that setSigner replaces (1330-1332, onlyOwner; modifier 360-363). At the block the key is 0x44a9d5f4b36987edef050dec15202a9db0bd7331, an account with no code, and the owner is 0x0B1D44776D18f0625ac36eEfaE17DB236f9AB1aF, nonce 447. Under EIP-8151 a recovery of an account with real code returns nothing, so every voucher signed by that key fails until the owner sets another; a 7702 delegation still recovers. The recovery is a plain ecrecover with no gas cap, so nothing fails on activation day.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signature-rechecked: the voucher is checked in the call that mints and the redeemer pays in that same call (1379-1390), so nobody has paid or delivered before the check; the owner can void every outstanding voucher with setSigner (1330-1332).
- Ruled out: direct-path: a holder has no way to mint without a voucher; mintToAddress (lines 1359-1366) is onlyOwner.
- Ruled out: erc1271: _verifySignature (lines 1407-1415) is ECDSA only; the source has no ERC-1271 call and no code-size branch.
- Ruled out: unused-implementation: this address is the contract itself, 9,810 bytes, not a proxy, and redeemVoucher ran here in a real transaction.
- Ruled out: path-closed: the contract has no pause or phase; a call to redeemVoucher at the block reaches the signature check and reverts only on the signature.
- Ruled out: breaks-by-itself: no replay of this contract is on record and the scan found no fixed gas; the precompile call is a plain ecrecover.
- Ruled out: key-state: the signer is 0x44a9…7331 with no code, so it can sign today; the owner 0x0B1D…1aF has sent 447 transactions, so setSigner still works.
- Ruled out: value-whose: the tool reads no ETH and no priced token at the block, so the card claims no value.
- Ruled out: children: the voucher path is in this contract; the soul contract it calls is used only by buyStoreItem (line 1401).
- Ruled out: use: the dossier records 70 recoveries of the signer, the last at block 14,331,304 (2022); the 90-day read counts 4 calls, the latest at block 26,410,065.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
