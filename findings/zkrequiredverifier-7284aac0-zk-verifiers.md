---
id: zkrequiredverifier-7284aac0-zk-verifiers
format: 2
title: Taiko no longer uses this verifier, which forged ZK proofs would pass
status: confirmed
severity: LOW
justification: 'Shut: Taiko''s inbox names another verifier, and only an upgrade by its DAO can name this one again.'
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x7284aac05555ae6559bdad8b4221ec9584254eec'
  name: ZkRequiredVerifier
  project: taiko
  code: verified
  code_url: https://etherscan.io/address/0x7284aac05555ae6559bdad8b4221ec9584254eec#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Never name this verifier again in an upgrade of the inbox.
evidence_level: source
checks:
- id: escrow-zk-pair
  source: '0x7284aac05555ae6559bdad8b4221ec9584254eec'
  file: contracts/layer1/verifiers/compose/ZkRequiredVerifier.sol
  line: 47
  has: return _verifiers[1] == sp1RethVerifier;
  says: A RISC0_RETH proof with an SP1_RETH proof is sufficient, with no SGX proof.
  for:
  - what
  - evidence-1
  - notes
- id: escrow-zk-sgx
  source: '0x7284aac05555ae6559bdad8b4221ec9584254eec'
  file: contracts/layer1/verifiers/compose/ZkRequiredVerifier.sol
  line: 45
  has: return _verifiers[1] == risc0RethVerifier || _verifiers[1] == sp1RethVerifier;
  says: An SGX proof with one ZK proof is the other sufficient pair.
  for:
  - evidence-2
  - notes
