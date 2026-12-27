---
id: coinbrawlethledger-2b82eb21-fixed-signer
format: 2
title: Duel settlements and co-signed withdrawals stop if the server key gets real code
status: confirmed
severity: CRITICAL
justification: Breaks only if the server key moves to real code; then unsettled wins are lost, and players keep
  a 48-hour exit.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b82eb21ac2b67d681a710707b6f877c6c66d240'
  name: CoinBrawlEthLedger
  code: verified
  code_url: https://etherscan.io/address/0x2b82eb21ac2b67d681a710707b6f877c6c66d240#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: funds-loss
unfixed: third-party
action: Settle every signed result and move players to a new ledger with a new key before the server key's account
  migrates.
evidence_level: source
checks:
- id: recover-w
  source: '0x2b82eb21ac2b67d681a710707b6f877c6c66d240'
  file: project/ethereum-src/CoinBrawlEthLedger.sol
  line: 159
  has: if (ECDSA.recover(_hashTypedDataV4(hashWithdrawal(w)), serverSignature) != resultSigner) revert InvalidSignature();
  says: a withdrawal needs an ECDSA signature that recovers resultSigner
  for:
  - evidence-1
  - justification
  - what
- id: recover-s
  source: '0x2b82eb21ac2b67d681a710707b6f877c6c66d240'
  file: project/ethereum-src/CoinBrawlEthLedger.sol
  line: 244
  has: if (ECDSA.recover(_hashTypedDataV4(hashResult(r)), s.resultSignature) != resultSigner) revert InvalidSignature();
  says: settling a duel needs an ECDSA signature of the result that recovers resultSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x2b82eb21ac2b67d681a710707b6f877c6c66d240'
  file: project/ethereum-src/CoinBrawlEthLedger.sol
  line: 56
  has: address public immutable resultSigner;
  says: the server key is an immutable
  for:
  - action
  - evidence-1
  - what
- id: ctor
  source: '0x2b82eb21ac2b67d681a710707b6f877c6c66d240'
  file: project/ethereum-src/CoinBrawlEthLedger.sol
  line: 99
  has: resultSigner = signer;
  says: the constructor is where the server key is set
  for:
  - action
  - evidence-1
  - what
- id: player
  source: '0x2b82eb21ac2b67d681a710707b6f877c6c66d240'
  file: project/ethereum-src/CoinBrawlEthLedger.sol
  line: 154
  has: if (msg.sender != w.player) revert NotPlayer();
  says: only the player sends a co-signed withdrawal, not the server
  for:
  - what
- id: exit
  source: '0x2b82eb21ac2b67d681a710707b6f877c6c66d240'
  file: project/ethereum-src/CoinBrawlEthLedger.sol
  lines:
  - 179
  - 189
  has: uint256 amount = balanceOf[msg.sender];
  says: finalizeExit pays the caller's whole balance once its exit delay has passed, with no signature
  for:
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2b82eb21ac2b67d681a710707b6f877c6c66d240'
  fn: resultSigner()(address)
  is: '0x609f1c95d0c28a90956712c22358f70754f7b434'
  says: the server key
  for:
  - action
  - what
- id: signer-code
  code: '0x609f1c95d0c28a90956712c22358f70754f7b434'
  is: empty
  says: the server key's account has no code at the block
  for:
  - action
- id: exitdelay
  call: '0x2b82eb21ac2b67d681a710707b6f877c6c66d240'
  fn: exitDelay()(uint256)
  is: '172800'
  says: the exit delay is 172,800 seconds, 48 hours
  for:
  - evidence-2
  - justification
  - what
- id: total
  call: '0x2b82eb21ac2b67d681a710707b6f877c6c66d240'
  fn: totalBalances()(uint256)
  is: '0'
  says: no player balance is held at the block
  for:
  - whose
- id: fees
  call: '0x2b82eb21ac2b67d681a710707b6f877c6c66d240'
  fn: accruedFees()(uint256)
  is: '208796129270053'
  says: the fees owed to the fee recipient
  for:
  - whose
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2b82eb21ac2b67d681a710707b6f877c6c66d240'
  is: '208796129270053'
  says: the contract's ETH equals its accrued fees
  for:
  - whose
- id: exit-bal
  source: '0x2b82eb21ac2b67d681a710707b6f877c6c66d240'
  file: project/ethereum-src/CoinBrawlEthLedger.sol
  line: 184
  has: uint256 amount = balanceOf[msg.sender];
  says: the exit pays the player's balance as it stands, which an unsettled duel has not changed
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x2b82eb21, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and justification: besides the 48-hour exit, signed results of duels not yet settled can
    never settle once the server key has code (immutable signer, line 244), and their losers exit with undebited
    balances (line 184); say that winners of unsettled duels lose their winnings; impact (stated as liveness): for
    an unprepared migration it is funds-loss for players with unsettled wins, not liveness; INFORMATIONAL stays;
    action (minor): add settling every signed result before the key migrates (the card was edited after this answer)'
