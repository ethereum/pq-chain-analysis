---
id: contract-39166505-signature-rechecked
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
  address: "0x391665055eb4ba501d3947062a275f7b23e50791"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x391665055eb4ba501d3947062a275f7b23e50791#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 16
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
  bytecode: '0xd564b439d6ffed2f31db2d40e8e9c01979fcc6bb'
  has: '5478206973206e6f74207369676e656420636f72726563746c79'
  says: the deployed spending condition rejects a challenge transaction whose recovered signer is not the output's owner
  for:
  - what
  - evidence-1
  - justification
- id: recover-call
  bytecode: '0xd564b439d6ffed2f31db2d40e8e9c01979fcc6bb'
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
  call: '0x2f5d0d90c7674252a115861645b046ac18f2c873'
  fn: spendingConditions(uint256,uint256)(address)
  args:
  - '1'
  - '1'
  is: '0xd564b439d6ffed2f31db2d40e8e9c01979fcc6bb'
  says: the exit game's registry names this spending condition for payment outputs spent by payment transactions
  for:
  - evidence-1
- id: regowner
  call: '0x2f5d0d90c7674252a115861645b046ac18f2c873'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the spending-condition registry has no owner, so its conditions cannot change
  for:
  - justification
- id: registry
  storage: '0x5a2159bec870aab0b565cca8052f869d5037b997'
  slot: 12
  is: '0x2f5d0d90c7674252a115861645b046ac18f2c873'
  says: the exit game stores this spending-condition registry
  for:
  - evidence-2
  - justification
- id: game
  call: '0xca4a77654e7aedab67a873c56e84c55a969fe8a9'
  fn: exitGames(uint256)(address)
  args:
  - '1'
  is: '0x5a2159bec870aab0b565cca8052f869d5037b997'
  says: the framework's exit game for payment transactions is this exit game
  for:
  - evidence-2
- id: vault
  call: '0xca4a77654e7aedab67a873c56e84c55a969fe8a9'
  fn: vaults(uint256)(address)
  args:
  - '1'
  is: '0x391665055eb4ba501d3947062a275f7b23e50791'
  says: the framework registers this vault as vault 1
  for:
  - what
  - evidence-2
  - whose
- id: controller
  bytecode: '0x784a924df372245f2af4722117d56561b1ea963c'
  has: '6364f40d6f'
  says: the challenge controller reads the spending condition from the registry
  for:
  - what
  - evidence-2
  - justification
- id: controller-string
  bytecode: '0x784a924df372245f2af4722117d56561b1ea963c'
  has: '5370656e64696e6720636f6e646974696f6e206661696c6564'
  says: the challenge fails when the spending condition rejects it
  for:
  - what
  - evidence-2
  - justification
- id: controller-ref
  bytecode: '0x5a2159bec870aab0b565cca8052f869d5037b997'
  has: '784a924df372245f2af4722117d56561b1ea963c'
  says: the exit game references this challenge controller
  for:
  - evidence-2
  - justification
- id: no-replace
  call: '0xca4a77654e7aedab67a873c56e84c55a969fe8a9'
  fn: registerExitGame(uint256,address,uint8)
  args:
  - '1'
  - '0xd564b439d6ffed2f31db2d40e8e9c01979fcc6bb'
  - '0'
  from: '0x01db772c129906e41379cc9b43841ca66d1fb150'
  reverts_with: "The tx type is already registered"
  says: the maintainer cannot replace the payment exit game
  for:
  - justification
  - action
- id: cond-fixed
  call: '0x2f5d0d90c7674252a115861645b046ac18f2c873'
  fn: registerSpendingCondition(uint256,uint256,address)
  args:
  - '1'
  - '1'
  - '0xd564b439d6ffed2f31db2d40e8e9c01979fcc6bb'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: "Ownable: caller is not the owner"
  says: the spending condition cannot be replaced because the registry has no owner
  for:
  - justification
  - notes
- id: maint
  call: '0xca4a77654e7aedab67a873c56e84c55a969fe8a9'
  fn: getMaintainer()(address)
  is: '0x01db772c129906e41379cc9b43841ca66d1fb150'
  says: the framework's maintainer is 0x01db…b150
  for:
  - notes
- id: authority
  call: '0xca4a77654e7aedab67a873c56e84c55a969fe8a9'
  fn: authority()(address)
  is: '0x4845990fc32cefe9ed24084c89afa9d3fb699ed3'
  says: the framework's block authority is 0x4845…9ed3
  for:
  - notes
- id: lastblock
  call: '0xca4a77654e7aedab67a873c56e84c55a969fe8a9'
  fn: nextChildBlock()(uint256)
  is: '2000'
  says: the next plasma block number is 2000
  for:
  - notes
