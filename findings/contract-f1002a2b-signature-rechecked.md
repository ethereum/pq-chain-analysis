---
id: contract-f1002a2b-signature-rechecked
format: 2
title: Plasma ETH deposits leave on spent outputs once an exiter moves to real code
status: confirmed
severity: CRITICAL
justification: An exiter with real code voids the only challenge to its spent exit; the game and its condition cannot be replaced.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-20
block: 26672000
contract:
  address: "0xf1002a2bb107c76173e3616d3b1a0e6325ec0b39"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf1002a2bb107c76173e3616d3b1a0e6325ec0b39#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 684
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Exit remaining outputs before the fork; the maintainer cannot replace the payment exit game or its spending condition.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x2b024c2bb04cf0e12aebc4ae82cfe08e3bfa8fd2'
  has: '5478206973206e6f74207369676e656420636f72726563746c79'
  says: the deployed spending condition rejects a challenge transaction whose recovered signer is not the output's owner
  for:
  - what
  - evidence-1
  - justification
- id: recover-call
  bytecode: '0x2b024c2bb04cf0e12aebc4ae82cfe08e3bfa8fd2'
  has: '60019260a0808401939192601f1981019281900390910190855afa'
  says: the condition calls the ecrecover precompile
  for:
  - what
  - evidence-1
  - justification
- id: recover-src
  source: '0x48d7a6bbc428bca019a560cf3e8ea5364395aad3'
  file: PaymentOutputToPaymentTxCondition.sol
  lines:
  - 61
  - 63
  has: require(owner == signer, "Tx is not signed correctly");
  says: the verified condition recovers the spending transaction's signer and requires it to be the exiting output's owner
  for:
  - what
  - evidence-1
  - justification
- id: challenge
  source: '0x48d7a6bbc428bca019a560cf3e8ea5364395aad3'
  file: PaymentChallengeStandardExit.sol
  lines:
  - 127
  - 134
  has: require(isSpentByChallengeTx, "Spending condition failed");
  says: a standard-exit challenge succeeds only when the spending condition accepts the challenge transaction
  for:
  - what
  - justification
- id: cond
  call: '0x1326c6117f2ee71de3e85171b555d783ee5aa6ab'
  fn: spendingConditions(uint256,uint256)(address)
  args:
  - '1'
  - '1'
  is: '0x2b024c2bb04cf0e12aebc4ae82cfe08e3bfa8fd2'
  says: the exit game's registry names this spending condition for payment outputs spent by payment transactions
  for:
  - evidence-1
- id: regowner
  call: '0x1326c6117f2ee71de3e85171b555d783ee5aa6ab'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the spending-condition registry has no owner, so its conditions cannot change
  for:
  - justification
- id: registry
  storage: '0xe687bb4e7e0e1530ee131c4326689e94f84f9cb7'
  slot: 12
  is: '0x1326c6117f2ee71de3e85171b555d783ee5aa6ab'
  says: the exit game stores this spending-condition registry
  for:
  - evidence-2
  - justification
- id: game
  call: '0x1f2dad5a792b64c9ca4461d53af7fe179dcf3835'
  fn: exitGames(uint256)(address)
  args:
  - '1'
  is: '0xe687bb4e7e0e1530ee131c4326689e94f84f9cb7'
  says: the framework's exit game for payment transactions is this exit game
  for:
  - evidence-2
- id: vault
  call: '0x1f2dad5a792b64c9ca4461d53af7fe179dcf3835'
  fn: vaults(uint256)(address)
  args:
  - '1'
  is: '0xf1002a2bb107c76173e3616d3b1a0e6325ec0b39'
  says: the framework registers this vault as vault 1
  for:
  - what
  - evidence-2
  - whose
- id: controller
  bytecode: '0xd0b425e89cf84d6492799958c3b679f781fae013'
  has: '6364f40d6f'
  says: the challenge controller reads the spending condition from the registry
  for:
  - what
  - evidence-2
  - justification
