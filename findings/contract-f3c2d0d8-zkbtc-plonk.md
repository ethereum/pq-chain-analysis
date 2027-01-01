---
id: contract-f3c2d0d8-zkbtc-plonk
format: 2
title: zkBTC redeem verifier accepts PLONK proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Setup trapdoor forges redeem proofs; Lightec's TEMPORARY_ROLE holder can repoint the bridge to a
  hash-based verifier.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3c2d0d821ec7343160adeddd5559b745bb12be2'
  project: lightec
  code: decompiled
  code_url: code/0x00eb0c4822b6879e39a947a6b19c644b07bc70e02cacee06c778d14eabc0ea35.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
action: Deploy a BtcTxVerifier with hash-based proofs and have the TEMPORARY_ROLE holder call updateBtcTxVerifier
  on zkBTCBridge.
evidence_level: bytecode
checks:
- id: b4
  bytecode: '0xf3c2d0d821ec7343160adeddd5559b745bb12be2'
  has: 60055afa
  says: the code calls the modexp precompile
  for:
  - evidence-2
  - what
- id: code
  code: '0xf3c2d0d821ec7343160adeddd5559b745bb12be2'
  is: contract
  bytes: 7045
  says: the address holds 7045 bytes of contract code
  for:
  - what
- id: sel
  selector: '0xf3c2d0d821ec7343160adeddd5559b745bb12be2'
  fn: Verify(bytes,uint256[])
  says: the gnark PLONK Verify(bytes,uint256[]) selector is present
  for:
  - action
  - evidence-1
  - justification
  - what
- id: escrow-link
  call: '0x1f0f891fb88287091dfc6225038336207374ec79'
  fn: redeemVerifier()(address)
  is: '0xf3C2d0D821eC7343160adeDDD5559b745bB12BE2'
  says: BtcTxVerifier's redeem-verifier getter returns this card's address.
  for:
  - notes
