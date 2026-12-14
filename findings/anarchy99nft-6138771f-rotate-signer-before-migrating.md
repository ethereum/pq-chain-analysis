---
id: anarchy99nft-6138771f-rotate-signer-before-migrating
format: 2
title: Anarchy99NFT presale signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can replace the key, and the presale is off.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6138771fe40222c1894cd032daf93779eb755609'
  name: Anarchy99NFT
  code: verified
  code_url: https://etherscan.io/address/0x6138771fe40222c1894cd032daf93779eb755609#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd49971ab29b4014ca72eee376deaee33cffcc5f4'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Replace the presale signer with setPresaleSignerAddress before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6138771fe40222c1894cd032daf93779eb755609'
  file: Anarchy99NFT.sol
  lines:
  - 270
  - 272
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA and compared with presaleSignerAddress, with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x6138771fe40222c1894cd032daf93779eb755609'
  file: Anarchy99NFT.sol
  lines:
  - 309
  - 314
  has: _safeMint(msg.sender, numTokens);
  says: presaleMint requires the signer check and then mints to the caller
  for:
  - evidence-1
  - what
  - whose
- id: slot
  storage: '0x6138771fe40222c1894cd032daf93779eb755609'
  slot: 13
  is: '0x000000000000000000000000d32d978f259db47c202ef19a8373512cc6fd8063'
  says: the stored presale signer is 0xd32d978f259db47c202ef19a8373512cc6fd8063
  for:
  - what
- id: signercode
  code: '0xd32d978f259db47c202ef19a8373512cc6fd8063'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: price
  call: '0x6138771fe40222c1894cd032daf93779eb755609'
  fn: presalePrice()(uint256)
  is: '0'
  says: the presale price is zero
  for:
  - what
- id: rotate
  source: '0x6138771fe40222c1894cd032daf93779eb755609'
  file: Anarchy99NFT.sol
  lines:
  - 254
  - 260
  has: presaleSignerAddress = _presaleSignerAddress;
  says: the owner can replace the presale signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x6138771fe40222c1894cd032daf93779eb755609'
  fn: owner()(address)
  is: '0xD49971aB29B4014Ca72EEE376DEaee33CfFCC5F4'
  says: the owner is 0xd49971ab29b4014ca72eee376deaee33cffcc5f4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  nonce: '0xd49971ab29b4014ca72eee376deaee33cffcc5f4'
  min: 108
  says: the owner account has sent transactions and is live
  for:
  - action
  - what
- id: active
  call: '0x6138771fe40222c1894cd032daf93779eb755609'
  fn: isPresaleActive()(bool)
  is: 'false'
  says: the presale is off at the block
  for:
  - justification
  - what
- id: setstate
  source: '0x6138771fe40222c1894cd032daf93779eb755609'
  file: Anarchy99NFT.sol
  lines:
  - 201
  - 207
  has: isPresaleActive = _saleActiveState;
  says: the owner can turn the presale on again
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6138771f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Anarchy99NFT: presale mint accepts only a signature from the stored presale signer (slot 13);
    setPresaleSignerAddress lets the owner (account without code, nonce 108) replace it. Presale off at the block,
    90 of 200 minted; the owner can turn it on. Owner''s gift is a different act. Migration notice, PQ-17, INFORMATIONAL
    (from LOW). Refuter agreed; no corrections by the reader.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignerAddress (lines 265-273) compares the ECDSA signer with presaleSignerAddress; setPresaleSignerAddress is the owner's; active reads the presale off at the block"
  claims: "6cd9f97e0e3e2954db02173374b55b4fa1db19f8c33a31b883e9a0f2ce580c15"
related: []
---

## What happens

Anarchy99NFT mints presale tokens, free at this block, to callers that bring a signature from one stored signer key. The presale is off at this block; the owner can turn it on again. If the signer's account takes real code, presale signatures fail; an EIP-7702 delegation keeps working.

## Evidence

- [presaleMint](https://etherscan.io/address/0x6138771fe40222c1894cd032daf93779eb755609#code) mints only when the ECDSA-recovered address equals the stored presale signer.
- [setPresaleSignerAddress](https://etherscan.io/address/0x6138771fe40222c1894cd032daf93779eb755609#code) lets the owner replace the signer key.

## Reviewer notes

### Mechanism

presaleMint (lines 278-319) requires isPresaleActive, per-transaction, per-address and presale supply caps, the price, and messageHash = keccak256(msg.sender, maximumAllowedMints); verifySignerAddress (lines 265-273) recovers the eth-signed message hash with OpenZeppelin ECDSA (Solidity ecrecover, all gas forwarded) and compares it with presaleSignerAddress, storage slot 13, which holds 0xd32d978f259db47c202ef19a8373512cc6fd8063, an account with no code and nonce 0 at the block. setPresaleSignerAddress (lines 254-260, onlyOwner) replaces the key; the owner is 0xd49971ab29b4014ca72eee376deaee33cffcc5f4, an account with no code and nonce 108. isPresaleActive is false at the block; setPresaleState (lines 201-207, onlyOwner) can turn it on; 90 of 200 presale tokens are minted, so the cap does not close it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: verifySignerAddress only compares the recovered address (lines 270-272).
- Ruled out: a path closed for good: the presale is off, but the owner is a live account and setPresaleState can reopen it; totalSupply 90 is below PRESALE_MAX_SUPPLY 200.
- Ruled out: a direct path: the owner can mint without a signature through gift (lines 180-196), but an allowlisted user has no other way to mint in the presale.
- Ruled out: a rated issue: no fixed gas amount is given to the precompile (Solidity ecrecover), and the dossier lists no replays or recent recoveries; the last known recoveries (11, signer 0xd32d978f…) are from blocks 16,417,295 to 16,463,282.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