- id: controller-string
  bytecode: '0xd0b425e89cf84d6492799958c3b679f781fae013'
  has: '5370656e64696e6720636f6e646974696f6e206661696c6564'
  says: the challenge fails when the spending condition rejects it
  for:
  - what
  - evidence-2
  - justification
- id: controller-ref
  bytecode: '0xe687bb4e7e0e1530ee131c4326689e94f84f9cb7'
  has: 'd0b425e89cf84d6492799958c3b679f781fae013'
  says: the exit game references this challenge controller
  for:
  - evidence-2
  - justification
- id: no-replace
  call: '0x1f2dad5a792b64c9ca4461d53af7fe179dcf3835'
  fn: registerExitGame(uint256,address,uint8)
  args:
  - '1'
  - '0x2b024c2bb04cf0e12aebc4ae82cfe08e3bfa8fd2'
  - '0'
  from: '0x40a089265798cb0946e31db4833e0e7e571d32db'
  reverts_with: "The tx type is already registered"
  says: the maintainer cannot replace the payment exit game
  for:
  - justification
  - action
- id: cond-fixed
  call: '0x1326c6117f2ee71de3e85171b555d783ee5aa6ab'
  fn: registerSpendingCondition(uint256,uint256,address)
  args:
  - '1'
  - '1'
  - '0x2b024c2bb04cf0e12aebc4ae82cfe08e3bfa8fd2'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: "Ownable: caller is not the owner"
  says: the spending condition cannot be replaced because the registry has no owner
  for:
  - justification
  - notes
- id: maint
  call: '0x1f2dad5a792b64c9ca4461d53af7fe179dcf3835'
  fn: getMaintainer()(address)
  is: '0x40a089265798cb0946e31db4833e0e7e571d32db'
  says: the framework's maintainer is 0x40a0…32db
  for:
  - notes
- id: authority
  call: '0x1f2dad5a792b64c9ca4461d53af7fe179dcf3835'
  fn: authority()(address)
  is: '0x649ceae12b3c4e477bde5299812da6ee24ae6207'
  says: the framework's block authority is 0x649c…6207
  for:
  - notes
- id: lastblock
  call: '0x1f2dad5a792b64c9ca4461d53af7fe179dcf3835'
  fn: nextChildBlock()(uint256)
  is: '61000'
  says: the next plasma block number is 61000
  for:
  - notes
- id: lastdate
  call: '0x1f2dad5a792b64c9ca4461d53af7fe179dcf3835'
  fn: blocks(uint256)(bytes32,uint256)
  args:
  - '60000'
  is:
  - '0xac7e28f6ceb758e4743fa2e60246c114daafaff90c01ae46adbfcc7fda2a6b66'
  - '1581577360'
  says: plasma block 60000 was recorded with timestamp 2020-02-13
  for:
  - notes
- id: withdraw
  selector: '0xf1002a2bb107c76173e3616d3b1a0e6325ec0b39'
  fn: withdraw(address,uint256)
  says: the vault has the ETH withdraw function
  for:
  - what
  - evidence-2
- id: withdraw-guard
  bytecode: '0xf1002a2bb107c76173e3616d3b1a0e6325ec0b39'
  has: '43616c6c65642066726f6d2061206e6f6e2d72656769737465726564206f722071756172616e74696e656420657869742067616d6520636f6e7472616374'
  says: only a registered, non-quarantined exit game can make the vault pay out
  for:
  - what
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf1002a2bb107c76173e3616d3b1a0e6325ec0b39'
  is: '436100000000000200'
  says: the vault holds 0.4361 ETH
  for:
  - evidence-3
