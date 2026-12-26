---
id: contract-702cc87a-signature-rechecked
format: 2
title: Plasma token deposits leave on spent outputs once an exiter moves to real code
status: candidate
severity: CRITICAL
justification: An exiter with real code voids the challenge to its spent exit; neither the game nor its condition
  can be replaced.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x702cc87a631423c69f9a178e8bfcd65aff75a299'
  code: bytecode
  code_url: https://etherscan.io/address/0x702cc87a631423c69f9a178e8bfcd65aff75a299#code
  copies: 2
  family: "0x356cde63f5a8ecab4b8549465247a602ee51cc1ff49bd27d680a3adb1825140c"
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-loss
action: 'Tell holders to exit their token outputs before the fork: the payment exit game and its spending condition
  cannot be swapped.'
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x2b024c2bb04cf0e12aebc4ae82cfe08e3bfa8fd2'
  has: 5478206973206e6f74207369676e656420636f72726563746c79
  says: the deployed spending condition carries the 'Tx is not signed correctly' guard
  for:
  - evidence-1
  - justification
  - what
- id: recover-call
  bytecode: '0x2b024c2bb04cf0e12aebc4ae82cfe08e3bfa8fd2'
  has: 60019260a0808401939192601f1981019281900390910190855afa
  says: the condition calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: recover-src
  source: '0x48d7a6bbc428bca019a560cf3e8ea5364395aad3'
  file: PaymentOutputToPaymentTxCondition.sol
  lines:
  - 61
  - 63
  has: require(owner == signer, "Tx is not signed correctly");
  says: the verified condition of the same design requires the recovered signer to be the exiting output's owner
  for:
  - evidence-1
  - justification
  - what
- id: challenge
  source: '0x48d7a6bbc428bca019a560cf3e8ea5364395aad3'
  file: PaymentChallengeStandardExit.sol
  lines:
  - 127
  - 134
  has: require(isSpentByChallengeTx, "Spending condition failed");
  says: a standard-exit challenge succeeds only when the spending condition accepts the challenge transaction
  for:
  - justification
  - what
- id: cond
  call: '0x1326c6117f2ee71de3e85171b555d783ee5aa6ab'
  fn: spendingConditions(uint256,uint256)(address)
  args:
  - '1'
  - '1'
  is: '0x2b024c2bb04cf0e12aebc4ae82cfe08e3bfa8fd2'
  says: the registry names this condition for payment outputs spent by payment transactions
  for:
  - evidence-1
- id: regowner
  call: '0x1326c6117f2ee71de3e85171b555d783ee5aa6ab'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the spending-condition registry has no owner
  for:
  - action
  - justification
- id: cond-fixed
  call: '0x1326c6117f2ee71de3e85171b555d783ee5aa6ab'
  fn: registerSpendingCondition(uint256,uint256,address)
  args:
  - '1'
  - '1'
  - '0x2b024c2bb04cf0e12aebc4ae82cfe08e3bfa8fd2'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody can register another spending condition
  for:
  - action
  - justification
- id: registry
  storage: '0xe687bb4e7e0e1530ee131c4326689e94f84f9cb7'
  slot: 12
  is: '0x1326c6117f2ee71de3e85171b555d783ee5aa6ab'
  says: the exit game stores this spending-condition registry
  for:
  - evidence-1
- id: game
  call: '0x1f2dad5a792b64c9ca4461d53af7fe179dcf3835'
  fn: exitGames(uint256)(address)
  args:
  - '1'
  is: '0xe687bb4e7e0e1530ee131c4326689e94f84f9cb7'
  says: the framework's payment exit game is 0xe687…9cb7
  for:
  - evidence-2
- id: no-replace
  call: '0x1f2dad5a792b64c9ca4461d53af7fe179dcf3835'
  fn: registerExitGame(uint256,address,uint8)
  args:
  - '1'
  - '0x2b024c2bb04cf0e12aebc4ae82cfe08e3bfa8fd2'
  - '0'
  from: '0x40a089265798cb0946e31db4833e0e7e571d32db'
  reverts_with: The tx type is already registered
  says: the maintainer cannot replace the payment exit game
  for:
  - action
  - justification
