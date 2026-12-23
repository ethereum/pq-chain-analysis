---
id: metaangelsadobeair-9b6db880-rotate-signer-before-migrating
format: 2
title: Meta Angels airdrop stops minting if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b6db880376d0dbbcadea88f7c9bac253b2308c5'
  name: MetaAngelsAdobeAir
  code: verified
  code_url: https://etherscan.io/address/0x9b6db880376d0dbbcadea88f7c9bac253b2308c5#code
  copies: 1
  admin: '0x718a3aa8f5c435102c87040b01c609a297fa12c5'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 35
impact: liveness
action: Replace the signer key with setSignerAddress before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9b6db880376d0dbbcadea88f7c9bac253b2308c5'
  file: contracts/meta-angels-specials/MetaAngelsAdobeAir.sol
  lines:
  - 92
  - 94
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the stored signer is compared with the ECDSA recovery of the signature
  for:
  - evidence-1
  - justification
  - what
- id: mint-to-sender
  source: '0x9b6db880376d0dbbcadea88f7c9bac253b2308c5'
  file: contracts/meta-angels-specials/MetaAngelsAdobeAir.sol
  lines:
  - 109
  - 117
  has: _mint(msg.sender, mintToken, 1, "");
  says: after the signature check, one token is minted to the caller
  for:
  - what
  - whose
- id: setter
  source: '0x9b6db880376d0dbbcadea88f7c9bac253b2308c5'
  file: contracts/meta-angels-specials/MetaAngelsAdobeAir.sol
  lines:
  - 67
  - 70
  has: function setSignerAddress(address _signerAddress) external onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0x9b6db880376d0dbbcadea88f7c9bac253b2308c5'
  slot: '0x8'
  is: '0x0000000000000000000000290df62917eab5b06e3c04a583e2250a0b46d55f01'
  says: the stored signer is 0x290df629...d55f, packed with mintEnabled = true
  for:
  - what
- id: signer-eoa
  code: '0x290df62917eab5b06e3c04a583e2250a0b46d55f'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x9b6db880376d0dbbcadea88f7c9bac253b2308c5'
  fn: owner()(address)
  is: '0x718a3aa8f5c435102c87040b01c609a297fa12c5'
  says: the owner who can replace the signer
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x718a3aa8f5c435102c87040b01c609a297fa12c5'
  is: 228
  says: the owner is an account that has sent 228 transactions
  for:
  - action
  - justification
- id: enabled
  call: '0x9b6db880376d0dbbcadea88f7c9bac253b2308c5'
  fn: mintEnabled()(bool)
  is: true
  says: signed minting is enabled at the block
  for:
  - what
- id: token
  call: '0x9b6db880376d0dbbcadea88f7c9bac253b2308c5'
  fn: mintToken()(uint256)
  is: 12
  says: the token open for minting is 12
  for:
  - what
- id: mint-tx
  tx: '0x1d04aaf35cfc0b0643472d564508901de61cf6d50197a65a61da303a4880372f'
  to: '0x9b6db880376d0dbbcadea88f7c9bac253b2308c5'
  ok: true
  says: a signed mint call to this contract succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9b6db880, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MetaAngels Adobe Air: signed mints check one stored ECDSA signer key without code (no ERC-1271 path);
    the live owner can replace it with setSignerAddress. PQ-17, INFORMATIONAL. Minting is enabled at the block;
    the last signed mint seen is at block 17,433,058. The owner''s adminMint needs no signature. Kept as the author
    wrote it; the refuter agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint compares signerAddress with ECDSA recovery (lines 92-94), owner can replace it via setSignerAddress (67-70); mintEnabled true, token 12, not paused at block"
  claims: "9f4002d484af2951987fd2ddde681e3e5d1d06687ef496bc8edbf615e895b290"
related: []
---

## What happens

This airdrop mints one token to a caller only with an ECDSA signature from one stored signer key. Minting of token 12 is open. If the signer's account takes real code, signed mints fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x9b6db880376d0dbbcadea88f7c9bac253b2308c5#code) compares the ECDSA-recovered address with the stored signer and lets the owner replace it.
- A [signed mint](https://etherscan.io/tx/0x1d04aaf35cfc0b0643472d564508901de61cf6d50197a65a61da303a4880372f) succeeded with that signer's signature.

## Reviewer notes

### Mechanism

mint (lines 97-118) requires mintEnabled and tokenId == mintToken, a messageHash equal to keccak256(msg.sender, tokenId), and verifyAddressSigner (lines 87-95), which compares signerAddress with the ECDSA recovery of the eth-signed hash. On success it marks the caller as claimed and mints one token of mintToken to the caller. signerAddress is stored in slot 8 (packed after mintEnabled) and holds 0x290df629...d55f at the block; setSignerAddress (lines 67-70, onlyOwner) replaces it with any nonzero address. The owner is an account without code at the block, with 228 transactions sent. adminMint (lines 120-128, onlyOwner) mints to any list of receivers without a signature, so the owner can still distribute tokens directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifyAddressSigner only uses ECDSA recover (line 94).
- Ruled out: a closed path: mintEnabled is true and mintToken is 12 at the block; the owner can also change both.
- Ruled out: a fixed or tight gas amount: the recovery goes through the OpenZeppelin ECDSA library, which forwards all gas; nothing breaks under the change with nobody migrating.
- Ruled out: the signer key is an account without code at the block (nonce 2), so it is not already a contract.
- Ruled out: the latest traced calls in the 90 days before the block are transfers and approvals, with no signed mint; the last recovery the public table shows is at block 17,433,058.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