- who: reader-191, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CoinBrawlEthLedger settles duels and pays co-signed withdrawals only on an ECDSA signature from an
    immutable server key; players exit after 48 hours without a signature. Kept as PQ-17 fixed-signer, INFORMATIONAL,
    unfixed third-party (players send withdrawals and winners send results; neither can make the server key vouch).
    Corrected by the reader on the refuter''s objection: impact liveness to funds-loss, because a signed but unsettled
    result can no longer settle and the loser exits with a full balance (line 184), so the winner loses the win;
    what-2, justification and action now say so and tell the team to settle every signed result first. totalBalances
    is 0 at the block.'
- who: "reader-191"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settle and withdraw recover only to immutable resultSigner (lines 56, 99, 159, 244), no setter; settle is open to anyone, so winners can't make the key vouch; exit pays at 184"
  claims: "865d0d8bde37cdc92b99715b20e026627b71cc1931514724592d2f27b4ae78b8"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 13 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "3b9eda9063e2be4f4d98db7b77aba19ab954f9aaee914b7d72cd09fb9e656b52"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 13 checks and header facts re-ran ok, no other card covers this issue; a signed result can no longer settle and the winner loses the winnings: CRITICAL by R3/R4."
  claims: "3b9eda9063e2be4f4d98db7b77aba19ab954f9aaee914b7d72cd09fb9e656b52"
related: []
---

## What happens

This ledger settles duels and pays co-signed withdrawals only on an ECDSA signature from its server key, fixed at deployment. Players send withdrawals and cannot make that key vouch. If its account takes real code, both stop: winners of unsettled duels lose their wins; players exit after 48 hours.

## Evidence

- [withdraw and settle](https://etherscan.io/address/0x2b82eb21ac2b67d681a710707b6f877c6c66d240#code) compare the ECDSA-recovered address with an immutable signer set only in the constructor.
- [finalizeExit](https://etherscan.io/address/0x2b82eb21ac2b67d681a710707b6f877c6c66d240#code) pays a player's balance after a 48-hour delay, with no signature.

## Reviewer notes

### Mechanism

_withdraw (lines 153-164) requires msg.sender to be the player named in the withdrawal, then ECDSA.recover of the EIP-712 withdrawal digest must equal resultSigner. _settle (lines 228-261), reached from settle (anyone) and settleAndWithdraw, requires ECDSA.recover of the result digest to equal resultSigner before moving the loser's stake to the winner. resultSigner is immutable, assigned only in the constructor (line 99), which also required it to have no code then; the contract has no owner, setter or upgrade. If the server key's account takes real code, recover no longer returns it and both paths revert. Withdrawals are sent by players, who cannot make the server's account vouch, so the amended text does not cover them. Settlement can be sent by anyone, including the operator, whose own code could vouch in its own transaction. Players keep requestExit then finalizeExit (lines 168-190), which pays their whole balance after exitDelay (172,800 seconds) with no signature. At the block totalBalances is 0; the contract's ETH equals accruedFees, which claimFees pays to the immutable fee recipient with no signature. A signed result for a duel nobody has settled can no longer settle once the key's account has code (settle re-checks it, line 244), and finalizeExit pays the loser its full balance (line 184), so the winner of an unsettled duel loses the winnings; totalBalances is 0 at the block, so no player money is held now.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size path for the server key: lines 159 and 244 call ECDSA.recover only and compare with resultSigner.
- Ruled out: A direct path for the key holder: resultSigner appears only at lines 56, 99, 159 and 244; no function is gated on msg.sender being that key.
- Ruled out: A replaceable key: no setter, owner or upgrade; the facts read no proxy and no owner.
- Ruled out: Key already unusable: resultSigner has no code at the block and has sent no transaction, which is expected of a key that signs off chain.
- Ruled out: Player wallet signatures: OpenZeppelin 5.6.1 SignatureChecker asks an account with code through ERC-1271 first (lines 49-53), so a migrated player wallet is not affected.
- Ruled out: Not ruled out, a separate issue for the reader: a session-key intent is checked with ECDSA only (line 289-290) when a duel settles, after the opponent played against it; a loser whose session key account took real code could void that intent. That is a different key and root issue from this row.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others lose funds, with no update path.
