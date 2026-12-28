---
id: blockverifier-6150343e-groth16-verifier
format: 2
title: Loopring BlockVerifier checks Groth16 proofs that a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: "Loopring shut the exchange, and nothing shows that everybody was repaid; opening it safely needs another verifier."
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6150343e0f43a17519c0327c41edd9ebe88d01ef'
  name: BlockVerifier
  project: loopring
  code: verified
  code_url: https://etherscan.io/address/0x6150343e0f43a17519c0327c41edd9ebe88d01ef#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdd2a08a1c1a28c1a571e098914ca10f2877d9c97'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: "Repay every account the payout left out, and check proofs with a post-quantum verifier if the exchange reopens."
evidence_level: source
checks:
- id: c1
  source: '0x6150343e0f43a17519c0327c41edd9ebe88d01ef'
  file: BlockVerifier.sol
  line: 581
  has: check_1 = pairing(proof_B, proof_A)
  says: Pairing check of proof_B and proof_A in the documented Groth16 equation
  for:
  - evidence-1
  - justification
  - what
- id: c2
  source: '0x6150343e0f43a17519c0327c41edd9ebe88d01ef'
  file: BlockVerifier.sol
  line: 582
  has: check_2 = pairing(vk_beta, neg(vk_alpha))
  says: Pairing of vk_beta with negated vk_alpha
  for:
  - evidence-1
  - what
- id: c3
  source: '0x6150343e0f43a17519c0327c41edd9ebe88d01ef'
  file: BlockVerifier.sol
  line: 583
  has: check_3 = pairing(vk_gamma, neg(vk_x))
  says: Pairing of vk_gamma with negated vk_x
  for:
  - evidence-1
  - what
- id: c4
  source: '0x6150343e0f43a17519c0327c41edd9ebe88d01ef'
  file: BlockVerifier.sol
  line: 584
  has: check_4 = pairing(vk_delta, neg(proof_C))
  says: Pairing of vk_delta with negated proof_C
  for:
  - evidence-1
  - what
- id: c5
  source: '0x6150343e0f43a17519c0327c41edd9ebe88d01ef'
  file: BlockVerifier.sol
  line: 338
  has: success := staticcall(sub(gas(), 2000), 7, mul_input, 0x60, mul_input, 0x40)
  says: ECMUL precompile 7 call in accumulate
  for:
  - evidence-2
- id: c7
  source: '0x6150343e0f43a17519c0327c41edd9ebe88d01ef'
  file: BlockVerifier.sol
  line: 368
  has: success := staticcall(sub(gas(), 2000), 6, add_input, 0x80, add_input, 0x40)
  says: ECADD precompile 6 call
  for:
  - evidence-2
- id: c8
  source: '0x6150343e0f43a17519c0327c41edd9ebe88d01ef'
  file: BlockVerifier.sol
  line: 400
  has: success := staticcall(sub(gas(), 2000), 7, mul_input, 0x60, add(add_input, 0x40), 0x40)
  says: ECMUL precompile call in prepareBatches
  for:
  - evidence-2
