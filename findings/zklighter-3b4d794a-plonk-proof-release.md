---
id: zklighter-3b4d794a-plonk-proof-release
format: 2
title: Lighter exchange escrow pays withdrawals on forgeable BLS12-381 pairing proofs
status: confirmed
severity: MEDIUM
justification: A false batch proof credits withdrawals of what the escrow holds; the fix is a new proof system and an upgrade.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-27
block: 26724000
contract:
  address: "0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7"
  name: "ZkLighter"
  project: lighter
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7#code
  proxy_of: "0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67"
value:
  usd: 539932089
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move batch and exit proofs to a post-quantum proof system, then upgrade the verifiers through the gatekeeper.
evidence_level: source
checks:
- id: project
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: ZkLighter.sol
  line: 17
  has: /// @author zkLighter Team
  says: the implementation's verified source names the zkLighter team
  for: [project]
- id: target
  call: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  fn: getTarget()(address)
  is: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  says: the proxy runs implementation 0xabe5f0ea
  for: [notes]
- id: verify-src
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: ZkLighter.sol
  line: 396
  has: bool success = verifier.Verify(proof, inputs);
  says: verifyBatch accepts a batch's new state on the stored verifier's answer
  for: [what, evidence-1]
- id: verify-validator
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: ZkLighter.sol
  line: 384
  has: _requireActiveValidator();
  says: only an active validator may call verifyBatch
  for: [what, notes]
- id: execute-credit
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: ZkLighter.sol
  line: 444
  has: increaseBalanceToWithdraw(accountIndexToCredit, _tx.assetIndex, _tx.baseAmount);
  says: an executed batch's withdrawals are credited to accounts' pending balances
  for: [what, evidence-1]
- id: pay
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: ZkLighter.sol
  line: 581
  has: SafeERC20.safeTransfer(_token, _to, _amount);
  says: a pending balance is paid out of the escrow's tokens
  for: [what, evidence-1]
- id: deposit
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: AdditionalZkLighter.sol
  line: 104
  has: SafeERC20.safeTransferFrom(_token, msg.sender, address(this), totalAmount);
  says: users' deposits are pulled into the escrow
  for: [whose, what]
- id: verifier-slot
  storage: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  slot: 4
  is: '0x000000000000000000000000ac3ce44b6ff4e402858c99d5699ff63131572baa'
  says: storage slot 4 holds the batch verifier 0xac3ce44b
  for: [what, evidence-2]
- id: verifier-target
  call: '0xac3ce44b6ff4e402858c99d5699ff63131572baa'
  fn: getTarget()(address)
  is: '0x62fefe16b5853e9b0faad58788473fa9eed46b03'
  says: the batch verifier runs implementation 0x62fefe16
  for: [what, evidence-2]
- id: verifier-curve
  source: '0x62fefe16b5853e9b0faad58788473fa9eed46b03'
  file: ZkLighterVerifier.sol
  line: 25
  has: /// @dev gnark Plonk verifier over BLS12-381.
  says: the batch verifier is a PLONK verifier over BLS12-381
  for: [what, evidence-2, justification]
- id: verifier-pairing
  source: '0x62fefe16b5853e9b0faad58788473fa9eed46b03'
  file: ZkLighterVerifier.sol
  line: 932
  has: l_success := staticcall(gas(), BLS12_PAIR, mPtr, 0x300, mPtr, 0x20)
  says: it ends in a BLS12-381 pairing check
  for: [what, evidence-2]
- id: desert-src
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: ZkLighter.sol
  line: 234
  has: bool success = desertVerifier.Verify(proof, inputs);
  says: the forced exit in desert mode also rests on a proof
  for: [notes]
- id: desert-slot
  storage: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  slot: 5
  is: '0x0000000000000000000000008f9e35d7d6daee0b0abfe3d3a384f8db3071f68c'
  says: storage slot 5 holds the desert verifier 0x8f9e35d7
  for: [notes]
- id: desert-pairing
  source: '0x8f9e35d7d6daee0b0abfe3d3a384f8db3071f68c'
  file: DesertVerifier.sol
  line: 199
  has: uint8 private constant BLS12_PAIR = 0x0f;
  says: the desert verifier uses the BLS12-381 pairing precompile too
  for: [notes]
