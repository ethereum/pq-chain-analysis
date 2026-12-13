---
id: plonkverifierfull-1d930e3f-plonk-verifier-bn254
format: 2
title: Linea proofType-1 verifier accepts BN254 proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: KZG pairing check over BN254 falls to a quantum attacker; the Security Council can point proofType
  1 at a new verifier.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d930e3fac9fbc7026ec17962d2f57d558d37532'
  name: PlonkVerifierFull
  project: linea
  code: verified
  code_url: https://etherscan.io/address/0x1d930e3fac9fbc7026ec17962d2f57d558d37532#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 45801180
  whose: users
  basis: escrow
activity:
  txs_90d: 309
impact: funds-loss
action: Deploy a hash-based (STARK/FRI) verifier and have the Security Council set it for proofType 1 via setVerifierAddress.
evidence_level: source
checks:
- id: c1
  source: '0x1d930e3fac9fbc7026ec17962d2f57d558d37532'
  file: src/verifiers/PlonkVerifierFull.sol
  line: 865
  has: let check_staticcall := staticcall(gas(), 7, folded_evals_commit, 0x60, folded_evals_commit, 0x40)
  says: Opening fold uses BN254 scalar multiplication precompile 7.
  for:
  - evidence-2
  - what
- id: c2
  source: '0x1d930e3fac9fbc7026ec17962d2f57d558d37532'
  file: src/verifiers/PlonkVerifierFull.sol
  line: 914
  has: let l_success := staticcall(gas(), 8, mPtr, 0x180, 0x00, 0x20)
  says: Final KZG check calls the BN254 pairing precompile 8.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c4
  source: '0x1d930e3fac9fbc7026ec17962d2f57d558d37532'
  file: src/verifiers/PlonkVerifierFull.sol
  line: 1331
  has: let l_success := staticcall(gas(), 7, mPtr, 0x60, mPtr, 0x40)
  says: Proof points are combined with BN254 scalar multiplication.
  for:
  - evidence-2
- id: in-use
  call: '0xd19d4b5d358258f05d7b411e21a1460d11b0876f'
  fn: verifiers(uint256)(address)
  args:
  - 1
  is: '0x1d930e3fac9fbc7026ec17962d2f57d558d37532'
  says: LineaRollup's verifier for proof type 1 is this address
  for:
  - notes
- id: pick
  source: '0x052b73d934e9412045bf731574463fd026d74645'
  file: src/rollup/LineaRollupBase.sol
  line: 377
  has: address verifier = verifiers[_proofType];
  says: finalizeBlocks takes the verifier set for the proof type the operator passes
  for:
  - notes
- id: roots
  source: '0x052b73d934e9412045bf731574463fd026d74645'
  file: src/rollup/LineaRollupBase.sol
  line: 487
  has: _addL2MerkleRoots(_finalizationData.l2MerkleRoots, _finalizationData.l2MerkleTreesDepth);
  says: a finalization records the L2 withdrawal message roots it carries
  for:
  - notes
- id: claim-pay
  source: '0x052b73d934e9412045bf731574463fd026d74645'
  file: src/messaging/l1/L1MessageService.sol
  line: 140
  has: '_params.to.call{ value: _params.value }(_params.data);'
  says: a claim against a recorded root pays the message's ETH
  for:
  - notes
- id: tb-ms
  call: '0x051f1d88f0af5763fb888ec4378b4d8b29ea3319'
  fn: messageService()(address)
  is: '0xd19d4b5d358258f05d7b411e21a1460d11b0876f'
  says: the TokenBridge trusts LineaRollup's messages
  for:
  - notes
- id: tb-pay
  source: '0xf0e003f0de2d583ae28fa8cbf66aa096cdace3ff'
  file: src/bridging/token/TokenBridgeBase.sol
  line: 364
  has: IERC20Upgradeable(_nativeToken).safeTransfer(_recipient, _amount);
  says: the TokenBridge pays out held tokens on a completed message
  for:
  - notes
- id: rollup-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd19d4b5d358258f05d7b411e21a1460d11b0876f'
  is: '19601305326751871868276'
  says: ETH held by LineaRollup, in wei
  for:
  - notes
- id: weth-rollup
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd19d4b5d358258f05d7b411e21a1460d11b0876f'
  is: '100000000000'
  says: WETH held by LineaRollup, in raw token units
  for:
  - notes
- id: tb-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x051f1d88f0af5763fb888ec4378b4d8b29ea3319'
  is: '6917913837545'
  says: USDT held by the TokenBridge, in raw token units
  for:
  - notes
- id: tb-wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x051f1d88f0af5763fb888ec4378b4d8b29ea3319'
  is: '674111511271651093295'
  says: wstETH held by the TokenBridge, in raw token units
  for:
  - notes
- id: tb-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x051f1d88f0af5763fb888ec4378b4d8b29ea3319'
  is: '2896522871'
  says: WBTC held by the TokenBridge, in raw token units
  for:
  - notes
- id: tb-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x051f1d88f0af5763fb888ec4378b4d8b29ea3319'
  is: '98806837576125836130743'
  says: DAI held by the TokenBridge, in raw token units
  for:
  - notes
- id: tb-weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x051f1d88f0af5763fb888ec4378b4d8b29ea3319'
  is: '1000000000000000'
  says: weETH held by the TokenBridge, in raw token units
  for:
  - notes
- id: tb-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x051f1d88f0af5763fb888ec4378b4d8b29ea3319'
  is: '42635575357348017336'
  says: LINK held by the TokenBridge, in raw token units
  for:
  - notes
- id: tb-usdtb
  call: '0xc139190f447e929f090edeb554d95abb8b18ac1c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x051f1d88f0af5763fb888ec4378b4d8b29ea3319'
  is: '100000000000000'
  says: USDtb held by the TokenBridge, in raw token units
  for:
  - notes
