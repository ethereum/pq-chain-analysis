---
id: contract-088af5cf-fixed-gas-recovery
format: 2
title: A Provable pool game's fixed 3,000-gas proof check kills its callback for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is a constant; no proxy, no owner function moves ETH, and the admin can only re-register
  a sender.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x088af5cf29595ac339f1a73eb9cbee2359d51bae'
  code: decompiled
  code_url: code/0x8c5f4ead15317a567af3a3a0d6e066b8235a08dcb4f486bfb7c8ed1b161bee7a.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xb6618b85b1c66e806fef44216e64e39a9877275d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Nothing: the contract has no owner withdraw, so its 0.000126 ETH dust was already unmovable before this
  change.'
evidence_level: bytecode
checks:
- id: gascall
  bytecode: '0x088af5cf29595ac339f1a73eb9cbee2359d51bae'
  has: 60208160808360006001610bb8f19250805192
  says: the callback CALLs the ecrecover precompile with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: callback
  selector: '0x088af5cf29595ac339f1a73eb9cbee2359d51bae'
  fn: __callback(bytes32,string,bytes)
  says: the Oraclize 3-argument __callback selector 0x38bbfa50 is in the dispatcher
  for:
  - evidence-1
  - what
- id: noexit
  call: '0x088af5cf29595ac339f1a73eb9cbee2359d51bae'
  data: '0x52c8df640000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: 'there is no getFund(uint256): the selector falls through to revert'
  for:
  - action
  - evidence-2
  - justification
- id: nowithdraw
  call: '0x088af5cf29595ac339f1a73eb9cbee2359d51bae'
  data: '0x3ccfd60b'
  reverts: true
  says: 'there is no withdraw(): the selector falls through to revert'
  for:
  - notes
- id: nokill
  call: '0x088af5cf29595ac339f1a73eb9cbee2359d51bae'
  data: '0x41c0e1b5'
  reverts: true
  says: 'there is no kill(): the selector falls through to revert'
  for:
  - notes
- id: owner
  call: '0x088af5cf29595ac339f1a73eb9cbee2359d51bae'
  fn: owner()(address)
  is: '0xb6618B85B1c66E806feF44216E64e39a9877275d'
  says: the live owner is 0xb661...275d
  for:
  - justification
- id: buychips
  selector: '0x088af5cf29595ac339f1a73eb9cbee2359d51bae'
  fn: buychips(uint256,address)
  says: the only payable function, buychips (selector 0x884e17d6), is in the dispatcher
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x088af5cf29595ac339f1a73eb9cbee2359d51bae'
  is: '125995363370650'
  says: the contract holds 0.000126 ETH
  for:
  - action
- id: resolverslot
  storage: '0x088af5cf29595ac339f1a73eb9cbee2359d51bae'
  slot: '0x2'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: slot 2 holds the mainnet Provable resolver
  for:
  - notes
- id: connectorslot
  storage: '0x088af5cf29595ac339f1a73eb9cbee2359d51bae'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: slot 1 holds the Provable connector
  for:
  - notes
- id: sendernonce1
  nonce: '0x000042429860645a0b6ccebc26b9bc7a41132b8c'
  is: 742
  at: 12000000
  says: the sender that answered this game's callback, at block 12,000,000
  for:
  - what
- id: sendernonce2
  nonce: '0x000042429860645a0b6ccebc26b9bc7a41132b8c'
  is: 743
  says: unchanged since (silent since block 12.0-13.0M, 2021) at the block
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042429860645a0b6ccebc26b9bc7a41132b8c'
  is: '0x0000000000000000000000000000000000000000'
  says: that sender is not a registered callback address at the block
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
- id: pool0
  call: '0x088af5cf29595ac339f1a73eb9cbee2359d51bae'
  fn: CurrentPoolPoints(uint256)(uint256)
  args:
  - '0'
  is: '0'
  says: pool 0 holds zero points
  for:
  - evidence-3
  - what
- id: pool1
  call: '0x088af5cf29595ac339f1a73eb9cbee2359d51bae'
  fn: CurrentPoolPoints(uint256)(uint256)
  args:
  - '1'
  is: '0'
  says: pool 1 holds zero points
  for:
  - what
- id: pool2
  call: '0x088af5cf29595ac339f1a73eb9cbee2359d51bae'
  fn: CurrentPoolPoints(uint256)(uint256)
  args:
  - '2'
  is: '0'
  says: pool 2 holds zero points
  for:
  - what
