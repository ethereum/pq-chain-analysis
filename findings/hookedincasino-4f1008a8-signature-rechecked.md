---
id: hookedincasino-4f1008a8-signature-rechecked
format: 2
title: Players lose signed channel winnings if either signer takes real code
status: confirmed
severity: CRITICAL
justification: No update path; a party that relied on a co-signed state loses its balance if the other signer takes
  real code.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  name: HookedInCasino
  code: verified
  code_url: https://etherscan.io/address/0x4f1008a8617dfb0353b1cd03c398066c55f83b7c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 18
  whose: users
  basis: held
activity: {}
impact: funds-loss
action: Deploy a new contract that asks signers with real code through ERC-1271, and have players close their channels
  here before signers migrate.
evidence_level: source
checks:
- id: ecr
  source: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  file: contracts/HookedInCasino.sol
  lines:
  - 262
  - 263
  has: address result = ecrecover(digest, v, r, s); if (result == address(0)) revert Unauthorized();
  says: the signature check recovers with ecrecover and reverts when it recovers nothing
  for:
  - action
  - evidence-1
  - justification
  - what
- id: base
  source: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  file: contracts/HookedInCasino.sol
  line: 496
  has: (_recover(h, evidence.playerSignature) != base.player || _recover(h, evidence.casinoSignature) != signer)
  says: a base checkpoint must recover to the player and the casino signer
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: auth
  source: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  file: contracts/HookedInCasino.sol
  line: 433
  has: if (_recover(operationHash, step.authorization) != base.player) revert Unauthorized();
  says: each step's operation must be signed by the player
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: state-sig
  source: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  file: contracts/HookedInCasino.sol
  line: 485
  has: if (!disputed && _recover(hashState(next), step.casinoSignature) != signer) revert InvalidState();
  says: the resulting state must be signed by the casino signer
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: flow
  source: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  file: contracts/HookedInCasino.sol
  lines:
  - 374
  - 375
  has: an operation the account signed, followed by the checkpoint the // casino signed after it
  says: a withdrawal is an operation the player signed followed by the checkpoint the casino signed
  for:
  - what
- id: withdraw-ev
  source: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  file: contracts/HookedInCasino.sol
  line: 386
  has: (Checkpoint memory s, bytes32 id) = _derive(evidence.base, _signedBase(evidence), evidence.step, false);
  says: a withdrawal is recorded only from signed evidence
  for:
  - what
