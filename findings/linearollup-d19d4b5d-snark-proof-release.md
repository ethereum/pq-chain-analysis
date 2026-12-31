---
id: linearollup-d19d4b5d-snark-proof-release
format: 2
title: Linea's rollup pays ETH withdrawals on roots a BN254 proof admits
status: confirmed
severity: MEDIUM
justification: A forged proof and the operator key release ETH; the fix needs a new proof system and verifier before the switch.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-14
block: 26628000
contract:
  address: "0xd19d4b5d358258f05d7b411e21a1460d11b0876f"
  name: "LineaRollup"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd19d4b5d358258f05d7b411e21a1460d11b0876f#code
  proxy_of: "0x052b73d934e9412045bf731574463fd026d74645"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xf5058616517c068c7b8c7ebc69ff636ade9066d6"
value:
  usd: 29049344
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Set a post-quantum verifier for each proof type through the timelock, and unset the BN254 ones, before a quantum threat.
evidence_level: source
sources:
- who: "skylenet:T-01a2743f-0a8a-75df-9f09-68ee665f7a32"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: finalizeBlocks (operator only) reverts unless verifiers[proofType] accepts (lines 377-741), then records roots claims prove against; both verifiers make a 0x08 call"
  claims: "57dd5518fc90e9932395837c3bbc512c55e536d4bc013dbcae3fc4d80e66deea"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only the 'all the ETH at once' clause, five `second-` checks, `related` and one History line differ. Safe 5, admin role, role grant re-ran ok; I ran the whole drain on a fork. MEDIUM stands."
  claims: "f329b70de46c154bdbc600c785c5f41e9ec7732eaf0e361c23f9b321750aab46"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Diff vs main: two `second-role-step` checks (grantRole of the two yield roles to the Safe, run from it) and a History line. Both re-ran ok; role hashes match mine. MEDIUM stands."
  claims: "99fec4e1804ef9439209f187e9fabf7e62a006e1f9692838c052975352eeb6ee"
related:
- safe-892bb7ee-admin-owner-keys
- plonkverifierfull-0b3943f4-bn254-plonk-proof
- plonkverifierfull-1d930e3f-plonk-verifier-bn254
- linearollup-d19d4b5d-blob-kzg-opening
checks:
- id: second-need
  call: "0x892bb7eed71efb060ab90140e7825d8127991dd3"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "the Safe behind the second route needs 5 of its owners"
  for: [evidence-3, notes]
- id: second-1
  call: "0xd19d4b5d358258f05d7b411e21a1460d11b0876f"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x892bb7eed71efb060ab90140e7825d8127991dd3"]
  is: true
  says: "the Safe holds the admin role of the rollup"
  for: [evidence-3, notes]
- id: second-power
  call: "0xd19d4b5d358258f05d7b411e21a1460d11b0876f"
  from: "0x892bb7eed71efb060ab90140e7825d8127991dd3"
  data: "0x2f2ff15d76ef52a5344b10ed112c1d48c7c06f51e919518ea6fb005f9b25b359b955e3be000000000000000000000000892bb7eed71efb060ab90140e7825d8127991dd3"
  is: "0x"
  says: "the Safe can give itself any role of the rollup at once"
  for: [evidence-3, notes]
- id: second-stranger
  call: "0xd19d4b5d358258f05d7b411e21a1460d11b0876f"
  from: "0x9999999999999999999999999999999999999999"
  data: "0x2f2ff15d76ef52a5344b10ed112c1d48c7c06f51e919518ea6fb005f9b25b359b955e3be000000000000000000000000892bb7eed71efb060ab90140e7825d8127991dd3"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: second-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/1fa1138554aef44da6b2c6e8c268f9926d674ed1/multisig-power/fork/no-wait.txt"
  says: "the run on a fork: the forged owner keys take what the contract holds"
  for: [evidence-3, notes]
- id: finalize-guard
  source: "0x052b73d934e9412045bf731574463fd026d74645"
  file: src/rollup/LineaRollupBase.sol
  line: 363
  has: onlyRole(OPERATOR_ROLE)
  says: finalizeBlocks runs only for an account with the operator role
  for: [what, evidence-1, justification]
