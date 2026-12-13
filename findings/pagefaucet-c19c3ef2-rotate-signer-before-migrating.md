---
id: pagefaucet-c19c3ef2-rotate-signer-before-migrating
format: 2
title: Page faucet stops paying vouchers if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the voucher signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc19c3ef28dc2cf98a58e657a66c43c2e3e5d2e39'
  name: PageFaucet
  code: verified
  code_url: https://etherscan.io/address/0xc19c3ef28dc2cf98a58e657a66c43c2e3e5d2e39#code
  copies: 1
  upgradeable: 'no'
  admin: '0xafcd6e3d6b8e87722ed8d5a598e811672a462a9d'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Replace the voucher signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: pays
  source: '0xc19c3ef28dc2cf98a58e657a66c43c2e3e5d2e39'
  file: src/PageFaucet.sol
  lines:
  - 17
  - 18
  has: the faucet mints a page with its own GOO and hands it over
  says: the faucet pays the page with its own GOO
  for:
  - what
  - whose
- id: ecdsa
  source: '0xc19c3ef28dc2cf98a58e657a66c43c2e3e5d2e39'
  file: src/PageFaucet.sol
  line: 142
  has: ECDSA.tryRecoverCalldata(hashVoucher(v), sig);
  says: claim recovers the voucher signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xc19c3ef28dc2cf98a58e657a66c43c2e3e5d2e39'
  file: src/PageFaucet.sol
  line: 143
  has: recovered != signer) revert InvalidSignature();
  says: claim reverts unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xc19c3ef28dc2cf98a58e657a66c43c2e3e5d2e39'
  file: src/PageFaucet.sol
  lines:
  - 156
  - 157
  has: pageId = pages.mintFromGoo(maxPrice_, useVirtualBalance);
  says: claim mints a page with the faucet's GOO and transfers it to the caller
  for:
  - what
- id: setter
  source: '0xc19c3ef28dc2cf98a58e657a66c43c2e3e5d2e39'
  file: src/PageFaucet.sol
  lines:
  - 172
  - 176
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner replaces the signer with setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0xc19c3ef28dc2cf98a58e657a66c43c2e3e5d2e39'
  file: src/PageFaucet.sol
  lines:
  - 209
  - 226
  has: function withdrawGoo(address to, uint256 amount) external onlyOwner {
  says: only the owner moves the faucet's GOO and ERC-721s out
  for:
  - whose
- id: owner
  call: '0xc19c3ef28dc2cf98a58e657a66c43c2e3e5d2e39'
  fn: owner()(address)
  is: '0xafcd6e3d6b8e87722ed8d5a598e811672a462a9d'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xafcd6e3d6b8e87722ed8d5a598e811672a462a9d'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation, so it can still sign and send
  for:
  - action
- id: ownernonce
  nonce: '0xafcd6e3d6b8e87722ed8d5a598e811672a462a9d'
  min: 16000
  says: the owner account has sent over 16,000 transactions
  for:
  - notes
- id: signer
  call: '0xc19c3ef28dc2cf98a58e657a66c43c2e3e5d2e39'
  fn: signer()(address)
  is: '0x3dcb44c53210e6d041b49c719b326739f3241ccc'
  says: the stored voucher signer
  for:
  - notes
- id: signercode
  code: '0x3dcb44c53210e6d041b49c719b326739f3241ccc'
  is: empty
  says: the signer has no code at the block, so its vouchers count today
  for:
  - notes
- id: paused
  call: '0xc19c3ef28dc2cf98a58e657a66c43c2e3e5d2e39'
  fn: paused()(bool)
  is: false
  says: claims are open at the block
  for:
  - notes
- id: vgoo
  call: '0x60bb1e2aa1c9acafb4d34f71585d7e959f387769'
  fn: gooBalance(address)(uint256)
  args:
  - '0xc19c3ef28dc2cf98a58e657a66c43c2e3e5d2e39'
  is: '548843525381205219872856'
  says: the faucet holds about 548,844 virtual GOO in ArtGobblers
  for:
  - whose
- id: tx
  tx: '0x13d51370f58271757c9fdba648e8fc01c095f2df0b1bec5a6f7a74327383700d'
  to: '0xc19c3ef28dc2cf98a58e657a66c43c2e3e5d2e39'
  ok: true
  says: a claim succeeded at block 26,313,943
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c19c3ef2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PageFaucet buys an Art Gobblers page with its own GOO for anyone holding a voucher its stored
    signer signed with ECDSA (claim, lines 142-143, no ERC-1271 path); the owner, a live account, replaces the signer
    with setSigner. A migration notice: PQ-17, INFORMATIONAL (was LOW), since the vouchers are free pages the owner
    can already void with setSigner or pause, so nobody who relied on them loses. Fix: set a new signer before moving
    the signer''s account to code. Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; ECDSA voucher signer replaceable by the live owner via setSigner, vouchers free, so a PQ-17 migration notice, INFORMATIONAL"
  claims: "4e55722729db370f0e29f2a89ab75d5590859b34580d8321a859c99125dab40e"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: claim pays only on the stored signer's ECDSA voucher, the cited tx recovers that signer, and the delegated owner rotates it with setSigner"
  claims: "4e55722729db370f0e29f2a89ab75d5590859b34580d8321a859c99125dab40e"
related: []
---

## What happens

This faucet buys an Art Gobblers page with its own GOO for anyone holding a voucher that its stored signer signed with ECDSA. If the signer's account takes real code, vouchers stop working until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0xc19c3ef28dc2cf98a58e657a66c43c2e3e5d2e39#code) recovers the voucher signature with ECDSA and reverts unless it matches the stored signer.
- The [owner](https://etherscan.io/address/0xafcd6e3d6b8e87722ed8d5a598e811672a462a9d) can replace the signer with setSigner.
- A [claim](https://etherscan.io/tx/0x13d51370f58271757c9fdba648e8fc01c095f2df0b1bec5a6f7a74327383700d) of a voucher went through at block 26,313,943.

## Reviewer notes

### Mechanism

claim (PageFaucet.sol, lines 128-160) requires msg.sender to be the voucher's recipient, an unexpired deadline, an unused nonce and the caps, then recovers the EIP-712 voucher digest with ECDSA.tryRecoverCalldata (line 142) and reverts InvalidSignature unless the recovered address equals the stored signer (line 143). It then mints a page with the faucet's GOO (lines 156-157) and transfers it to the caller. setSigner (lines 172-176, onlyOwner) replaces the signer; renounceOwnership is disabled (lines 229-231). At the block the signer is an address with no code and nonce 0, the owner is an account with an EIP-7702 delegation (nonce 16,035), there is no pending owner, the faucet is not paused and pays from its virtual GOO balance in ArtGobblers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claim has none (lines 142-143).
- Ruled out: a direct path: no function mints or hands out a page without a voucher; the owner can only move GOO and ERC-721s out (lines 209-226).
- Ruled out: a rechecked signature with a party that loses: the voucher is a free page; the owner can already void outstanding vouchers by setSigner (lines 171-176) or pause, so the signer's migration adds nothing beyond liveness.
- Ruled out: a path closed for good: not paused at the block, and the owner is an active account that can set a new signer.
- Ruled out: a gas fault: recovery is through OpenZeppelin ECDSA, which forwards all gas to the precompile; no replay is listed for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