- id: zero
  source: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  file: contracts/HookedInCasino.sol
  lines:
  - 494
  - 495
  has: if (h == hashState(Checkpoint(base.player, base.index, 0, bytes32(0), bytes32(0), 0, 0, 0))) {
  says: the zero checkpoint is the one base accepted without signatures
  for:
  - evidence-2
  - justification
  - what
- id: owed
  source: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  file: contracts/HookedInCasino.sol
  lines:
  - 537
  - 539
  has: 'uint256 owed = s.balance + c.deposited + s.withdrawn; uint256 taken = s.deposited + c.claimed; return owed
    > taken ? owed - taken : 0;'
  says: a state is owed its balance and deposits less what claims took; the zero checkpoint owes c.deposited - c.claimed
  for:
  - evidence-2
  - justification
  - what
- id: start
  source: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  file: contracts/HookedInCasino.sol
  lines:
  - 544
  - 556
  has: c.closingBalance = _owed(s);
  says: startClose sets the close balance to what the state is owed
  for:
  - what
- id: start-who
  source: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  file: contracts/HookedInCasino.sol
  line: 547
  has: if (msg.sender != s.player && msg.sender != signer) revert Unauthorized();
  says: only the player or the casino signer starts a close
  for:
  - what
- id: challenge
  source: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  file: contracts/HookedInCasino.sol
  lines:
  - 564
  - 569
  has: c.status != STATUS_CLOSING || block.timestamp >= c.deadline || s.sequence < c.closingSequence
  says: only newer evidence can replace the state a close stands on
  for:
  - evidence-2
  - what
- id: finalize
  source: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  file: contracts/HookedInCasino.sol
  lines:
  - 635
  - 644
  has: 'uint256 protectedAmount = balance < held ? balance : held; uint256 winnings = balance - protectedAmount;'
  says: after the deadline the close pays the protected amount and the rest as winnings
  for:
  - evidence-2
  - what
- id: immutable
  source: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  file: contracts/HookedInCasino.sol
  line: 52
  has: address public immutable signer;
  says: the casino signer is immutable, fixed in the code
  for:
  - action
  - justification
- id: ctor
  source: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  file: contracts/HookedInCasino.sol
  lines:
  - 221
  - 226
  has: (signer, treasury, payoutLimit, allowance, refilledAt) =
  says: the constructor sets the signer once at deployment
  for:
  - notes
- id: protected-src
  source: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  file: contracts/HookedInCasino.sol
  lines:
  - 64
  - 66
  has: 'What the treasury cannot withdraw and no winnings are paid out of: every channel''s deposits and collateral,
    and /// every claim''s protected part.'
  says: protected funds are channel deposits and collateral and claims' protected parts
  for:
  - whose
- id: withdrawable-src
  source: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  file: contracts/HookedInCasino.sol
  lines:
  - 312
  - 315
  has: 'uint256 owed = protectedFunds + unpaidWinnings; return address(this).balance > owed ? address(this).balance
    - owed : 0;'
  says: the treasury can withdraw only what exceeds protected funds and unpaid winnings
  for:
  - whose
- id: deposit-src
  source: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  file: contracts/HookedInCasino.sol
  lines:
  - 295
  - 303
  has: c.deposited += amount; c.principal += amount; protectedFunds += amount;
  says: a deposit adds to the channel's deposit and to protected funds
  for:
  - whose
- id: signer
  call: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  fn: signer()(address)
  is: '0x606Aa6d6359C1c57Ba2BE1CB6Aa1a410c702B450'
  says: the casino signer is 0x606Aa6d6359C1c57Ba2BE1CB6Aa1a410c702B450
  for:
  - notes
- id: treasury
  call: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  fn: treasury()(address)
  is: '0x02b1ad8A992BF581a930CCaB660e20e821884001'
  says: the treasury is 0x02b1ad8A992BF581a930CCaB660e20e821884001
  for:
  - notes
- id: limit
  call: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  fn: payoutLimit()(uint256)
  is: '0'
  says: the payout limit is 0 at the block
  for:
  - evidence-3
- id: allowance
  call: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  fn: payoutAllowance()(uint256)
  is: '0'
  says: no house cash is allowed out at the block
  for:
  - notes
- id: protected
  call: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  fn: protectedFunds()(uint256)
  is: '9980881180343669'
  says: protected funds are 9,980,881,180,343,669 wei
  for:
  - evidence-3
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  is: '9980881180343669'
  says: the contract holds 9,980,881,180,343,669 wei at the block
  for:
  - evidence-3
  - whose
- id: house
  call: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  fn: withdrawableHouse()(uint256)
  is: '0'
  says: nothing is the treasury's to withdraw
  for:
  - evidence-3
  - whose
- id: period
  call: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  fn: CHALLENGE_PERIOD()(uint256)
  is: '604800'
  says: a close leaves 604,800 seconds (7 days) for newer evidence
  for:
  - evidence-2
- id: signer-code
  code: '0x606aa6d6359c1c57ba2be1cb6aa1a410c702b450'
  is: empty
  says: the signer is an account without code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x606aa6d6359c1c57ba2be1cb6aa1a410c702b450'
  is: 4
  says: the signer key has sent transactions and is live
  for:
  - notes
- id: treasury-code
  code: '0x02b1ad8a992bf581a930ccab660e20e821884001'
  is: empty
  says: the treasury is an account without code at the block
  for:
  - notes
- id: treasury-nonce
  nonce: '0x02b1ad8a992bf581a930ccab660e20e821884001'
  is: 19
  says: the treasury key has sent transactions and can set the limit
  for:
  - evidence-3
- id: no-proxy
  storage: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
- id: no-setter
  selector: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner function
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: no-owner
  selector: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - justification
- id: no-1271
  bytecode: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - action
- id: no-1271-shift
  bytecode: '0x4f1008a8617dfb0353b1cd03c398066c55f83b7c'
  has: 630b135d3f60e11b
  absent: true
  says: the ERC-1271 selector is not built by a shift either
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4f1008a8, the row's refuter
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-169, the reader who settled the row
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: HookedInCasino (verified source): a state-channel casino whose withdraw, startClose, challengeClose
    and dispute rebuild a channel state from checkpoints signed by both the immutable casino signer and the player,
    checked on chain at settlement after the player played on them. A signer with real code recovers nothing, so
    the co-signed state fails and only the unsigned zero checkpoint (deposits minus claims) survives; the player
    loses winnings above deposits and the house loses the player''s losses. payoutLimit is 0 at the block (the treasury
    EOA, nonce 19, can raise it); the contract holds 0.00998 ETH, all protected funds; the signer is an EOA (nonce
    4). No ERC-1271, no setter, owner or upgrade, not a proxy, and a 7-day challenge window keeps the other party''s
    state enforceable. Refuter agreed with every part. CRITICAL PQ-15, funds-loss.'
- who: "reader-169"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source checks confirm both channel-state signatures use ecrecover, only the unsigned zero checkpoint survives either signer taking real code, and the signer is immutable with no update path."
  claims: "21bf912b31616b4de159788fbb1a0c52b6c23aad16fd16ccd871954c21be952c"
related: []
---

## What happens

Player and casino signer co-sign channel states off chain; the contract recovers both with ECDSA on chain. If a signer's account takes real code, the state fails; only the unsigned zero checkpoint remains, returning deposits. The player loses winnings above them; the house loses the player's losses.

## Evidence

- [HookedInCasino](https://etherscan.io/address/0x4f1008a8617dfb0353b1cd03c398066c55f83b7c#code) recovers each state's player and signer signatures with ecrecover and reverts when it recovers nothing.
- [The zero checkpoint](https://etherscan.io/address/0x4f1008a8617dfb0353b1cd03c398066c55f83b7c#code) needs no signature and owes only the deposits; a newer state needs both signatures again.
- [The contract](https://etherscan.io/address/0x4f1008a8617dfb0353b1cd03c398066c55f83b7c) holds 0.00998 ETH, all protected funds; the payout limit is 0 at this block.

## Reviewer notes

### Mechanism

_recover (249-265) calls ecrecover with all gas and reverts Unauthorized when it returns address(0). _signedBase (490-499) accepts only the zero checkpoint with no signatures; any other base must recover to base.player and the immutable signer (line 52). _derive (425-486) requires step.authorization to recover to base.player (433) and, unless disputed, step.casinoSignature to signer (485). withdraw (382-420), startClose (544-556), challengeClose (558-588) and dispute (595-632) settle only through these checks. A close started on the zero checkpoint owes c.deposited - c.claimed through _owed (535-540); after CHALLENGE_PERIOD (604,800 s) finalizeClose (635-658) makes a claim with no winnings. challengeClose replaces it only with a strictly newer state, which needs both signatures again. A signer whose account has real code makes every state it signed revert: the other party falls back to the zero checkpoint, losing the balance above the deposits (the player's winnings, or the house's share of the player's loss). The signer gains when the check fails, so the amended vouch and warm-signer rules do not help. The signer is immutable and there is no owner or upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with real code: neither ERC-1271 selector is in the code, and _recover ends in ecrecover (249-265).
- Ruled out: A way to replace the signer or upgrade: signer is immutable (line 52), set in the constructor (221-227); no setSigner, owner or upgrade selector, and the EIP-1967 slot is empty.
- Ruled out: The casino signer taking back a player's state without migrating: a close on the zero checkpoint leaves 7 days for the player to answer with the signed state; it cannot void it, and withdrawableHouse is 0.
- Ruled out: The player taking back the house's state without migrating: a zero-checkpoint close opens 7 days for the house's challenge with the player's signed state; only migration stops it.
- Ruled out: Same-call signature uses (collateral offer line 357, bet quote line 602) are signed for one call, not a state relied on before; not part of this finding.
- Ruled out: Dormancy: payoutLimit is 0 at the block, so no house cash is paid as winnings now; the treasury (EOA, nonce 19) can raise it with setPayoutLimit (line 339). The contract holds 0.00998 ETH of protected funds.
- Ruled out: The signature checks are this contract's own; its only calls out are ecrecover and the payment sends (lines 320, 724).
- Ruled out: Nothing fails on activation day with nobody migrating: _recover gives ecrecover all gas (line 262), so the higher price breaks no call; no replay is in the dossier.
- Ruled out: The dossier has no scan, use or replay data for this address; no real transaction is cited.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
