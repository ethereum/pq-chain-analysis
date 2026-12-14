---
id: apearenaescrow-013606a2-rotate-signer-before-migrating
format: 2
title: Wager escrow stops settling if its result signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Settlement stops only if the result signer moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x013606a291cca77523c993f8068a8c0129b6e7d7'
  name: ApeArenaEscrow
  code: verified
  code_url: https://etherscan.io/address/0x013606a291cca77523c993f8068a8c0129b6e7d7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x612b6ad8a6b90200dd79f173b53bac71f926d61c'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Settle funded wagers, then pause and replace the result signer with setResultSigner before its account moves
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x013606a291cca77523c993f8068a8c0129b6e7d7'
  file: contracts/escrow.sol
  line: 875
  has: signer = ecrecover(digest, v, r, s);
  says: the result signature is recovered with ecrecover
  for:
  - evidence-1
- id: ecdsa
  source: '0x013606a291cca77523c993f8068a8c0129b6e7d7'
  file: contracts/escrow.sol
  line: 349
  has: if (_recoverSigner(digest, signature) != wager.resultSignerSnapshot) revert InvalidSignature();
  says: settleWager accepts only the signer stored for the wager
  for:
  - evidence-1
  - justification
  - what
- id: snapshot
  source: '0x013606a291cca77523c993f8068a8c0129b6e7d7'
  file: contracts/escrow.sol
  line: 308
  has: wager.resultSignerSnapshot = signer;
  says: joinWager stores the current result signer when the wager is funded
  for:
  - evidence-1
  - what
- id: voided
  source: '0x013606a291cca77523c993f8068a8c0129b6e7d7'
  file: contracts/escrow.sol
  line: 333
  has: if (wager.resultSignerSnapshot != resultSigner) revert InvalidSignature();
  says: after a rotation, wagers funded under the old signer can no longer be settled
  for:
  - action
