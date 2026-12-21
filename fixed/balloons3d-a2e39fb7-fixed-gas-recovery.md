---
id: balloons3d-a2e39fb7-fixed-gas-recovery
format: 2
title: Balloons3D's fixed 3,000-gas recovery stops its balloon draws for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is a literal; not a proxy, and the owner's setters only touch price, gas settings and
  status.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa2e39fb7a25d04fad42c3083dc5009e97ed01988'
  name: Balloons3D
  project: kakutan
  code: verified
  code_url: https://etherscan.io/address/0xa2e39fb7a25d04fad42c3083dc5009e97ed01988#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6e47a3c07811e3f5f142c9e7b172af5e76f98ab4'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Redeploy with an ecrecover that forwards all gas, or with another randomness source: no function here can
  change the proof check.'
evidence_level: source
checks:
- id: gasline
  source: '0xa2e39fb7a25d04fad42c3083dc5009e97ed01988'
  file: Balloons3D.sol
  line: 1255
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the ecrecover precompile a literal 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gascall
  bytecode: '0xa2e39fb7a25d04fad42c3083dc5009e97ed01988'
  has: 60006001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
- id: verify
  source: '0xa2e39fb7a25d04fad42c3083dc5009e97ed01988'
  file: Balloons3D.sol
  line: 1091
  has: (sigok, signer) = safer_ecrecover(tosignh, 27, sigr, sigs);
  says: the Ledger proof's signature check goes through safer_ecrecover
  for:
  - what