- id: c1
  source: '0x7284aac05555ae6559bdad8b4221ec9584254eec'
  file: contracts/layer1/verifiers/compose/ComposeVerifier.sol
  line: 59
  has: function verifyProof(
  says: ComposeVerifier defines verifyProof, the proof check entry point.
  for:
  - what
  - notes
- id: c3
  source: '0x7284aac05555ae6559bdad8b4221ec9584254eec'
  file: contracts/layer1/verifiers/compose/ComposeVerifier.sol
  line: 83
  has: IProofVerifier(verifier).verifyProof(_proposalAge, _commitmentHash, subProofs[i].proof);
  says: Each sub-proof is passed to its sub-verifier's verifyProof.
  for:
  - evidence-1
  - notes
- id: live
  call: '0x6f21c543a4af5189ebdb0723827577e1ef57ef1f'
  data: '0xc3f909d4'
  is: '0x00000000000000000000000007f6eaf2006728d4166542df6fd0bb88d73f5b35000000000000000000000000fd019460881e6eec632258222393d5821029b2ac000000000000000000000000ea798547d97e345395da071a0d7ed8144cd612ae0000000000000000000000009e0a24964e5397b566c1ed39258e21ab5e35c77c00000000000000000000000010dea67478c5f8c5e2d90e5e9b26dbe60c54d800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000093a800000000000000000000000000000000000000000000000000000000000003840000000000000000000000000000000000000000000000000000000000006978000000000000000000000000000000000000000000000000000000000000000b400000000000000000000000000000000000000000000000000000000000054600000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000000000000000a0'
  says: the inbox's settings name another proof verifier, 0x07f6eaf2 (the first word), not this contract
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: inbox-impl
  storage: '0x6f21c543a4af5189ebdb0723827577e1ef57ef1f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007d79bd16fbd5544b1fbbfe04a89c6f26df5e589a'
  says: the inbox runs the implementation whose source is cited
  for:
  - notes
- id: inbox-verify
  source: '0x7d79bd16fbd5544b1fbbfe04a89c6f26df5e589a'
  file: contracts/layer1/core/impl/Inbox.sol
  line: 394
  has: _proofVerifier.verifyProof(
  says: a state is proven only when that verifier accepts
  for:
  - what
  - evidence-3
  - notes
- id: before
  call: '0x6f21c543a4af5189ebdb0723827577e1ef57ef1f'
  data: '0xc3f909d4'
  at: 26700000
  is: '0x0000000000000000000000007284aac05555ae6559bdad8b4221ec9584254eec000000000000000000000000fd019460881e6eec632258222393d5821029b2ac000000000000000000000000ea798547d97e345395da071a0d7ed8144cd612ae0000000000000000000000009e0a24964e5397b566c1ed39258e21ab5e35c77c00000000000000000000000010dea67478c5f8c5e2d90e5e9b26dbe60c54d800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000093a800000000000000000000000000000000000000000000000000000000000003840000000000000000000000000000000000000000000000000000000000006978000000000000000000000000000000000000000000000000000000000000000b400000000000000000000000000000000000000000000000000000000000054600000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000000000000000a0'
  says: at an earlier block the inbox named this contract
  for:
  - notes
- id: current-code
  code: '0x07f6eaf2006728d4166542df6fd0bb88d73f5b35'
  is: contract
  says: the verifier in use has code, so proofs have a check to pass without this one
  for:
  - justification
  - notes
- id: controller-owner
  call: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
  fn: owner()(address)
  is: '0x9cdf589c941ee81d75f34d3755671d614f7cf261'
  says: the inbox's owner is a controller contract that 0x9cdf589c owns
  for:
  - justification
  - action
  - notes
- id: dao-name
  ref: https://github.com/taikoxyz/taiko-mono/blob/d8f5ff19c8f39acff7d9f879bd2626e6acd54466/packages/protocol/deployments/mainnet-contract-logs-L1.md
  says: Taiko's own deployment log names 0x75ba7640 its DAO controller and 0x9cdf589c the Taiko DAO
  for:
  - justification
  - action
  - notes
- id: council-emergency
  call: '0x2affadeb2ef5e1f2a7f58964ee191f1e88317ecd'
  fn: multisigSettings()(bool,uint16,address,uint32)
  is:
  - true
  - 4
  - '0x0f95e6968ec1b28c794cf1ad99609431de5179c2'
  - 1209600
  says: an emergency proposal needs four approvals of the same list
  for:
  - justification
  - action
  - notes
- id: council-size
  call: '0x0f95e6968ec1b28c794cf1ad99609431de5179c2'
  fn: addresslistLength()(uint256)
  is: 5
  says: that list has five members
  for:
  - notes
- id: inbox-owner
  call: '0x6f21c543a4af5189ebdb0723827577e1ef57ef1f'
  fn: owner()(address)
  is: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
  says: only this owner can upgrade the inbox, whose verifier is fixed in its code
  for:
  - justification
  - action
  - notes
- id: still-proves
  tx: '0x38291b80845c8f6522e10339f1b260a1bb38deba0fe2391ef5810a1be95a1b6c'
  to: '0x6f21c543a4af5189ebdb0723827577e1ef57ef1f'
  ok: true
  says: 'the inbox still accepts proofs: this one passed at block 26,739,937'
  for:
  - justification
  - notes
- id: risc0
  call: '0x7284aac05555ae6559bdad8b4221ec9584254eec'
  fn: risc0RethVerifier()(address)
  is: '0x059daf31f571da48ab4e74ae12f64f907681cd8b'
  says: its RISC Zero verifier
  for:
  - what
  - evidence-1
  - notes
- id: risc0-groth16
  call: '0x059daf31f571da48ab4e74ae12f64f907681cd8b'
  fn: riscoGroth16Verifier()(address)
  is: '0x8eab2d97dfce405a1692a21b3ff3a172d593d319'
  says: which checks a Groth16 proof
  for:
  - what
  - evidence-1
  - notes
- id: sp1
  call: '0x7284aac05555ae6559bdad8b4221ec9584254eec'
  fn: sp1RethVerifier()(address)
  is: '0x73a0db393ef87ce781ac7957be10d6628432100f'
  says: its SP1 verifier
  for:
  - what
  - evidence-1
  - notes
- id: holds-no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7284aac05555ae6559bdad8b4221ec9584254eec'
  is: 0
  says: this contract holds no ETH
  for:
  - notes
- id: holds-no-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7284aac05555ae6559bdad8b4221ec9584254eec'
  is: 0
  says: this contract holds no USDC
  for:
  - notes
- id: holds-no-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7284aac05555ae6559bdad8b4221ec9584254eec'
  is: 0
  says: this contract holds no USDT
  for:
  - notes
- id: holds-no-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7284aac05555ae6559bdad8b4221ec9584254eec'
  is: 0
  says: this contract holds no WETH
  for:
  - notes
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review16 (verified source of the Shasta inbox, ZkRequiredVerifier, SP1Verifier and Risc0Verifier wrappers; on-chain reads at block 26,431,535)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
- study: top-callers-classification
  who: Review15 (review of the former finding unidentified-fb3ca570-snark-verifier, merged here)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: CPerezz:01a257fe/EscReview, claude
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: inbox getConfig names this verifier; checkpoint->SignalService->Bridge/ERC20Vault release checked; valuer sums Bridge+vault to 1,886,596 USD (TAIKO unpriced), matching value.usd'
  claims: 952406e849fe70082c66ab101edfa2eb08f48bbc90c7762e840f441e2720bc53
- who: skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: whose=users holds: A release message pays out the L1 token the vault holds., and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok.'
  claims: 0e6441778bacf9e95f63357f7403b03f2868a032f55b0357823088f0a6088ef6
- who: "skylenet:T-01a2c714-eb4c-7072-b640-a9ee3488356c, DeepSeek"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Inbox names 0x07f6eaf2, the DAO owner chain holds, the council list has 5 members, and the new ETH, USDC, USDT and WETH balance checks all read 0."
  claims: "009a9466a53d4fa8193194696235b12f554ebcec9754132c4b7d6dfe44ca1c83"
related: []
---

## What happens

Taiko's inbox once asked this contract whether proofs of its chain's state are valid. It accepts two zero-knowledge proofs that a quantum attacker could forge. The inbox now names another verifier, so a proof accepted here proves nothing. An upgrade of the inbox could name it again.

## Evidence

- [areVerifiersSufficient](https://etherscan.io/address/0x7284aac05555ae6559bdad8b4221ec9584254eec#code) accepts a RISC Zero proof with an SP1 proof; both rest on BN254 pairings that a quantum computer can break.
- An SGX proof with one of those two is [the other pair](https://etherscan.io/address/0x7284aac05555ae6559bdad8b4221ec9584254eec#code) it accepts.
- [The inbox](https://etherscan.io/address/0x6f21c543a4af5189ebdb0723827577e1ef57ef1f#readProxyContract) now names [another verifier](https://etherscan.io/address/0x07f6eaf2006728d4166542df6fd0bb88d73f5b35), and proves a state only when that one accepts.

## Reviewer notes

### Mechanism

verifyProof hands each sub-proof to its own verifier and requires a sufficient set: SGX with one ZK proof, or both ZK proofs. The two ZK legs are Groth16 or PLONK checks over BN254, so whoever knows a setup's trapdoor passes both. The inbox calls _proofVerifier.verifyProof; the address is fixed in the inbox's code and changed with the upgrade of block 26,717,890. Naming this contract again takes another upgrade by the inbox's owner, a controller the Taiko DAO owns.

### Checks

- Rated LOW by the closed-path rule (#5908): the path is shut, only the system's own administration can reopen it, and nobody is stranded. Guard: the inbox names 0x07f6eaf2. Reopened by: an upgrade through the DAO (its emergency council acts on four of five approvals). Stranded: none, since states are still proven with the verifier in use.
- The verifier in use has its own card, which carries the money at stake.
- Value: this contract holds no ETH, USDC, USDT or WETH, and a proof accepted here releases nothing now.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-30: rewritten as a dormant verifier (the census, #209, 2026-12-30): MEDIUM to LOW by the closed-path rule, step 2; the value and its checks moved off the card; read again at block 26,740,000.
