---
id: archetype-745e9f91-fixed-signer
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
  address: "0x745e9f915a8f63fce1051f07d34d14151e4de934"
  name: "Archetype"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x745e9f915a8f63fce1051f07d34d14151e4de934#code
  proxy_of: "0xea724d3b05cf59d3c8924b091fe6ed97568a685a"
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3db78767fc98de7ef7fa5ea18c5acaf17fcfc51c"
value:
  usd: 13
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
  source: '0xea724d3b05cf59d3c8924b091fe6ed97568a685a'
  file: contracts/Archetype.sol
  line: 614
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the affiliate signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xea724d3b05cf59d3c8924b091fe6ed97568a685a'
  file: contracts/Archetype.sol
  lines:
  - 616
  - 618
  has: if (signer != affiliateSigner) { revert InvalidSignature();
  says: the recovered address must equal the stored affiliate signer, else the mint reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: path
  source: '0xea724d3b05cf59d3c8924b091fe6ed97568a685a'
  file: contracts/Archetype.sol
  lines:
  - 199
  - 204
  has: validateAffiliate(affiliate, signature, config.affiliateSigner);
  says: a mint that names an affiliate checks the affiliate signer's signature
  for:
  - what
- id: fee
  source: '0xea724d3b05cf59d3c8924b091fe6ed97568a685a'
  file: contracts/Archetype.sol
  lines:
  - 253
  - 255
  has: affiliateBalance[affiliate] += affiliateWad;
  says: the named affiliate is credited a fee
  for:
  - justification
  - notes
  - what
- id: init
  source: '0xea724d3b05cf59d3c8924b091fe6ed97568a685a'
  file: contracts/Archetype.sol
  line: 163
  has: config = config_;
  says: the whole config, with the affiliate signer, is written in initialize
  for:
  - action
  - evidence-2
  - justification
  - what
- id: who-sends
  source: '0xea724d3b05cf59d3c8924b091fe6ed97568a685a'
  file: contracts/Archetype.sol
  lines:
  - 177
  - 183
  has: mintTo(auth, quantity, msg.sender, affiliate, signature);
  says: 'mint is external: the buyer sends it with the affiliate signature'
  for:
  - what
  - justification
  - notes
- id: clone
  bytecode: '0x745e9f915a8f63fce1051f07d34d14151e4de934'
  has: 363d3d373d3d3d363d73ea724d3b05cf59d3c8924b091fe6ed97568a685a5af4
  says: the address is an EIP-1167 clone of 0xea724d3b05cf59d3c8924b091fe6ed97568a685a
  for:
  - evidence-2
  - what
  - action
- id: cfg
  call: '0x745e9f915a8f63fce1051f07d34d14151e4de934'
  data: '0x79502c55'
  is: '0x000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000001f285dd528cf4cde3081c6d48d9df7a4f8fa938300000000000000000000000055338227f173d4ededae8c0911d01ebb0c8ca56b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004570000000000000000000000000000000000000000000000000000000000000457000000000000000000000000000000000000000000000000000000000000044c00000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000002400000000000000000000000000000000000000000000000000000000000000043697066733a2f2f62616679626569643637787a6e666b7275746b623565717462747277696f677074706b70356e7436646a74687874616a65336c646a786f6c3261612f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000043697066733a2f2f626166796265696372676d7a6e787932646d70326d6c796f6d61336a6d626c796576756a69736e7076376e6a6f627465673764366d326e336d77752f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000b00000000000000000000000000000000000000000000000000000000000007d0'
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
- archetype-1c67d8f0-fixed-signer
---

## What happens

This NFT collection clones Archetype code. A mint that names an affiliate needs that affiliate's address signed by a key written once at setup. If that key's account takes real code, such mints revert: affiliates lose the referral and cannot make it vouch. Mints without an affiliate still work.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0xea724d3b05cf59d3c8924b091fe6ed97568a685a#code) recovers the signature with ECDSA and reverts unless it is the stored affiliate signer.
- [This clone](https://etherscan.io/address/0x745e9f915a8f63fce1051f07d34d14151e4de934#code) delegates to that code; its stored affiliate signer, [0x1f28...9383](https://etherscan.io/address/0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383), has no code.

## Reviewer notes

### Mechanism

EIP-1167 clone of 0xea724d3b05cf59d3c8924b091fe6ed97568a685a (verified), the code of the card archetype-1c67d8f0-fixed-signer. Mints that name an affiliate call validateAffiliate, which recovers the signer of the affiliate address with ECDSA.recover and reverts unless it equals config.affiliateSigner. The config, signer included, is written only by the one-time initialize; no setter writes affiliateSigner and the clone has no upgrade path. At the block config() names signer 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383 (no code, nonce 1). Affiliates send the key's signature and lose the referral when it is refused; they cannot make it vouch and no function called directly replaces it: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 45 bytes
- EIP-1167 clone of 0xea724d3b05cf59d3c8924b091fe6ed97568a685a (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0x3db78767fc98de7ef7fa5ea18c5acaf17fcfc51c
- Sourcify and Routescan for 0x745e9f915a8f63fce1051f07d34d14151e4de934: not verified
- Sourcify for 0xea724d3b05cf59d3c8924b091fe6ed97568a685a: verified, name Archetype
- value at block 26,690,000: 0.01 ETH + 0 priced tokens = $13
- Ruled out: an ERC-1271 or code-first path: validateAffiliate uses plain ECDSA.recover and compares the address.
- Ruled out: a setter for the signer: only initialize writes the config, and it runs once.
- Not read: whether a sale is open at the block, or whose ETH the clone holds.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of archetype-1c67d8f0-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
