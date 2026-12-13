---
id: blockverifier-e3b7fe3c-groth16-verifier
format: 2
title: DeGate BlockVerifier accepts Groth16 proofs a quantum attacker could forge
status: confirmed
severity: CRITICAL
justification: Forged block proofs release pooled exchange funds; the keys are fixed and need an exchange upgrade.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3b7fe3ce0fa54c5ac7f48e7ed9e52da045be4d6'
  name: BlockVerifier
  project: degate
  code: verified
  code_url: https://etherscan.io/address/0xe3b7fe3ce0fa54c5ac7f48e7ed9e52da045be4d6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xacd3a62f3eed1bfe4ff0ec8240d645c1f5477f82'
value:
  usd: 158
  whose: users
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
evidence_level: source
checks:
- id: c1
  source: '0xe3b7fe3ce0fa54c5ac7f48e7ed9e52da045be4d6'
  file: ./contracts/thirdparty/verifiers/Verifier.sol
  line: 60
  has: check_1 = pairing(proof_B, proof_A)
  says: Pairing equation term e(proof_B, proof_A) in the reference Groth16 check.
  for:
  - what
- id: c2
  source: '0xe3b7fe3ce0fa54c5ac7f48e7ed9e52da045be4d6'
  file: ./contracts/thirdparty/verifiers/Verifier.sol
  line: 61
  has: check_2 = pairing(vk_beta, neg(vk_alpha))
  says: Pairing term with the verification key's alpha and beta points.
  for:
  - what
- id: c3
  source: '0xe3b7fe3ce0fa54c5ac7f48e7ed9e52da045be4d6'
  file: ./contracts/thirdparty/verifiers/Verifier.sol
  line: 62
  has: check_3 = pairing(vk_gamma, neg(vk_x))
  says: Pairing term with vk_x and the gamma key point.
  for:
  - justification
  - what
- id: c4
  source: '0xe3b7fe3ce0fa54c5ac7f48e7ed9e52da045be4d6'
  file: ./contracts/thirdparty/verifiers/Verifier.sol
  line: 63
  has: check_4 = pairing(vk_delta, neg(proof_C))
  says: Pairing term with proof_C and the delta key point.
  for:
  - evidence-2
  - justification
  - what
- id: c7
  source: '0xe3b7fe3ce0fa54c5ac7f48e7ed9e52da045be4d6'
  file: ./contracts/thirdparty/verifiers/Verifier.sol
  line: 135
  has: success := staticcall(sub(gas(), 2000), 8, input, 768, out, 0x20)
  says: Verify calls the BN254 pairing precompile 0x08 to accept the proof.
  for:
  - evidence-1
  - justification
  - what
- id: in-use
  call: '0x9c07a72177c5a05410ca338823e790876e79d73b'
  fn: state()(uint32,bytes32,address,address)
  is:
  - 1296000
  - '0x9ebdbab57c486aeff6341b8bb14d59c88c9591e4f510481f065ce0cb288d4f0f'
  - '0x9385acd9d78dfe854c543294770d0c94c2b07edc'
  - '0xe3b7fe3ce0fa54c5ac7f48e7ed9e52da045be4d6'
  says: the proxy's state.blockVerifier (4th field of the public state() getter) is this address
  for:
  - notes
- id: claim-pay
  source: '0xc56c1dfe64d21a345e3a3c715ffca1c6450b964b'
  file: contracts/core/impl/libexchange/ExchangeWithdrawals.sol
  line: 272
  has: 'try S.depositContract.withdraw{gas: gasLimit}(from, to, token, amount) {'
  says: a withdrawal processed from a verified block pays the deposit contract's held token to the owner
  for:
  - notes
  - whose
- id: vault-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x54d7ae423edb07282645e740c046b9373970a168'
  is: '928341200000'
  says: ETH held by the deposit contract, in wei
  for:
  - notes
- id: vault-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x54d7ae423edb07282645e740c046b9373970a168'
  is: '10000000'
  says: USDT held by the deposit contract, in raw token units
  for:
  - notes
- id: vault-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x54d7ae423edb07282645e740c046b9373970a168'
  is: '147900387'
  says: USDC held by the deposit contract, in raw token units
  for:
  - notes
- id: vault-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x54d7ae423edb07282645e740c046b9373970a168'
  is: '530'
  says: WBTC held by the deposit contract, in raw token units
  for:
  - notes
- id: vault-ldo
  call: '0x5a98fcbea516cf06857215779fd812ca3bef1b32'
  fn: balanceOf(address)(uint256)
  args:
  - '0x54d7ae423edb07282645e740c046b9373970a168'
  is: '107400000000000'
  says: LDO held by the deposit contract, in raw token units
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
  who: Review23 (finding review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: in-use: state() names this blockVerifier and getDepositContract() is 0x54d7ae42, which withdrawals pay from (ExchangeWithdrawals.sol 272); valuer: 158.20 USD = value.usd"
  claims: "9a1e47d89e7760c039f2c89805ddb445a648eb761b34590cbad8a6d53c418fd6"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: a withdrawal processed from a verified block pays the deposit contract's held token to the owner, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "90acdbb53e71106972fffb8a5b8bfa6265e71752fb8464a4138359f7bf2f8799"
related: []
---

## What happens

This contract checks Groth16 block proofs for DeGate's exchange with a BN254 pairing check against fixed verification keys. An attacker who recovers the setup trapdoor with a quantum computer forges proofs that pass this check, so blocks that move user balances verify.

## Evidence

- [Verify](https://etherscan.io/address/0xe3b7fe3ce0fa54c5ac7f48e7ed9e52da045be4d6#code) accepts a proof when the BN254 pairing precompile returns true.
- [The pairing equation](https://etherscan.io/address/0xe3b7fe3ce0fa54c5ac7f48e7ed9e52da045be4d6#code) multiplies e(vk_delta, -proof_C) with the key terms alpha, beta and gamma.

## Reviewer notes

### Mechanism

ExchangeBlocks.submitBlocks requires blockVerifier.verifyProofs(blockType, blockSize, blockVersion, publicInputs, proofs). BlockVerifier looks up the circuit's verification key and calls Verifier.Verify or BatchVerifier.BatchVerify. Verify computes vk_x using ECMUL and ECADD (lines 100, 108). It then calls the pairing precompile 0x08 (line 135) on e(A,B)·e(-alpha,beta)·e(-vk_x,gamma)·e(-C,delta). BatchVerify does the same at line 269. Anyone who knows the toxic-waste trapdoor (alpha, beta, gamma, delta exponents), recoverable from the BN254 key points by a quantum discrete-log attack, can construct A, B and C satisfying the equation for arbitrary public inputs. Accepted blocks update balances and authorize withdrawals that the deposit contract pays out. The exchange sets the verifier at genesis and has no function to change it, and it is currently shut down.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The verifier itself holds no funds.
- Ruled out: No admin function in this contract changes an existing circuit's key to fix the issue.

- Escrow: the exchange's deposit contract (0x54D7…A168), which state() names this address as blockVerifier for:
  ETH, USDT, USDC, WBTC and LDO, $158 total at the block.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued at the deposit contract's escrow (was 0, held).
- 2026-12-12: value.whose set to users and backed by the source line that pays a verified withdrawal to the depositor (task #2225).