- id: lastdate
  call: '0xca4a77654e7aedab67a873c56e84c55a969fe8a9'
  fn: blocks(uint256)(bytes32,uint256)
  args:
  - '1000'
  is:
  - '0x96b1d474a43f57165b36af5c2accbc3c9a54e887bce09ee171084a76c12941a1'
  - '1582109620'
  says: plasma block 1000 was recorded with timestamp 2020-02-19
  for:
  - notes
- id: withdraw
  selector: '0x391665055eb4ba501d3947062a275f7b23e50791'
  fn: withdraw(address,uint256)
  says: the vault has the ETH withdraw function
  for:
  - what
  - evidence-2
- id: withdraw-guard
  bytecode: '0x391665055eb4ba501d3947062a275f7b23e50791'
  has: '43616c6c65642066726f6d2061206e6f6e2d72656769737465726564206f722071756172616e74696e656420657869742067616d6520636f6e7472616374'
  says: only a registered, non-quarantined exit game can make the vault pay out
  for:
  - what
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x391665055eb4ba501d3947062a275f7b23e50791'
  is: '10000000000000000'
  says: the vault holds 0.01 ETH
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
  note: "tools/verify_card.py, another model, from --prepare: Same OMG-fork shape as its sibling: the spending condition recovers the exiter's signature (recover, recover-src), the challenge reverts when it fails (controller-string), and no-replace and cond-fixed show neither game nor condition can be replaced: CRITICAL with no update path. Every check re-ran ok."
  claims: "09674285534b7a2ab38a1ac5b4f86564b5f2e823cabe84709e37ad5679034f19"
related: []
---

## What happens

This vault holds a plasma chain's ETH deposits. A spent output's exit is stopped only by a challenge that recovers the exiter's own signature on the spending transaction. An exiter whose account has real code cannot be challenged, so its exit takes others' deposits.

## Evidence

- The [spending condition](https://etherscan.io/address/0xd564b439d6ffed2f31db2d40e8e9c01979fcc6bb#code) rejects a challenge unless the spending transaction recovers to the exiting output's owner.
- The [framework](https://etherscan.io/address/0xca4a77654e7aedab67a873c56e84c55a969fe8a9#code) registers the exit game and this vault; the game's registry names the condition.
- The [vault](https://etherscan.io/address/0x391665055eb4ba501d3947062a275f7b23e50791) holds 0.01 ETH.

## Reviewer notes

### Mechanism

`exitGames(1)` on the framework is this payment exit game, and `vaults(1)` is this vault. The exit game stores the spending-condition registry at slot 12. The registry's condition for (1,1) recovers the spending transaction's signer with ecrecover and requires the exiting output's owner. The challenge controller reads the registry and reverts with "Spending condition failed" when the condition rejects. Under EIP-8151 an owner with real code recovers to no address, so the challenge fails and the framework processes the exit. The maintainer cannot register a game for tx type 1 because it is already registered, and the condition registry's owner is zero, so neither the game nor the condition can be replaced. The path is dormant but not closed: the authority can still submit blocks, and the game and vault remain registered.

### Checks

- At block 26,672,000: exitGames(1) is 0x5a2159bec870aab0b565cca8052f869d5037b997, vaults(1) is this vault, slot 12 of the game is the registry, spendingConditions(1,1) is 0xd564b439d6ffed2f31db2d40e8e9c01979fcc6bb, and the registry owner is zero.
- The controller 0x784a924df372245f2af4722117d56561b1ea963c is referenced by the game, calls spendingConditions and carries the "Spending condition failed" revert string; its function selector set matches the standard-challenge controller of OMG's verified deployment.
- registerExitGame(1, condition, 0) from the maintainer reverts "The tx type is already registered"; registerSpendingCondition(1,1,condition) from a non-owner reverts "Ownable: caller is not the owner".
- Path state: nextChildBlock 2000; plasma block 1000 was recorded 2020-02-19; the authority 0x4845990fc32cefe9ed24084c89afa9d3fb699ed3 can still submit blocks, so the path is dormant, not closed.
- Value at block 26,672,000: 0.01 ETH = $16.
- Compared runtimes with OMG's verified deployment: the vault matches the verified EthVault 0x3eed23ea…'s runtime and the condition matches the verified condition 0xa8654244…'s, each except the 32-byte compiler-metadata hash, so the verified sources also describe them. The game is the same length as the verified game 0x48d7a6bb…'s and differs only where deployment addresses are embedded (first its controller 0x784a924d… against the verified 0xef6133d1…, called at the same offset with the same selector 0x976949be and identical surrounding code); its controller exposes the verified controller's two dispatcher selectors (0x159cde2d, 0x976949be).

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26672000; mechanism read from the unverified deployment and its registry, condition and controller.
- 2026-12-20: confirmed by parithosh:01a25f3a-cd7a (Zhipu GLM), a reader of another model family: every check re-read at block 26672000 on the archive node and reproduced; runtimes compared against OMG's verified deployment as recorded above.
