---
id: contract-6b0f51c6-fixed-gas-recovery
format: 2
title: Dormant token launch's fixed 3,000-gas proof check fails if it restarts
status: candidate
severity: LOW
justification: The 3,000 gas is fixed in code, but the live token definer can stop any restart by calling revokeAccess.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  code: decompiled
  code_url: code/0x9fcf0b9116fb1abcc5d906d14319461b0b997c29b653a18ca28ed02ea42c61ab.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: From the token definer 0xa803c226…fe92, call revokeAccess() so the launch can never be repointed and restarted.
evidence_level: bytecode
checks:
- id: gascall
  bytecode: '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  has: 60006001610bb8f1
  says: the only recovery is a call to precompile 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: netname
  storage: '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  slot: '0x2'
  is: '0x6574685f6d61696e6e6574000000000000000000000000000000000000000016'
  says: 'the Provable network name is ''eth_mainnet'': the proof check can pass today'
  for:
  - what
- id: min10
  storage: '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  slot: '0x9e6c92d7be355807bd948171438a5e65aaf9e4c36f1405c1b9ca25d27c4ea3a0'
  is: '0x000000000000000000000000000000000000000000000000000000000044aa20'
  says: 'day 10''s minimum supply is 4,500,000: a random-supply day that would send a Provable query'
  for:
  - what
- id: min47
  storage: '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  slot: '0xbb1d54df21a392c2fb7cc63b608243731e1f545ff11732b4dc18d3245b8446c6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: day 47's minimum supply is 1, like day 48, which sent a Provable query
  for:
  - what
- id: gen-tx
  tx: '0x0d0bf2cc26c56d0c7c659f9191533b02d5c26766214dcba3811f2159f1405809'
  to: '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  ok: true
  says: generateSupply(48) sent a Provable random query in block 11,008,360
  for:
  - evidence-2
  - what
- id: timeout-tx
  tx: '0x53a91b550e2298bbd3128a9ad0852d8ffeb1c5b83ef6ca7bb612ca1397bdb11d'
  to: '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  ok: true
  says: __timeout gave day 48 its static supply in block 11,008,981, with no proof
  for:
  - evidence-2
- id: genstatus
  logs: '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  topic: '0x3bd70cfb9a611f5466423818b01c57549f1d43daa452c08c2ef89e632f642bc7'
  from: 11008000
  to: 11009999
  count: 1
  says: 'one GenerationStatus in the launch''s window, day 48''s from __timeout: no Provable answer arrived'
  for:
  - evidence-2
- id: fwd-tx
  tx: '0x89f5f178d55467f3c126a965404d691f78618ce94156f5e4580aefdeb96e90be'
  to: '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  ok: true
  says: forwardLiquidity closed the launch in block 11,009,016 (2020-10-07)
  for:
  - evidence-2
  - what
- id: glob
  storage: '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  slot: '0x8'
  is: '0x0000000000000001000000000000000000000000000000000000000000000002'
  says: two days generated, no generation day buffered and no timeout set
  for:
  - what
- id: timeout-now
  call: '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  fn: __timeout()()
  reverts_with: 'WISE: still awaiting!'
  says: no generation is pending at the block
  for:
  - what
- id: day
  call: '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  fn: _currentWiseDay()(uint64)
  is: '6430030'
  says: the day count from the current token is far past the 50 investment days
  for:
  - what
- id: token
  storage: '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  slot: '0x5'
  is: '0x0000000000000000000000008b872eaeadcd890e0f75c78a2e2d5c4d5d442dfd'
  says: WISE_CONTRACT, the token whose day count gates the launch; defineToken overwrites it
  for:
  - what
- id: definer-set
  storage: '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  slot: '0x7'
  is: '0x000000000000000000000000a803c226c8281550454523191375695928dcfe92'
  says: the token definer is set at the block
  for:
  - action
  - justification
- id: definer-set-later
  storage: '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  slot: '0x7'
  at: 26538999
  is: '0x000000000000000000000000a803c226c8281550454523191375695928dcfe92'
  says: 'still set at block 26,538,999: revokeAccess has not been called'
  for:
  - what
- id: definer-nonce-later
  nonce: '0xa803c226c8281550454523191375695928dcfe92'
  at: 26538999
  is: 1187
  says: 'the definer has sent 1,187 transactions by block 26,538,999: a live key'
  for:
  - justification
  - what
- id: definer-defines
  call: '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  data: '0xbf8579c50000000000000000000000008b872eaeadcd890e0f75c78a2e2d5c4d5d442dfd0000000000000000000000007f5a7409ee55a4ead2ed2e923df84a9245ba92a3'
  from: '0xa803c226c8281550454523191375695928dcfe92'
  is: 0x
  says: 'defineToken(token, pair) succeeds from the definer: it can still repoint the launch'
  for:
  - action
  - evidence-3
  - what
- id: plain-cannot-define
  call: '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  fn: defineToken(address,address)()
  args:
  - '0x8b872eaeadcd890e0f75c78a2e2d5c4d5d442dfd'
  - '0x7f5a7409ee55a4ead2ed2e923df84a9245ba92a3'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'WISE: wrong sender'
  says: only the definer can call defineToken
  for:
  - evidence-3
  - what