sources:
- who: "skylenet:T-01a293a0-21cc-72b7-bd91-fee64605f0dd, Amazon Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The only challenge to a spent output's exit recovers the exiter's own signature (recover, recover-src, challenge, controller-string); an exiter with real code voids it and exits others' ETH (vault, withdraw). Neither the game nor the condition can be replaced (no-replace, cond-fixed, regowner): no update path and people who did nothing lose, CRITICAL. Every check re-ran ok."
  claims: "fa8b2b932ebb3ff32c675ad96365fc682e0fa7e15a4b7277fc8eb24df8d53d61"
related: []
---

## What happens

This vault holds a plasma chain's ETH deposits. A spent output's exit is stopped only by a challenge that recovers the exiter's own signature on the spending transaction. An exiter whose account has real code cannot be challenged, so its exit takes others' deposits.

## Evidence

- The [spending condition](https://etherscan.io/address/0x2b024c2bb04cf0e12aebc4ae82cfe08e3bfa8fd2#code) rejects a challenge unless the spending transaction recovers to the exiting output's owner.
- The [framework](https://etherscan.io/address/0x1f2dad5a792b64c9ca4461d53af7fe179dcf3835#code) registers the exit game and this vault; the game's registry names the condition.
- The [vault](https://etherscan.io/address/0xf1002a2bb107c76173e3616d3b1a0e6325ec0b39) holds 0.4361 ETH.

## Reviewer notes

### Mechanism

`exitGames(1)` on the framework is this payment exit game, and `vaults(1)` is this vault. The exit game stores the spending-condition registry at slot 12. The registry's condition for (1,1) recovers the spending transaction's signer with ecrecover and requires the exiting output's owner. The challenge controller reads the registry and reverts with "Spending condition failed" when the condition rejects. Under EIP-8151 an owner with real code recovers to no address, so the challenge fails and the framework processes the exit. The maintainer cannot register a game for tx type 1 because it is already registered, and the condition registry's owner is zero, so neither the game nor the condition can be replaced. The path is dormant but not closed: the authority can still submit blocks, and the game and vault remain registered.

### Checks

- At block 26,672,000: exitGames(1) is 0xe687bb4e7e0e1530ee131c4326689e94f84f9cb7, vaults(1) is this vault, slot 12 of the game is the registry, spendingConditions(1,1) is 0x2b024c2bb04cf0e12aebc4ae82cfe08e3bfa8fd2, and the registry owner is zero.
- The controller 0xd0b425e89cf84d6492799958c3b679f781fae013 is referenced by the game, calls spendingConditions and carries the "Spending condition failed" revert string; its function selector set matches the standard-challenge controller of OMG's verified deployment.
- registerExitGame(1, condition, 0) from the maintainer reverts "The tx type is already registered"; registerSpendingCondition(1,1,condition) from a non-owner reverts "Ownable: caller is not the owner".
- Path state: nextChildBlock 61000; plasma block 60000 was recorded 2020-02-13; the authority 0x649ceae12b3c4e477bde5299812da6ee24ae6207 can still submit blocks, so the path is dormant, not closed.
- Value at block 26,672,000: 0.4361 ETH = $684.
- Compared runtimes with OMG's verified deployment: this vault's runtime is byte-identical to the verified EthVault 0x3eed23ea148d356a72ca695dbce2fceb40a32ce0's except the 32-byte compiler-metadata hash at the tail, so the verified vault's source also describes this vault. Its condition and exit game are different builds (the condition is 8,612 bytes against the verified condition's 8,850; the game has a different selector set), and they carry the same "Tx is not signed correctly" guard string and ecrecover call pattern. Its challenge controller exposes the same two dispatcher selectors (0x159cde2d, 0x976949be) as the verified deployment's controller 0xef6133d149460c9b79e132517934f77f1e62b23e.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26672000; mechanism read from the unverified deployment and its registry, condition and controller.
- 2026-12-20: confirmed by parithosh:01a25f3a-cd7a (Zhipu GLM), a reader of another model family: every check re-read at block 26672000 on the archive node and reproduced; runtimes compared against OMG's verified deployment as recorded above.