- id: rotate
  source: '0x013606a291cca77523c993f8068a8c0129b6e7d7'
  file: contracts/escrow.sol
  lines:
  - 536
  - 543
  has: function setResultSigner(address newSigner) external onlyOwner whenPaused {
  says: the owner replaces the result signer while paused, with an account that has no code
  for:
  - action
  - evidence-2
  - justification
- id: refund
  source: '0x013606a291cca77523c993f8068a8c0129b6e7d7'
  file: contracts/escrow.sol
  lines:
  - 385
  - 392
  has: function refundExpiredFundedWager(uint256 wagerId) external nonReentrant {
  says: either player gets both stakes credited back after the resolution deadline, without a signature
  for:
  - what
- id: owner
  call: '0x013606a291cca77523c993f8068a8c0129b6e7d7'
  fn: owner()(address)
  is: '0x612b6ad8a6b90200dd79f173b53bac71f926d61c'
  says: the owner that can rotate the signer
  for:
  - evidence-2
  - justification
- id: owner-live
  nonce: '0x612b6ad8a6b90200dd79f173b53bac71f926d61c'
  is: 481
  says: the owner account sends transactions
  for:
  - notes
- id: signer
  call: '0x013606a291cca77523c993f8068a8c0129b6e7d7'
  fn: resultSigner()(address)
  is: '0x12ac5e1852269f212d6323b406cc7e3bfb12239b'
  says: the stored result signer
  for:
  - notes
- id: signer-code
  code: '0x12ac5e1852269f212d6323b406cc7e3bfb12239b'
  is: empty
  says: the result signer has no code today
  for:
  - notes
- id: paused
  call: '0x013606a291cca77523c993f8068a8c0129b6e7d7'
  fn: paused()(bool)
  is: false
  says: the escrow is not paused
  for:
  - notes
- id: wagers
  call: '0x013606a291cca77523c993f8068a8c0129b6e7d7'
  fn: nextWagerId()(uint256)
  is: 2
  says: one wager has been created
  for:
  - notes
- id: settle
  tx: '0x2bf939bd2679d7c773df86cc6b65c3f2fbde10e12ca665118b604ec1c12189ed'
  to: '0x013606a291cca77523c993f8068a8c0129b6e7d7'
  ok: true
  says: settleWager settled wager 1 with the result signer's signature
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x013606a291cca77523c993f8068a8c0129b6e7d7'
  is: 20000000000000
  says: the escrow holds 0.00002 ETH
  for:
  - whose
- id: fees
  call: '0x013606a291cca77523c993f8068a8c0129b6e7d7'
  fn: accruedETHFees()(uint256)
  is: 20000000000000
  says: all the ETH held is accrued platform fees
  for:
  - whose
- id: liability
  call: '0x013606a291cca77523c993f8068a8c0129b6e7d7'
  fn: totalETHLiability()(uint256)
  is: 20000000000000
  says: the ETH owed equals the fees, so no player ETH is held
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-013606a2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ApeArenaEscrow: settles a wager only on an ECDSA signature from the result signer stored when
    the wager was funded (plain ecrecover, no ERC-1271; lines 349, 875); if that account takes real code, settlement
    stops, but either player can still reclaim both stakes after the resolution deadline. The owner (live delegated
    account, nonce 481) can replace the signer with setResultSigner only while paused, which strands funded wagers''
    settlement (line 333), so the action says settle funded wagers first. Re-rated LOW to INFORMATIONAL PQ-17. Holds
    only accrued fees in ETH (whose: operator). Refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settleWager recovers with ecrecover and requires the signer snapshotted at funding, players can reclaim stakes after the resolution deadline, and the owner can replace the signer while paused; all backed by passing checks. INFORMATIONAL fits a key holder's migration with a refund path and an owner rotation."
  claims: "358b5aba532469e70f6df4c755ebd2e8c42fafc8144c8a51ffa77fc468643dcc"
related: []
---

## What happens

This wager escrow pays out a funded wager only on a result signed with ECDSA by the result signer stored when the wager was funded. If that account moves to real code, settlement stops; players get their stakes back after the resolution deadline.

## Evidence

- [settleWager](https://etherscan.io/address/0x013606a291cca77523c993f8068a8c0129b6e7d7#code) recovers the result signature with ecrecover and requires the signer stored when the wager was funded.
- [setResultSigner](https://etherscan.io/address/0x013606a291cca77523c993f8068a8c0129b6e7d7#code) lets the owner replace the key while the escrow is paused; it refuses an account with code.

## Reviewer notes

### Mechanism

joinWager stores the current resultSigner in the wager (line 308). settleWager (lines 319-363) requires that snapshot to equal the current resultSigner (line 333), recovers the signature over the result with ecrecover (lines 859-877) and requires it to equal the snapshot (line 349), then credits the winner or both refunds. setResultSigner (lines 536-545, onlyOwner and whenPaused) installs a new signer that has no code; rotating voids settlement of wagers funded under the old signer, which stay refundable by either player after the resolution deadline through refundExpiredFundedWager (lines 385-394). At block 26,438,999 the escrow is not paused, the owner and treasury are 0x612b...d61c (an account with an EIP-7702 delegation, 481 transactions), the result signer 0x12ac...239b has no code and has sent no transaction, and one wager was created (nextWagerId 2), which settleWager settled in transaction 0x2bf9...89ed. The ETH held equals the accrued platform fees, which the treasury claims without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _recoverSigner calls only ecrecover (lines 859-877).
- Ruled out: a rated signature-rechecked issue: players fund before any result is signed, the owner can already void a signed result by pausing and rotating (lines 333, 536), and funded wagers are refundable after the deadline (lines 385-394).
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover in Solidity, and the dossier lists no replay that fails.
- Ruled out: ERC-20 and ERC-721 holdings: tokens allowed are known only from logs; the card makes no claim that the escrow holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
