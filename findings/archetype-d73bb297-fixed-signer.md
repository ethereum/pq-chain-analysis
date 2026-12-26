---
id: archetype-d73bb297-fixed-signer
format: 2
title: "REMILIA CAT referral mints fail if its fixed affiliate key gets real code"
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
  address: "0xd73bb29704cc0db4fcbe0864f8c7eb57a18b7433"
  name: "Archetype"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd73bb29704cc0db4fcbe0864f8c7eb57a18b7433#code
  proxy_of: "0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15"
  copies: 1
  family:
  upgradeable: 'no'
  admin: "0x06afaf0af035d16fc58cd1a360d1b1fb38b9f6f7"
value:
  usd: 47
  whose: users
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
  has: "if (signer != affiliateSigner) { revert InvalidSignature();"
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
  bytecode: '0xd73bb29704cc0db4fcbe0864f8c7eb57a18b7433'
  has: 363d3d373d3d3d363d73e3aceb398937126cd8bcebbbcfc0b5a08742ab155af4
  says: the address is an EIP-1167 clone of 0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15
  for:
  - upgradeable
  - evidence-2
  - what
  - action
- id: cfg
  call: '0xd73bb29704cc0db4fcbe0864f8c7eb57a18b7433'
  data: '0x79502c55'
  is: '0x00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000001f285dd528cf4cde3081c6d48d9df7a4f8fa93830000000000000000000000000000000000000000000000000000000000000d05000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000043697066733a2f2f6261667962656964326c637a34346963787a32747973783778636165756f6b376d6337666a777668376437656f666e6c32686f776e3537707068342f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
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
  call: '0xd73bb29704cc0db4fcbe0864f8c7eb57a18b7433'
  data: '0x4a21a2df0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000083e7322328d902940c490634396860d875e448c200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ffef17f50e72b1c59fe63623d1e100c76bfb6cbc940f8f4276d4c72472de43cd00e42b11de3f7663329cb80f86488c606219ffea63ccd46dbc366817cc1844811b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf977814e90da44bfa03b6295a0616a897441acec'
  reverts_with: '0x8a164f63'
  says: "a referral mint with the key's real signature for an affiliate passes the signature check and stops only at the cap: every token is minted"
  for: [what, justification, notes]
- id: badsig
  call: '0xd73bb29704cc0db4fcbe0864f8c7eb57a18b7433'
  data: '0x4a21a2df0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000083e7322328d902940c490634396860d875e448c200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ff0117f50e72b1c59fe63623d1e100c76bfb6cbc940f8f4276d4c72472de43cd00e42b11de3f7663329cb80f86488c606219ffea63ccd46dbc366817cc1844811b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf977814e90da44bfa03b6295a0616a897441acec'
  reverts_with: '0x8baa579f'
  says: "the same mint with a changed signature is refused as an invalid signature"
  for: [what, justification]
- id: plain
  call: '0xd73bb29704cc0db4fcbe0864f8c7eb57a18b7433'
  data: '0x4a21a2df00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf977814e90da44bfa03b6295a0616a897441acec'
  reverts_with: '0x8a164f63'
  says: "a mint that names no affiliate needs no signature: it stops at the same later point"
  for: [what]
- id: raise
  call: '0xd73bb29704cc0db4fcbe0864f8c7eb57a18b7433'
  data: '0x400e3db90000000000000000000000000000000000000000000000000000000000000d0600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000007666f726576657200000000000000000000000000000000000000000000000000'
  from: '0x06afaf0af035d16fc58cd1a360d1b1fb38b9f6f7'
  is: '0x'
  says: "the owner can raise the supply cap"
  for: [what, notes]
- id: name
  call: '0xd73bb29704cc0db4fcbe0864f8c7eb57a18b7433'
  fn: name()(string)
  is: "REMILIA CAT"
  says: "the collection's own name"
  for: [what]
- id: supply
  call: '0xd73bb29704cc0db4fcbe0864f8c7eb57a18b7433'
  fn: totalSupply()(uint256)
  is: 3333
  says: 'tokens in existence at the block; the cap is in config()'
  for: [what]
- id: ownerbal
  call: '0xd73bb29704cc0db4fcbe0864f8c7eb57a18b7433'
  data: '0xbedcf003'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: "the owner's and the platform's unpaid sale proceeds: 0 ETH"
  for: [whose]
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xd73bb29704cc0db4fcbe0864f8c7eb57a18b7433']
  is: 31080000000000000
  says: 'the clone holds 0.03108 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: Implementation source read: only initialize writes the signer, no upgrade. A real affiliate signature passes the check at the block; a changed one is refused. Sold out; the owner can raise the cap."
  claims: "286934b14dd3cbe2b764c2813935c5bb36eb959a275e1541684510c8b45599bd"
related:
- archetype-0511ab09-fixed-signer
---

## What happens

An NFT mint that names an affiliate needs the signature of a key fixed at setup. If that key's account takes real code, such mints revert: affiliates lose their 10% fee and cannot make it vouch. Mints that name nobody need no signature. All 3,333 tokens are minted; the owner can raise the cap.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15#code) recovers the signature with ECDSA and reverts unless it is the stored affiliate signer.
- [This clone](https://etherscan.io/address/0xd73bb29704cc0db4fcbe0864f8c7eb57a18b7433#code) delegates to that code; its stored affiliate signer, [0x1f28...9383](https://etherscan.io/address/0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383), has no code.

## Reviewer notes

### Mechanism

EIP-1167 clone of 0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15 (verified), the code of the card archetype-0511ab09-fixed-signer. Mints that name an affiliate call validateAffiliate, which recovers the signer of the affiliate address with ECDSA.recover and reverts unless it equals config.affiliateSigner. The config, signer included, is written only by the one-time initialize; no setter writes affiliateSigner and the clone has no upgrade path. At the block config() names signer 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383 (no code, nonce 1). Affiliates send the key's signature and lose the referral when it is refused; they cannot make it vouch and no function called directly replaces it: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 45 bytes
- EIP-1167 clone of 0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15 (fixed in the code)
- the clone's target: a DELEGATECALL opcode or an upgrade selector is present; the clone's own code fixes its target and the source has no upgrade function, so upgradeable is no
- owner() at block 26,690,000: 0x06afaf0af035d16fc58cd1a360d1b1fb38b9f6f7
- Routescan for 0xd73bb29704cc0db4fcbe0864f8c7eb57a18b7433: verified, name Archetype
- Sourcify for 0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15: verified, name Archetype
- value at block 26,690,000: 0.03 ETH + 0 priced tokens = $47
- Ruled out: an ERC-1271 or code-first path: validateAffiliate uses plain ECDSA.recover and compares the address.
- Ruled out: a setter for the signer: only initialize writes the config, and it runs once.
- Path: a referral mint with a real affiliate signature by this key (from transaction 0x43ec9350, which any Archetype clone accepts, since it signs only the affiliate address) passes the signature check and stops later at MaxSupplyExceeded, as a plain mint does; a changed signature is refused first. The owner 0x06afaf0a (nonce 100) can raise the cap (setMaxSupply is not locked).
- Terms at the block: affiliate fee 10%, affiliate discount 0%; the owner can change both, neither is locked.
- Whose: the clone holds 0.03108 ETH, of which 0 ETH is the owner's and the platform's unpaid proceeds (ownerBalance); the rest is credited to affiliates.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of archetype-0511ab09-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: confirmed by a second reader (#5090), who read the implementation's source and simulated the mints at the block.