- id: cbfail
  source: '0xa2e39fb7a25d04fad42c3083dc5009e97ed01988'
  file: Balloons3D.sol
  lines:
  - 1825
  - 1830
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) {
  says: the callback draws only when the proof check returns 0, and otherwise sets oracleFailed
  for:
  - what
- id: ping
  source: '0xa2e39fb7a25d04fad42c3083dc5009e97ed01988'
  file: Balloons3D.sol
  lines:
  - 1841
  - 1844
  has: if (oracleFailed && canRevealWinner) {
  says: after a failed proof, the callback sends a new Provable query
  for:
  - evidence-2
- id: queryvalue
  source: '0xa2e39fb7a25d04fad42c3083dc5009e97ed01988'
  file: Balloons3D.sol
  line: 661
  has: return oraclize.queryN_withGasLimit.value(price)(0, datasource, args, gaslimit);
  says: the query pays Provable's price from the contract's balance
  for:
  - evidence-2
- id: price
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: getPrice(string,uint256)(uint256)
  args:
  - random
  - 300000
  from: '0xa2e39fb7a25d04fad42c3083dc5009e97ed01988'
  is: '6042379346001950'
  says: this contract's random query with 300,000 gas costs 0.006042 ETH
  for:
  - evidence-2
- id: gaslimit
  call: '0xa2e39fb7a25d04fad42c3083dc5009e97ed01988'
  fn: gasOraclize()(uint256)
  is: '300000'
  says: the query's callback gas limit is 300,000
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa2e39fb7a25d04fad42c3083dc5009e97ed01988'
  is: '1000000000000000'
  says: the contract holds 0.001 ETH
  for:
  - evidence-2
  - whose
- id: canreveal
  call: '0xa2e39fb7a25d04fad42c3083dc5009e97ed01988'
  fn: canRevealWinner()(bool)
  is: 'true'
  says: a round waits for its draw
  for:
  - what
  - whose
- id: minmax
  call: '0xa2e39fb7a25d04fad42c3083dc5009e97ed01988'
  fn: min()(uint16)
  is: '120'
  says: the waiting round starts at balloon 120
  for:
  - what
  - whose
- id: sold
  call: '0xa2e39fb7a25d04fad42c3083dc5009e97ed01988'
  fn: sold()(uint16)
  is: '141'
  says: 141 balloons are sold
  for:
  - what
  - whose
- id: part125
  call: '0xa2e39fb7a25d04fad42c3083dc5009e97ed01988'
  fn: participatedID(uint16)(bool)
  args:
  - 125
  is: 'false'
  says: the round of balloons 120-139 has not been drawn
  for:
  - what
  - whose
- id: setters
  source: '0xa2e39fb7a25d04fad42c3083dc5009e97ed01988'
  file: Balloons3D.sol
  lines:
  - 1855
  - 1878
  has: function setOraclizeGasLimit(uint _newGasLimit) public onlyOwner {
  says: the owner's setters change price, Provable gas limit, gas price and canPlay; none touches the recovery
  for:
  - action
  - justification
- id: canplay
  call: '0xa2e39fb7a25d04fad42c3083dc5009e97ed01988'
  fn: canPlay()(bool)
  is: 'true'
  says: purchases are open
  for:
  - evidence-2
- id: gameover
  call: '0xa2e39fb7a25d04fad42c3083dc5009e97ed01988'
  fn: gameIsOver()(bool)
  is: 'false'
  says: the game is not over
  for:
  - evidence-2
- id: fallback
  source: '0xa2e39fb7a25d04fad42c3083dc5009e97ed01988'
  file: Balloons3D.sol
  line: 1739
  has: _buyBalloon(msg.sender, msg.value, msg.sender);
  says: the payable fallback buys a balloon, adding ETH to the balance
  for:
  - evidence-2
- id: lastcb
  tx: '0x68e0adc197ef79f82d0263842ec124fa49b4cda510201280f9c207843f2bf696'
  to: '0xa2e39fb7a25d04fad42c3083dc5009e97ed01988'
  ok: true
  says: the contract's last proof callback, block 6,834,806, sent by the second known Provable sender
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
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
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
- id: team
  source: '0xa2e39fb7a25d04fad42c3083dc5009e97ed01988'
  file: Balloons3D.sol
  line: 3
  has: '@KAKUTAN-team'
  says: the source's header names the KAKUTAN team
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-a2e39fb7-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Balloons3D: safer_ecrecover gives the proof check a literal 3,000 gas, no setter; the open round
    (balloons 120-139) can never be drawn under EIP-8151; re-querying reverts at the 0.001 ETH balance, but purchases
    stay open, so a fresh one funds the re-query and each failed proof burns 0.006 ETH of players'' money; last
    callback from the second known sender. Re-rated MEDIUM to CRITICAL by the PQ-14 rule. The first refuter''s objections
    were applied; a second round agreed.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Team kakutan: Balloons3D.sol line 3 of the verified source reads @KAKUTAN-team; the fixed-gas and no-proxy checks still pass."
  claims: "fd316c4366560cf8c361f6ecd4211dd5a80d858445dcb91e8d39a9b80512088e"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: kakutan: Balloons3D.sol:3 reads \"@KAKUTAN-team\"; all 29 checks and the header facts hold on the node"
  claims: "b92eb4078cbf752df2d7460e4f4554b83fd813b93a41b4446a3847d88ab7f6d8"
related: []
---

## What happens

Every 20 balloons, Balloons3D draws a winner from Provable randomness checked with a 3,000-gas ecrecover; EIP-8151 fails every proof, so round 120-139 is never drawn. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xa2e39fb7a25d04fad42c3083dc5009e97ed01988#code) calls the precompile with call(3000, 1, ...), and the runtime code holds that constant.
- The [fallback](https://etherscan.io/address/0xa2e39fb7a25d04fad42c3083dc5009e97ed01988#code) stays open; a fresh 0.03 ETH purchase funds Provable's 0.006 ETH price, and every failed proof after that burns the fee.

## Reviewer notes

### Mechanism

__callback (line 1825) is onlyOraclize. It calls oraclize_randomDS_proofVerify__returnCode, whose Ledger proof check reaches verifySig (lines 1091/1094) and safer_ecrecover. safer_ecrecover calls the precompile with call(3000, 1, 0, size, 128, size, 32) (line 1255). Under EIP-8151 every recovery needs more than 3,000 gas, so the call fails and the signer compare fails, returnCode is 2, and oracleFailed is set (line 1829). With canRevealWinner true, pingOracle (line 1843) sends a new randomDS query through oraclize_query (line 661): queryN_withGasLimit.value(price), 0.006042 ETH. At the current 0.001 ETH balance that call reverts, but canPlay is true and gameIsOver is false, so the fallback (line 1738) and buyBalloon (line 1742) stay open: a 0.03 ETH purchase lifts the balance above the query price, and every proof that then fails (the same gas fault) spends 0.006042 ETH of players' pooled money on a query that can never resolve.

### Checks

- Team: line 3 of Balloons3D.sol in the verified source reads "@KAKUTAN-team".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path: the contract is not a proxy, and setOraclizeGasLimit changes the callback's gas, not the literal 3,000 gas inside safer_ecrecover.
- Ruled out: Another randomness path: pingOracle always asks for a Ledger-proved random number, and revealWinner runs only after returnCode is 0.
- Ruled out: Not-affected (path closed for good): canPlay is true and gameIsOver is false, so new sales open new rounds. The connector's admin can register a callback sender again, so the oracle path is dormant, not closed.
- Ruled out: Exits that do not touch the recovery: withdraw() pays referral token holders by a 2,300-gas transfer, and refundPendingId pays a balloon's price back by send once a round is 20 sales old. Neither recovers a signature. The shortfall against what they owe exists today and is not an EIP-8151 effect.
- Ruled out: The Ledger proof key as a separate fixed-signer issue: it is checked only inside this same fixed-gas recovery, which this card covers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
