---
id: entrypoint-ea3e5a86-kzg-opening
format: 2
title: "A forged KZG opening withdraws this rollup's deposits and slashes its sequencers"
status: confirmed
severity: MEDIUM
justification: "A forged KZG opening takes the deposits; the owner can move them to a new contract, but only before a forgery."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  name: "Entrypoint"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2e991c2ae866b46c0ea5775ffea9d52b77ece150"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: "Before any forgery, move the pool with changeYieldSource to a contract with a post-quantum check, and have sequencers exit."
evidence_level: source
checks:
- id: kzg
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: BlobData.sol
  line: 186
  has: "0x0A, // point evaluation precompile address"
  says: block data in blobs is checked with KZG openings
  for: [what, evidence-1]
- id: single
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: BlobData.sol
  line: 173
  has: "// Load the inputs for the point evaluation precompile into memory. The inputs to the point evaluation"
  says: each region word is opened at its own evaluation point
  for: [what, evidence-1]
- id: post
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: Entrypoint.sol
  line: 55
  has: "function post(BlockData memory data, uint256[] memory blobIndices) external {"
  says: sequencers post blocks with their data in blobs
  for: [what]
- id: withdraw
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: Withdraw.sol
  line: 31
  has: "function withdraw("
  says: withdrawals prove output leaves of posted blocks
  for: [what, evidence-1]
- id: challenge
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: TransactionChallenge.sol
  line: 36
  has: "function challengeTxZK("
  says: anyone may challenge a posted transaction by opening two blob regions
  for: [what, evidence-2]
- id: opening
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: TransactionChallenge.sol
  line: 59
  has: "validateRegionOpening(region);"
  says: the challenge trusts the opening to return the block's real data
  for: [what, evidence-2]
- id: slash-call
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: TransactionChallenge.sol
  line: 153
  has: "slash(data.sequencer, data.blockNr);"
  says: a proven fraud slashes the sequencer
  for: [what, evidence-2]
- id: rollback-call
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: TransactionChallenge.sol
  line: 154
  has: "rollback(data.blockNr, rollbackTargetBlock);"
  says: and rolls the chain back to before the challenged block
  for: [what, evidence-2]
- id: slash
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: SequencerRegistry.sol
  line: 86
  has: "function slash(address sequencer, uint256 blockNumber) internal {"
  says: slashing deactivates the sequencer and records the caller as challenger
  for: [what, notes]
- id: challenger
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: SequencerRegistry.sol
  line: 95
  has: "sequencers[sequencer].challenger = payable(msg.sender);"
  says: the challenger is whoever sent the false challenge
  for: [what, notes]
- id: half
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: SequencerRegistry.sol
  line: 115
  has: "(bool success,) = status.challenger.call{value: status.stakeAmount * STAKE_DIVISOR / 2}(\"\");"
  says: the challenger takes half the sequencer's stake after the window
  for: [what, notes]
- id: window
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: SequencerRegistry.sol
  line: 19
  has: "uint256 constant CHALLENGE_WINDOW = 3600;"
  says: one hour passes before the reward can be claimed, and the stake cannot be withdrawn in it
  for: [what, notes]
- id: fund
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: SequencerRegistry.sol
  line: 75
  has: "function fund() external payable {"
  says: a sequencer's stake is ETH held by this contract
  for: [what, notes]
- id: stake-req
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: SequencerRegistry.sol
  line: 24
  has: "uint256 public requiredStake = 20 ether / STAKE_DIVISOR;"
  says: the bond is 20 ETH by default and the owner can raise it to 200
  for: [what, notes]
- id: immutable
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: Spine.sol
  line: 36
  has: "ITransferVerifier public immutable transactionZkVerifier;"
  says: the transaction verifier is immutable
  for: [justification, action, what]
- id: ctor
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: Entrypoint.sol
  line: 38
  has: "transactionZkVerifier = _transactionZkVerifier;"
  says: it is set once, by the constructor
  for: [justification, action]
- id: no-set-verifier
  selector: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  fn: "setTransactionZkVerifier(address)"
  absent: true
  says: the owner has no function to replace it
  for: [justification, action]
- id: no-set-update-verifier
  selector: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  fn: "setPredictableUpdateVerifier(address)"
  absent: true
  says: nor the update verifier
  for: [justification, action]
- id: verifier-call
  call: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  fn: "transactionZkVerifier()(address)"
  is: "0x883083542841De5736e2158940254d634D461F43"
  says: the live verifier
  for: [what, evidence-2]
- id: no-upgrade
  bytecode: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  has: "4f1ef286"
  absent: true
  says: no upgradeToAndCall
  for: [justification, action, upgradeable]
