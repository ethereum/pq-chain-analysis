---
id: archetype-24cfa97c-fixed-signer
format: 2
title: Referral mints fail if the collection's fixed affiliate key gets real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the key's account takes real code; nothing replaces the key, and affiliates cannot make it
  vouch.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x24cfa97ca79fb35800cba51bdc39f4062149f668"
  name: "Archetype"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x24cfa97ca79fb35800cba51bdc39f4062149f668#code
  proxy_of: "0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15"
  copies: 1
  family:
  upgradeable:
  admin: "0x8ddce81f3070b5be2f70638f0d81128c5ae0c112"
value:
  usd: 9
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep the affiliate signer's account free of real code, or deploy a new collection with another signer before it
  migrates.
evidence_level: source
checks:
- id: gate
  source: '0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15'
  file: contracts/ArchetypeLogic.sol
  line: 215
  has: if (args.affiliate != address(0)) {
  says: the signature is checked only when a referrer is named
  for:
  - what
- id: callaff
  source: '0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15'
  file: contracts/ArchetypeLogic.sol
  line: 221
  has: validateAffiliate(args.affiliate, signature, config.affiliateSigner);
  says: a referral mint checks the signature against the stored affiliate signer
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15'
  file: contracts/ArchetypeLogic.sol
  line: 471
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 473
  - 474
  has: "if (signer != affiliateSigner) {\n      revert InvalidSignature();"
  says: a referral mint reverts unless the recovered signer is the affiliate signer
  for:
  - evidence-1
  - what
- id: init
  source: '0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15'
  file: contracts/Archetype.sol
  line: 86
  has: config = config_;
  says: initialize writes the config, including the affiliate signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: initonce
  source: '0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15'
  file: contracts/Archetype.sol
  line: 63
  has: ) external initializerERC721A {
  says: initialize is guarded by the one-time ERC721A initializer
  for:
  - evidence-2
  - justification
- id: who-sends
  source: '0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15'
  file: contracts/Archetype.sol
  line: 110
  has: mintTo(auth, quantity, _msgSender(), affiliate, signature);
  says: 'mint acts for its sender: the user sends it with the signature'
  for:
  - what
  - justification
  - notes
- id: clone
  bytecode: '0x24cfa97ca79fb35800cba51bdc39f4062149f668'
  has: 363d3d373d3d3d363d73e3aceb398937126cd8bcebbbcfc0b5a08742ab155af4
  says: the address is an EIP-1167 clone of 0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15
  for:
  - evidence-2
  - what
  - action
- id: cfg
  call: '0x24cfa97ca79fb35800cba51bdc39f4062149f668'
  data: '0x79502c55'
  is: '0x00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000001f285dd528cf4cde3081c6d48d9df7a4f8fa938300000000000000000000000000000000000000000000000000000000000015b3000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000009c400000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000043697066733a2f2f6261667962656968646e6f6b62357178377570617662326f616463797435793362737535666a7a62706e66623263766a617478333762786f7579752f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000138800000000000000000000000000000000000000000000000000000000000000230000000000000000000000000000000000000000000000000000000000001194000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000fa000000000000000000000000000000000000000000000000000000000000000190000000000000000000000000000000000000000000000000000000000000dac00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000bb8000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000009c4000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000007d0000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000005dc000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001f4'
  says: config() names the affiliate signer 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383
  for:
  - evidence-2
  - what
  - justification
- id: signercode
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the affiliate signer account has no code at the block
  for:
  - evidence-2
  - what
- id: signernonce
  nonce: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: 1
  says: the affiliate signer account has sent 1 transactions
  for:
  - notes
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- archetype-0511ab09-fixed-signer
---

## What happens

This NFT collection clones Archetype code. A mint that names an affiliate needs that affiliate's address signed by a key written once at setup. If that key's account takes real code, such mints revert: affiliates lose the referral and cannot make it vouch. Mints without an affiliate still work.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15#code) recovers the signature with ECDSA and reverts unless it is the stored affiliate signer.
- [This clone](https://etherscan.io/address/0x24cfa97ca79fb35800cba51bdc39f4062149f668#code) delegates to that code; its stored affiliate signer, [0x1f28...9383](https://etherscan.io/address/0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383), has no code.

## Reviewer notes

### Mechanism

EIP-1167 clone of 0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15 (verified), the code of the card archetype-0511ab09-fixed-signer. Mints that name an affiliate call validateAffiliate, which recovers the signer of the affiliate address with ECDSA.recover and reverts unless it equals config.affiliateSigner. The config, signer included, is written only by the one-time initialize; no setter writes affiliateSigner and the clone has no upgrade path. At the block config() names signer 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383 (no code, nonce 1). Affiliates send the key's signature and lose the referral when it is refused; they cannot make it vouch and no function called directly replaces it: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 45 bytes
- EIP-1167 clone of 0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15 (fixed in the code)
- the clone's target: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,690,000: 0x8ddce81f3070b5be2f70638f0d81128c5ae0c112
- Routescan for 0x24cfa97ca79fb35800cba51bdc39f4062149f668: verified, name Archetype
- Sourcify for 0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15: verified, name Archetype
- value at block 26,690,000: 0.01 ETH + 0 priced tokens = $9
- Ruled out: an ERC-1271 or code-first path: validateAffiliate uses plain ECDSA.recover and compares the address.
- Ruled out: a setter for the signer: only initialize writes the config, and it runs once.
- Not read: whether a sale is open at the block, or whose ETH the clone holds.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of archetype-0511ab09-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