- id: maint
  call: '0x1f2dad5a792b64c9ca4461d53af7fe179dcf3835'
  fn: getMaintainer()(address)
  is: '0x40a089265798cb0946e31db4833e0e7e571d32db'
  says: the framework's maintainer is 0x40a0…32db
  for:
  - notes
- id: vault
  call: '0x1f2dad5a792b64c9ca4461d53af7fe179dcf3835'
  fn: vaults(uint256)(address)
  args:
  - '2'
  is: '0x702cc87a631423c69f9a178e8bfcd65aff75a299'
  says: the framework registers this address as vault 2
  for:
  - evidence-2
  - what
  - whose
- id: game-vault
  storage: '0xe687bb4e7e0e1530ee131c4326689e94f84f9cb7'
  slot: 9
  is: '0x702cc87a631423c69f9a178e8bfcd65aff75a299'
  says: the exit game stores this vault
  for:
  - evidence-2
  - what
- id: lib-link
  bytecode: '0xe687bb4e7e0e1530ee131c4326689e94f84f9cb7'
  has: a797a58351756d950e44795fe10b76243410d0c7
  says: the exit game links library 0xa797…d0c7
  for:
  - evidence-2
- id: lib-withdraw
  bytecode: '0xa797a58351756d950e44795fe10b76243410d0c7'
  has: 63d9caed12
  says: the library calls withdraw(address,address,uint256)
  for:
  - evidence-2
  - what
- id: withdraw
  selector: '0x702cc87a631423c69f9a178e8bfcd65aff75a299'
  fn: withdraw(address,address,uint256)
  says: the vault has the token withdraw function
  for:
  - notes
- id: deposit
  selector: '0x702cc87a631423c69f9a178e8bfcd65aff75a299'
  fn: deposit(bytes)
  says: users deposit into the vault
  for:
  - what
  - whose
- id: withdraw-guard
  bytecode: '0x702cc87a631423c69f9a178e8bfcd65aff75a299'
  has: 43616c6c65642066726f6d2061206e6f6e2d72656769737465726564206f722071756172616e74696e656420657869742067616d6520636f6e7472616374
  says: only a registered, non-quarantined exit game can make the vault pay out
  for:
  - evidence-2
  - what
  - whose
- id: controller
  bytecode: '0xd0b425e89cf84d6492799958c3b679f781fae013'
  has: 6364f40d6f
  says: the challenge controller reads the spending condition from the registry
  for:
  - what
- id: controller-string
  bytecode: '0xd0b425e89cf84d6492799958c3b679f781fae013'
  has: 5370656e64696e6720636f6e646974696f6e206661696c6564
  says: the challenge fails when the spending condition rejects it
  for:
  - justification
  - what
- id: controller-ref
  bytecode: '0xe687bb4e7e0e1530ee131c4326689e94f84f9cb7'
  has: d0b425e89cf84d6492799958c3b679f781fae013
  says: the exit game references this challenge controller
  for:
  - notes
- id: lastblock
  call: '0x1f2dad5a792b64c9ca4461d53af7fe179dcf3835'
  fn: nextChildBlock()(uint256)
  is: '61000'
  says: the next plasma block is 61000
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
  says: plasma block 60000 was recorded on 2020-02-13
  for:
  - notes
- id: authority
  code: '0x649ceae12b3c4e477bde5299812da6ee24ae6207'
  is: empty
  says: the block authority is an account without code, which can still submit blocks
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x702cc87a631423c69f9a178e8bfcd65aff75a299'
  is: '200000'
  says: the vault holds 0.2 USDT
  for:
  - evidence-3
- id: next-deposit
  call: '0x1f2dad5a792b64c9ca4461d53af7fe179dcf3835'
  fn: nextDepositBlock()(uint256)
  is: '60003'
  says: two deposit blocks, 60001 and 60002, follow child block 60000
  for:
  - what
- id: deposit-block-60002
  call: '0x1f2dad5a792b64c9ca4461d53af7fe179dcf3835'
  fn: blocks(uint256)(bytes32,uint256)
  args:
  - '60002'
  is:
  - '0xac3d847e0c3d7de03d2ab0b5aecb1c1be1330af4ba537ec7b01f2f1c44300e70'
  - '1585030471'
  says: plasma block 60002 was recorded on 2020-03-24
  for:
  - what