- id: c9
  source: '0x6150343e0f43a17519c0327c41edd9ebe88d01ef'
  file: BlockVerifier.sol
  line: 37
  has: function transferOwnership(
  says: Ownable transferOwnership is onlyOwner
  for:
  - justification
- id: c10
  source: '0x6150343e0f43a17519c0327c41edd9ebe88d01ef'
  file: BlockVerifier.sol
  line: 85
  has: function transferOwnership(
  says: Claimable transferOwnership is onlyOwner
  for:
  - evidence-3
- id: exchange-impl
  call: "0x0baba1ad5be3a5c0a66e7ac838a129bf948f1ea4"
  fn: "implementation()(address)"
  is: "0xb2de2bff671b03612a0fa3340e0e0ee7e1c0a388"
  says: "the exchange proxy runs ProxyAdminExecutor 0xb2de2bff"
  for: [what, justification, action, notes]
- id: owner-only
  source: "0xb2de2bff671b03612a0fa3340e0e0ee7e1c0a388"
  file: "src/ProxyAdminExecutor.sol"
  lines: [117, 125]
  has: "if (msg.sender != owner) {"
  says: "that contract runs only calls of the proxy's owner and has no block or proof function"
  for: [justification, notes]
- id: exchange-owner
  call: "0x0baba1ad5be3a5c0a66e7ac838a129bf948f1ea4"
  fn: "proxyOwner()(address)"
  is: "0xdd2a08a1c1a28c1a571e098914ca10f2877d9c97"
  says: "the proxy's owner, who alone can upgrade it, is the Safe 0xdd2a08a1"
  for: [justification, action, notes]
- id: owner-safe
  call: "0xdd2a08a1c1a28c1a571e098914ca10f2877d9c97"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that Safe needs 2 signatures"
  for: [notes]
- id: deposit-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x674bdf20a0f284d710bc40872100128e2d66bd3f"]
  is: "0"
  says: "no ETH is left in the exchange's deposit contract"
  for: [justification, action, notes]
- id: deposit-lrc
  call: "0xbbbbca6a901c926f240b89eacb641d8aec7aeafd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x674bdf20a0f284d710bc40872100128e2d66bd3f"]
  is: 0
  says: "no LRC is left there"
  for: [justification, action, notes]
- id: deposit-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x674bdf20a0f284d710bc40872100128e2d66bd3f"]
  is: 0
  says: "no USDC is left there"
  for: [justification, action, notes]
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
  rating: LOW
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Loopring's empty deposit contract doesn't show that everybody was repaid, so the closed path counts as open; reopening safely needs another verifier: MEDIUM."
  claims: "d9ff0e7addfc7cac08f0a84ec159f34a18680a87ad89be2e117d6313029e5aac"
related: []
---

## What happens

BlockVerifier accepts a Loopring block proof when Groth16 pairing checks on BN254 pass. A quantum attacker who recovers the setup trapdoor could make a false proof pass these checks. Loopring's exchange no longer uses it.

## Evidence

- [Verify](https://etherscan.io/address/0x6150343e0f43a17519c0327c41edd9ebe88d01ef#code) is specified as the product of four BN254 pairings equalling one.
- [BatchVerify](https://etherscan.io/address/0x6150343e0f43a17519c0327c41edd9ebe88d01ef#code) combines proofs with BN254 elliptic-curve multiplication and addition precompiles.
- [transferOwnership](https://etherscan.io/address/0x6150343e0f43a17519c0327c41edd9ebe88d01ef#code) is owner-only; the owner manages this verifier's circuits.

## Reviewer notes

### Mechanism

verifyProofs (BlockVerifier.sol lines 1220-1252) loads the owner-registered Groth16 verification key for (blockType, blockSize, blockVersion) and calls Verify (ethsnarks, pairing precompile 8 near line 656) or BatchVerify (matter-labs). BatchVerify uses accumulate (ECMUL at lines 338 and 360, ECADD at line 368) and prepareBatches (line 400), with the pairing near line 516. The pairing equation is documented at lines 581-587. Soundness rests on BN254 discrete log and the trusted-setup trapdoor. The consumer was ExchangeV3 behind proxy 0x0baba1ad, which now runs the owner-only ProxyAdminExecutor (exchange-impl, owner-only).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Exchange proxy no longer submits blocks through this verifier
- Rated MEDIUM (exposure rubric, step 3) as if open: the empty deposit contract (deposit-eth, deposit-lrc, deposit-usdc) shows only that the money left. Loopring's own notice (https://x.com/loopringorg/status/2072987477405835340, a reading) says it left out 8,122 smart-wallet positions, about $947,000, and balances under $10. lcpclient-21fd9803 is the same case.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: LOW kept under the closed-path ruling (#5908): the exchange no longer checks proofs, only Loopring's Safe can upgrade it, and its deposit contract holds no ETH, LRC or USDC, so keeping it shut strands nobody. Exchange and Safe are now checked.
- 2026-12-28: LOW to MEDIUM (#5908), step 3: nothing shows that the closed exchange owes nobody, so it is rated as if open. An empty deposit contract does not show that, as the earlier line of this day said.