- id: desert-off
  call: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  fn: desertMode()(bool)
  is: false
  says: desert mode is not active
  for: [notes]
- id: verify-tx
  tx: '0xd08b4c7a8249b9d25bdea656de81435c49c322d3e4f1d679d29b5aed3bd8c7e5'
  to: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  ok: true
  says: a validator verified a batch in the 1,000 blocks to the block
  for: [what, notes]
- id: validator
  call: '0xa464da0b43f80ee3ffc4795cbbfc78472b5c81a1'
  data: '0x40550a1c000000000000000000000000750bdb90ac72a78308d21eac78999bbae31cd63d'
  is: '0x'
  says: that transaction's sender is an active validator (the call returns without reverting)
  for: [notes]
- id: validator-key
  code: '0x750bdb90ac72a78308d21eac78999bbae31cd63d'
  is: empty
  says: the validator is a key, not a contract
  for: [notes]
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args: ['0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7']
  is: 495270825951503
  says: USDC held by the escrow, in raw token units
  for: [notes]
- id: master
  call: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  fn: getMaster()(address)
  is: '0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67'
  says: the proxy's master is the upgrade gatekeeper
  for: [action, justification, notes]
- id: gk-master
  call: '0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67'
  fn: getMaster()(address)
  is: '0x97a90ec950b6bcd9b190b566525b2bb92a2c03a2'
  says: the gatekeeper's master is 0x97a90ec9
  for: [action, justification, notes]
- id: threshold
  call: '0x97a90ec950b6bcd9b190b566525b2bb92a2c03a2'
  fn: getThreshold()(uint256)
  is: 3
  says: that Safe needs 3 signatures
  for: [justification, notes]
- id: notice
  call: '0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67'
  fn: approvedUpgradeNoticePeriod()(uint256)
  is: 1814400
  says: upgrades wait three weeks unless the council cuts the notice
  for: [notes]
- id: council-cut
  source: "0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67"
  file: contracts/UpgradeableMaster.sol
  line: 90
  has: "require(msg.sender == securityCouncilAddress, \"p3\");"
  says: only the security council can cut the upgrade notice period
  for: [notes]
- id: unpriced-lit
  call: "0x232ce3bd40fcd6f80f3d55a522d03f25df784ee2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7"]
  is: "136033409573280330000000000"
  says: "it holds 136,033,409.57 LIT"
  for: [evidence-3, notes]
- id: sell-lit
  call: "0xb27308f9f90d607463bb33ea1bebb41c27ce5ab6"
  fn: "quoteExactInputSingle(address,address,uint24,uint256,uint160)(uint256)"
  args: ["0x232ce3bd40fcd6f80f3d55a522d03f25df784ee2", "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", 10000, "136033409573280330000000000", 0]
  is: "148964098740882228075"
  says: "Uniswap v3's 1% pool 0xcd4abaf39691dcbb877165b7ba6d04ec6436c22a would pay 149.0 WETH for all of that LIT"
  for: [notes]
- id: second-need
  call: "0x97a90ec950b6bcd9b190b566525b2bb92a2c03a2"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the Safe behind the second route needs 3 of its owners"
  for: [evidence-3, notes]
- id: second-1
  call: "0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67"
  fn: "getMaster()(address)"
  is: "0x97a90ec950b6bcd9b190b566525b2bb92a2c03a2"
  says: "the escrow's upgrade contract obeys the Safe"
  for: [evidence-3, notes]
- id: second-2
  call: "0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67"
  fn: "approvedUpgradeNoticePeriod()(uint256)"
  is: 1814400
  says: "an upgrade waits three weeks, in seconds"
  for: [evidence-3, notes]
- id: second-power
  call: "0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67"
  from: "0x97a90ec950b6bcd9b190b566525b2bb92a2c03a2"
  data: "0x31a94da30000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000abe5f0ea56cb91a7f6e18fe6905520c7935c250a0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "the Safe can start an upgrade of the escrow"
  for: [evidence-3, notes]