- id: tb-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0x051f1d88f0af5763fb888ec4378b4d8b29ea3319'
  is: '718866410161203165392'
  says: UNI held by the TokenBridge, in raw token units
  for:
  - notes
- id: tb-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x051f1d88f0af5763fb888ec4378b4d8b29ea3319'
  is: '87865023970000000'
  says: AAVE held by the TokenBridge, in raw token units
  for:
  - notes
- id: tb-mkr
  call: '0x9f8f72aa9304c8b593d555f12ef6589cc3a579a2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x051f1d88f0af5763fb888ec4378b4d8b29ea3319'
  is: '211113512924516667'
  says: MKR held by the TokenBridge, in raw token units
  for:
  - notes
- id: tb-ldo
  call: '0x5a98fcbea516cf06857215779fd812ca3bef1b32'
  fn: balanceOf(address)(uint256)
  args:
  - '0x051f1d88f0af5763fb888ec4378b4d8b29ea3319'
  is: '19112998800000000000000'
  says: LDO held by the TokenBridge, in raw token units
  for:
  - notes
- id: tb-shib
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: balanceOf(address)(uint256)
  args:
  - '0x051f1d88f0af5763fb888ec4378b4d8b29ea3319'
  is: '476348896969123349318382940'
  says: SHIB held by the TokenBridge, in raw token units
  for:
  - notes
- id: tb-lusd
  call: '0x5f98805a4e8be255a32880fdec7f6728c6568ba0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x051f1d88f0af5763fb888ec4378b4d8b29ea3319'
  is: '5973405056775584386822'
  says: LUSD held by the TokenBridge, in raw token units
  for:
  - notes
- id: tb-usdp
  call: '0x8e870d67f660d95d5be530380d0ec0bd388289e1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x051f1d88f0af5763fb888ec4378b4d8b29ea3319'
  is: '2005459719105693493'
  says: USDP held by the TokenBridge, in raw token units
  for:
  - notes
- id: tb-comp
  call: '0xc00e94cb662c3520282e6f5717214004a7f26888'
  fn: balanceOf(address)(uint256)
  args:
  - '0x051f1d88f0af5763fb888ec4378b4d8b29ea3319'
  is: '1507576290550225297703'
  says: COMP held by the TokenBridge, in raw token units
  for:
  - notes
- id: tb-1inch
  call: '0x111111111117dc0aa78b770fa6a738034120c302'
  fn: balanceOf(address)(uint256)
  args:
  - '0x051f1d88f0af5763fb888ec4378b4d8b29ea3319'
  is: '111000000000000000000'
  says: 1INCH held by the TokenBridge, in raw token units
  for:
  - notes
- id: tb-ape
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: balanceOf(address)(uint256)
  args:
  - '0x051f1d88f0af5763fb888ec4378b4d8b29ea3319'
  is: '28936510520000000000'
  says: APE held by the TokenBridge, in raw token units
  for:
  - notes
  - whose
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review12)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: in-use: verifiers(1) is this address; tb-ms/claim-pay/tb-pay show forged roots release; repo valuer gives 35.37M ETH + 10.43M tokens = 45,801,180 USD, matching value.usd"
  claims: "f03b91cfbfda642ea37fad1f6b872eb1b3559d93c5e49eba84f5708a5f8aba7c"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: APE held by the TokenBridge, in raw token units, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "80a50b1f6131304b01f164fb2e8d8a70f8fd7f41ef2f75286f47ef95b5ee0569"
related: []
---

## What happens

This contract verifies gnark PLONK proofs for LineaRollup's proofType 1 and accepts a proof when a KZG pairing check on BN254 passes. With the setup trapdoor recovered by a quantum computer, an attacker could build a proof for a false state that this check accepts.

## Evidence

- [check_pairing_kzg](https://etherscan.io/address/0x1d930e3fac9fbc7026ec17962d2f57d558d37532#code) ends verification with a pairing call to precompile 8 (BN254).
- [batch_verify_multi_points](https://etherscan.io/address/0x1d930e3fac9fbc7026ec17962d2f57d558d37532#code) folds openings with BN254 scalar multiplication at precompile 7.

## Reviewer notes

### Mechanism

LineaRollup.finalizeBlocks reads verifiers[proofType] and calls Verify(proof, [publicInput]); this contract is verifiers(1) per kev's read. Verify folds the commitments with BN254 EC mul/add (point_acc_mul_calldata, line 1331; batch_verify_multi_points, line 865) and finishes in check_pairing_kzg (line 914), a staticcall to the BN254 pairing precompile 8 against the G2 SRS points (lines 894-903). Soundness rests on the KZG setup trapdoor staying secret; a quantum computer recovering it from the SRS points lets an attacker, also holding an operator EOA key, forge a proof for a false state root and false L2 messages, then claim ETH from LineaRollup and tokens from the TokenBridge. Fix: Security Council Safe through the TimeLock (VERIFIER_SETTER_ROLE) sets a post-quantum verifier.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Contract is not upgradeable and holds no funds itself.
- Ruled out: Use of proofType 1 in finalizations was not measured.

- Active: verifiers(1) on LineaRollup is this address; the operator picks the proof type, so either set verifier alone finalizes.
- Escrow: what forged roots release: LineaRollup's ETH (the message service) and the TokenBridge's 17 priced tokens, priced at the block. The same funds are counted on the type 0 verifier's card and on LineaRollup's PQ-8 card. Left out: 11,813 ETH staked through the YieldManager (paid as LST), not a balance of either contract.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued at the bridge escrow this verifier guards (was 0, held).
- 2026-12-13: whose: users (task #2283).
