---
id: tsuki-33a237b3-rotate-signer-before-migrating
format: 2
title: Tsuki presale refuses buyers if its whitelist signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the presale is closed and the owner can replace
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33a237b384b7065c815f7c745d73a0acf140449c'
  name: Tsuki
  code: verified
  code_url: https://etherscan.io/address/0x33a237b384b7065c815f7c745d73a0acf140449c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3865c0b68111d1507269aa2df16b3251f714dcdf'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 120
impact: liveness
action: Set a whitelist signer whose account has no real code with setWhitelistSigner before reopening the presale.
evidence_level: source
checks:
- id: recover
  source: '0x33a237b384b7065c815f7c745d73a0acf140449c'
  file: Tsuki.sol
  line: 3607
  has: require(recoverSigner(sender, signature) == whitelistSigner
  says: the presale modifier requires the ECDSA-recovered address to equal the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x33a237b384b7065c815f7c745d73a0acf140449c'
  file: Tsuki.sol
  lines:
  - 3590
  - 3591
  has: function setWhitelistSigner(address _address) external onlyOwner {
  says: the owner replaces the whitelist signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: presale
  source: '0x33a237b384b7065c815f7c745d73a0acf140449c'
  file: Tsuki.sol
  lines:
  - 3755
  - 3762
  has: isUserWhileList(msg.sender, signature )
  says: preSalesMint, a payable mint for the buyer, needs the whitelist signature and the presale window
  for:
  - what
  - whose
- id: settime
  source: '0x33a237b384b7065c815f7c745d73a0acf140449c'
  file: Tsuki.sol
  lines:
  - 3652
  - 3655
  has: function setPreSalesTime(uint256 _startTime, uint256 _endTime)
  says: the owner can set a new presale window
  for:
  - action
  - evidence-2
  - what
- id: cap
  source: '0x33a237b384b7065c815f7c745d73a0acf140449c'
  file: Tsuki.sol
  lines:
  - 3764
  - 3767
  has: TOTAL_MAX_QTY,
  says: presale mints are capped by the 10,000 total of presale and public mints
  for:
  - what
- id: end
  call: '0x33a237b384b7065c815f7c745d73a0acf140449c'
  fn: preSalesEndTime()(uint256)
  is: 1645408799
  says: the presale window ended on 2022-02-21 UTC
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x33a237b384b7065c815f7c745d73a0acf140449c'
  fn: owner()(address)
  is: '0x3865c0b68111d1507269aa2df16b3251f714dcdf'
  says: the owner that can replace the signer and reopen the presale
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  nonce: '0x3865c0b68111d1507269aa2df16b3251f714dcdf'
  is: 45
  says: the owner is an account that has sent transactions
  for:
  - notes
- id: signer
  call: '0x33a237b384b7065c815f7c745d73a0acf140449c'
  fn: whitelistSigner()(address)
  is: '0xefe155ae33510e463b48402a3c037404fa95062f'
  says: the stored whitelist signer
  for:
  - notes
- id: signercode
  code: '0xefe155ae33510e463b48402a3c037404fa95062f'
  is: empty
  says: the whitelist signer has no code at the block
  for:
  - notes
- id: preqty
  call: '0x33a237b384b7065c815f7c745d73a0acf140449c'
  fn: preSalesMintedQty()(uint256)
  is: 8505
  says: 8,505 tokens minted in the presale
  for:
  - what
- id: pubqty
  call: '0x33a237b384b7065c815f7c745d73a0acf140449c'
  fn: publicSalesMintedQty()(uint256)
  is: 1445
  says: 1,445 tokens minted in the public sale, so 50 remain under the 10,000 total
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-33a237b3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. Tsuki 0x33a237b3''s presale accepts a buyer only when ecrecover returns
    the stored whitelistSigner (Tsuki.sol line 3607), with no ERC-1271 path, and the owner, a live code-less account,
    can replace the signer with setWhitelistSigner: PQ-17, INFORMATIONAL. The presale is dormant, not closed: its
    window ended 2022-02-21, the owner can reopen it with setPreSalesTime, and 50 tokens remain under the 10,000
    cap. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isUserWhileList (Tsuki.sol:3607) compares ECDSA recovery with the owner-settable whitelistSigner; the card states the read window end (1645408799), the setPreSalesTime reopener and 50 left"
  claims: "6b4fe82bd2d908460920d49c5a6930f0c8587aa1dc5a51fc193080b787e8b4d5"
related: []
---

## What happens

Tsuki's presale mints only for buyers carrying an ECDSA signature of a stored whitelist key, which the owner can replace. If that key's account takes real code, its signatures stop counting. The presale ended in February 2022; the owner can reopen it, with 50 tokens left under the cap.

## Evidence

- The [verified source](https://etherscan.io/address/0x33a237b384b7065c815f7c745d73a0acf140449c#code) requires the recovered address to equal whitelistSigner, which the owner sets.
- The presale window ended in February 2022; setPreSalesTime lets the [owner](https://etherscan.io/address/0x3865c0b68111d1507269aa2df16b3251f714dcdf) reopen it.

## Reviewer notes

### Mechanism

preSalesMint (lines 3755-3790) runs only inside the presale window (isPreSalesActive) and behind isUserWhileList, which recovers an EIP-712 digest of msg.sender with OpenZeppelin ECDSA and requires it to equal the stored whitelistSigner (line 3607). setWhitelistSigner (onlyOwner, line 3590) replaces the key; setPreSalesTime (onlyOwner, line 3652) sets the window. At the block the window ended at 1645408799 (2022-02-21 UTC), 8,505 presale and 1,445 public tokens are minted, so the 10,000 total cap leaves 50 presale mints if the owner reopens the window. The public sale is capped at 9,950 (constant), already reached, and needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: the modifier only compares the ECDSA result with whitelistSigner (line 3607).
- Ruled out: a closed-for-good path: the owner, an EOA with nonce 45 at the block, can call setPreSalesTime and setWhitelistSigner.
- Ruled out: recent use of the signed path: the study's traces of the latest calls show no recovery by this address; its table's recoveries are from blocks 14,243,316 to 14,246,620 (February 2022).
- Ruled out: an unset key: whitelistSigner is 0xefe155ae33510e463b48402a3c037404fa95062f, an account with no code at the block, the address the study's table recovered most often.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