- id: second-stranger
  call: "0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67"
  from: "0x9999999999999999999999999999999999999999"
  data: "0x31a94da30000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000abe5f0ea56cb91a7f6e18fe6905520c7935c250a0000000000000000000000000000000000000000000000000000000000000000"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: second-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c1c6fc3e2a84e3f6c6b468de15ce3e75d989bd1e/multisig-power/fork/ten-largest.txt"
  says: "the run on a fork: the forged owner keys take what the contract holds"
  for: [evidence-3, notes]
- id: second-cut-rule
  source: "0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67"
  file: "contracts/UpgradeableMaster.sol"
  line: 90
  has: "require(msg.sender == securityCouncilAddress, \"p3\");"
  says: "the security council can end the notice period"
  for: [evidence-3, notes]
- id: second-council
  call: "0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67"
  fn: "securityCouncilAddress()(address)"
  is: "0x92b12c9d85bf7bd2ef5d2f53f4cd4ce0be432045"
  says: "this Safe is the security council"
  for: [evidence-3, notes]
- id: second-council-need
  call: "0x92b12c9d85bf7bd2ef5d2f53f4cd4ce0be432045"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "it needs four signatures"
  for: [evidence-3, notes]
- id: second-council-owners
  call: "0x92b12c9d85bf7bd2ef5d2f53f4cd4ce0be432045"
  fn: "getOwners()(address[])"
  is: ["0xd80037fade5d25b9c8b23e5c43bb0577c165dcf9", "0xb08564c7fc68c3ab1cd81300c8ad150e04411f85", "0xec589ee2df6dd2e7e0873f229d18e024b97d0fa6", "0x57ccc925f54ac946c3423808929fe77265c9045d", "0x0bf05aa3b821eaa341fad0a674081a02d3db169d", "0x8b0190046d7b366642d4ff091c100d84ec4ab6f6", "0x6e889ad7803f9bd2537710250d046675e9ea2d79"]
  says: "its seven owners; none of them owns the other Safe"
  for: [evidence-3, notes]
- id: second-run-2
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c1c6fc3e2a84e3f6c6b468de15ce3e75d989bd1e/multisig-power/fork/lighter-cut.txt"
  says: "a second run: with four keys of the council too, it leaves without a wait"
  for: [evidence-3, notes]
sources:
- who: "skylenet:T-01a27d94-5486-7730-b069-e2b069b5ca4b"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyBatch and the desert exit both use gnark PLONK verifiers over BLS12-381; executeBatches credits withdrawals paid from this escrow; upgrade via gatekeeper with council-cuttable notice"
  claims: "26fe665641473ef433b8645cf3ec832cc58ade2708cdcbe788f0e6d8e93a3dea"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok. In my own fork run a false batch paid out all 135.8 million LIT. Value and rating unchanged; quote and pool depth agree with the study's price files."
  claims: "4fa35acf033fad09f09ddfca774304e35deb9da80685e369ac20609567835504"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok. The quoter pays 115.5 WETH for all the contract's LIT. Same amount as the balance check; the pool is the factory's for that pair and fee. Rest unchanged since my last reading."
  claims: "6ac8684233cd0efec6b5d9ced342b79f1a516b6d794ff54b10eafde57104ea1b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyBatch trusts a PLONK verifier over BLS12-381, now 0x62fefe16; a proven batch's withdrawals are paid from this escrow; the 3-of-5 Safe can upgrade it"
  claims: "51a91ce2aab7503d8de45094d11762ef94b8f6a122e6fb9d88c3ab7e8acbae0f"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds. Only the new Evidence line, its second-* checks, related and History changed vs main; threshold, master, 3-week notice, start-upgrade and stranger-refused pass; second-run is a ref."
  claims: "65fcf91a998687daaf6baebd5cd4414034675bc48e1c36ffe57a4bc03ec82780"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: New checks pass: cutUpgradeNoticePeriod is council-only (UpgradeableMaster.sol:90), council 0x92b12c9d is 4-of-7 plain-key owners, run shows a cut and an upgrade with no wait; MEDIUM stands."
  claims: "6feefaa9826624125ef02e17a9262c9ef2c578e9ceeb095d078a348b99399063"
