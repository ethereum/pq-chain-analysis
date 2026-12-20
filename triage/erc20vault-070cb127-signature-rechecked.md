---
id: erc20vault-070cb127-signature-rechecked
format: 2
title: Plasma token deposits leave on spent outputs once an exiter moves to real code
status: candidate
severity: LOW
justification: An exiter with real code voids the signature that challenges its spent exit; a live maintainer can add an exit game.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-20
block: 26670000
contract:
  address: "0x070cb1270a4b2ba53c81cef89d0fd584ed4f430b"
  name: "Erc20Vault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x070cb1270a4b2ba53c81cef89d0fd584ed4f430b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 9550
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Exit remaining outputs before the fork; the maintainer can register an exit game that pays honest owners by another path.
evidence_level: source
checks:
- id: recover
  bytecode: '0xa8654244245298ff200d3c70f467e33f2985d6fb'
  has: '5478206973206e6f74207369676e656420636f72726563746c79'
  says: the deployed spending condition rejects a challenge transaction whose recovered signer is not the output's owner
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
  says: the spending condition recovers the spending transaction's signer and requires it to be the exiting output's owner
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
- id: start
  source: '0x48d7a6bbc428bca019a560cf3e8ea5364395aad3'
  file: PaymentStartStandardExit.sol
  lines:
  - 139
  - 139
  has: require(PaymentTransactionModel.getOutputOwner(data.output) == msg.sender, "Only output owner can start an exit");
  says: an output's owner starts its standard exit by a direct call
  for:
  - what
  - evidence-2
- id: cond
  call: '0xa5230d65bfab06d0520bc8ec18474b999e5413af'
  fn: spendingConditions(uint256,uint256)(address)
  args:
  - '1'
  - '1'
  is: '0xa8654244245298ff200d3c70f467e33f2985d6fb'
  says: the exit game's registry names this spending condition for payment outputs spent by payment transactions
  for:
  - evidence-1
- id: regowner
  call: '0xa5230d65bfab06d0520bc8ec18474b999e5413af'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the spending-condition registry has no owner, so its conditions cannot change
  for:
  - justification
- id: game
  call: '0x0d4c1222f5e839a911e2053860e45f18921d72ac'
  fn: exitGames(uint256)(address)
  args:
  - '1'
  is: '0x48d7a6bbc428bca019a560cf3e8ea5364395aad3'
  says: the framework's exit game for payment transactions is the payment exit game
  for:
  - evidence-2
- id: vault
  call: '0x0d4c1222f5e839a911e2053860e45f18921d72ac'
  fn: vaults(uint256)(address)
  args:
  - '2'
  is: '0x070cb1270a4b2ba53c81cef89d0fd584ed4f430b'
  says: the framework registers this vault as vault 2
  for:
  - what
  - evidence-2
- id: withdraw
  source: '0x070cb1270a4b2ba53c81cef89d0fd584ed4f430b'
  file: Erc20Vault.sol
  lines:
  - 55
  - 55
  has: 'function withdraw(address payable receiver, address token, uint256 amount) external onlyFromNonQuarantinedExitGame {'
  says: only a registered, non-quarantined exit game can make the vault pay out
  for:
  - what
  - evidence-2
- id: lastblock
  call: '0x0d4c1222f5e839a911e2053860e45f18921d72ac'
  fn: nextChildBlock()(uint256)
  is: '5282000'
  says: the last plasma block the operator submitted is block 5,281,000
  for:
  - notes
- id: lastdate
  call: '0x0d4c1222f5e839a911e2053860e45f18921d72ac'
  fn: blocks(uint256)(bytes32,uint256)
  args:
  - '5281000'
  is:
  - '0xd0584550dc3c28e94d998ac593ab04feeb63eebf1935cbe4ef21f20698b2482c'
  - '1666411427'
  says: plasma block 5,281,000 was submitted on 2022-10-22
  for:
  - notes
- id: maint
  call: '0x0d4c1222f5e839a911e2053860e45f18921d72ac'
  fn: getMaintainer()(address)
  is: '0x27b4c9e627f66eb3c7bf0e98751bd721615d3b21'
  says: the framework's maintainer is 0x27b4…3b21
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - justification
- id: bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x070cb1270a4b2ba53c81cef89d0fd584ed4f430b'
  is: '8341482924'
  says: the vault holds 8,341.48 USDT
  for:
  - evidence-3
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related:
- ethvault-3eed23ea-signature-rechecked
---

## What happens

This vault holds a plasma chain's token deposits. A spent output's exit is stopped only by a challenge that recovers the exiter's own signature on the spending transaction. An exiter whose account has real code cannot be challenged, so its exit takes others' deposits.

## Evidence

- The [spending condition](https://etherscan.io/address/0xa8654244245298ff200d3c70f467e33f2985d6fb#code) the payment exit game uses rejects a challenge unless the spending transaction recovers to the exiting output's owner.
- An output's owner starts an exit in the [payment exit game](https://etherscan.io/address/0x48d7a6bbc428bca019a560cf3e8ea5364395aad3#code), and the [vault](https://etherscan.io/address/0x070cb1270a4b2ba53c81cef89d0fd584ed4f430b#code) pays only registered exit games.
- The [vault](https://etherscan.io/address/0x070cb1270a4b2ba53c81cef89d0fd584ed4f430b) holds 8,341.48 USDT among its priced tokens.

## Reviewer notes

### Mechanism

startStandardExit (PaymentStartStandardExit.sol line 139) lets an output's owner exit it with a bond. challengeStandardExit (PaymentChallengeStandardExit.sol lines 109-135) asks the spending condition the registry names for the output and transaction types; PaymentOutputToPaymentTxCondition (lines 61-63) recovers the spending transaction's signer with OpenZeppelin's ECDSA.recover and requires it to equal the output's owner. Under EIP-8151 an owner whose account has real code recovers to nothing, so the challenge reverts and the exit is processed by the framework, which calls this vault's withdraw. The in-flight-exit challenges (input spent, output spent, not canonical) use the same condition with the input or output owner's signature. The signer is the exiter and gains when its signature stops counting; the other depositors lose. Only the exiter's own code could vouch, which the challenger cannot make it do. Blocks are submitted by the authority account by sender, with no signature.

### Checks

- Framework at the block: vaults(2) is this vault, exitGames(1) the payment exit game; the registry's condition for (1, 1) is 0xa865…d6fb, whose code is unverified and carries the condition's revert strings; the registry has no owner.
- Ruled out: taking the exit back without migrating: while the exiter's key signs as today, the challenge recovers it and deletes the exit and pays its bond to the challenger.
- Ruled out: an update of exit game 1: the registries have no function to replace or remove a registered exit game or condition; the maintainer, a plain account, can register exit games for new transaction types, which may then call withdraw.
- Use: the last plasma block (5,281,000) was submitted on 2022-10-22.
- eth_getCode at block 26,670,000: 3,044 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,670,000: no answer
- Sourcify/Blockscout/Routescan for 0x070cb1270a4b2ba53c81cef89d0fd584ed4f430b: verified, name Erc20Vault
- value at block 26,670,000: 0.00 ETH + 8 priced tokens = $9,550

### Questions

- Whether the maintainer account is still held: if not, nobody can add an exit path, and the rating would be CRITICAL (people who did nothing lose funds, no update path).

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670000; judgment written from the verified source and checks re-read at the block.
