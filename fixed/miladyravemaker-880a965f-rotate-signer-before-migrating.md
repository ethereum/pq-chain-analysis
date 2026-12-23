---
id: miladyravemaker-880a965f-rotate-signer-before-migrating
format: 2
title: MiladyRave signed mints stop if the signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x880a965fae95f72fe3a3c8e87ed2c9478c8e0a29'
  name: MiladyRaveMaker
  code: verified
  code_url: https://etherscan.io/address/0x880a965fae95f72fe3a3c8e87ed2c9478c8e0a29#code
  copies: 1
  upgradeable: 'no'
  admin: '0x453d2c7d86ae150c18f5486586040f1770059e7d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Replace the signer with setSigner before that key's account moves to real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: recover
  source: '0x880a965fae95f72fe3a3c8e87ed2c9478c8e0a29'
  file: MiladyRaveMaker.sol
  line: 2470
  has: keccak256(abi.encode(msg.sender)).toEthSignedMessageHash().recover(signature) == signer,
  says: the signature over the caller's address is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: gasall
  source: '0x880a965fae95f72fe3a3c8e87ed2c9478c8e0a29'
  file: MiladyRaveMaker.sol
  line: 463
  has: gas(), // Amount of gas left for the transaction.
  says: the recovery forwards all remaining gas
  for:
  - notes