- id: escrow-updateredeem
  source: '0xf90966fd006a5b18cb0e3a0568226010ced426fd'
  file: contracts/deposit-redeem/zkBTCBridge.sol
  line: 359
  has: if (!txVerifier.verifyRedeemTx(params, txid, changeAmount, minerReward, proofData, getRaiseIf(params.txBlockHash, changeAmount))) {
  says: updateRedeem requires this verifier (via BtcTxVerifier) to accept the proof before anything else runs.
  for:
  - notes
- id: escrow-reward-call
  source: '0xf90966fd006a5b18cb0e3a0568226010ced426fd'
  file: contracts/deposit-redeem/zkBTCBridge.sol
  line: 375
  has: feeAccount.splitUpdateChangeReward(minerReward, params.zkpMiner, txid);
  says: Once the proof passes, updateRedeem pays its caller-supplied minerReward to its caller-supplied zkpMiner.
  for:
  - notes
- id: escrow-reward-branch
  source: '0x7be6f1ecac63c8562da8ff769347c45fc4590bfb'
  file: contracts/deposit-redeem/FeePool.sol
  lines:
  - 362
  - 369
  has: zkBTCInterface.operatorTransferFrom(TEMP_HOLDER_ADDRESS, zkpMiner, minerZkbtcReward);
  says: A minerReward above type(uint128).max pays real zkBTC out of TEMP_HOLDER_ADDRESS instead of minting L2 reward tokens.
  for:
  - notes
- id: escrow-holder-const
  source: '0x7be6f1ecac63c8562da8ff769347c45fc4590bfb'
  file: contracts/deposit-redeem/FeePool.sol
  line: 59
  has: address public constant TEMP_HOLDER_ADDRESS = address(1234567890);
  says: TEMP_HOLDER_ADDRESS is the fixed internal zkBTC holding spot this payout draws from.
  for:
  - notes
- id: escrow-balance
  call: '0x199cc8f0ac008bdc8cf0b1ccd5187f84e168c4d2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x00000000000000000000000000000000499602D2'
  is: '0'
  says: TEMP_HOLDER_ADDRESS holds no zkBTC at this card's block.
  for:
  - notes
- id: r2-member
  call: "0xf90966fd006a5b18cb0e3a0568226010ced426fd"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000002", 0]
  is: "0x23761b22d3677d374713069340b30aa9e3861c32"
  says: "the holder of the bridge's TEMPORARY_ROLE (role 2)"
  for: [action, justification, notes]
- id: r2-n
  call: "0xf90966fd006a5b18cb0e3a0568226010ced426fd"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000002"]
  is: 1
  says: "the only one"
  for: [action, justification, notes]
- id: upd-dep
  call: "0xf90966fd006a5b18cb0e3a0568226010ced426fd"
  data: "0x2d2b65320000000000000000000000001111111111111111111111111111111111111111"
  from: "0x23761b22d3677d374713069340b30aa9e3861c32"
  is: "0x"
  says: "it can point the bridge at another BtcTxVerifier"
  for: [action, justification, notes]
- id: upd-stranger
  call: "0xf90966fd006a5b18cb0e3a0568226010ced426fd"
  data: "0x2d2b65320000000000000000000000001111111111111111111111111111111111111111"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [justification, notes]
- id: dep-nonce
  nonce: "0x23761b22d3677d374713069340b30aa9e3861c32"
  is: 112
  says: "it has sent transactions, so the key is in use"
  for: [action, justification, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review10 (bytecode, consumer source and on-chain review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: FeePool.sol 362-369: a reward above uint128 max is paid via operatorTransferFrom from TEMP_HOLDER_ADDRESS (line 59); the bridge holds FeePool's admin role; holder has 0 zkBTC"
  claims: "6ecbc3bfd54dda7c9b6c9095ae7432dbce81429fa4c71bf020833f8f01787374"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the bridge's verifier contract uses it; the one TEMPORARY_ROLE holder, a live key, can point the bridge at another verifier contract, and others can't."
  claims: "a0d7b6d3eef988fc027b92e94640958479f2ff237de6b729f376686b9e30dffb"
related: []
---

## What happens

This contract checks the gnark PLONK proofs that Lightec's zkBTC bridge uses to confirm a redemption was broadcast on Bitcoin. With the recovered setup trapdoor, a quantum attacker forges a proof that this verifier accepts, marking redemptions done that never happened.

## Evidence

- [The code](https://etherscan.io/address/0xf3c2d0d821ec7343160adeddd5559b745bb12be2#code) exposes the gnark PLONK export's Verify(bytes,uint256[]) entry point.
- [The verifier](https://etherscan.io/address/0xf3c2d0d821ec7343160adeddd5559b745bb12be2#code) calls the modexp precompile during proof checking.

## Reviewer notes

### Mechanism

zkBTCBridge.updateRedeem(params, txid, minerReward, proofData) calls BtcTxVerifier.verifyRedeemTx, which calls redeemVerifier.Verify(proofData, publicWitness) on this contract (selector 0x7e4f7a8a, gnark PLONK over BN254). The bytecode checks proof size and public input count, hashes the transcript with the SHA-256 precompile and calls modexp. Per kev, the code also uses ecadd, ecmul and ecpairing. The code holds no proxy or admin functions. BtcTxVerifier.updateRedeemVerifier needs DEFAULT_ADMIN_ROLE, which has no member. zkBTCBridge.updateBtcTxVerifier, gated by TEMPORARY_ROLE (an EOA), can replace the whole BtcTxVerifier. A trapdoor-derived proof passes Verify and lets the bridge update the change UTXO for a redemption that was never broadcast.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not upgradeable: no proxy or admin functions in the bytecode.
- Ruled out: The precompile at 0x02 is SHA-256 (transcript hashing), not BLS12-381.
- Escrow: a forged redeem proof reaches FeePool.splitUpdateChangeReward (zkBTCBridge.sol line 375) with an attacker-chosen minerReward and zkpMiner; above type(uint128).max this pays real zkBTC out of TEMP_HOLDER_ADDRESS (FeePool.sol lines 362-369), not a reward mint. TEMP_HOLDER_ADDRESS holds 0 zkBTC at this block, and zkBTC has no Chainlink feed in tools/tokens.json, so usd stays 0 either way.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: basis set to escrow (was held): a forged redeem proof's payout path draws from TEMP_HOLDER_ADDRESS's zkBTC, which is unpriced and currently empty, so usd stays 0.
- 2026-12-31: corrected after a second reading (#7059): checks added for the TEMPORARY_ROLE holder and what it can change.
