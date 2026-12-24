---
id: legionofwitches-a5d646e9-fixed-signer
format: 2
title: Presale signer is fixed and stops counting if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5d646e9f239d852b0d4a91fb8badafc30967b86'
  name: LegionOfWitches
  code: verified
  code_url: https://etherscan.io/address/0xa5d646e9f239d852b0d4a91fb8badafc30967b86#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0d7e22714d603371232d67867884a7499c901468'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
evidence_level: source
checks:
- id: verify
  source: '0xa5d646e9f239d852b0d4a91fb8badafc30967b86'
  file: contracts/wch.sol
  line: 49
  has: return ECDSA.recover(digest, signature) == whitelistSigner;
  says: the presale signature is recovered with ECDSA and compared with the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0xa5d646e9f239d852b0d4a91fb8badafc30967b86'
  file: contracts/wch.sol
  line: 56
  has: require(_verify(_hash(msg.sender), signature), "The Signature is invalid!");
  says: presaleBuy requires that signature to be valid
  for:
  - evidence-1
  - what
- id: ctor
  source: '0xa5d646e9f239d852b0d4a91fb8badafc30967b86'
  file: contracts/wch.sol
  line: 38
  has: whitelistSigner = _whitelistSigner;
  says: the constructor sets the whitelist signer; no other line in the source assigns it
  for:
  - evidence-2
  - what
- id: signer
  call: '0xa5d646e9f239d852b0d4a91fb8badafc30967b86'
  fn: whitelistSigner()(address)
  is: '0xcf6956365ffa6a48a363095c311b279013c3d0f3'
  says: the whitelist signer at the block
  for:
  - what
- id: public-src
  source: '0xa5d646e9f239d852b0d4a91fb8badafc30967b86'
  file: contracts/wch.sol
  line: 69
  has: 'require(publicsaleLive, "Legion of Witches: mint is paused");'
  says: the public mint asks for no signature, only that the public sale is live
  for:
  - justification
  - what
- id: public-on
  call: '0xa5d646e9f239d852b0d4a91fb8badafc30967b86'
  fn: publicsaleLive()(bool)
  is: true
  says: the public sale is live at the block
  for:
  - justification
  - what
- id: presale-off
  call: '0xa5d646e9f239d852b0d4a91fb8badafc30967b86'
  fn: presaleLive()(bool)
  is: false
  says: the presale is off at the block
  for:
  - what
- id: toggle
  source: '0xa5d646e9f239d852b0d4a91fb8badafc30967b86'
  file: contracts/wch.sol
  lines:
  - 127
  - 129
  has: function togglePresaleStatus() external onlyOwner
  says: the owner can switch the presale on or off
  for:
  - what
- id: owner
  call: '0xa5d646e9f239d852b0d4a91fb8badafc30967b86'
  fn: owner()(address)
  is: '0x0d7e22714d603371232d67867884a7499c901468'
  says: the owner at the block
  for:
  - what
- id: who-sends
  source: '0xa5d646e9f239d852b0d4a91fb8badafc30967b86'
  file: 'contracts/wch.sol'
  line: 56
  has: 'require(_verify(_hash(msg.sender), signature), "The Signature is invalid!");'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a5d646e9, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Presale signer is fixed and stops counting if its account takes real code. The presale mint accepts
    a signature only from one whitelist signer address, set at deployment. No function in the source replaces it.
    If that account takes real code, presale signatures fail; the public mint still works. The presale is off at
    this block; the owner can turn it on. INFORMATIONAL PQ-17 (confirmed), moved from the old entry. Refuter agree.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "50d8c4ca42ff15838b94b137b1293095d29390be9614c760be462048ed69053c"
related: []
---

## What happens

The presale mint accepts a signature only from one whitelist signer address, set at deployment. No function replaces it. If that account takes real code, presale mints fail and buyers can't make it vouch; the public mint still works. The presale is off now; the owner can turn it on.

## Evidence

- [_verify](https://etherscan.io/address/0xa5d646e9f239d852b0d4a91fb8badafc30967b86#code) recovers the presale signature with ECDSA and compares it with the stored whitelist signer.
- [The constructor](https://etherscan.io/address/0xa5d646e9f239d852b0d4a91fb8badafc30967b86#code) is the only place the whitelist signer is written.

## Reviewer notes

### Mechanism

presaleBuy (wch.sol 52-65) needs presaleLive, a non-zero whitelistSigner and _verify(_hash(msg.sender), signature), which is ECDSA.recover(...) == whitelistSigner (line 49, no ERC-1271 path). whitelistSigner is assigned only in the constructor (line 38); the whole 138-line source and the OpenZeppelin bases contain no other assignment, and the old note's 'whitelistSigner' setter does not exist, so this is a fixed signer, not a rotatable one. The contract is not upgradeable (facts). mint (67-78) needs no signature and publicsaleLive is true at the block. The signer 0xcf69... has no code and nonce 0 at the block; it recovered in 106 calls in blocks 13793236-13793764 (dossier lead, not read). Holder of the signer key is not shown. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verify has none (line 49).
- Ruled out: a setter for the signer: none in the source; only the constructor writes it (line 38).
- Ruled out: a direct path: mint (line 67) works without a signature at the full price 0.05 ether, so the presale discount is what is lost.
- Ruled out: nothing is held: the contract holds 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