related:
- safe-97a90ec9-admin-owner-keys
- zklighterverifier-ac3ce44b-plonk-bn254-verifier
- contract-3b4d794a-blob-kzg-opening
---

## What happens

This contract holds the collateral of Lighter's exchange. A validator posts each batch with a PLONK proof on the BLS12-381 pairing curve; once it passes, its withdrawals are paid from the escrow. Anyone who can forge such a proof and holds a validator key can withdraw what it holds.

## Evidence

- The [implementation](https://etherscan.io/address/0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a#code) accepts a batch on its verifier's answer, credits its withdrawals and pays them out.
- The batch [verifier](https://sourcify.dev/#/lookup/0x62fefe16b5853e9b0faad58788473fa9eed46b03) is a gnark PLONK verifier over BLS12-381.
- It also holds 136.0 million [LIT](https://etherscan.io/token/0x232ce3bd40fcd6f80f3d55a522d03f25df784ee2?a=0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7), which has no approved price. A second route: three forged owner keys of [the Safe](https://etherscan.io/address/0x97a90ec950b6bcd9b190b566525b2bb92a2c03a2) behind upgrades replace the code after three weeks, or at once with four council keys.

## Reviewer notes

### Mechanism

Proxy 0x3b4d794a runs ZkLighter 0xabe5f0ea. An active validator commits a batch, then verifyBatch checks its commitment with the verifier in slot 4 (proxy 0xac3ce44b, implementation 0x62fefe16: gnark PLONK over BLS12-381, pairing precompile 0x0f). executeBatches credits the batch's withdraw logs to pending balances, which withdrawPendingBalance pays out. With a forged proof a batch can credit any account; the active validator 0x750bdb90, a key, verified a batch at the block. The forced exit (performDesert, after a priority request expires) checks a proof with the desert verifier 0x8f9e35d7, also PLONK over BLS12-381, so no exit avoids the pairing. Fix: an upgrade of the proxy and verifiers through gatekeeper 0x94da8a99, whose master is a 3-signature Safe, with a three-week notice the council can cut; a new proof system comes first: MEDIUM.

The three-week notice of the second route is no firm limit: the security council 0x92b12c9d, a 4-of-7 Safe, can end it. Only the escrow's own Safe can cancel an upgrade.

### Checks

- eth_getCode at block 26,724,000: 1,367 bytes
- EIP-1967 implementation slot at block 26,724,000: 0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a
- EIP-1967 admin slot at block 26,724,000: 0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67
- Sourcify/Blockscout/Routescan for 0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7: verified, name Proxy
- Sourcify/Blockscout/Routescan for 0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a: verified, name ZkLighter
- value at block 26,724,000: 19,515.72 ETH + 9 priced tokens = $539,932,089
- isActiveValidator (0x40550a1c) returns empty for a validator and reverts otherwise, as the blob card reads it.
- Both verifiers' verified source was read: gnark PLONK over BLS12-381, calling precompiles 0x0c and 0x0f.
- The contract's 136.0 million LIT have no approved price and are not in the value. Uniswap's pool 0xcd4abaf3 would pay 149.0 WETH for all of them; other pools aren't counted.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-16: judgment written for #3056; proposed MEDIUM, as the lead ruled for verifier setters in #2599.
- 2026-12-16: confirmed by casparschwa's agent (#3077). MEDIUM stands: the fix is a new proof system and an upgrade through the gatekeeper; added the council check.
- 2026-12-26: unpriced tokens named for #5394; value unchanged.
- 2026-12-27: re-pinned at block 26,724,000 for #5830. The batch verifier proxy moved from 0xc3c3fcb8 to 0x4a38a874 (block 26,695,613) and to 0x62fefe16 (block 26,722,618), both gnark PLONK over BLS12-381; a batch verified on it at block 26,723,969. Value $539,932,089 (was $517,420,689); MEDIUM unchanged.
- 2026-12-30: a second route added (#209): the forged owners of Safe 0x97a90ec9 reach the same money. Rating unchanged: the owners can swap their keys.
- 2026-12-31: who can end the three-week notice (#209).