- id: definer-revokes
  call: '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  data: '0x4e4c7d9b'
  from: '0xa803c226c8281550454523191375695928dcfe92'
  is: 0x
  says: 'revokeAccess() succeeds from the definer: it can close the restart path for good'
  for:
  - action
  - evidence-3
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  is: '10000000000000000'
  says: the contract holds 0.01 ETH
  for:
  - whose
- id: team-const
  bytecode: '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  has: 6040517388ecfe0a6428a104a8bde2f31ae771ae4d37f6b4
  says: the team address 0x88ecfe0a…f6b4 is fixed in the code as the payee of requestTeamFunds
  for:
  - whose
- id: team-funds
  call: '0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60'
  fn: requestTeamFunds(uint256)()
  args:
  - '10000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: requestTeamFunds of the whole 0.01 ETH succeeds from a plain address, paying the team
  for:
  - whose
- id: team-code
  code: '0x88ecfe0a6428a104a8bde2f31ae771ae4d37f6b4'
  is: empty
  says: the team account has no code, so its 2,300-gas transfer goes through
  for:
  - whose
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd…fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's first known callback sender is not registered at the block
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
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first known sender's count at block 12,000,000
  for:
  - what
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: the second known sender's count at block 14,000,000 (January 2022)
  for:
  - what
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f…61cb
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-6b0f51c6-1b, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: ''Provable never answered'' is not shown: the only GenerationStatus in blocks 11,008,000-11,009,999
    is __timeout''s, which shows that no answer took effect, and the query (tx 0x0d0bf2cc) gave the callback only
    200,000 gas, so a reverted callback would leave no log. Say: ''day 48''s supply came from __timeout; no Provable
    answer took effect.'' (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: WISE-style token launch (unverified, bytecode): the Provable proof check gives the recovery a fixed
    3,000 gas, so every random-supply answer fails under EIP-8151; the launch ended 2020-10-07 but the live definer
    can repoint it (defineToken) and unfunded random days remain, so dormant, not closed; action revokeAccess().
    LOW PQ-14, liveness, whose operator, candidate. Redone from a removal on the refuter''s objection; the same
    refuter''s evidence-2 wording fix applied by the reader; resubmitted ACCEPTED.'
related: []
---

## What happens

Its Provable proof check gets a fixed 3,000 gas, so every random-supply answer fails under EIP-8151. The launch ended in 2020; only its live token definer can restart it. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [The bytecode](https://etherscan.io/address/0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60#code) calls the recovery precompile with a constant 3,000 gas in its Provable proof check.
- [forwardLiquidity](https://etherscan.io/tx/0x89f5f178d55467f3c126a965404d691f78618ce94156f5e4580aefdeb96e90be) closed the launch on 2020-10-07; day 48's supply came from __timeout; no Provable answer took effect.
- [The contract](https://etherscan.io/address/0x6b0f51c63b1b7d0c2246fe24a653f2c0eb74dd60#code) lets its token definer repoint it with defineToken or close that for good with revokeAccess.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompiler's output. safer_ecrecover calls precompile 1 with a constant 3,000 gas (call(3000, 1, ...)) inside the Provable random-proof check of __callback. generateSupply sends a Provable random query for a funded day whose minimum and maximum supply differ, buffers the day and sets a two-hour timeout; a callback whose proof fails clears the buffer, so under EIP-8151 a random day gets its supply only if no answer arrives within the timeout and __timeout gives it the static supply. Reservations and generations read the day count from WISE_CONTRACT (Rise Token 0x8b872eae…2dfd, day 6,430,030, past the 50 investment days). The launch ended on 2020-10-07: days 48 and 49 hold the only investments, both have supply, no generation is pending, and forwardLiquidity ran at block 11,009,016. The token definer 0xa803c226…fe92, an account with no code that keeps sending transactions, can call defineToken at any time (no one-time guard) to point the contract at a new token whose day count reopens reservations; unfunded random-supply days such as 10 and 47 would then send new Provable queries. revokeAccess clears the definer and closes that for good. The 0.01 ETH it holds leaves through requestTeamFunds, which anyone may call and which pays the team address fixed in code by a 2,300-gas transfer; no recovery is on that path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not-affected (closed for good): the definer can still call defineToken (it succeeds by eth_call from the definer at the block, and the definer is still set at 26,538,999), so the launch is dormant, not closed.
- Ruled out: an update path in the code: no proxy slot and no setter for the gas; the definer's revokeAccess or not restarting is the only remedy, which is a setting by one live key (LOW).
- Ruled out: a callback sender that answered this contract: none; the only GenerationStatus in blocks 11,008,000-11,009,999 is day 48's success from __timeout after the query of block 11,008,360, so no Provable answer ever arrived.
- Ruled out: a proof that can never pass: the stored Provable network name is 'eth_mainnet', not empty.
- Ruled out: locked funds: requestTeamFunds of the whole 0.01 ETH succeeds from a plain address and pays the team account, which has no code; the one investor's payout uses no recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
