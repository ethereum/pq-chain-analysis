---
id: contract-e07412bd-rotate-signer-before-migrating
format: 2
title: "Whitelist mints stop if the voucher signer's key takes real code"
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the voucher signer's account takes real code; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe07412bd08d03553345ed0831b4d3aff62f43c1a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe07412bd08d03553345ed0831b4d3aff62f43c1a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xaeacc629afd2f18a83dcb68fa97463e2ffa7839f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh voucher signer with setVoucherSigner before the current signer key's account takes real code."
evidence_level: bytecode
checks:
- id: mint-selector
  bytecode: "0xe07412bd08d03553345ed0831b4d3aff62f43c1a"
  has: f9848cf2
  says: the code implements mintWhitelist, the voucher path's entry
  for: [what, evidence-1]
- id: no-1271
  bytecode: "0xe07412bd08d03553345ed0831b4d3aff62f43c1a"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the signer's account is never asked
  for: [what, evidence-1]
- id: no-1271-legacy
  bytecode: "0xe07412bd08d03553345ed0831b4d3aff62f43c1a"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what, evidence-1]
- id: minted
  call: "0xe07412bd08d03553345ed0831b4d3aff62f43c1a"
  fn: totalMinted()(uint256)
  is: 1
  says: one token is minted at the block
  for: [what]
- id: supply
  call: "0xe07412bd08d03553345ed0831b4d3aff62f43c1a"
  fn: MAX_SUPPLY()(uint256)
  is: 3333
  says: the sale's cap is 3,333, so the whitelist mint is live
  for: [what]
- id: signer-key
  call: "0xe07412bd08d03553345ed0831b4d3aff62f43c1a"
  fn: voucherSigner()(address)
  is: "0xe1d04a10cc79bbebd88fffeac6fd94b44edd00de"
  says: the stored voucher signer at the block
  for: [what, evidence-2]
- id: signer-plain
  code: "0xe1d04a10cc79bbebd88fffeac6fd94b44edd00de"
  is: empty
  says: the voucher signer's account holds no code, so ecrecover answers for it today
  for: [what]
- id: setter-selector
  bytecode: "0xe07412bd08d03553345ed0831b4d3aff62f43c1a"
  has: af6e40d0
  says: the code implements setVoucherSigner
  for: [action, evidence-2, justification]
- id: owner
  call: "0xe07412bd08d03553345ed0831b4d3aff62f43c1a"
  fn: owner()(address)
  is: "0xaeacc629afd2f18a83dcb68fa97463e2ffa7839f"
  says: the owner who alone can set a fresh signer
  for: [action, justification]
sources:
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "skylenet:T-01a261d8-cdfb-7694-8f39-e9ea814d49bd"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check at the block: the mint and setter selectors, no ERC-1271 selector, one mint of 3,333 and the plain-key voucher signer all read as the card states."
  claims: "a2c28bb230e27993fb1f4b53607d443fa639824cc07a91ff70c9327764873c9f"
related: []
---

## What happens

This NFT sale mints whitelist tokens only with a voucher signed by its voucher signer key, recovered with ECDSA. The mint is live at the block: the signer is a plain key and one of 3,333 tokens is minted. If that key's account takes real code, whitelist mints stop until the owner sets another.

## Evidence

- [The code](https://etherscan.io/address/0xe07412bd08d03553345ed0831b4d3aff62f43c1a#code) STATICCALLs precompile 1 at offset 0x57c1 and requires the recovered voucher signer to equal the stored signer in slot 0x1a (compared at 0x48db).
- [The contract](https://etherscan.io/address/0xe07412bd08d03553345ed0831b4d3aff62f43c1a#readContract) names its voucher signer, a plain key, and an owner who alone can replace it.

## Reviewer notes

### Mechanism

The code is unverified. mintWhitelist (0xf9848cf2) and mintWhitelistNative (0x33ac13ac) build an EIP-712 voucher digest and call the ECDSA helper at 0x57c1, which STATICCALLs precompile 1 (0x57b6-0x57c1). The recovered address is compared with slot 0x1a (PUSH1 1a; SLOAD at 0x48c3; the masked comparison at 0x48d9-0x48db); voucherSigner() answers the same address. setVoucherSigner (0xaf6e40d0) writes it and reverts OwnableUnauthorizedAccount for anyone but owner() (0xaeacc629afd2f18a83dcb68fa97463e2ffa7839f). Under EIP-8151 a signer whose account has real code is not recovered, so whitelist mints stop.

### Checks

- Header facts at block 26,590,000; row 601 of the post-snapshot rows (#465, task #1437), family 0xb2e34a7e.
- totalMinted() is 1 and MAX_SUPPLY() is 3333: the whitelist mint is live.
- The voucher signer 0xe1d0...00de has no code and nonce 0; the owner is a plain key.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the bytecode at the block (task #1437).
- 2026-12-11: read the path state at the block (totalMinted() is 1 of 3,333, the stored voucher signer is a plain key) and filed from checks re-run there.
