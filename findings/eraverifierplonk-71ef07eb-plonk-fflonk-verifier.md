---
id: eraverifierplonk-71ef07eb-plonk-fflonk-verifier
format: 2
title: ZKsync EraVerifierPlonk accepts BN254 proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Forged proofs and operator keys release four chains' share of a vault; ZKsync governance can upgrade the verifier.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001'
  name: EraVerifierPlonk
  project: zksync
  code: verified
  code_url: https://etherscan.io/address/0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 9572244
  whose: users
  basis: escrow
activity:
  txs_90d: 
impact: funds-loss
action: Replace the BN254 wrapper with an on-chain STARK/FRI verifier and repoint chains to it via a protocol upgrade.
evidence_level: executed
checks:
- id: c1
  source: '0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001'
  file: contracts/state-transition/verifiers/EraVerifierPlonk.sol
  line: 394
  has: if iszero(staticcall(gas(), 7, 0, 0x60, dest, 0x40)) {
  says: ecMul precompile used for point multiplication.
  for:
  - evidence-2
  - what
- id: c2
  source: '0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001'
  file: contracts/state-transition/verifiers/EraVerifierPlonk.sol
  line: 405
  has: if iszero(staticcall(gas(), 6, 0x00, 0x80, dest, 0x40)) {
  says: ecAdd precompile used for point addition.
  for:
  - evidence-2
  - what
- id: c5
  source: '0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001'
  file: contracts/state-transition/verifiers/EraVerifierPlonk.sol
  line: 437
  has: let success := staticcall(gas(), 7, 0, 0x60, 0, 0x40)
  says: ecMul in pointMulAndAddIntoDest.
  for:
  - evidence-2
- id: c6
  source: '0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001'
  file: contracts/state-transition/verifiers/EraVerifierPlonk.sol
  line: 441
  has: success := and(success, staticcall(gas(), 6, 0x00, 0x80, dest, 0x40))
  says: ecAdd in pointMulAndAddIntoDest.
  for:
  - evidence-2
- id: c7
  source: '0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001'
  file: contracts/state-transition/verifiers/EraVerifierPlonk.sol
  line: 1673
  has: let success := staticcall(gas(), 8, 0, 0x180, 0x00, 0x20)
  says: Final check is a BN254 pairing precompile call.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: escrow-leg
  call: '0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711'
  fn: PLONK_VERIFIER()(address)
  is: '0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001'
  says: The DualVerifier routes proofs of this type to this address.
  for:
  - notes
- id: whose
  source: '0x5418e080b7c2cdc00b3bbbbed67fbd401a34ae68'
  file: contracts/bridge/ntv/L1NativeTokenVault.sol
  line: 329
  has: 'l1AssetTracker.handleChainBalanceDecreaseOnL1({_chainId: _chainId, _assetId: _assetId, _amount: _amount});'
  says: a withdrawal from a chain lowers that chain's balance in the shared vault, which holds the chains' bridged user funds
  for:
  - whose
- id: "chain-388"
  call: "0x7b2da4e77bae0e0d23c53c3be6650497d0576cfc"
  fn: "getVerifier()(address)"
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: "chain 388's contract checks batches with the DualVerifier that uses this leg"
  for: [what, justification, notes]
- id: "chain-50104"
  call: "0x05ede6ad1f39b7a16c949d5c33a0658c9c7241e3"
  fn: "getVerifier()(address)"
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: "chain 50104's contract checks batches with the DualVerifier that uses this leg"
  for: [what, justification, notes]
- id: "chain-2741"
  call: "0x2edc71e9991a962c7fe172212d1aa9e50480fbb9"
  fn: "getVerifier()(address)"
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: "chain 2741's contract checks batches with the DualVerifier that uses this leg"
  for: [what, justification, notes]
- id: "chain-325"
  call: "0xe3e310cd8ee0c808794810ab50fe4bccc5c7d89e"
  fn: "getVerifier()(address)"
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: "chain 325's contract checks batches with the DualVerifier that uses this leg"
  for: [what, justification, notes]
- id: "chain-232"
  call: "0xc29d04a93f893700015138e3e334eb828dac3cef"
  fn: "getVerifier()(address)"
  is: "0x5d5d33b16d9e79d9d9b8196ec760e70a31a44711"
  says: "chain 232's contract checks batches with the DualVerifier that uses this leg"
  for: [what, justification, notes]
- id: "era-moved"
  call: "0x32400084c286cf3e17e7b677ea9583e60a000324"
  fn: "getVerifier()(address)"
  is: "0xab9048c53aba6cc84cd1ebe413ad9be4e30045e8"
  says: "chain 324, ZKsync Era, uses another verifier at the block"
  for: [notes]
- id: "chain-eth"
  call: "0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc"
  fn: "chainBalance(uint256,bytes32)(uint256)"
  args: [2741, "0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609"]
  is: 3307138927133379558779
  says: "the vault's tracker records 3,307.14 ETH for chain 2741"
  for: [what, justification, notes, whose]
- id: "false-batch-pays"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000004a0000000000000000000000000d7f9f54194c633f36ccd5f3da84ad4a1c38cb2cb00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018474beea8200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ab500000000000000000000000000000000000000000000000000000000000f42410000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000800a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000386c0960f9bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000b347c5b4413b8c7d7c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d7f9f54194c633f36ccd5f3da84ad4a1c38cb2cb00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018474beea8200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ab500000000000000000000000000000000000000000000000000000000000f42420000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000800a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000386c0960f9bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000b347c5b4413b8c7d7b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000244d2301cc000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006407859b3b0000000000000000000000000000000000000000000000000000000000000ab505e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b76090000000000000000000000000000000000000000000000b347c5b4413b8c7d7c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000b347c5b4413b8c7d7b"
  override: {"0x5ce9257755391d1509cd4ec1899d3f88a57bb4ad": {"code": "0x5f3560e01c632f67101d1460175760015f5260205ff3005b6101005ff3"}}
  says: "with a false message accepted, all of that ETH is paid; one wei more is refused"
  for: [what, justification, notes]
- id: "real-batch-refused"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000260000000000000000000000000d7f9f54194c633f36ccd5f3da84ad4a1c38cb2cb00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018474beea8200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ab500000000000000000000000000000000000000000000000000000000000f42420000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000800a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000386c0960f9bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000b347c5b4413b8c7d7b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000244d2301cc000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000048e23ac1a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  says: "against the real batches the same withdrawal is refused"
  for: [notes]
- id: "ctm"
  call: "0x2edc71e9991a962c7fe172212d1aa9e50480fbb9"
  fn: "getChainTypeManager()(address)"
  is: "0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c"
  says: "chain 2741's manager contract, which pushes upgrades that can set a new verifier"
  for: [justification, action, notes]
- id: "ctm-owner"
  call: "0xc2ee6b6af7d616f6e27ce7f4a451aedc2b0f5f5c"
  fn: "owner()(address)"
  is: "0xe30dca3047b37dc7d88849de4a4dc07937ad5ab3"
  says: "ZKsync's governance contract owns that manager"
  for: [justification, action, notes]
- id: timelock-only
  call: "0x05ede6ad1f39b7a16c949d5c33a0658c9c7241e3"
  fn: "isValidator(address)(bool)"
  args: ["0x2e5110cf18678ec99818bfaa849b8c881744b776"]
  is: true
  says: "chain 50104 takes batches from this timelock"
  for: [notes]
- id: none-committer
  call: "0x2e5110cf18678ec99818bfaa849b8c881744b776"
  fn: "getRoleMemberCount(address,bytes32)(uint256)"
  args: ["0x05ede6ad1f39b7a16c949d5c33a0658c9c7241e3", "0x0b60b5d7f7e737e4561eecda7c6a01e19e626c495c26e6f45e5b255f76a20106"]
  is: 0
  says: "where no account has its committer role"
  for: [what, notes]
- id: none-prover
  call: "0x2e5110cf18678ec99818bfaa849b8c881744b776"
  fn: "getRoleMemberCount(address,bytes32)(uint256)"
  args: ["0x05ede6ad1f39b7a16c949d5c33a0658c9c7241e3", "0x60044782a422109ac08a415e44260ad5d3bad63d96ebe1fac0363399642ee3f2"]
  is: 0
  says: "where no account has its prover role"
  for: [what, notes]
- id: none-executor
  call: "0x2e5110cf18678ec99818bfaa849b8c881744b776"
  fn: "getRoleMemberCount(address,bytes32)(uint256)"
  args: ["0x05ede6ad1f39b7a16c949d5c33a0658c9c7241e3", "0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63"]
  is: 0
  says: "where no account has its executor role"
  for: [what, notes]
- id: ab-executor
  call: "0x2e5110cf18678ec99818bfaa849b8c881744b776"
  fn: "getRoleMember(address,bytes32,uint256)(address)"
  args: ["0x2edc71e9991a962c7fe172212d1aa9e50480fbb9", "0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", 0]
  is: "0xc62bde55caab102714c6b9f7e29e05d9237efd83"
  says: "chain 2741's batches are executed through this contract"
  for: [notes]
- id: ab-executors
  call: "0x2e5110cf18678ec99818bfaa849b8c881744b776"
  fn: "getRoleMemberCount(address,bytes32)(uint256)"
  args: ["0x2edc71e9991a962c7fe172212d1aa9e50480fbb9", "0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63"]
  is: 1
  says: "and only through it"
  for: [notes]
- id: ab-threshold
  call: "0xc62bde55caab102714c6b9f7e29e05d9237efd83"
  fn: "threshold()(uint256)"
  is: 1
  says: "it wants one approval by a member"
  for: [notes]
- id: ab-code
  storage: "0xc62bde55caab102714c6b9f7e29e05d9237efd83"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000c954b4d51031870624f3e779ead14c57249c111d"
  says: "it runs this code"
  for: [notes]
- id: ab-approval
  source: "0xc954b4d51031870624f3e779ead14c57249c111d"
  file: contracts/state-transition/validators/EraMultisigValidator.sol
  line: 164
  has: "if (getApprovals(approvedHash) < threshold) {"
  says: "without that approval a batch is not executed"
  for: [notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review06 (Claude), 2026-11-17 review
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: escrow-dual/escrow-leg: a live chain's getVerifier names the DualVerifier whose leg getter is this address; $0 held is right, its escrow counts once on that DualVerifier's card"
  claims: "cc6b01731fbc071535237e5d15c64362cf21d11e7b34df964399193bb3b8c74d"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: a withdrawal from a chain lowers that chain's balance in the shared vault, which holds the chains' bridged user funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "ec1c9dc6c1bc43ee2c1f25dd69e25950ccb9b8098992cfb2ded419e9cafeea52"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Five live chains name the DualVerifier that uses this leg; with a false message accepted the vault pays a chain's recorded ETH and not one wei more, and the real batches refuse it."
  claims: "beeb5023bc7508ca087dbab6dff19696f399c699a39b8aae49045ecffa009e2f"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The DualVerifier that five chains name routes PLONK proofs here, and no other chain's verifier does; the four open chains' share and the stopped one's roles hold at the block."
  claims: "0d594f9cdaf08df0f85a5456bd00790718f1ded6562a71f398f30f81ac79aa3b"
related: []
---

## What happens

This is the PLONK half of the verifier that five ZK Stack chains use; it ends in a BN254 pairing check. With the setup trapdoor and forged keys of a chain's operators, a quantum attacker proves a false batch and takes the chain's share of a vault: $9.5 million over four. One has stopped.

## Evidence

- [finalPairing](https://etherscan.io/address/0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001#code) calls the BN254 pairing precompile and reverts unless it returns true.
- [Point helpers](https://etherscan.io/address/0x71ef07eb0bafe5342f7d9513fe7a544dc90b8001#code) build the pairing inputs with the ecMul and ecAdd precompiles.

## Reviewer notes

### Mechanism

The DualVerifier routes proof type 1 to this immutable PLONK_VERIFIER. Its verification runs loadProof, initializeTranscript, verifyQuotientEvaluation, prepareQueries, prepareAggregatedCommitment and finalPairing (lines 1688-1703). Commitments are combined with ecMul/ecAdd precompiles (pointMulIntoDest line 394, pointAddIntoDest line 405, pointMulAndAddIntoDest lines 437/441), and finalPairing calls precompile 8 at line 1673, reverting on failure (1674-1679) and returning true otherwise (1705-1706). Soundness rests on the KZG setup over BN254; with the trapdoor (discrete log recoverable by a quantum computer) a forged proof satisfies the pairing. The verified batch's L2->L1 logs then authorise withdrawals from the shared L1NativeTokenVault for chains whose DualVerifier uses this leg.

### Checks

- Header facts: this address alone, at block 26,700,000.
- Ruled out: Contract is not upgradeable and holds no funds itself.
- Proofs reach this leg through DualVerifier 0x5d5d33b1, which the five chains name.
- Chain 50104 has stopped: no account has its committer, prover or executor role until its admin names one. Chain 2741's batches also need an approval by a member of 0xc62bde55.
- Value: what the asset tracker records for the five chains in ETH and priced tokens (chain 2741 $5,159,323, chain 325 $3,454,090, chain 388 $831,977, chain 50104 $100,335, chain 232 $26,519). The other leg's card and the vault's (0xbed1eb54) count the same money: don't add them up.
- ZKsync Era (chain 324) moved to verifier 0xab9048c5 before the block, so its share isn't counted here.
- Rating, R1/R2 (the owner, 2026-12-25): MEDIUM kept. ZKsync's governance, the chains' own administration, can upgrade to a verifier that must first be built.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: value kept at $0: the escrow this leg guards is counted on its DualVerifier's card.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: valued at what a forged proof or signature releases, as escrow (was 0, held), for #5321; moved to block 26,700,000 and the withdrawal simulated. MEDIUM kept under R1/R2.
- 2026-12-26: which keys a forger also needs, and that chain 50104 has stopped (#5394).