- id: no-proxy
  storage: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not a proxy
  for: [justification, action, notes, upgradeable]
- id: admin-slot
  storage: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: no proxy admin
  for: [justification, action]
- id: owner
  call: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  fn: "owner()(address)"
  is: "0x2e991c2Ae866B46c0EA5775fFEa9d52B77ECE150"
  says: one live owner, whose functions are the first-look list, the stake requirement and the ownership handover
  for: [notes, admin]
- id: stake-now
  call: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  fn: "requiredStake()(uint256)"
  is: 0
  says: the owner set the requirement to zero on 2026-02-02
  for: [notes]
- id: withdraw-open
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: Withdraw.sol
  line: 55
  has: "validateSingle(l2blobhash, commitment, blobIndex, leafHash, proof);"
  says: a withdrawal's leaf is checked against the block only by a KZG opening
  for: [what, evidence-1, justification]
- id: withdraw-pay
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: Withdraw.sol
  line: 64
  has: "yieldRouter.triggerWithdraw(address(leaf.asset), leaf.amount, address(uint160(uint256(leaf.blinding))));"
  says: the leaf names the token, the amount and the recipient
  for: [what, evidence-1, justification]
- id: router
  call: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  fn: "yieldRouter()(address)"
  is: "0x9f05b9982b18152d84ee5d354bffea49268b2096"
  says: the contract that holds the deposits
  for: [what, evidence-1, notes]
- id: router-pays
  source: "0x9f05b9982b18152d84ee5d354bffea49268b2096"
  file: YieldRouter.sol
  line: 89
  has: "sources[asset].withdraw(userAmount, destination, address(this));"
  says: the router pays the amount to the recipient from the token's vault
  for: [what, evidence-1]
- id: pool
  call: "0x9f05b9982b18152d84ee5d354bffea49268b2096"
  fn: "priorBalances(address)(uint256)"
  args: ["0x06dca2a358369ea320dfc36003cc2bcb4131c0ac"]
  is: 1000000000000000000000000
  says: the pool holds 1,000,000 units of one token
  for: [evidence-1, notes]
- id: test-token
  call: "0x06dca2a358369ea320dfc36003cc2bcb4131c0ac"
  fn: "name()(string)"
  is: "PGP Testnet Token"
  says: the token is a test token
  for: [evidence-1, notes]
- id: move-pool
  source: "0x9f05b9982b18152d84ee5d354bffea49268b2096"
  file: YieldRouter.sol
  line: 96
  has: "function changeYieldSource(address token, IERC4626 newSource) external onlyOwner {"
  says: the router's owner can move the pool to a vault it names
  for: [notes, action, evidence-3]
- id: move-ok
  call: "0x9f05b9982b18152d84ee5d354bffea49268b2096"
  fn: "changeYieldSource(address,address)()"
  args: ["0x06dca2a358369ea320dfc36003cc2bcb4131c0ac", "0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a"]
  from: "0x2e991c2ae866b46c0ea5775ffea9d52b77ece150"
  override:
    "0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a":
      code: "0x6323b872dd60e01b5f52336004523060245260043560445260205f60645f5f7306dca2a358369ea320dfc36003cc2bcb4131c0ac5af160205ff3"
  is: "0x"
  says: the owner moves the pool to a stand-in contract that pulls the tokens it is told to deposit
  for: [justification, action, evidence-3, notes]
- id: move-other
  call: "0x9f05b9982b18152d84ee5d354bffea49268b2096"
  fn: "changeYieldSource(address,address)"
  args: ["0x06dca2a358369ea320dfc36003cc2bcb4131c0ac", "0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a"]
  from: "0x00000000000000000000000000000000000000ab"
  override:
    "0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a":
      code: "0x6323b872dd60e01b5f52336004523060245260043560445260205f60645f5f7306dca2a358369ea320dfc36003cc2bcb4131c0ac5af160205ff3"
  reverts: true
  says: another account cannot
  for: [justification, action, evidence-3, notes]
- id: seq-exit
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: SequencerRegistry.sol
  line: 141
  has: "(bool success,) = payable(who).call{value: status.stakeAmount * STAKE_DIVISOR}(\"\");"
  says: a sequencer that isn't challenged gets its whole stake back
  for: [evidence-3, notes, action]
- id: seq-exit-refused
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: SequencerRegistry.sol
  line: 137
  has: "if (status.challenger != address(0)) revert AlreadyChallenged();"
  says: a challenged one doesn't
  for: [evidence-3, notes]
