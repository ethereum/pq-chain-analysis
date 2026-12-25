---
id: archetype-b2619d1a-fixed-signer
format: 2
title: "Pixelady Maker: Radbro referral mints fail if its affiliate key gets real code"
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
  address: "0xb2619d1aed8390af6d7056b0d312557d3d4d419a"
  name: "Archetype"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb2619d1aed8390af6d7056b0d312557d3d4d419a#code
  proxy_of: "0xf657758befd6d8c054ccb824ecd74f39cc96f042"
  copies: 1
  family:
  upgradeable: 'no'
  admin: "0xfee5b1baac86e15815ccd6ac891fe8ba1b90b7fd"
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
- id: who-sends
  source: '0xf657758befd6d8c054ccb824ecd74f39cc96f042'
  file: contracts/Archetype.sol
  lines:
  - 194
  - 199
  has: ) external payable {
  says: 'mint is external: the buyer sends it with the affiliate signature'
  for:
  - what
  - justification
  - notes
- id: clone
  bytecode: '0xb2619d1aed8390af6d7056b0d312557d3d4d419a'
  has: 363d3d373d3d3d363d73f657758befd6d8c054ccb824ecd74f39cc96f0425af4
  says: the address is an EIP-1167 clone of 0xf657758befd6d8c054ccb824ecd74f39cc96f042
  for:
  - upgradeable
  - evidence-2
  - what
  - action
- id: cfg
  call: '0xb2619d1aed8390af6d7056b0d312557d3d4d419a'
  data: '0x79502c55'
  is: '0x00000000000000000000000000000000000000000000000000000000000001400000000000000000000000001f285dd528cf4cde3081c6d48d9df7a4f8fa93830000000000000000000000006f2002330c98ffaa62e2b5a88de83531247a4183000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000640000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000043697066733a2f2f626166796265696378746778623763366c6d656d6c796e6e6c7763366c76636d6e6f637664686e736b766c3237346379356f6f6f616e76377436792f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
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
  call: '0xb2619d1aed8390af6d7056b0d312557d3d4d419a'
  data: '0x4a21a2df0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000083e7322328d902940c490634396860d875e448c200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ffef17f50e72b1c59fe63623d1e100c76bfb6cbc940f8f4276d4c72472de43cd00e42b11de3f7663329cb80f86488c606219ffea63ccd46dbc366817cc1844811b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf977814e90da44bfa03b6295a0616a897441acec'
  reverts_with: '0xeb560756'
  says: "a referral mint with the key's real signature for an affiliate passes the signature check and stops only later: this public list is not open"
  for: [what, justification, notes]
- id: badsig
  call: '0xb2619d1aed8390af6d7056b0d312557d3d4d419a'
  data: '0x4a21a2df0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000083e7322328d902940c490634396860d875e448c200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ff0117f50e72b1c59fe63623d1e100c76bfb6cbc940f8f4276d4c72472de43cd00e42b11de3f7663329cb80f86488c606219ffea63ccd46dbc366817cc1844811b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf977814e90da44bfa03b6295a0616a897441acec'
  reverts_with: '0x8baa579f'
  says: "the same mint with a changed signature is refused as an invalid signature"
  for: [what, justification]
- id: plain
  call: '0xb2619d1aed8390af6d7056b0d312557d3d4d419a'
  data: '0x4a21a2df00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf977814e90da44bfa03b6295a0616a897441acec'
  reverts_with: '0xeb560756'
  says: "a mint that names no affiliate needs no signature: it stops at the same later point"
  for: [what]
- id: raise
  call: '0xb2619d1aed8390af6d7056b0d312557d3d4d419a'
  data: '0x400e3db9000000000000000000000000000000000000000000000000000000000000006500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000007666f726576657200000000000000000000000000000000000000000000000000'
  from: '0xfee5b1baac86e15815ccd6ac891fe8ba1b90b7fd'
  is: '0x'
  says: "the owner can raise the supply cap"
  for: [what, notes]
- id: reopen
  call: '0xb2619d1aed8390af6d7056b0d312557d3d4d419a'
  data: '0xe676f5a1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0xfee5b1baac86e15815ccd6ac891fe8ba1b90b7fd'
  is: '0x'
  says: "the owner can open a public list"
  for: [what, notes]
- id: name
  call: '0xb2619d1aed8390af6d7056b0d312557d3d4d419a'
  fn: name()(string)
  is: "Pixelady Maker: Radbro"
  says: "the collection's own name"
  for: [what]
- id: supply
  call: '0xb2619d1aed8390af6d7056b0d312557d3d4d419a'
  fn: totalSupply()(uint256)
  is: 100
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
  note: "tools/verify_card.py, another model, from --prepare: Implementation source read: only initialize writes the signer, no upgrade. A real affiliate signature passes the check at the block; a changed one is refused. Sold out; the owner can reopen."
  claims: "f84d1027800c3c084f44b954b85792533d387f439a42b9e538fcae6369acacf2"
related:
- archetype-1629da08-fixed-signer
---

## What happens

A mint that names an affiliate needs the signature of a key fixed at setup. If that key's account takes real code, such mints revert: affiliates lose the referral (its fee is 0 today) and cannot make it vouch. Plain mints need none. All 100 tokens are minted; the owner can resume minting.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0xf657758befd6d8c054ccb824ecd74f39cc96f042#code) recovers the signature with ECDSA and reverts unless it is the stored affiliate signer.
- [This clone](https://etherscan.io/address/0xb2619d1aed8390af6d7056b0d312557d3d4d419a#code) delegates to that code; its stored affiliate signer, [0x1f28...9383](https://etherscan.io/address/0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383), has no code.

## Reviewer notes

### Mechanism

EIP-1167 clone of 0xf657758befd6d8c054ccb824ecd74f39cc96f042 (verified), the code of the card archetype-1629da08-fixed-signer. Mints that name an affiliate call validateAffiliate, which recovers the signer of the affiliate address with ECDSA.recover and reverts unless it equals config.affiliateSigner. The config, signer included, is written only by the one-time initialize; no setter writes affiliateSigner and the clone has no upgrade path. At the block config() names signer 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383 (no code, nonce 1). Affiliates send the key's signature and lose the referral when it is refused; they cannot make it vouch and no function called directly replaces it: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 45 bytes
- EIP-1167 clone of 0xf657758befd6d8c054ccb824ecd74f39cc96f042 (fixed in the code)
- the clone's target: a DELEGATECALL opcode or an upgrade selector is present; the clone's own code fixes its target and the source has no upgrade function, so upgradeable is no
- owner() at block 26,690,000: 0xfee5b1baac86e15815ccd6ac891fe8ba1b90b7fd
- Routescan for 0xb2619d1aed8390af6d7056b0d312557d3d4d419a: verified, name Archetype
- Sourcify for 0xf657758befd6d8c054ccb824ecd74f39cc96f042: verified, name Archetype
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an ERC-1271 or code-first path: validateAffiliate uses plain ECDSA.recover and compares the address.
- Ruled out: a setter for the signer: only initialize writes the config, and it runs once.
- Path: a referral mint with a real affiliate signature by this key (from transaction 0x43ec9350, which any Archetype clone accepts, since it signs only the affiliate address) passes the signature check and stops later at MintingPaused, as a plain mint does; a changed signature is refused first. The owner 0xfee5b1ba (nonce 154) can raise the cap (setMaxSupply is not locked) and open lists (setInvite).
- Terms at the block: affiliate fee 0%, affiliate discount 0%; the owner can change both, neither is locked.
- Whose: the clone holds nothing at the block, so whose stays empty.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of archetype-1629da08-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: confirmed by a second reader (#5090), who read the implementation's source and simulated the mints at the block.
