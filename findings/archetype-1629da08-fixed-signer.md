---
id: archetype-1629da08-fixed-signer
format: 2
title: NFT referral links stop if the affiliate signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key''s account takes real code, affiliates lose the referral; they cannot make it vouch, and nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1629da0810eb1ff313090e051f9a47e768353e51'
  name: Archetype
  label: 'deployed by Xanthous Core: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xf657758befd6d8c054ccb824ecd74f39cc96f042#code
  proxy_of: '0xf657758befd6d8c054ccb824ecd74f39cc96f042'
  copies: 37
  family: b289ddf5e9e77cacf6f92568e2310dca
  admin: '0x0097df624067e40862a6c1b48eb4ed957d72fb8d'
value:
  usd: 2200
  whose: operator
  basis: held
activity:
  txs_90d: 3
impact: liveness
unfixed: third-party
evidence_level: source
checks:
- id: recover
  source: '0xf657758befd6d8c054ccb824ecd74f39cc96f042'
  file: contracts/Archetype.sol
  lines:
  - 728
  - 731
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the affiliate signature is recovered with ECDSA and must equal the stored affiliate signer
  for:
  - evidence-1
  - justification
  - what
- id: optional
  source: '0xf657758befd6d8c054ccb824ecd74f39cc96f042'
  file: contracts/Archetype.sol
  lines:
  - 659
  - 664
  has: validateAffiliate(affiliate, signature, config.affiliateSigner);
  says: the signature is checked only when a mint names an affiliate
  for:
  - what
- id: init
  source: '0xf657758befd6d8c054ccb824ecd74f39cc96f042'
  file: contracts/Archetype.sol
  line: 181
  has: config = config_;
  says: initialize writes the whole config, the affiliate signer included
  for:
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1629da0810eb1ff313090e051f9a47e768353e51'
  fn: config()(string,address)
  args: []
  is:
  - ipfs://bafybeibp4tkkropub4c2l5hfl7gn32vqqjr4555roftabcqmyortrt5fmu/
  - '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  says: the stored affiliate signer
  for:
  - evidence-2
  - justification
  - what
- id: eoa
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the affiliate signer has no code at the block
  for:
  - what
- id: "who-sends"
  source: "0xf657758befd6d8c054ccb824ecd74f39cc96f042"
  file: "contracts/Archetype.sol"
  lines: [194, 199]
  has: ") external payable {"
  says: "mint is external: the buyer sends it with the affiliate signature"
  for:
  - what
  - justification
  - notes
- id: "money"
  call: "0x1629da0810eb1ff313090e051f9a47e768353e51"
  data: "0xbedcf003"
  is: "0x00000000000000000000000000000000000000000000000010ba7c45730f50000000000000000000000000000000000000000000000000000030984f02dd3000"
  says: "the owner's and the platform's balances add up to the whole 1.219 ETH held"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1629da08, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Archetype clone (implementation 0xf657758b, verified): mints that name an affiliate need a signature
    from the affiliate signer, written only by initialize (runs once), no owner setter, not upgradeable: moved from
    rotate-signer-before-migrating to fixed-signer, INFORMATIONAL PQ-17 (re-rated from LOW). The signer 0x1f285dd5
    is plain; 982 of 4,500 minted, and the live owner can open a tier with setInvite. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source confirms affiliateSigner is written only by initialize and checked by ECDSA.recover only when a mint names an affiliate; signer is a codeless EOA at the block and the clone is not upgradeable, so PQ-17 INFORMATIONAL with liveness impact fits."
  claims: "e9ae50e37be151d0939ef5245d827d497c5fbae08100c37de8ab6c1d8bb43076"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers send the key's signature and lose the referral mint; the config is written only in initialize; they cannot make the key vouch"
  claims: "0082f3dcdad09bd34b5ef9cec11fb327660398efde97197cccb067eb9244b4cd"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers send the key's signature and lose the referral mint; the config is written only in initialize; they cannot make the key vouch"
  claims: "7dce5f65b3a47e0351558941187680c9f4b26e75ca53fa0a651829bd63b66246"
related: []
---

## What happens

This NFT mint accepts an affiliate only with that affiliate's address signed by one key set when the collection was created. If its account takes real code, mints with an affiliate fail: affiliates lose the referral and cannot make it vouch. Mints without one still work; nothing replaces the key.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0xf657758befd6d8c054ccb824ecd74f39cc96f042#code) recovers the signature with ECDSA and reverts unless it matches the stored affiliate signer.
- [initialize](https://etherscan.io/address/0xf657758befd6d8c054ccb824ecd74f39cc96f042#code) is the only place the affiliate signer is written; it is the stored config.

## Reviewer notes

### Mechanism

mint/batchMintTo call validateMint; when affiliate != 0 (line 659) it calls validateAffiliate (lines 720-733), which recovers an eth-signed hash of the affiliate address with solady ECDSA and reverts InvalidSignature unless it equals config.affiliateSigner. config is written in initialize (line 181, once, initializerERC721A); no setter writes affiliateSigner (the other setters write baseUri, maxSupply, affiliateFee, discounts, ownerAltPayout, maxBatchSize, superAffiliatePayout only). The address is a 45-byte minimal clone, not upgradeable. At the block the signer is 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383, an account without code; 982 tokens are minted. Amended text: affiliates and their buyers send the key's signature and lose the referral mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 37 addresses run this code.
- Ruled out: an ERC-1271 path: validateAffiliate has none (lines 720-733).
- Ruled out: a fixed gas amount: solady ECDSA.recover forwards gas() to the precompile.
- Ruled out: a setter for the affiliate signer: none in Archetype.sol; only initialize writes config.
- Ruled out: PQ-19: the affiliate signer cannot do the same act by a direct call; minting without an affiliate stays open but pays no referral.
- Ruled out: 36 other clones of this code are separate addresses with their own config; not covered here.
- Ruled out: whose and the key holder: not shown by any check, so whose and action are left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