- id: usdt-now
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0x702cc87a631423c69f9a178e8bfcd65aff75a299']
  is: '200000'
  at: 26714000
  says: the vault holds 0.2 USDT
  for:
  - notes
- id: exit1-now
  call: '0xe687bb4e7e0e1530ee131c4326689e94f84f9cb7'
  data: '0x0ca5b676000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000002643f18994e5e4dbe950628915db49ba72555'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000001402462f60008fe289d1ec7e67aecf24c00891630801e947a4a4b0ba8a9977a2e8dbf61497e80000000000000000000000004522fb44c2ab359e76ecc75c22c9409690f1224100000000000000000000000000000000000000000000000000000000000027100000000000000000000000000000000000000000000000000031bced02db0000'
  at: 26714000
  says: unpaid exit 1 is exitable, to 0x4522fb44, 0.01 USDT
  for:
  - notes
- id: exit2-now
  call: '0xe687bb4e7e0e1530ee131c4326689e94f84f9cb7'
  data: '0x0ca5b676000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000001ab2fcd9bbdbbb066854be4835ba3f21f4a6c'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000014eb1ad47000bc88f3a6c775a51b2b816165083eb77e96b421bba5173d6f75366751f2fbdf140000000000000000000000004522fb44c2ab359e76ecc75c22c9409690f1224100000000000000000000000000000000000000000000000000000000000027100000000000000000000000000000000000000000000000000031bced02db0000'
  at: 26714000
  says: unpaid exit 2 is exitable, to 0x4522fb44, 0.01 USDT
  for:
  - notes
- id: exit3-now
  call: '0xe687bb4e7e0e1530ee131c4326689e94f84f9cb7'
  data: '0x0ca5b676000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000043aff8fb267c3db7e90ac2599d87526f4586a6'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000015d3ef798000c76af0219b5e7b72fdfc78a0793c70e71c9fe6c7fa667139122f18ff7e0da9200000000000000000000000004522fb44c2ab359e76ecc75c22c9409690f12241000000000000000000000000000000000000000000000000000000000001d4c00000000000000000000000000000000000000000000000000031bced02db0000'
  at: 26714000
  says: unpaid exit 3 is exitable, to 0x4522fb44, 0.12 USDT
  for:
  - notes
- id: process-now
  call: '0x1f2dad5a792b64c9ca4461d53af7fe179dcf3835'
  data: '0xd9aa4b240000000000000000000000000000000000000000000000000000000000000002000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003'
  from: '0x000000000000000000000000000000000000dead'
  is: '0x'
  at: 26714000
  says: processing the three queued USDT exits succeeds for any caller
  for:
  - notes
- id: exiter-now
  code: '0x4522fb44c2ab359e76ecc75c22c9409690f12241'
  is: delegation
  at: 26714000
  says: the exiter is an EIP-7702 delegated account
  for:
  - notes
- id: cat-now
  call: '0x1234567461d3f8db7496581774bd869c83d51c93'
  fn: balanceOf(address)(uint256)
  args: ['0x702cc87a631423c69f9a178e8bfcd65aff75a299']
  is: '50000000000000000000'
  at: 26714000
  says: the vault holds 50 CAT
  for:
  - notes