- id: setsigner
  source: '0x880a965fae95f72fe3a3c8e87ed2c9478c8e0a29'
  file: MiladyRaveMaker.sol
  lines:
  - 2527
  - 2530
  has: function setSigner(address value) external onlyOwner {
  says: the owner replaces the signer with any non-zero address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mintsender
  source: '0x880a965fae95f72fe3a3c8e87ed2c9478c8e0a29'
  file: MiladyRaveMaker.sol
  lines:
  - 2400
  - 2409
  has: _mint(msg.sender, quantity);
  says: a signed mint mints tokens to the calling user
  for:
  - what
  - whose
- id: signer
  call: '0x880a965fae95f72fe3a3c8e87ed2c9478c8e0a29'
  fn: signer()(address)
  is: '0xfba4a140865f0e11f0d109a6f4263168eb97c2da'
  says: the stored signer is set
  for:
  - what
- id: signercode
  code: '0xfba4a140865f0e11f0d109a6f4263168eb97c2da'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x880a965fae95f72fe3a3c8e87ed2c9478c8e0a29'
  fn: owner()(address)
  is: '0x453d2c7d86ae150c18f5486586040f1770059e7d'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x453d2c7d86ae150c18f5486586040f1770059e7d'
  min: 373
  says: the owner account has sent transactions and is live
  for:
  - action
  - justification
- id: supply
  call: '0x880a965fae95f72fe3a3c8e87ed2c9478c8e0a29'
  fn: totalSupply()(uint256)
  is: '2500'
  says: 2,500 tokens exist
  for:
  - evidence-2
  - what
- id: maxsupply
  call: '0x880a965fae95f72fe3a3c8e87ed2c9478c8e0a29'
  fn: maxSupply()(uint16)
  is: '2500'
  says: the supply cap is 2,500
  for:
  - evidence-2
  - what
- id: outofstock
  source: '0x880a965fae95f72fe3a3c8e87ed2c9478c8e0a29'
  file: MiladyRaveMaker.sol
  line: 2455
  has: require(_totalMinted() + quantity <= maxSupply, "Out of stock!");
  says: no mint passes once the cap is reached
  for:
  - what
- id: setmax
  source: '0x880a965fae95f72fe3a3c8e87ed2c9478c8e0a29'
  file: MiladyRaveMaker.sol
  lines:
  - 2514
  - 2517
  has: maxSupply = value;
  says: the owner can change the cap while it is not locked
  for:
  - evidence-2
- id: maxlocked
  call: '0x880a965fae95f72fe3a3c8e87ed2c9478c8e0a29'
  fn: maxSupplyLocked()(bool)
  is: 'false'
  says: the cap is not locked
  for:
  - evidence-2
- id: paused
  call: '0x880a965fae95f72fe3a3c8e87ed2c9478c8e0a29'
  fn: paused()(bool)
  is: 'false'
  says: the mint is not paused
  for:
  - notes
- id: pubprice
  call: '0x880a965fae95f72fe3a3c8e87ed2c9478c8e0a29'
  fn: publicPrice()(uint256)
  is: '0'
  says: the public price is zero
  for:
  - what
- id: milprice
  call: '0x880a965fae95f72fe3a3c8e87ed2c9478c8e0a29'
  fn: miladyPrice()(uint256)
  is: '0'
  says: the allowlist price is zero
  for:
  - what
- id: publicmint
  source: '0x880a965fae95f72fe3a3c8e87ed2c9478c8e0a29'
  file: MiladyRaveMaker.sol
  lines:
  - 2390
  - 2398
  has: requireExactPayment(_publicPriceUnits, quantity)
  says: the public mint takes no signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-880a965f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: direct-path / what-1: the card omits that publicMint mints without any signature at publicPrice,
    which is 0 like the allowlist price; it should say that at current settings the same mint stays open without
    the signer, so only the per-address giveaway flag depends on it (the card was edited after this answer)'
- who: reader-78, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (migration notice). Refuter objection direct-path/what-1 adopted:
    the card now says publicMint needs no signature and both prices are zero, so only the giveaway depends on the
    signer.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; one stored signer replaceable by a live owner, a migration notice at INFORMATIONAL; the unsigned public mint is stated."
  claims: "8411e6d301d34e80d8bd2aa433c780f9805309293df3bda3829fb560ad096373"
related: []
---

## What happens

Allowlist mints and giveaways need a stored signer key's signature of the caller. All 2,500 tokens are minted; both prices are zero, so unsigned publicMint gives the same mint and only the giveaway needs the signer. If the signer takes real code, signed mints fail until the owner replaces it.

## Evidence

- [requireSignature](https://etherscan.io/address/0x880a965fae95f72fe3a3c8e87ed2c9478c8e0a29#code) recovers who signed the caller's address and compares it with the stored signer; setSigner (owner only) replaces it.
- [Contract state](https://etherscan.io/address/0x880a965fae95f72fe3a3c8e87ed2c9478c8e0a29#readContract): totalSupply equals maxSupply (2,500); the owner can still raise maxSupply, which is not locked.

## Reviewer notes

### Mechanism

miladyMint and claimGiveaway use the requireSignature modifier (line 2470): it hashes abi.encode(msg.sender) as an Ethereum signed message, recovers the signer with Solady's ECDSA.recover (which forwards all remaining gas to the precompile, line 463) and requires it to equal the stored signer. The signer at the block is 0xfba4a140865f0e11f0d109a6f4263168eb97c2da, an account with no code and nonce 0. setSigner (lines 2527-2530, onlyOwner) replaces it with any non-zero address. The owner is 0x453d2c7d86ae150c18f5486586040f1770059e7d, an account with no code and nonce 373, so it is live. At the block the mint is not paused, totalSupply equals maxSupply (2,500), so requireMintable (line 2455) refuses every mint; maxSupply is not locked, so setMaxSupply can reopen minting. publicMint needs no signature, and publicPrice and miladyPrice are both zero at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover passes gas() to the precompile (line 463), so EIP-8151's higher cost breaks nothing by itself.
- Ruled out: an ERC-1271 path for a signer with code: requireSignature has none (line 2470).
- Ruled out: the path closed for good: the mint is sold out at the block, but maxSupplyLocked is false and the owner (nonce 373) can raise maxSupply with setMaxSupply and keep minting open.
- Ruled out: the key unset: signer() returns a non-zero account without code at the block.
- Ruled out: the recent 90-day transactions to this address: the three latest traced recovered nothing here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
