---
id: archetype-4d84b94d-fixed-signer
format: 2
title: "RadLibs referral mints fail if its fixed affiliate key gets real code"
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
  address: "0x4d84b94d74711785248ba8f6a3c83725c5e7cd09"
  name: "Archetype"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4d84b94d74711785248ba8f6a3c83725c5e7cd09#code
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
  bytecode: '0x4d84b94d74711785248ba8f6a3c83725c5e7cd09'
  has: 363d3d373d3d3d363d7396aca437dadcfd7cb0242254c9f87f1896674a1f5af4
  says: the address is an EIP-1167 clone of 0x96aca437dadcfd7cb0242254c9f87f1896674a1f
  for:
  - upgradeable
  - evidence-2
  - what
  - action
- id: cfg
  call: '0x4d84b94d74711785248ba8f6a3c83725c5e7cd09'
  data: '0x79502c55'
  is: '0x00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000001f285dd528cf4cde3081c6d48d9df7a4f8fa938300000000000000000000000000000000000000000000000000000000000013880000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000000012f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002268747470733a2f2f7365727665722e7261646c6962736e66742e636f6d2f4e46542f000000000000000000000000000000000000000000000000000000000000'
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
  call: '0x4d84b94d74711785248ba8f6a3c83725c5e7cd09'
  data: '0x4a21a2df0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000083e7322328d902940c490634396860d875e448c200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ffef17f50e72b1c59fe63623d1e100c76bfb6cbc940f8f4276d4c72472de43cd00e42b11de3f7663329cb80f86488c606219ffea63ccd46dbc366817cc1844811b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf977814e90da44bfa03b6295a0616a897441acec'
  value: '8000000000000000'
  is: '0x'
  says: "a referral mint with the key's real signature for an affiliate passes: the path is open at the block"
  for: [what, justification, notes]
- id: badsig
  call: '0x4d84b94d74711785248ba8f6a3c83725c5e7cd09'
  data: '0x4a21a2df0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000083e7322328d902940c490634396860d875e448c200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ff0117f50e72b1c59fe63623d1e100c76bfb6cbc940f8f4276d4c72472de43cd00e42b11de3f7663329cb80f86488c606219ffea63ccd46dbc366817cc1844811b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf977814e90da44bfa03b6295a0616a897441acec'
  value: '8000000000000000'
  reverts_with: '0x8baa579f'
  says: "the same mint with a changed signature is refused as an invalid signature"
  for: [what, justification]
- id: plain
  call: '0x4d84b94d74711785248ba8f6a3c83725c5e7cd09'
  data: '0x4a21a2df00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf977814e90da44bfa03b6295a0616a897441acec'
  value: '8000000000000000'
  is: '0x'
  says: "a mint that names no affiliate passes without a signature"
  for: [what]
- id: name
  call: '0x4d84b94d74711785248ba8f6a3c83725c5e7cd09'
  fn: name()(string)
  is: "RadLibs"
  says: "the collection's own name"
  for: [what]
- id: supply
  call: '0x4d84b94d74711785248ba8f6a3c83725c5e7cd09'
  fn: totalSupply()(uint256)
  is: 760
  says: 'tokens in existence at the block; the cap is in config()'
  for: [what]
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
  claims: "5bbbc2ac5121633aa68de24f429395a4d26275cc017ffa5ca2334d85c49a6694"
related:
- archetype-24218f73-fixed-signer
---

## What happens

A mint that names an affiliate needs the signature of a key fixed at setup. If that key's account takes real code, such mints revert: affiliates lose the referral (its fee is fixed at 0) and cannot make it vouch. Plain mints need none. 760 of 5,000 tokens exist and a public sale is open.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0x96aca437dadcfd7cb0242254c9f87f1896674a1f#code) recovers the signature with ECDSA and reverts unless it is the stored affiliate signer.
- [This clone](https://etherscan.io/address/0x4d84b94d74711785248ba8f6a3c83725c5e7cd09#code) delegates to that code; its stored affiliate signer, [0x1f28...9383](https://etherscan.io/address/0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383), has no code.

## Reviewer notes

### Mechanism

EIP-1167 clone of 0x96aca437dadcfd7cb0242254c9f87f1896674a1f (verified), the code of the card archetype-24218f73-fixed-signer. Mints that name an affiliate call validateAffiliate, which recovers the signer of the affiliate address with ECDSA.recover and reverts unless it equals config.affiliateSigner. The config, signer included, is written only by the one-time initialize; no setter writes affiliateSigner and the clone has no upgrade path. At the block config() names signer 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383 (no code, nonce 1). Affiliates send the key's signature and lose the referral when it is refused; they cannot make it vouch and no function called directly replaces it: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 45 bytes
- EIP-1167 clone of 0x96aca437dadcfd7cb0242254c9f87f1896674a1f (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0xf339d6b131ffce3efd11d97e5a50e14a9c238e0e
- Sourcify and Routescan for 0x4d84b94d74711785248ba8f6a3c83725c5e7cd09: not verified
- Sourcify for 0x96aca437dadcfd7cb0242254c9f87f1896674a1f: verified, name Archetype
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an ERC-1271 or code-first path: validateAffiliate uses plain ECDSA.recover and compares the address.
- Ruled out: a setter for the signer: only initialize writes the config, and it runs once.
- Path: with a real affiliate signature by this key (from transaction 0x43ec9350, which any Archetype clone accepts, since it signs only the affiliate address), a referral mint passes at the block and a changed signature is refused; a plain mint passes with no signature. The owner 0xf339d6b1 (nonce 461) can open and close lists (setInvite).
- Terms at the block: affiliate fee 0%, with no setter and no affiliate discount: a referral brings nobody money here, now or later.
- Whose: the clone holds nothing at the block, so whose stays empty.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of archetype-24218f73-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: confirmed by a second reader (#5090), who read the implementation's source and simulated the mints at the block.