- id: withdrawtx
  tx: '0x2ad354bc16d45f4d6c83e408b9b1a2becc638e8fa99c56b28454d2044db8e8d5'
  to: '0x088af5cf29595ac339f1a73eb9cbee2359d51bae'
  ok: true
  says: the one player's withdraw() call succeeded at block 11,275,378
  for:
  - evidence-3
  - what
- id: referral
  call: '0x088af5cf29595ac339f1a73eb9cbee2359d51bae'
  fn: CurrentUserReferrerAmount(address)(uint256)
  args:
  - '0xc5201507d692b2d5d40a67aaaa55d7f076ca2cd1'
  is: '0'
  says: that player's referral balance is zero
  for:
  - notes
- id: whose
  call: '0x088af5cf29595ac339f1a73eb9cbee2359d51bae'
  fn: CurrentPoolPoints(uint256)(uint256)
  args:
  - '0'
  is: '0'
  says: the pools players buy into with buychips, the only payable function, hold the game's points and are empty at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-088af5cf-3, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Provable pool game: the proof recovers with a fixed 3,000 gas, no update path, so
    after EIP-8151 no round can settle (liveness); nothing is staked (all three pools hold 0 points; the one player
    withdrew in full in 2020), and the 0.000126 ETH is unattributed dust with no exit either way; answering sender
    silent since 2021 (dormant). Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate). Corrected after PR #107''s
    verifier; a third refuter round agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime 0x4374: CALL(3000, 0x01) in the safer_ecrecover idiom; no DELEGATECALL or SELFDESTRUCT; node: no getFund, withdraw or kill selector, pools at 0"
  claims: "c53ddc564715f5027a2509efe91e9ecf6205403c8783e610b8ab6e7476ce6119"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the pools players buy into with buychips, the only payable function, hold the game's points and are empty at the block, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "9355dd62988b9009124ff42d39f7090f9f2100e05ba5c35b5ed1955f77dcca99"
related: []
---

## What happens

Players buy pool points; a Provable callback pays out after a 3,000-gas ecrecover check. No pool holds points today; the one player withdrew in full in 2020. EIP-8151 kills any future callback. Its last answering sender, silent since 2021, is unregistered; the admin could register one.

## Evidence

- The [runtime code](https://etherscan.io/address/0x088af5cf29595ac339f1a73eb9cbee2359d51bae#code) calls address 1 with a constant 3,000 gas inside the Oraclize callback.
- [getFund, withdraw and kill](https://etherscan.io/address/0x088af5cf29595ac339f1a73eb9cbee2359d51bae#code) all revert: no selector matches them.
- The one player [withdrew in full](https://etherscan.io/tx/0x2ad354bc16d45f4d6c83e408b9b1a2becc638e8fa99c56b28454d2044db8e8d5) in 2020; no pool holds points today.

## Reviewer notes

### Mechanism

Unverified code. The Oraclize callback (selector 0x38bbfa50) builds the ecrecover input and CALLs address 1 with a literal 3,000 gas (606082015260208160808360006001610bb8f1925080519299...) before accepting a random proof, checks msg.sender against the connector's cbAddress(), and pays out pool points; selector 0x884e17d6 (buychips) is the only ETH-accepting function. All three pools (CurrentPoolPoints 0, 1, 2) hold zero points at the block, and the game's one player withdrew in full with withdraw() (selector 0x2e1a7d4d) at block 11,275,378; its referral balance is also zero, so nobody has a claim on the contract. The 0.000126 ETH it still holds is unattributed dust, not stakes, and was already unmovable before EIP-8151: no getFund, withdraw or kill selector exists (all three revert, confirmed on chain), and the only owner functions are renounceOwnership and transferOwnership (0x715018a6, 0xf2fde38b), neither moving ETH. Slot 1 holds the Provable connector and slot 2 the resolver, the same ones this study's games use. The fixed 3,000 gas has no update path, so any future callback, were someone to stake again, fails for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path for the gas: no proxy, no setter; 610bb8 (3,000) is a PUSH2 constant inside the callback.
- Ruled out: The 0.000126 ETH as locked stakes: all three pools hold 0 points and the one player withdrew in full in 2020; the balance has no owner exit either way, so EIP-8151 locks nothing new.
- Ruled out: Not-affected (path closed for good): the connector's admin can still register a callback sender, so the oracle side stays dormant rather than dead.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: confirmed by a second check of the runtime and every check.
- 2026-12-12: value.whose set to users and backed by a call of the players' pool points (task #2225).
