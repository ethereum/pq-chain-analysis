---
id: luckystrike-56c66952-fixed-gas-recovery
format: 2
title: LuckyStrike players wait on Oraclize warming its proof signers
status: confirmed
severity: CRITICAL
justification: The proof check has 3,000 gas; only Oraclize sends the callback, so players cannot warm the proof
  signers.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c'
  name: LuckyStrike
  code: verified
  code_url: https://etherscan.io/address/0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c#code
  copies: 7
  family: 2827ac7bf319221dc45217f819e703bb
  upgradeable: 'no'
  admin: '0xf732628f2757a880a5d73b19fb98bc61c1950d81'
value:
  usd: 59
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Tell players not to bet; a draw pays only if Oraclize answers again and warms the signer, and the code cannot
  change.
evidence_level: source
checks:
- id: gas
  source: '0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c'
  file: LuckyStrike.sol
  line: 1328
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c'
  file: LuckyStrike.sol
  line: 1162
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c'
  file: LuckyStrike.sol
  line: 2019
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) public {
  says: the oracle callback is the only path to a jackpot draw
  for:
  - what
- id: cb-sender
  source: '0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c'
  file: LuckyStrike.sol
  line: 2021
  has: require(msg.sender == oraclize_cbAddress());
  says: only Oraclize's callback address may deliver the jackpot draw
  for:
  - action
  - evidence-2
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - justification
  - what
- id: revert
  source: '0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c'
  file: LuckyStrike.sol
  lines:
  - 2023
  - 2025
  has: revert();
  says: a failed proof reverts the whole callback
  for:
  - evidence-2
  - what
- id: pay
  source: '0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c'
  file: LuckyStrike.sol
  line: 2053
  has: winner.transfer(sum[jackpotType]);
  says: only the success branch pays a jackpot pool to its winner
  for:
  - evidence-2
  - what
- id: nootherpay
  source: '0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c'
  file: LuckyStrike.sol
  line: 2072
  has: sum[jackpotType] = 0;
  says: the pool is cleared only in that same success branch
  for:
  - what
- id: play
  source: '0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c'
  file: LuckyStrike.sol
  line: 1917
  has: prize = allocateSum(playerBet, loser);
  says: instant-game bets keep adding to the jackpot pools regardless of a pending draw
  for:
  - whose
- id: s1
  call: '0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c'
  fn: sum(uint8)(uint256)
  args:
  - 1
  is: '2500000000000000'
  says: daily jackpot pool
  for:
  - whose
- id: s2
  call: '0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c'
  fn: sum(uint8)(uint256)
  args:
  - 2
  is: '1500000000000000'
  says: weekly jackpot pool
  for:
  - whose
- id: s3
  call: '0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c'
  fn: sum(uint8)(uint256)
  args:
  - 3
  is: '500000000000000'
  says: monthly jackpot pool
  for:
  - whose
- id: s4
  call: '0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c'
  fn: sum(uint8)(uint256)
  args:
  - 4
  is: '500000000000000'
  says: yearly jackpot pool, from players' bets
  for:
  - whose
- id: no-proxy
  storage: '0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-56c66952, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: the study lead (2026-12-01): the card now also says Provable''s two known callback senders are silent since
    early 2022 (REFUTER.md rule), backed by the sender nonce checks; nothing else changed. CRITICAL PQ-14 kept.'
- who: "skylenet:T-01a28f1f-5ee4-7631-b36d-88218a0622ec, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only Oraclize's callback address delivers the draw (LuckyStrike.sol:2021) and the 3,000-gas recovery fails cold, so the players whose pools are at stake cannot warm the signers; checks re-ran at the block."
  claims: "0c8a741994c75018cb5146ac7e4a5643e514b618012185e1216d7b1dff8b75a1"
related: []
---

## What happens

LuckyStrike pays its jackpot pools only through an Oraclize callback whose proof check has 3,000 gas: enough warm, not 5,900 cold. Only Oraclize's callback address sends it, so players cannot warm the signers, and a failed proof reverts. Provable's known senders are silent since early 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c#code) reverts on a failed proof; only Oraclize's callback address may call it, and only the success branch pays a jackpot pool to its winner.

## Reviewer notes

### Mechanism

__callback (line 2019) requires the Oraclize callback sender (line 2021), then reverts the whole transaction when oraclize_randomDS_proofVerify__returnCode reports a failed proof (lines 2023-2025). That check recovers the Ledger proof's signature through verifySig, which calls safer_ecrecover: call(3000, 1, ...) at line 1328, a constant 3,000 gas. Under the amended text a recovery costs 3,000 gas warm and 5,900 cold, so the fixed call succeeds only when the callback's sender has warmed the signer. Only Oraclize's callback address sends that transaction, and the players whose pools are at stake cannot warm its signers. Left cold, the call fails, the proof never verifies and every __callback reverts; only the success branch pays sum[jackpotType] to the winner and zeroes the pool (lines 2053, 2072). The four jackpot pools (daily, weekly, monthly, yearly) hold 0.005 ETH at block 26,438,999 and keep growing from instant-game bets (play, line 1917, calls allocateSum) whether or not a draw is pending. No other function pays them: getReward, withdrawFromMarketingFund and payDividends each move a different, separate pool. The contract has no proxy and no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an owner or other function paying the jackpot pools: getReward pays reward[msg.sender] (affiliate rewards), withdrawFromMarketingFund pays sum[marketingFund], payDividends pays sum[income]; none reads sum[1..4].
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.
- Ruled out: The draw path is dormant, not closed for good: the connector's admin can register a callback sender again.
- Ruled out: the amended text covering it: only Oraclize's callback address sends the paying transaction, and the players who lose cannot warm its signers (cb-sender).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: re-read for the amended EIP-8151; only Oraclize's callback address can warm the proof signers, not the players who lose.
