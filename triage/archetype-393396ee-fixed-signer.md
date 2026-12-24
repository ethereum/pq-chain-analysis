---
id: archetype-393396ee-fixed-signer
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
  address: "0x393396ee83f787377ddae4c28e562ae746a31884"
  name: "Archetype"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x393396ee83f787377ddae4c28e562ae746a31884#code
  proxy_of: "0x96aca437dadcfd7cb0242254c9f87f1896674a1f"
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf339d6b131ffce3efd11d97e5a50e14a9c238e0e"
value:
  usd: 0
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
- id: recover
  source: '0x96aca437dadcfd7cb0242254c9f87f1896674a1f'
  file: contracts/Archetype.sol
  line: 321
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the referral signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x96aca437dadcfd7cb0242254c9f87f1896674a1f'
  file: contracts/Archetype.sol
  lines:
  - 322
  - 323
  has: if (signer != affiliateSigner) {
  says: the mint reverts unless the recovered address is the stored affiliate signer
  for:
  - evidence-1
  - justification
  - what
- id: optional
  source: '0x96aca437dadcfd7cb0242254c9f87f1896674a1f'
  file: contracts/Archetype.sol
  lines:
  - 125
  - 130
  has: validateAffiliate(affiliate, signature, config.affiliateSigner);
  says: the signature is checked only when the buyer names an affiliate
  for:
  - what
- id: fee
  source: '0x96aca437dadcfd7cb0242254c9f87f1896674a1f'
  file: contracts/Archetype.sol
  lines:
  - 178
  - 181
  has: affiliateBalance[affiliate] += affiliateWad;
  says: a referral mint credits the affiliate a fee
  for:
  - justification
  - notes
  - what
- id: init
  source: '0x96aca437dadcfd7cb0242254c9f87f1896674a1f'
  file: contracts/Archetype.sol
  lines:
  - 100
  - 110
  has: config = config_;
  says: the config, which holds the affiliate signer, is written in initialize
  for:
  - action
  - evidence-2
  - justification
  - what
- id: who-sends
  source: '0x96aca437dadcfd7cb0242254c9f87f1896674a1f'
  file: contracts/Archetype.sol
  lines:
  - 117
  - 122
  has: ) external payable {
  says: 'mint is external: the buyer sends it with the referral signature'
  for:
  - what
  - justification
  - notes
- id: clone
  bytecode: '0x393396ee83f787377ddae4c28e562ae746a31884'
  has: 363d3d373d3d3d363d7396aca437dadcfd7cb0242254c9f87f1896674a1f5af4
  says: the address is an EIP-1167 clone of 0x96aca437dadcfd7cb0242254c9f87f1896674a1f
  for:
  - evidence-2
  - what
  - action
- id: cfg
  call: '0x393396ee83f787377ddae4c28e562ae746a31884'
  data: '0x79502c55'
  is: '0x00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000001f285dd528cf4cde3081c6d48d9df7a4f8fa93830000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000000012f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000036697066733a2f2f516d597a746e39543972735a484d666962636e326961574d6e5a4d6b7a317a4d414c4450433446683267627747362f00000000000000000000'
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
- archetype-24218f73-fixed-signer
---

## What happens

This NFT collection clones Archetype code. A mint that names an affiliate needs that affiliate's address signed by a key written once at setup. If that key's account takes real code, such mints revert: affiliates lose the referral and cannot make it vouch. Mints without an affiliate still work.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0x96aca437dadcfd7cb0242254c9f87f1896674a1f#code) recovers the signature with ECDSA and reverts unless it is the stored affiliate signer.
- [This clone](https://etherscan.io/address/0x393396ee83f787377ddae4c28e562ae746a31884#code) delegates to that code; its stored affiliate signer, [0x1f28...9383](https://etherscan.io/address/0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383), has no code.

## Reviewer notes

### Mechanism

EIP-1167 clone of 0x96aca437dadcfd7cb0242254c9f87f1896674a1f (verified), the code of the card archetype-24218f73-fixed-signer. Mints that name an affiliate call validateAffiliate, which recovers the signer of the affiliate address with ECDSA.recover and reverts unless it equals config.affiliateSigner. The config, signer included, is written only by the one-time initialize; no setter writes affiliateSigner and the clone has no upgrade path. At the block config() names signer 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383 (no code, nonce 1). Affiliates send the key's signature and lose the referral when it is refused; they cannot make it vouch and no function called directly replaces it: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 45 bytes
- EIP-1167 clone of 0x96aca437dadcfd7cb0242254c9f87f1896674a1f (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0xf339d6b131ffce3efd11d97e5a50e14a9c238e0e
- Sourcify and Routescan for 0x393396ee83f787377ddae4c28e562ae746a31884: not verified
- Sourcify for 0x96aca437dadcfd7cb0242254c9f87f1896674a1f: verified, name Archetype
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an ERC-1271 or code-first path: validateAffiliate uses plain ECDSA.recover and compares the address.
- Ruled out: a setter for the signer: only initialize writes the config, and it runs once.
- Not read: whether a sale is open at the block, or whose ETH the clone holds.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of archetype-24218f73-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
