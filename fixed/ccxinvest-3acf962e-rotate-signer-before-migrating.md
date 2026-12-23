---
id: ccxinvest-3acf962e-rotate-signer-before-migrating
format: 2
title: CCXInvest withdrawal signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the stored signer moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3acf962efa3288b0f7dee33f8060be53cf6e817f'
  name: CCXInvest
  code: verified
  code_url: https://etherscan.io/address/0x3acf962efa3288b0f7dee33f8060be53cf6e817f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaa9058fa1fdb90cc5cef4754ee6685a2dd20ba03'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignController before the signer's account moves to real code.
evidence_level: source
checks:
- id: withdraw
  source: '0x3acf962efa3288b0f7dee33f8060be53cf6e817f'
  file: contracts/CCXInvest.sol
  lines:
  - 109
  - 116
  has: verifySign(uniqueId, userId, msg.sender, ccxAmount, sign);
  says: withdraw checks the signature, then transfers CCX to the caller
  for:
  - what
- id: ecdsa
  source: '0x3acf962efa3288b0f7dee33f8060be53cf6e817f'
  file: contracts/CCXInvest.sol
  lines:
  - 167
  - 181
  has: signController ==
  says: the recovered address must equal the stored signController, with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x3acf962efa3288b0f7dee33f8060be53cf6e817f'
  file: contracts/CCXInvest.sol
  lines:
  - 188
  - 197
  has: function setSignController(address _signController) external onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3acf962efa3288b0f7dee33f8060be53cf6e817f'
  fn: signController()(address)
  is: '0x1b6d4b0c899ab3df6dd84137dd27c8b6a620e8d9'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x1b6d4b0c899ab3df6dd84137dd27c8b6a620e8d9'
  is: empty
  says: the signer has no code at the block, so its signatures count today
  for:
  - notes
- id: owner
  call: '0x3acf962efa3288b0f7dee33f8060be53cf6e817f'
  fn: owner()(address)
  is: '0xaa9058fa1fdb90cc5cef4754ee6685a2dd20ba03'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xaa9058fa1fdb90cc5cef4754ee6685a2dd20ba03'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: owner-live
  nonce: '0xaa9058fa1fdb90cc5cef4754ee6685a2dd20ba03'
  min: 91
  says: the owner has sent at least 91 transactions
  for:
  - notes
- id: token
  call: '0x3acf962efa3288b0f7dee33f8060be53cf6e817f'
  fn: ccxToken()(address)
  is: '0xfa20f3acdc556ab172405e8814b0d4c4f8ae1627'
  says: the token withdraw pays out
  for:
  - what
- id: balance
  call: '0xfa20f3acdc556ab172405e8814b0d4c4f8ae1627'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3acf962efa3288b0f7dee33f8060be53cf6e817f'
  is: '443314576745250001719000'
  says: the contract holds about 443,315 CCX (18 decimals)
  for:
  - what
- id: sweep
  source: '0x3acf962efa3288b0f7dee33f8060be53cf6e817f'
  file: contracts/CCXInvest.sol
  line: 126
  has: function withdrawTokens(address token, uint256 amount) external onlyOwner {
  says: the owner can move any token out without a signature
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
- who: r-3acf962e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CCXInvest: withdraw pays CCX only if ecrecover gives the stored signController, with no ERC-1271
    path and no fixed gas. The owner, a live account without code, can replace it with setSignController. A migration
    notice: LOW re-rated INFORMATIONAL, impact liveness. Not a rated voucher finding: the signature is checked in
    the call that pays, and the owner can void an issued voucher without migrating. It holds about 443,315 unpriced
    CCX. The refuter agreed, with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: verifySign (CCXInvest.sol:167-181) requires signController == ecrecover with no ERC-1271 branch; setSignController (188) is onlyOwner; signer and owner have no code, with nonces 0 and 91 read at the block."
  claims: "2e44f0afa580509c339b27e018fd122717a7fb62f76accfb3b3b8705d4d89f41"
related: []
---

## What happens

CCXInvest pays CCX tokens to a user only when its one stored signer key signs the withdrawal with ECDSA; it holds about 443,000 CCX. If the signer's account moves to real code, withdrawals stop; an EIP-7702 delegation keeps working. The owner can still replace the signer.

## Evidence

- [verifySign](https://etherscan.io/address/0x3acf962efa3288b0f7dee33f8060be53cf6e817f#code) requires the address ecrecover returns to equal the stored signController.
- [setSignController](https://etherscan.io/address/0x3acf962efa3288b0f7dee33f8060be53cf6e817f#code) lets the owner, an account without code, install a new signer.

## Reviewer notes

### Mechanism

withdraw (lines 100-119) calls verifySign with msg.sender as the user, then transfers CCX to the caller. verifySign (lines 146-182) hashes uniqueId, userId, user, amount, nonce, time and this address, marks uniqueId used, and requires signController == ecrecover(eth-signed hash). Under EIP-8151 ecrecover returns nothing once the signController account has real code, so every withdrawal reverts. setSignController (lines 188-197, onlyOwner) replaces the signer; the owner at the block is 0xaa9058fa..., an account without code with nonce 91. The stored signer 0x1b6d4b0c... has no code and nonce 0 (it signs off chain only); presumed live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: verifySign has none (lines 167-181).
- Ruled out: a rated voucher finding: the signature is checked in the same call that pays, and the owner can already void an issued voucher without migrating (setSignController, or withdrawTokens at lines 126-136 which sends any token to the owner).
- Ruled out: a key already unset or with real code: signController and owner both read as accounts without code at the block.
- Ruled out: a fixed gas amount: ecrecover is called as the Solidity builtin, which forwards all gas.
- Ruled out: a direct path for users: withdraw is the only function that pays CCX to a user; withdrawTokens pays only the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
