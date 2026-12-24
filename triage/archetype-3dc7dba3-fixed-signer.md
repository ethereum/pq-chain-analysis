---
id: archetype-3dc7dba3-fixed-signer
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
  address: "0x3dc7dba3440a83446df649699d001956e28c778c"
  name: "Archetype"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3dc7dba3440a83446df649699d001956e28c778c#code
  proxy_of: "0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af"
  copies: 1
  family:
  upgradeable:
  admin: "0xe5cce0af110596ed3e44e5abb7cbf9c89c9c26ec"
value:
  usd: 27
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
  bytecode: '0x3dc7dba3440a83446df649699d001956e28c778c'
  has: 363d3d373d3d3d363d730113b2a76d1fd70bbdd1f46d20b5a73b7db513af5af4
  says: the address is an EIP-1167 clone of 0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af
  for:
  - evidence-2
  - what
  - action
- id: cfg
  call: '0x3dc7dba3440a83446df649699d001956e28c778c'
  data: '0x79502c55'
  is: '0x00000000000000000000000000000000000000000000000000000000000001200000000000000000000000001f285dd528cf4cde3081c6d48d9df7a4f8fa93830000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005b0000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000043697066733a2f2f62616679626569663269616461627a7973363637327678343773657a37336d7468676966646a6c3370346b633574716269776f796c7279673673612f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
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
- archetype-9661af23-fixed-signer
---

## What happens

This NFT collection clones Archetype code. A mint that names an affiliate needs that affiliate's address signed by a key written once at setup. If that key's account takes real code, such mints revert: affiliates lose the referral and cannot make it vouch. Mints without an affiliate still work.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af#code) recovers the signature with ECDSA and reverts unless it is the stored affiliate signer.
- [This clone](https://etherscan.io/address/0x3dc7dba3440a83446df649699d001956e28c778c#code) delegates to that code; its stored affiliate signer, [0x1f28...9383](https://etherscan.io/address/0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383), has no code.

## Reviewer notes

### Mechanism

EIP-1167 clone of 0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af (verified), the code of the card archetype-9661af23-fixed-signer. Mints that name an affiliate call validateAffiliate, which recovers the signer of the affiliate address with ECDSA.recover and reverts unless it equals config.affiliateSigner. The config, signer included, is written only by the one-time initialize; no setter writes affiliateSigner and the clone has no upgrade path. At the block config() names signer 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383 (no code, nonce 1). Affiliates send the key's signature and lose the referral when it is refused; they cannot make it vouch and no function called directly replaces it: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 45 bytes
- EIP-1167 clone of 0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af (fixed in the code)
- the clone's target: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,690,000: 0xe5cce0af110596ed3e44e5abb7cbf9c89c9c26ec
- Routescan for 0x3dc7dba3440a83446df649699d001956e28c778c: verified, name Archetype
- Sourcify for 0x0113b2a76d1fd70bbdd1f46d20b5a73b7db513af: verified, name Archetype
- value at block 26,690,000: 0.02 ETH + 0 priced tokens = $27
- Ruled out: an ERC-1271 or code-first path: validateAffiliate uses plain ECDSA.recover and compares the address.
- Ruled out: a setter for the signer: only initialize writes the config, and it runs once.
- Not read: whether a sale is open at the block, or whose ETH the clone holds.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of archetype-9661af23-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
