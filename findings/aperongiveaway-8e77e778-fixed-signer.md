---
id: aperongiveaway-8e77e778-fixed-signer
format: 2
title: ApeRon giveaway claims stop if its voucher signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the giveaway and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e77e778b3f9f24fe25f60452972d157226f9c56'
  name: ApeRonGiveaway
  code: verified
  code_url: https://etherscan.io/address/0x8e77e778b3f9f24fe25f60452972d157226f9c56#code
  copies: 1
  upgradeable: 'no'
  admin: '0x41f51c7f25f5f20f3f6d1657b74c58f9c4132d14'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the voucher signer free of real code while claims stay open; the owner can set the public mint's price
  to 0 instead.
evidence_level: source
checks:
- id: recover
  source: '0x8e77e778b3f9f24fe25f60452972d157226f9c56'
  file: contracts/ApeRonGiveaway.sol
  lines:
  - 199
  - 201
  has: return signer == adminSigner;
  says: the voucher is recovered with ECDSA and must equal adminSigner
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x8e77e778b3f9f24fe25f60452972d157226f9c56'
  file: contracts/ApeRonGiveaway.sol
  line: 53
  has: address public immutable adminSigner;
  says: the signer is immutable
  for:
  - action
  - evidence-1
  - justification
- id: ctor
  source: '0x8e77e778b3f9f24fe25f60452972d157226f9c56'
  file: contracts/ApeRonGiveaway.sol
  line: 75
  has: adminSigner = _adminSigner;
  says: the signer is set once in the constructor
  for:
  - action
  - justification
- id: claim
  source: '0x8e77e778b3f9f24fe25f60452972d157226f9c56'
  file: contracts/ApeRonGiveaway.sol
  lines:
  - 158
  - 169
  has: _mintRandomId(msg.sender);
  says: a valid voucher mints tokens to the caller
  for:
  - what
  - whose
- id: phase
  call: '0x8e77e778b3f9f24fe25f60452972d157226f9c56'
  fn: phase()(uint8)
  is: '1'
  says: the giveaway phase is Open
  for:
  - what
- id: left
  call: '0x8e77e778b3f9f24fe25f60452972d157226f9c56'
  fn: availableTokenCount()(uint256)
  is: '181'
  says: 181 tokens remain
  for:
  - what
- id: signer
  code: '0xc1d7dbd73af45f7bcd5bed3049dc9da4c75c79a0'
  is: empty
  says: the voucher signer has no code at the block
  for:
  - action
- id: signeris
  call: '0x8e77e778b3f9f24fe25f60452972d157226f9c56'
  fn: adminSigner()(address)
  is: '0xc1d7dBd73AF45f7bCD5bED3049Dc9da4c75C79A0'
  says: this is the signer the contract checks
  for:
  - notes
- id: setprice
  source: '0x8e77e778b3f9f24fe25f60452972d157226f9c56'
  file: contracts/ApeRonGiveaway.sol
  lines:
  - 99
  - 101
  has: apePrice = newPrice_;
  says: the owner sets the mint price
  for:
  - action
  - justification
- id: mintape
  source: '0x8e77e778b3f9f24fe25f60452972d157226f9c56'
  file: contracts/ApeRonGiveaway.sol
  lines:
  - 177
  - 190
  has: _mintRandomId(msg.sender);
  says: the public mint needs no voucher
  for:
  - action
  - justification
- id: owner
  call: '0x8e77e778b3f9f24fe25f60452972d157226f9c56'
  fn: owner()(address)
  is: '0x41f51c7f25f5f20f3f6d1657b74c58f9c4132d14'
  says: the owner differs from the signer
  for:
  - action
- id: ownereoa
  nonce: '0x41f51c7f25f5f20f3f6d1657b74c58f9c4132d14'
  min: 24
  says: the owner is a live EOA
  for:
  - action
- id: "who-sends"
  source: "0x8e77e778b3f9f24fe25f60452972d157226f9c56"
  file: "contracts/ApeRonGiveaway.sol"
  line: 159
  has: "abi.encode(VoucherType.ApeGiveaway, allotted, msg.sender)"
  says: "claimGiveawayTokens acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-8e77e778, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action/justification: the live owner can set apePrice to 0 (adjustMintPrice) so that the NFTs
    can be minted without a voucher through mintApe; the card should name this fallback instead of saying nothing
    can be done (the card was edited after this answer)'
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ApeRonGiveaway (verified): free claims need a voucher that recovers to adminSigner, set at deployment
    with no setter (plain, never sent); claims open with 181 left. Re-rated from MEDIUM to INFORMATIONAL PQ-17.
    The refuter''s objection is corrected: the action now says the live owner (not the signer) can set the public
    mintApe price to 0 instead (adjustMintPrice, lines 99-101; mintApe needs no voucher). Holds 0 ETH.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _isVerifiedVoucher (ApeRonGiveaway.sol:195-202) checks ecrecover against immutable adminSigner (line 53, no setter); phase Open, 181 left, signer has no code"
  claims: "41e03fc5bd5d10ff891ca736115471df2a72769ae8e9f1cb11a6050aed4c6f9d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the giveaway; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "a900e1be0f749099f2ecc39446de5b5fd8416a932164f30622cfefa8211a66b8"
related: []
---

## What happens

The giveaway mints free NFTs to callers who show a voucher recovered with ECDSA and equal to a signer set at deployment. Claims are open with 181 tokens left. If the signer's account takes real code, every claim reverts. Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [_isVerifiedVoucher](https://etherscan.io/address/0x8e77e778b3f9f24fe25f60452972d157226f9c56#code) recovers the voucher with ecrecover and compares it with the immutable adminSigner.

## Reviewer notes

### Mechanism

claimGiveawayTokens (lines 152-171) requires phase Open, builds a digest of the type, allotment and msg.sender, and requires _isVerifiedVoucher (lines 195-202): ecrecover, non-zero, equal to adminSigner. adminSigner is immutable (line 53), set in the constructor (line 75); no setter exists. The owner can only lock the phase. mintApe is a paid public mint, not the same act. Solidity's ecrecover forwards all gas. Amended text: claimants send the key's signature and lose the giveaway when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: _isVerifiedVoucher has none (lines 195-202).
- Ruled out: a closed path: phase is Open and 181 tokens remain at the block.
- Ruled out: a setter for the signer: adminSigner is immutable with no setter; the owner only sets phase, price, URI, team address and limits.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: a direct-call alternative: the signer cannot claim for others by a call; mintApe is a paid mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
