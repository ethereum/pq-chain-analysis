---
id: autochthonerebus-df4d2915-rotate-signer-before-migrating
format: 2
title: Autochthon Erebus presale stops if its signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the presale signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf4d29156dd8f809cd5ca9d44d92b7d1986a18d0'
  name: AutochthonErebus
  code: verified
  code_url: https://etherscan.io/address/0xdf4d29156dd8f809cd5ca9d44d92b7d1986a18d0#code
  copies: 2
  family: 7f489c9e71708aba06421f7f2c10688b
  upgradeable: 'no'
  admin: '0x45abbe953e38cddfa28ceb3becebb86102effd95'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the presale signer with setPresaleSignerAddress before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdf4d29156dd8f809cd5ca9d44d92b7d1986a18d0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xdf4d29156dd8f809cd5ca9d44d92b7d1986a18d0'
  file: AutochthonErebus.sol
  lines:
  - 371
  - 373
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the recovered address must equal the stored presale signer
  for:
  - evidence-1
  - what
- id: gate
  source: '0xdf4d29156dd8f809cd5ca9d44d92b7d1986a18d0'
  file: AutochthonErebus.sol
  lines:
  - 410
  - 413
  has: verifySignerAddress(messageHash, signature),
  says: presaleMint requires the signer check
  for:
  - notes
- id: setter
  source: '0xdf4d29156dd8f809cd5ca9d44d92b7d1986a18d0'
  file: AutochthonErebus.sol
  lines:
  - 355
  - 361
  has: presaleSignerAddress = _presaleSignerAddress;
  says: the owner can replace the presale signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xdf4d29156dd8f809cd5ca9d44d92b7d1986a18d0'
  fn: owner()(address)
  is: '0x45abbe953e38cddfa28ceb3becebb86102effd95'
  says: the owner that can replace the key
  for:
  - action
  - evidence-2
  - justification
- id: ownerlive
  nonce: '0x45abbe953e38cddfa28ceb3becebb86102effd95'
  min: 389
  says: the owner has sent transactions and is live
  for:
  - notes
- id: signer
  storage: '0xdf4d29156dd8f809cd5ca9d44d92b7d1986a18d0'
  slot: 13
  is: '0x000000000000000000000000d9ca502e69a94be0a47004ae149e173ce56f5bc9'
  says: the stored presale signer at the block
  for:
  - what
- id: signercode
  code: '0xd9ca502e69a94be0a47004ae149e173ce56f5bc9'
  is: empty
  says: the presale signer has no code at the block
  for:
  - notes
- id: active
  call: '0xdf4d29156dd8f809cd5ca9d44d92b7d1986a18d0'
  fn: isPresaleActive()(bool)
  is: true
  says: the presale is open at the block
  for:
  - what
- id: notpaused
  call: '0xdf4d29156dd8f809cd5ca9d44d92b7d1986a18d0'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-df4d2915, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AutochthonErebus, an NFT whose open presale mints need a message signed by one stored presale
    signer key (verifySignerAddress compares the ECDSA recovery with it). The key has no code; the owner, a live
    account, can replace it with setPresaleSignerAddress. Nothing breaks unless that key''s account moves to real
    code, so it is a PQ-17 migration notice, re-rated from LOW to INFORMATIONAL; the fix is to rotate the signer
    first. It stays a candidate on the author''s open question of who holds the signer key (the source names HeyMint
    Launchpad). The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint needs verifySignerAddress (ecrecover only, lines 371-373) against slot-13 signer; owner-only setPresaleSignerAddress (355-361) replaces it; presale active at block"
  claims: "abed0753d1c528e04bf0bc110c9263c814b31c00b2ceeb0392540ea4b486cca6"
related: []
---

## What happens

This NFT contract lets allowlisted buyers mint in its presale, which is open, with a message signed by one stored presale signer key. If that key's account takes real code, its signatures stop matching and presale mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [verifySignerAddress](https://etherscan.io/address/0xdf4d29156dd8f809cd5ca9d44d92b7d1986a18d0#code) compares the stored presale signer with the address recovered by ECDSA.
- [setPresaleSignerAddress](https://etherscan.io/address/0xdf4d29156dd8f809cd5ca9d44d92b7d1986a18d0#code) lets the owner replace that key.

## Reviewer notes

### Mechanism

presaleMint (lines 379-420) requires isPresaleActive, checks per-address and supply limits, requires messageHash == keccak256(abi.encode(msg.sender, maximumAllowedMints)), then verifySignerAddress (lines 366-374), which compares the private presaleSignerAddress (storage slot 13, 0xd9ca502e69a94be0a47004ae149e173ce56f5bc9 at the block) with OpenZeppelin ECDSA recover of the eth-signed hash. recover calls ecrecover only (ECDSA.sol line 157); there is no ERC-1271 branch. setPresaleSignerAddress (lines 355-361, onlyOwner, nonzero) replaces the key. The owner 0x45abbe...fd95 holds an EIP-7702 delegation and has nonce 389, so it is live. At the block the presale is active, the public sale is not, the contract is not paused and 8 tokens exist.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: verifySignerAddress and ECDSA.recover have none (ECDSA.sol line 157 calls ecrecover).
- Ruled out: key unset or already a contract: slot 13 holds 0xd9ca...5bc9, which has no code at the block.
- Ruled out: path closed: isPresaleActive is true, paused() is false, totalSupply 8 is below PRESALE_MAX_SUPPLY 250, and the owner is live and can toggle the presale.
- Ruled out: direct path: the owner can mint without a signature through gift, and can open the public sale (mint), but presale buyers have no unsigned route while the public sale is closed.
- Ruled out: no fixed gas amount: recovery goes through OpenZeppelin ECDSA, which calls ecrecover with all gas.

### Questions

- Who holds the presale signer key 0xd9ca...5bc9 (the contract says it was created with HeyMint Launchpad; the key may be HeyMint's)? It has never sent a transaction (nonce 0).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
