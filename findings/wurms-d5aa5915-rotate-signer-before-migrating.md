---
id: wurms-d5aa5915-rotate-signer-before-migrating
format: 2
title: Wurms presale mint stops if its signer key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the presale signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd5aa5915ac9fa17621b3e1bbf0339a82da348c47'
  name: Wurms
  code: verified
  code_url: https://etherscan.io/address/0xd5aa5915ac9fa17621b3e1bbf0339a82da348c47#code
  copies: 1
  admin: '0x5b2816a1b7fc445966a5c233550f770ab13a9a91'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new presale signer with setPresaleSignerAddress before the current signer's account moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xd5aa5915ac9fa17621b3e1bbf0339a82da348c47'
  file: Wurms.sol
  lines:
  - 355
  - 357
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the recovered address must equal the stored presaleSignerAddress
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xd5aa5915ac9fa17621b3e1bbf0339a82da348c47'
  file: Wurms.sol
  lines:
  - 398
  - 401
  has: verifySignerAddress(messageHash, signature),
  says: presaleMint requires the signer check to pass
  for:
  - evidence-1
  - what
- id: signer
  storage: '0xd5aa5915ac9fa17621b3e1bbf0339a82da348c47'
  slot: '0xe'
  is: '0x0000000000000000000000004b5c6c62fec061c3e94b916b0a64ff38c5a2e3c5'
  says: the stored presale signer is 0x4b5c6c62fec061c3e94b916b0a64ff38c5a2e3c5
  for:
  - what
- id: setter
  source: '0xd5aa5915ac9fa17621b3e1bbf0339a82da348c47'
  file: Wurms.sol
  lines:
  - 339
  - 344
  has: presaleSignerAddress = _presaleSignerAddress;
  says: setPresaleSignerAddress, onlyOwner, replaces the presale signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xd5aa5915ac9fa17621b3e1bbf0339a82da348c47'
  fn: owner()(address)
  is: '0x5b2816a1b7fc445966a5c233550f770ab13a9a91'
  says: the owner that can replace the signer and reopen the presale
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x5b2816a1b7fc445966a5c233550f770ab13a9a91'
  is: 24
  says: the owner is an account that has sent 24 transactions
  for:
  - notes
- id: closed
  call: '0xd5aa5915ac9fa17621b3e1bbf0339a82da348c47'
  fn: isPresaleActive()(bool)
  is: false
  says: the presale is closed at the block
  for:
  - what
- id: reopen
  source: '0xd5aa5915ac9fa17621b3e1bbf0339a82da348c47'
  file: Wurms.sol
  lines:
  - 286
  - 291
  has: isPresaleActive = _saleActiveState;
  says: setPresaleState, onlyOwner, opens or closes the presale
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-d5aa5915, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Wurms: presale mints need an ECDSA signature recovered to one stored presale signer, no ERC-1271
    path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if the signer''s account takes real
    code, and the owner, a live account without code, can replace it with setPresaleSignerAddress first. The presale
    is closed at the block with 243 of 2,000 minted, and the owner can reopen it, so the card calls it dormant.
    The refuter agreed on every part; no corrections. whose left empty (holds 0 USD).'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint requires recover == stored presaleSignerAddress (Wurms.sol:355-357, 398-401), no ERC-1271; owner (nonce 24) can replace it (339-344) and reopen presale (286-291)"
  claims: "057f809d76c99f04a42fe9c80e2181798d4d9f8ef17ffe84864b2b7b9a290c47"
related: []
---

## What happens

Wurms lets allowlisted users mint in its presale only with an ECDSA signature from one stored signer key. If that key's account moves to real code, presale mints fail until the owner sets a new signer; an EIP-7702 delegation keeps working. The presale is closed now; the owner can reopen it.

## Evidence

- The [verified source](https://etherscan.io/address/0xd5aa5915ac9fa17621b3e1bbf0339a82da348c47#code) compares the recovered signer with the stored presale signer before a presale mint.
- Only the [owner](https://etherscan.io/address/0x5b2816a1b7fc445966a5c233550f770ab13a9a91) can replace the signer, with setPresaleSignerAddress.

## Reviewer notes

### Mechanism

presaleMint (Wurms.sol, lines 363-410) requires isPresaleActive, per-address and supply limits, a messageHash equal to keccak256(abi.encode(msg.sender, maximumAllowedMints)), and verifySignerAddress, which recovers the eth-signed hash with OpenZeppelin ECDSA and compares it with presaleSignerAddress (lines 350-358). setPresaleSignerAddress (lines 339-345, onlyOwner) replaces that key. setPresaleState (lines 286-292, onlyOwner) opens or closes the presale. At block 26,438,999 the stored signer (slot 14) is 0x4b5c...e3c5, an account with no code and nonce 0; isPresaleActive is false; the public sale is active and needs no signature; the owner is 0x5b28...9a91, an account with no code and nonce 24.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifySignerAddress has none (lines 350-358).
- Ruled out: a closed path: the presale is off at the block, but the owner, a live account, can reopen it with setPresaleState.
- Ruled out: a proxy: the tool found no EIP-1967 or other proxy slot set; the signer is in this address's own storage.
- Ruled out: a gas amount fixed in the code: the recovery goes through OpenZeppelin ECDSA, which calls the precompile with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