- id: oth-now
  call: '0x0dbe3759358c174d5df5b3decb9a4393ea2e6559'
  fn: balanceOf(address)(uint256)
  args: ['0x702cc87a631423c69f9a178e8bfcd65aff75a299']
  is: '40100'
  at: 26714000
  says: the vault holds 401 OTH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-702cc87a, the row's refuter
  date: 2026-12-24
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the chain''s last recorded block is deposit block 60002 of 2020-03-24, not February 2020;
    the card should say the last block was recorded in March 2020 (last operator block in February) (the card was
    edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: ERC-20 vault (vault 2) of the plasma framework 0x1f2dad5a, paid out only by the framework''s exit
    game. A spent output''s exit is stopped by a challenge that recovers the exiter''s own signature on the spending
    transaction, which its recipient relied on; an exiter with real code can''t be challenged and takes other users''
    tokens. The game, the vault slot and the spending condition can''t be replaced, and the chain is dormant, not
    closed: CRITICAL PQ-15, like the ETH vault''s card. The refuter found one wrong sentence: the last block was
    recorded in March 2020 (a deposit block), not February. I corrected it with the refuter''s two reads; every
    other part held.'
- who: "reader-60"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. ERC-20 vault (vault 2) of the plasma framework 0x1f2dad5a, paid out only by the framework's exit game. A spent output's exit is stopped by a challenge"
  claims: "db35b5247b0c53f410e6f94940244427daac058495daefc94daca7fc0c1ba407"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only stake facts added: three unpaid exits of 0.14 USDT to a delegated account, CAT and OTH balances; all re-ran. Card text unchanged: the exiter's own signature is the only challenge."
  claims: "a38d7b41a2c48c545441b0b27ec720cb01b66b520847b69953dec07084dc9bbb"
related: []
---

## What happens

This vault holds token deposits of a plasma chain whose last block was recorded in March 2020. An exit of a spent output is challenged with the exiter's own signature on the spending transaction. If the exiter's account has real code, that challenge fails and the exit pays out others' tokens.

## Evidence

- The [spending condition](https://etherscan.io/address/0x2b024c2bb04cf0e12aebc4ae82cfe08e3bfa8fd2#code) rejects a challenge unless the spending transaction recovers to the exiting output's owner.
- The [exit game](https://etherscan.io/address/0xe687bb4e7e0e1530ee131c4326689e94f84f9cb7#code) stores this vault and links a library that calls its withdraw; the framework registers it as vault 2.
- The [vault](https://etherscan.io/address/0x702cc87a631423c69f9a178e8bfcd65aff75a299) holds 0.2 USDT.

## Reviewer notes

### Mechanism

The framework 0x1f2d…3835 registers exit game 1 (0xe687…9cb7) and this address as vault 2. The game stores this vault at slot 9 (the ETH vault at slot 8) and links library 0xa797…d0c7, which calls withdraw(address,address,uint256) on it; the vault pays out only to a registered, non-quarantined exit game. The game stores the spending-condition registry 0x1326…6aab at slot 12, whose condition for (1,1) is 0x2b02…8fd2: it recovers the spending transaction's signer with ecrecover and requires the exiting output's owner. The challenge controller 0xd0b4…e013 reads the condition and reverts 'Spending condition failed' when it rejects. The spending transaction's signature is held by its recipient, who relied on it; under EIP-8151 an owner with real code recovers no address, so the challenge fails and the spent output exits with tokens other users deposited. The maintainer cannot register a new game for type 1 or a new vault 2 (both already registered), and the registry's owner is zero. The chain is dormant (next child block 61000, last operator block 60000 dated 2020-02-13, last deposit block 60002 dated 2020-03-24) but not closed: the authority 0x649c…6207 is an account without code and the vault still takes deposits.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch in the condition: its bytecode carries only the ecrecover call and the 'Tx is not signed correctly' guard, the same as the verified OMG condition source.
- Ruled out: an owner sweep on the vault: its six selectors are deposit, withdraw (exit game only), and four deposit-verifier functions; none moves tokens.
- Ruled out: tokens beyond USDT: OMG, DAI, USDC, WETH, WBTC, LINK and BNB balances are zero and the ETH balance is zero at the block; its deposit events name only USDT, CAT and OTH.
- Ruled out: the recovery runs in the spending condition, not in this vault; the condition holds no funds, and the same root issue on the ETH vault has its own card (contract-f1002a2b-signature-rechecked).
- Stake (block 26,714,000): of the 0.2 USDT, 0.14 is owed to 0x4522…2241 through three exits queued since 2019, which anyone can process. That account is an EIP-7702 delegation, and the payout needs no signature. The vault also holds 50 CAT and 401 OTH, with no exit queued; who owns what has not exited is recorded only on the plasma chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-24: reviewed again and rewritten from checks that were re-run.
- 2026-12-26: #5638: added who has something at stake; the vault's two other tokens, from its deposit events, replace the sentence that they were not listed.
