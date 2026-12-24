---
id: archetype-fa14dd56-fixed-signer
format: 2
title: "MILADY-moonlight referral mints fail if its fixed affiliate key gets real code"
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the key's account takes real code; nothing replaces the key, and affiliates cannot make it
  vouch.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xfa14dd5649689a3b24fa3fa739a2f8ce822d3fd4"
  name: "Archetype"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfa14dd5649689a3b24fa3fa739a2f8ce822d3fd4#code
  proxy_of: "0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af"
  copies: 1
  family:
  upgradeable: 'no'
  admin: "0x7308387a105abfd0aee18a31e3564cd40cbf44c5"
value:
  usd: 56
  whose: operator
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
  source: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  file: contracts/ArchetypeLogic.sol
  line: 201
  has: if (args.affiliate != address(0)) {
  says: the affiliate signature is checked only when a referrer is named
  for:
  - what
- id: callaff
  source: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  file: contracts/ArchetypeLogic.sol
  line: 207
  has: validateAffiliate(args.affiliate, signature, config.affiliateSigner);
  says: a referral mint checks the signature against the stored affiliate signer
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  file: contracts/ArchetypeLogic.sol
  line: 376
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 378
  - 379
  has: if (signer != affiliateSigner) { revert InvalidSignature();
  says: a referral mint reverts unless the recovered signer is the affiliate signer
  for:
  - evidence-1
  - what
- id: empty
  source: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  file: solady/src/utils/ECDSA.sol
  lines:
  - 33
  - 36
  has: mstore(0x60, 0)
  says: an empty ecrecover return reads as address zero, failing the comparison
  for:
  - what
- id: forwards
  source: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  file: solady/src/utils/ECDSA.sol
  line: 25
  has: gas(), // Amount of gas left for the transaction.
  says: the recovery forwards all gas to ecrecover
  for:
  - what
- id: init
  source: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  file: contracts/Archetype.sol
  line: 91
  has: config = config_;
  says: initialize writes the config, including the affiliate signer
  for:
  - action
  - evidence-2
  - justification
- id: initonce
  source: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  file: contracts/Archetype.sol
  line: 62
  has: ) external initializer {
  says: initialize is guarded by the one-time initializer
  for:
  - action
  - evidence-2
  - justification
- id: nosetter
  selector: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  fn: setAffiliateSigner(address)
  absent: true
  says: the implementation has no setAffiliateSigner function
  for:
  - action
  - justification
- id: noupgrade
  selector: '0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo function
  for:
  - action
  - justification
- id: clone
  bytecode: '0xfa14dd5649689a3b24fa3fa739a2f8ce822d3fd4'
  has: 363d3d373d3d3d363d730113b2a76d1fd70bbdd1f46d20b5a73b7db513af5af4
  says: the address is an EIP-1167 clone of 0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af
  for:
  - upgradeable
  - evidence-2
  - what
  - action
- id: cfg
  call: '0xfa14dd5649689a3b24fa3fa739a2f8ce822d3fd4'
  data: '0x79502c55'
  is: '0x00000000000000000000000000000000000000000000000000000000000001200000000000000000000000001f285dd528cf4cde3081c6d48d9df7a4f8fa93830000000000000000000000007308387a105abfd0aee18a31e3564cd40cbf44c50000000000000000000000000000000000000000000000000000000000002aab0000000000000000000000000000000000000000000000000000000000000f9f000000000000000000000000000000000000000000000000000000000000138800000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000043697066733a2f2f626166796265696432706973377662626b7961377832346666337037356a75367078683467677234716c757678657772377267326d7263326d6f752f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000013880000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000190000000000000000000000000000000000000000000000000000000000001388'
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
- id: refmint
  call: '0xfa14dd5649689a3b24fa3fa739a2f8ce822d3fd4'
  data: '0x4a21a2df0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000083e7322328d902940c490634396860d875e448c200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ffef17f50e72b1c59fe63623d1e100c76bfb6cbc940f8f4276d4c72472de43cd00e42b11de3f7663329cb80f86488c606219ffea63ccd46dbc366817cc1844811b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf977814e90da44bfa03b6295a0616a897441acec'
  value: '500000000000000'
  is: '0x'
  says: "a referral mint with the key's real signature for an affiliate passes: the path is open at the block"
  for: [what, justification, notes]
- id: badsig
  call: '0xfa14dd5649689a3b24fa3fa739a2f8ce822d3fd4'
  data: '0x4a21a2df0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000083e7322328d902940c490634396860d875e448c200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ff0117f50e72b1c59fe63623d1e100c76bfb6cbc940f8f4276d4c72472de43cd00e42b11de3f7663329cb80f86488c606219ffea63ccd46dbc366817cc1844811b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf977814e90da44bfa03b6295a0616a897441acec'
  value: '500000000000000'
  reverts_with: '0x8baa579f'
  says: "the same mint with a changed signature is refused as an invalid signature"
  for: [what, justification]
- id: plain
  call: '0xfa14dd5649689a3b24fa3fa739a2f8ce822d3fd4'
  data: '0x4a21a2df00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf977814e90da44bfa03b6295a0616a897441acec'
  value: '1000000000000000'
  is: '0x'
  says: "a mint that names no affiliate passes without a signature"
  for: [what]
- id: name
  call: '0xfa14dd5649689a3b24fa3fa739a2f8ce822d3fd4'
  fn: name()(string)
  is: "MILADY-moonlight"
  says: "the collection's own name"
  for: [what]
- id: supply
  call: '0xfa14dd5649689a3b24fa3fa739a2f8ce822d3fd4'
  fn: numMinted()(uint256)
  is: 285
  says: 'tokens in existence at the block; the cap is in config()'
  for: [what]
- id: ownerbal
  call: '0xfa14dd5649689a3b24fa3fa739a2f8ce822d3fd4'
  data: '0xbedcf003'
  is: '0x0000000000000000000000000000000000000000000000000075795a1024a000000000000000000000000000000000000000000000000000000686bde473d000'
  says: "the owner's and the platform's unpaid sale proceeds: 0.034903 ETH"
  for: [whose]
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xfa14dd5649689a3b24fa3fa739a2f8ce822d3fd4']
  is: 36740000000000000
  says: 'the clone holds 0.03674 ETH'
  for: [whose]
- id: partnerbal
  call: '0xfa14dd5649689a3b24fa3fa739a2f8ce822d3fd4'
  fn: affiliateBalance(address)(uint128)
  args: ['0xe9191e06eaa1b32997ffafb9a2abbab525518fa8']
  is: 1837000000000000
  says: "the developer vault's fee, unpaid: 0.001837 ETH"
  for: [whose]
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Implementation source read: only initialize writes the signer, no upgrade. A real affiliate signature passes the check at the block; a changed one is refused. The sale is open."
  claims: "3f44e0c44024c1275c27aa351d71b79b78a64be80a5362dafa4b91a6e506a200"
related:
- archetype-9661af23-fixed-signer
---

## What happens

A mint that names an affiliate needs the signature of a key fixed at setup. If that key's account takes real code, such mints revert: affiliates lose their 50% fee, buyers a 50% discount, and neither can make it vouch. Plain mints need none. 285 of 10,923 tokens exist and a public sale is open.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af#code) recovers the signature with ECDSA and reverts unless it is the stored affiliate signer.
- [This clone](https://etherscan.io/address/0xfa14dd5649689a3b24fa3fa739a2f8ce822d3fd4#code) delegates to that code; its stored affiliate signer, [0x1f28...9383](https://etherscan.io/address/0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383), has no code.

## Reviewer notes

### Mechanism

EIP-1167 clone of 0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af (verified), the code of the card archetype-9661af23-fixed-signer. Mints that name an affiliate call validateAffiliate, which recovers the signer of the affiliate address with ECDSA.recover and reverts unless it equals config.affiliateSigner. The config, signer included, is written only by the one-time initialize; no setter writes affiliateSigner and the clone has no upgrade path. At the block config() names signer 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383 (no code, nonce 1). Affiliates send the key's signature and lose the referral when it is refused; they cannot make it vouch and no function called directly replaces it: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 45 bytes
- EIP-1167 clone of 0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af (fixed in the code)
- the clone's target: a DELEGATECALL opcode or an upgrade selector is present; the clone's own code fixes its target and the source has no upgrade function, so upgradeable is no
- owner() at block 26,690,000: 0x7308387a105abfd0aee18a31e3564cd40cbf44c5
- Routescan for 0xfa14dd5649689a3b24fa3fa739a2f8ce822d3fd4: verified, name Archetype
- Sourcify for 0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af: verified, name Archetype
- value at block 26,690,000: 0.04 ETH + 0 priced tokens = $56
- Ruled out: an ERC-1271 or code-first path: validateAffiliate uses plain ECDSA.recover and compares the address.
- Ruled out: a setter for the signer: only initialize writes the config, and it runs once.
- Path: with a real affiliate signature by this key (from transaction 0x43ec9350, which any Archetype clone accepts, since it signs only the affiliate address), a referral mint passes at the block and a changed signature is refused; a plain mint passes with no signature. The owner 0x7308387a (nonce 1199) can open and close lists (setInvite).
- Terms at the block: affiliate fee 50%, affiliate discount 50%; the owner can change both, neither is locked.
- Whose: the clone holds 0.03674 ETH, of which 0.034903 ETH is the owner's and the platform's unpaid proceeds (ownerBalance) and 0.001837 ETH is the developer vault's fee; nothing is left for affiliates.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of archetype-9661af23-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: confirmed by a second reader (#5090), who read the implementation's source and simulated the mints at the block.
