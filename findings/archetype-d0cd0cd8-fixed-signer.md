---
id: archetype-d0cd0cd8-fixed-signer
format: 2
title: "BRG Music Group referral mints fail if its fixed affiliate key gets real code"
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
  address: "0xd0cd0cd8f2d13fa44c19019ec5ec89d4cf0f54eb"
  name: "Archetype"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd0cd0cd8f2d13fa44c19019ec5ec89d4cf0f54eb#code
  proxy_of: "0x4a92f3f55e1eb33c01f04d98457297fc161621f6"
  copies: 1
  family:
  upgradeable: 'no'
  admin: "0xdcbb41e224850ecb4790faced2e3101b0b7a6c74"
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
- id: aff
  source: '0x4a92f3f55e1eb33c01f04d98457297fc161621f6'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 388
  - 401
  has: if (signer != affiliateSigner) {
  says: the recovered signer must be the stored affiliate signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: call
  source: '0x4a92f3f55e1eb33c01f04d98457297fc161621f6'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 191
  - 198
  has: if (args.affiliate != address(0)) {
  says: the check runs only when an affiliate is named
  for:
  - justification
  - what
- id: init
  source: '0x4a92f3f55e1eb33c01f04d98457297fc161621f6'
  file: contracts/Archetype.sol
  lines:
  - 61
  - 99
  has: config = config_;
  says: the one-time setup writes the configuration, the signer included
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md'
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same transaction
  for:
  - justification
  - what
- id: clone
  bytecode: '0xd0cd0cd8f2d13fa44c19019ec5ec89d4cf0f54eb'
  has: 363d3d373d3d3d363d734a92f3f55e1eb33c01f04d98457297fc161621f65af4
  says: the address is an EIP-1167 clone of 0x4a92f3f55e1eb33c01f04d98457297fc161621f6
  for:
  - upgradeable
  - evidence-2
  - what
  - action
- id: cfg
  call: '0xd0cd0cd8f2d13fa44c19019ec5ec89d4cf0f54eb'
  data: '0x79502c55'
  is: '0x00000000000000000000000000000000000000000000000000000000000001200000000000000000000000001f285dd528cf4cde3081c6d48d9df7a4f8fa9383000000000000000000000000dcbb41e224850ecb4790faced2e3101b0b7a6c74000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff0000000000000000000000000000000000000000000000000000000000000bb800000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000043697066733a2f2f626166796265696277766b77797176797a7577777876727668377a67376974336937676e36376e347763727172663461696574727064636934786d2f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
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
  call: '0xd0cd0cd8f2d13fa44c19019ec5ec89d4cf0f54eb'
  data: '0x1fff79b000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000083e7322328d902940c490634396860d875e448c200000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ffef17f50e72b1c59fe63623d1e100c76bfb6cbc940f8f4276d4c72472de43cd00e42b11de3f7663329cb80f86488c606219ffea63ccd46dbc366817cc1844811b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf977814e90da44bfa03b6295a0616a897441acec'
  reverts_with: '0x8a164f63'
  says: "a referral mint with the key's real signature for an affiliate passes the signature check and stops only at the cap: every token is minted"
  for: [what, justification, notes]
- id: badsig
  call: '0xd0cd0cd8f2d13fa44c19019ec5ec89d4cf0f54eb'
  data: '0x1fff79b000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000083e7322328d902940c490634396860d875e448c200000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ff0117f50e72b1c59fe63623d1e100c76bfb6cbc940f8f4276d4c72472de43cd00e42b11de3f7663329cb80f86488c606219ffea63ccd46dbc366817cc1844811b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf977814e90da44bfa03b6295a0616a897441acec'
  reverts_with: '0x8baa579f'
  says: "the same mint with a changed signature is refused as an invalid signature"
  for: [what, justification]
- id: plain
  call: '0xd0cd0cd8f2d13fa44c19019ec5ec89d4cf0f54eb'
  data: '0x1fff79b000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf977814e90da44bfa03b6295a0616a897441acec'
  reverts_with: '0x8a164f63'
  says: "a mint that names no affiliate needs no signature: it stops at the same later point"
  for: [what]
- id: raise
  call: '0xd0cd0cd8f2d13fa44c19019ec5ec89d4cf0f54eb'
  data: '0xb2938bd400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001bd0000000000000000000000000000000000000000000000000000000000000007666f726576657200000000000000000000000000000000000000000000000000'
  from: '0xdcbb41e224850ecb4790faced2e3101b0b7a6c74'
  is: '0x'
  says: "the owner can raise the supply cap"
  for: [what, notes]
- id: name
  call: '0xd0cd0cd8f2d13fa44c19019ec5ec89d4cf0f54eb'
  fn: name()(string)
  is: "BRG Music Group"
  says: "the collection's own name"
  for: [what]
- id: supply
  call: '0xd0cd0cd8f2d13fa44c19019ec5ec89d4cf0f54eb'
  fn: totalSupply()(uint256)
  is: 444
  says: 'editions in existence at the block'
  for: [what]
- id: cap
  call: '0xd0cd0cd8f2d13fa44c19019ec5ec89d4cf0f54eb'
  fn: maxSupply()(uint32[])
  is: [444]
  says: 'the supply cap of each edition'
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
  note: "tools/verify_card.py, another model, from --prepare: Implementation source read: only initialize writes the signer, no upgrade. A real affiliate signature passes the check at the block; a changed one is refused. Sold out; the owner can raise the cap."
  claims: "e19cd7deba2fd5ad9681ede21d2940f3cca495ea99ed44c6441ae057cbaf8816"
related:
- archetype-d9b02d64-fixed-signer
---

## What happens

An NFT mint that names an affiliate needs the signature of a key fixed at setup. If that key's account takes real code, such mints revert: affiliates lose their 30% fee and cannot make it vouch. Mints that name nobody need no signature. All 444 editions are minted; the owner can raise the cap.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0x4a92f3f55e1eb33c01f04d98457297fc161621f6#code) recovers the signature with ECDSA and reverts unless it is the stored affiliate signer.
- [This clone](https://etherscan.io/address/0xd0cd0cd8f2d13fa44c19019ec5ec89d4cf0f54eb#code) delegates to that code; its stored affiliate signer, [0x1f28...9383](https://etherscan.io/address/0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383), has no code.

## Reviewer notes

### Mechanism

EIP-1167 clone of 0x4a92f3f55e1eb33c01f04d98457297fc161621f6 (verified), the code of the card archetype-d9b02d64-fixed-signer. Mints that name an affiliate call validateAffiliate, which recovers the signer of the affiliate address with ECDSA.recover and reverts unless it equals config.affiliateSigner. The config, signer included, is written only by the one-time initialize; no setter writes affiliateSigner and the clone has no upgrade path. At the block config() names signer 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383 (no code, nonce 1). Affiliates send the key's signature and lose the referral when it is refused; they cannot make it vouch and no function called directly replaces it: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 45 bytes
- EIP-1167 clone of 0x4a92f3f55e1eb33c01f04d98457297fc161621f6 (fixed in the code)
- the clone's target: a DELEGATECALL opcode or an upgrade selector is present; the clone's own code fixes its target and the source has no upgrade function, so upgradeable is no
- owner() at block 26,690,000: 0xdcbb41e224850ecb4790faced2e3101b0b7a6c74
- Sourcify and Routescan for 0xd0cd0cd8f2d13fa44c19019ec5ec89d4cf0f54eb: not verified
- Sourcify for 0x4a92f3f55e1eb33c01f04d98457297fc161621f6: verified, name Archetype
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an ERC-1271 or code-first path: validateAffiliate uses plain ECDSA.recover and compares the address.
- Ruled out: a setter for the signer: only initialize writes the config, and it runs once.
- Path: a referral mint with a real affiliate signature by this key (from transaction 0x43ec9350, which any Archetype clone accepts, since it signs only the affiliate address) passes the signature check and stops later at MaxSupplyExceeded, as a plain mint does; a changed signature is refused first. The owner 0xdcbb41e2 (nonce 1287) can raise the cap (setMaxSupply is not locked).
- Terms at the block: affiliate fee 30%, affiliate discount 0%; the owner can change both, neither is locked.
- Whose: the clone holds nothing at the block, so whose stays empty.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of archetype-d9b02d64-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: confirmed by a second reader (#5090), who read the implementation's source and simulated the mints at the block.