- id: verifier-pick
  source: "0x052b73d934e9412045bf731574463fd026d74645"
  file: src/rollup/LineaRollupBase.sol
  line: 377
  has: address verifier = verifiers[_proofType];
  says: the proof is checked by the verifier stored for its proof type
  for: [what, evidence-1]
- id: verify-call
  source: "0x052b73d934e9412045bf731574463fd026d74645"
  file: src/rollup/LineaRollupBase.sol
  line: 391
  has: _verifyProof(
  says: finalizeBlocks verifies the proof before it returns
  for: [what, evidence-1]
- id: verify-revert
  source: "0x052b73d934e9412045bf731574463fd026d74645"
  file: src/rollup/LineaRollupBase.sol
  line: 741
  has: revert InvalidProof();
  says: a proof the verifier rejects reverts the finalization
  for: [what, evidence-1]
- id: roots
  source: "0x052b73d934e9412045bf731574463fd026d74645"
  file: src/rollup/LineaRollupBase.sol
  line: 487
  has: _addL2MerkleRoots(_finalizationData.l2MerkleRoots, _finalizationData.l2MerkleTreesDepth);
  says: a finalization records the L2 message roots that claims are proven against
  for: [what, evidence-1]
- id: claim-root
  source: "0x052b73d934e9412045bf731574463fd026d74645"
  file: src/messaging/l1/L1MessageService.sol
  line: 108
  has: revert L2MerkleRootDoesNotExist();
  says: a claim must name a recorded root
  for: [what, evidence-3]
- id: claim-proof
  source: "0x052b73d934e9412045bf731574463fd026d74645"
  file: src/messaging/l1/L1MessageService.sol
  line: 135
  has: revert InvalidMerkleProof();
  says: a claim must prove its message against that root
  for: [what, evidence-3]
- id: claim-pay
  source: "0x052b73d934e9412045bf731574463fd026d74645"
  file: src/messaging/l1/L1MessageService.sol
  line: 140
  has: "(bool callSuccess, bytes memory returnData) = _params.to.call{ value: _params.value }(_params.data);"
  says: the claim pays the message's ETH out of the rollup's balance
  for: [what, evidence-3]
- id: claim-limit
  source: "0x052b73d934e9412045bf731574463fd026d74645"
  file: src/messaging/l1/L1MessageService.sol
  line: 117
  has: _addUsedAmount(_params.fee + _params.value);
  says: each claim's ETH counts against the rate limit
  for: [evidence-3, notes]
- id: limit-revert
  source: "0x052b73d934e9412045bf731574463fd026d74645"
  file: src/security/limiting/RateLimiter.sol
  line: 69
  has: revert RateLimitExceeded();
  says: ETH above the period's limit reverts
  for: [evidence-3, notes]
- id: deposit
  source: "0x052b73d934e9412045bf731574463fd026d74645"
  file: src/messaging/l1/L1MessageService.sol
  line: 77
  has: uint256 valueSent = msg.value - _fee;
  says: the ETH it holds comes from users' messages to Linea, each paid in with the message
  for: [whose]
- id: limit
  call: "0xd19d4b5d358258f05d7b411e21a1460d11b0876f"
  fn: limitInWei()(uint256)
  is: "10000000000000000000000"
  says: the limit is 10,000 ETH a period
  for: [evidence-3, notes]
- id: period
  call: "0xd19d4b5d358258f05d7b411e21a1460d11b0876f"
  fn: periodInSeconds()(uint256)
  is: 86400
  says: the period is one day
  for: [evidence-3, notes]
- id: verifier-0
  call: "0xd19d4b5d358258f05d7b411e21a1460d11b0876f"
  fn: verifiers(uint256)(address)
  args: [0]
  is: "0x0b3943f4b1397c7a9f268d8b84f127a78c66414c"
  says: proof type 0 is checked by this verifier
  for: [evidence-2]
- id: verifier-1
  call: "0xd19d4b5d358258f05d7b411e21a1460d11b0876f"
  fn: verifiers(uint256)(address)
  args: [1]
  is: "0x1d930e3fac9fbc7026ec17962d2f57d558d37532"
  says: proof type 1 is checked by this verifier
  for: [evidence-2]
- id: pairing-0
  bytecode: "0x0b3943f4b1397c7a9f268d8b84f127a78c66414c"
  has: "60085afa"
  says: the type-0 verifier calls the BN254 pairing precompile 0x08
  for: [what, evidence-2]
- id: pairing-1
  bytecode: "0x1d930e3fac9fbc7026ec17962d2f57d558d37532"
  has: "60085afa"
  says: the type-1 verifier calls the BN254 pairing precompile 0x08
  for: [what, evidence-2]
- id: setter-src
  source: "0x052b73d934e9412045bf731574463fd026d74645"
  file: src/rollup/LineaRollupBase.sol
  line: 288
  has: function setVerifierAddress(address _newVerifierAddress, uint256 _proofType) external onlyRole(VERIFIER_SETTER_ROLE) {
  says: the verifier-setter role sets any proof type's verifier
  for: [evidence-2, justification, action]
- id: setter-role
  call: "0xd19d4b5d358258f05d7b411e21a1460d11b0876f"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x32937fd5162e282df7e9a14a5073a2425321c7966eaf70ed6c838a1006d84c4c", "0xd6b95c960779c72b8c6752119849318e5d550574"]
  is: true
  says: the timelock holds the verifier-setter role
  for: [evidence-2, justification, action]
- id: timelock-delay
  call: "0xd6b95c960779c72b8c6752119849318e5d550574"
  fn: getMinDelay()(uint256)
  is: 0
  says: the timelock has no minimum delay
  for: [evidence-2, justification]
- id: timelock-proposer
  call: "0xd6b95c960779c72b8c6752119849318e5d550574"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x892bb7eed71efb060ab90140e7825d8127991dd3"]
  is: true
  says: the Safe proposes to the timelock
  for: [justification, action]
- id: safe-threshold
  call: "0x892bb7eed71efb060ab90140e7825d8127991dd3"
  fn: getThreshold()(uint256)
  is: 5
  says: the Safe needs 5 signatures
  for: [justification]
- id: unsetter-role
  call: "0xd19d4b5d358258f05d7b411e21a1460d11b0876f"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x6b5661ddfbd1fbd525c902a513e0f47d9c74f1c1ee8a2d4f1937ad305fb8f41a", "0x892bb7eed71efb060ab90140e7825d8127991dd3"]
  is: true
  says: the Safe itself holds the verifier-unsetter role
  for: [action, notes]
- id: operator-role
  call: "0xd19d4b5d358258f05d7b411e21a1460d11b0876f"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929", "0x52ff08f313a00a54e3beffb5c4a7f7446efb6754"]
  is: true
  says: this account holds the operator role
  for: [what, justification]
- id: operator-eoa
  code: "0x52ff08f313a00a54e3beffb5c4a7f7446efb6754"
  is: empty
  says: the operator is a plain ECDSA account
  for: [what, justification]
- id: operator-nonce
  nonce: "0x52ff08f313a00a54e3beffb5c4a7f7446efb6754"
  min: 7551
  says: the operator has sent transactions, so its public key is on chain
  for: [what]
- id: second-role-step-1
  call: "0xd19d4b5d358258f05d7b411e21a1460d11b0876f"
  data: "0x2f2ff15d76ef52a5344b10ed112c1d48c7c06f51e919518ea6fb005f9b25b359b955e3be000000000000000000000000892bb7eed71efb060ab90140e7825d8127991dd3"
  from: "0x892bb7eed71efb060ab90140e7825d8127991dd3"
  is: "0x"
  says: "the Safe can give itself the role that names the yield manager"
  for: [notes]
- id: second-role-step-2
  call: "0xd19d4b5d358258f05d7b411e21a1460d11b0876f"
  data: "0x2f2ff15d220bd22ef7c53d75fe3eac0a09e90815a0c5ba4f9e8da8b039542cd3db347258000000000000000000000000892bb7eed71efb060ab90140e7825d8127991dd3"
  from: "0x892bb7eed71efb060ab90140e7825d8127991dd3"
  is: "0x"
  says: "the Safe can give itself the role that sends it ETH"
  for: [notes]
---

## What happens

LineaRollup records L2 withdrawal roots only when a BN254 PLONK proof verifies, then pays ETH claims proven against them. With the setup secret a quantum computer recovers and the operator's key, a false root releases the ETH it holds, up to 10,000 ETH a day.

## Evidence

- [finalizeBlocks](https://etherscan.io/address/0x052b73d934e9412045bf731574463fd026d74645#code) runs only for the operator, checks the proof with the verifier of its proof type, and then records the L2 message roots.
- Proof types 0 and 1 use [two](https://etherscan.io/address/0x0b3943f4b1397c7a9f268d8b84f127a78c66414c#code) [verifiers](https://etherscan.io/address/0x1d930e3fac9fbc7026ec17962d2f57d558d37532#code) that end in a BN254 pairing call; a [timelock](https://etherscan.io/address/0xd6b95c960779c72b8c6752119849318e5d550574) with no delay sets them.
- [claimMessageWithProof](https://etherscan.io/address/0x052b73d934e9412045bf731574463fd026d74645#code) pays a message's ETH once it is proven against a recorded root, at most 10,000 ETH a day. Five forged keys of its admin Safe send out all the ETH at once.

## Reviewer notes

### Mechanism

finalizeBlocks (LineaRollupBase lines 359-363, onlyRole(OPERATOR_ROLE)) takes verifiers[_proofType] (line 377), and _verifyProof (line 391) calls Verify on the public input, reverting with InvalidProof when it fails (line 741). _finalizeBlocks then records the L2 Merkle roots (line 487). claimMessageWithProof (L1MessageService) requires a recorded root (line 108) and a Merkle proof against it (line 135), counts fee and value against the rate limiter (line 117; RateLimiter line 69: 10,000 ETH per 86,400 s), and sends the value (line 140). The two verifiers are gnark PLONK verifiers over BN254 that end in one staticcall to precompile 0x08, carded on their own. A quantum computer derives the setup trapdoor from their fixed G2 points and forges a proof of a false finalization; it must also sign as the operator (a plain account, 7,551 transactions sent, so its public key is on chain). The same roots also release the token bridge's tokens, which has its own entry. Fix path: setVerifierAddress (line 288, VERIFIER_SETTER_ROLE) is held by the timelock 0xd6b95c96 (delay 0), whose proposer is a 5-of-9 Safe 0x892bb7ee; the Safe also holds VERIFIER_UNSETTER_ROLE and can unset a verifier at once. The liveness-recovery path grants the operator role to a preset account only after six months without a finalization (LivenessRecovery line 45). The switch is a setting, but the fix is a new proof system, prover and verifier deployment that do not exist yet, so it rates MEDIUM by the fix. The ETH here is users': sendMessage takes the value from the sender (L1MessageService line 77). Against a classical attacker who breaks BN254 but not secp256k1, the operator's ECDSA key remains a second barrier: only the operator finalizes.

### Checks

- Every read is at block 26,628,000: verifiers(0) and verifiers(1), the 0x08 pairing call bytes in both, limitInWei and periodInSeconds, the setter, unsetter and operator roles, the timelock's delay and proposer, the Safe's threshold, the operator's code and nonce.
- The scaffold values the rollup at $29,049,344: 19,982.63 ETH and one priced token.
- Ruled out: a permissionless finalization: only OPERATOR_ROLE finalizes, and the six-month liveness path grants that role to one preset account.

### History

- 2026-12-14: filed at block 26,628,000 for #2599 (validity rollups' escrows); the verifiers and the rollup's blob check are carded.
- 2026-12-14: re-rated LOW to MEDIUM by the lead's ruling on #2599 (comment 7698819590): rate by the fix; the setter only switches to a verifier that needs a new proof system, prover and deployment first (step 3).
- 2026-12-14: confirmed on #2632: the deposit path checked for whose; rating MEDIUM as the lead ruled on #2599.
- 2026-12-30: a second route added (#209): the forged owners of Safe 0x892bb7ee reach the same money. Rating unchanged: the owners can swap their keys.
- 2026-12-31: the two roles that the run uses are named and checked (#209).