- id: router-owner
  call: "0x9f05b9982b18152d84ee5d354bffea49268b2096"
  fn: "owner()(address)"
  is: "0x2e991c2Ae866B46c0EA5775fFEa9d52B77ECE150"
  says: the router's owner is the rollup's owner
  for: [notes, action, evidence-3]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: challengeTxZK opens blob words with the point-evaluation precompile (BlobData 186), then slashes and rolls back (TransactionChallenge 153-154); the challenger takes half the bond (Registry 115)."
  claims: "1ae9084681b823719732b4193bb00a2d8f33efbc17cc49002a82e9edfff51a1b"
- who: "skylenet:T-01a2b168-96db-72f0-b387-4a2e4c8b45e4, DeepSeek"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The fork run with the precompile answered withdraws the pool's 1,000,000 test tokens and slashes a 20 ETH stake; the router's owner can move the pool and an unchallenged sequencer exits; MEDIUM fits."
  claims: "95809030f8be3c9d0fb9312d4e11695938c8c23960e8701fdebed65b0cffe92a"
related: []
---

## What happens

This privacy rollup checks withdrawals and fraud challenges with KZG openings of its blobs. An attacker whose classical computing recovers the trapdoor can open a posted block to a withdrawal that isn't in it and take the deposits, or to a false transaction and take half a sequencer's stake.

## Evidence

- [withdraw](https://etherscan.io/address/0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e#code) in Withdraw.sol pays any leaf that opens in a confirmed block. The [deposit pool](https://etherscan.io/address/0x9f05b9982b18152d84ee5d354bffea49268b2096#code) sends the amount the leaf names, today 1,000,000 units of a test token.
- [challengeTxZK](https://etherscan.io/address/0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e#code) in TransactionChallenge.sol trusts the same openings and calls slash, then rollback, when the opened transaction looks fraudulent.
- [YieldRouter](https://etherscan.io/address/0x9f05b9982b18152d84ee5d354bffea49268b2096#code)'s owner can move the whole pool to a contract it names. That helps only before a forgery; an unchallenged sequencer can take its stake out itself.

## Reviewer notes

### Mechanism

validateSingle (BlobData 160-198) checks one blob word with the point-evaluation precompile. Whoever knows the ceremony's trapdoor opens a fixed commitment to any value.

- Withdrawals: withdraw (Withdraw.sol 31-65) wants a confirmed block, opens the leaf's hash at its place in the blob (55), refuses only a leaf with a public key (60) and has YieldRouter 0x9f05b998 pay leaf.amount to the address in leaf.blinding (64). Nothing else ties the leaf to the block, so a forger names the whole pool.
- Challenges: challengeTxZK (TransactionChallenge 36-155) opens 14 words of a transaction and calls slash and rollback (153-154) when they look fraudulent. After 3,600 s claimChallengeReward (SequencerRegistry 108-118) sends the challenger half the stake, 10 ETH of the default 20. exit is refused once challenged.

The verifiers and the router are immutable; no setter, no proxy, no upgrade. The owner 0x2e991c2a manages first-look sequencers and requiredStake here, and owns the router. Rated MEDIUM (exposure rubric, step 3): the owner can move the whole pool to a new contract, and sequencers can take their own stakes out. Both help only before a forgery.

### Checks

- Run on a fork at block 26,700,000, with only the precompile's answer replaced by success: a made-up leaf for block 1 withdraws the pool's 1,000,000 PGP Testnet Tokens to a fresh account; a made-up challenge of block 1 deactivates a sequencer that staked 20 ETH and pays the challenger 10 ETH an hour later. With the real precompile both are refused.
- The router's owner can move the pool: changeYieldSource (96-112) to a stand-in contract moved all 1,000,000 units on the fork; another account is refused. It changes neither the check nor the stakes. On the same fork a sequencer that staked 20 ETH and wasn't challenged took all of it out with registerExit and, an hour later, exit.
- At block 26,588,000: 7 transactions ever, the last on 2026-02-02; requiredStake 0; balance 10,000,000 wei; 2 blocks. Selector scan: setTransactionZkVerifier and setPredictableUpdateVerifier absent.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: question answered: the challenge is the false opening's payoff, slashing the sequencer and paying the challenger half the bond. Wording moved to classical computing, severity CRITICAL, confirmed at block 26,588,000.
- 2026-12-26: #5330: both harms run on a fork; the card now says that a forged opening also withdraws the deposits. CRITICAL to MEDIUM (step 3): the owner can move the pool to a new contract, which counts as a fix (the owner, 2026-12-25), and stakes leave by the sequencers' own calls.
