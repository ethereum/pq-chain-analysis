---
id: townbridge-b62bd25c-rotate-signer-before-migrating
format: 2
title: TOWN bridge withdrawals stop if the voucher signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can set a new signer by a direct call
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb62bd25c45478b7c4a33f5268a39f75cdcba9458'
  name: TownBridge
  code: verified
  code_url: https://etherscan.io/address/0xb62bd25c45478b7c4a33f5268a39f75cdcba9458#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf489e4cc5d249312e9f5d005fed73442038d7bbb'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the voucher signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb62bd25c45478b7c4a33f5268a39f75cdcba9458'
  file: contracts/TownBridge.sol
  line: 104
  has: require(ECDSA.recover(digest, signature) == signer, "bad signature");
  says: withdraw recovers the voucher with ECDSA and requires the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xb62bd25c45478b7c4a33f5268a39f75cdcba9458'
  file: contracts/TownBridge.sol
  lines:
  - 118
  - 122
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0xb62bd25c45478b7c4a33f5268a39f75cdcba9458'
  file: contracts/TownBridge.sol
  lines:
  - 80
  - 89
  has: token.safeTransferFrom(msg.sender, address(this), amount);
  says: players deposit their own TOWN into the bridge
  for:
  - what
  - whose
- id: notice
  source: '0xb62bd25c45478b7c4a33f5268a39f75cdcba9458'
  file: contracts/TownBridge.sol
  lines:
  - 41
  - 43
  has: 'WITHDRAW: the game signs an EIP-712 voucher; the player redeems it here.'
  says: deposits credit players in game, and withdrawals redeem game-signed vouchers
  for:
  - what
  - whose
- id: signer
  call: '0xb62bd25c45478b7c4a33f5268a39f75cdcba9458'
  fn: signer()(address)
  is: '0xb7714c652862dea7922c05516fcb63a9b19ecd51'
  says: the stored voucher signer at the block
  for:
  - what
- id: signer-eoa
  code: '0xb7714c652862dea7922c05516fcb63a9b19ecd51'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0xb62bd25c45478b7c4a33f5268a39f75cdcba9458'
  fn: owner()(address)
  is: '0xf489e4cc5d249312e9f5d005fed73442038d7bbb'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xf489e4cc5d249312e9f5d005fed73442038d7bbb'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: paused
  call: '0xb62bd25c45478b7c4a33f5268a39f75cdcba9458'
  fn: withdrawPaused()(bool)
  is: false
  says: withdrawals are open at the block
  for:
  - what
- id: balance
  call: '0xe38ad3e0a58dd8b4ab95a9739a422fd92e7d07d3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb62bd25c45478b7c4a33f5268a39f75cdcba9458'
  is: '4683117373013642970445'
  says: the bridge holds 4,683.117 TOWN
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
- who: r-b62bd25c, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: withdrawals need the stored key''s voucher, and the owner can replace that key
    by a direct call'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw needs the stored signer's voucher; the live owner replaces the signer or pauses by a direct call: PQ-17, INFORMATIONAL."
  claims: "324fb8841ee3cf43667735397977a946e3e11853c900a04575ec271f876f06b3"
related: []
---

## What happens

This bridge pays out the TOWN tokens players deposit for a game when they redeem a voucher signed by one stored key. If that key's account moves to real code, withdrawals stop until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0xb62bd25c45478b7c4a33f5268a39f75cdcba9458#code) recovers the voucher with ECDSA and requires the stored signer; setSigner, owner only, replaces it.
- The [owner](https://etherscan.io/address/0xf489e4cc5d249312e9f5d005fed73442038d7bbb) is an account without code that can call setSigner.

## Reviewer notes

### Mechanism

withdraw (TownBridge.sol, lines 93-108) builds an EIP-712 digest of (to, amount, withdrawNonce[to], deadline), recovers it with OpenZeppelin ECDSA.recover and requires the result to equal the stored signer (line 104), then advances the nonce and transfers TOWN to `to`. The signer is a storage variable (line 54) written by the constructor and by setSigner (lines 118-122, onlyOwner, refuses zero). deposit (lines 80-89) takes players' TOWN and emits Deposited so that an off-chain indexer credits their in-game balance. At the block the signer is 0xb7714c...cd51, an account without code and nonce 0; the owner 0xf489...7bbb is an account without code; withdrawPaused and paused are false; the bridge holds 4,683.117 TOWN, an unpriced token, so value.usd is 0. No function other than withdraw moves TOWN out.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: withdraw only compares ECDSA.recover with signer (line 104).
- Ruled out: a rated voucher finding: a player holds a voucher the game signed, but the operator can already void every outstanding voucher without migrating (setSigner, lines 118-122, or setWithdrawPaused, lines 124-127, both owner only), and the player can cancel and be refunded in game (lines 110-116), so migrating adds nothing.
- Ruled out: something that fails with nobody migrating: the recovery goes through ECDSA.recover with all gas forwarded; no fixed gas amount in the source.
- Ruled out: a closed path: withdrawPaused is false and the signer is set to an account without code at the block.
- Ruled out: an owner sweep of the held TOWN: the contract has no function other than withdraw that transfers tokens out (lines 48-137).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
