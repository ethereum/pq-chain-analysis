---
id: contract-e921fd67-rotate-signer-before-migrating
format: 2
title: Payouts from the Safe stop if a signer's account takes real code first
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until a signer account takes real code, and the owner can record replacement keys
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  code: bytecode
  code_url: https://etherscan.io/address/0xe921fd6782e287f65e550ed41affbc9a04a32460#code
  copies: 2
  family: 3adfe738b6d345a0f65d86f026bbbbab
  upgradeable: 'no'
  admin: '0xbb16d4a6c04855fae11e9b1531fc126bf4ebc4fc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Have the Safe set a fresh signer weight with setSignerWeight before any signer account moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: 'the code holds the half-curve-order check beside its one precompile call: each signature is recovered with
    the ecrecover precompile'
  for:
  - evidence-1
  - what
- id: precompile
  bytecode: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  has: 60019060a0016020604051602081039080840390855afa
  says: the single staticcall forwards all remaining gas to the precompile at address 1
  for:
  - evidence-1
  - what
- id: personal-sign
  bytecode: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the digest is the EIP-191 personal-sign hash of the payout hash
  for:
  - notes
- id: operator-gate
  bytecode: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  has: 4e6f7420616e20617574686f72697a6564206f70657261746f72
  says: the payout caller must be a stored operator
  for:
  - notes
- id: weight
  bytecode: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  has: 496e73756666696369656e74207369676e617475726520776569676874
  says: a payout reverts when the signing keys' stored weights do not reach the stored threshold
  for:
  - evidence-1
  - what
- id: ordered
  bytecode: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  has: 5369676e617475726573206d757374206265207374726963746c79
  says: the signatures must come in a fixed order by signer address
  for:
  - notes
- id: executed
  bytecode: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  has: 5769746864726177616c20616c7265616479206578656375746564
  says: each payout is marked done by its hash
  for:
  - notes
- id: deadline
  bytecode: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  has: 5769746864726177616c207369676e61747572652065787069726564
  says: a payout expires at a deadline covered by the signatures
  for:
  - notes
- id: eth-path
  bytecode: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  has: 5361666520455448207472616e73666572206661696c6564
  says: an ETH payout path exists beside the token path
  for:
  - what
- id: invalid-sig
  bytecode: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  has: f645eedf
  says: the no-argument signature error that a failed recovery reverts with
  for:
  - what
- id: bad-v
  call: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  data: '0x29061452000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000f4977be3bfe405a3d5bccdade55e7baf6c32f4b100000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000024e6800e000000000000000000000000000000000000000000000000000000006ada355f00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000082822186cf72e4e5ae31f51b288b923766a521eb345525b51f665d035726bf5da857e1f34b470ec2edd4259eb71103d267f8ace7835cf7ace45e3b2665fffec0b11a29e47f99ee2618b9add8f2f919e6de9445663c81d43aca6c6bdc867cacc0c478457192272871cc0265ca2e625ce17635fdf240bf289aec3cfa362102c219e2981b000000000000000000000000000000000000000000000000000000000000'
  from: '0x793a41a53e937b18ff6bd1d9406aa2a44315a700'
  at: 26248963
  reverts_with: '0xf645eedf'
  says: the real payout call with one signature's recovery id set to 26 reverts with the no-argument signature error
  for:
  - justification
  - what
- id: weight-refused
  call: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  data: '0x29061452000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000f4977be3bfe405a3d5bccdade55e7baf6c32f4b100000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000024e6800e000000000000000000000000000000000000000000000000000000006ada355f00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000082832186cf72e4e5ae31f51b288b923766a521eb345525b51f665d035726bf5da857e1f34b470ec2edd4259eb71103d267f8ace7835cf7ace45e3b2665fffec0b11b29e47f99ee2618b9add8f2f919e6de9445663c81d43aca6c6bdc867cacc0c478457192272871cc0265ca2e625ce17635fdf240bf289aec3cfa362102c219e2981b000000000000000000000000000000000000000000000000000000000000'
  from: '0x793a41a53e937b18ff6bd1d9406aa2a44315a700'
  at: 26248963
  reverts_with: Insufficient signature weight
  says: 'the same payout with one signature recovering an unweighted address is refused: one weight-1 signature
    cannot reach the threshold of 2'
  for:
  - justification
  - what
- id: payout-call
  call: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  data: '0x29061452000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000f4977be3bfe405a3d5bccdade55e7baf6c32f4b100000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000024e6800e000000000000000000000000000000000000000000000000000000006ada355f00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000082822186cf72e4e5ae31f51b288b923766a521eb345525b51f665d035726bf5da857e1f34b470ec2edd4259eb71103d267f8ace7835cf7ace45e3b2665fffec0b11b29e47f99ee2618b9add8f2f919e6de9445663c81d43aca6c6bdc867cacc0c478457192272871cc0265ca2e625ce17635fdf240bf289aec3cfa362102c219e2981b000000000000000000000000000000000000000000000000000000000000'
  from: '0x793a41a53e937b18ff6bd1d9406aa2a44315a700'
  at: 26248963
  is: 0x
  says: the real payout call succeeds with the two stored signers' signatures at the block before its transaction
  for:
  - evidence-2
  - what
- id: payout-tx
  tx: '0xe54dd55c05f0c63cd9e794c07ff04b4008248e138ea3f82295aa46ecdf96b03c'
  to: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  ok: true
  says: the payout that moved 100 USDT out of the Safe
  for:
  - evidence-2
- id: owner
  call: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  fn: owner()(address)
  is: '0xbb16d4a6c04855fae11e9b1531fc126bf4ebc4fc'
  says: the owner that can set signer weights is the Safe
  for:
  - action
  - justification
  - what
- id: safe
  call: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  fn: safe()(address)
  is: '0xbb16d4a6c04855fae11e9b1531fc126bf4ebc4fc'
  says: payouts move the funds of this Safe
  for:
  - what
- id: threshold
  call: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  fn: weightThreshold()(uint256)
  is: 2
  says: the stored weight threshold
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: weight-77ef
  call: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  fn: signerWeights(address)(uint256)
  args:
  - '0x77ef7b7f79bcd8358b1fce5a760d5a88de1a6998'
  is: 1
  says: the first signer key's stored weight
  for:
  - evidence-2
  - what
- id: weight-793a
  call: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  fn: signerWeights(address)(uint256)
  args:
  - '0x793a41a53e937b18ff6bd1d9406aa2a44315a700'
  is: 1
  says: the other signer key's stored weight
  for:
  - evidence-2
  - what
- id: signer-77ef-code
  code: '0x77ef7b7f79bcd8358b1fce5a760d5a88de1a6998'
  is: empty
  says: one signer account holds no code at the block
  for:
  - what
- id: signer-793a-code
  code: '0x793a41a53e937b18ff6bd1d9406aa2a44315a700'
  is: empty
  says: the other signer account holds no code at the block
  for:
  - what
- id: operator
  call: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  fn: operators(address)(bool)
  args:
  - '0x793a41a53e937b18ff6bd1d9406aa2a44315a700'
  is: true
  says: one signer key is also the stored operator that sends payouts
  for:
  - notes
- id: safe-owners
  call: '0xbb16d4a6c04855fae11e9b1531fc126bf4ebc4fc'
  fn: getOwners()(address[])
  is:
  - '0x793a41a53e937b18ff6bd1d9406aa2a44315a700'
  - '0x77ef7b7f79bcd8358b1fce5a760d5a88de1a6998'
  says: the Safe's owners are the two signer keys
  for:
  - action
- id: safe-enabled
  call: '0xbb16d4a6c04855fae11e9b1531fc126bf4ebc4fc'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - - '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  - '0x0000000000000000000000000000000000000001'
  says: the Safe has this module enabled at the block
  for:
  - notes
- id: safe-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbb16d4a6c04855fae11e9b1531fc126bf4ebc4fc'
  is: 0
  says: the Safe held no ETH at the block
  for:
  - evidence-3
- id: safe-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbb16d4a6c04855fae11e9b1531fc126bf4ebc4fc'
  is: 0
  says: the Safe held no USDT at the block
  for:
  - evidence-3
- id: rotate
  selector: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  fn: setSignerWeight(address,uint256)
  says: the owner can replace any signer's weight with setSignerWeight
  for:
  - action
  - justification
  - what
- id: no-erc1271-legacy
  selector: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the code
  for:
  - notes
- id: no-erc1271-final
  selector: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the code
  for:
  - notes
- id: executed-hash
  call: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  data: '0xe9166e7ea68fca6158e48000439fde67b946cbd7d934a0bd859665641cddfc99f367627c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the real payout's hash is recorded as executed
  for:
  - notes
- id: ownership-tx
  tx: '0xc37216aa212ba524b9959801aa438aa6fdb22b097c1514cb1bf6ac9330c6b234'
  to: '0xe921fd6782e287f65e550ed41affbc9a04a32460'
  ok: true
  says: the call that moved ownership to the Safe succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e921fd67, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Safe-linked weight-setter module (unverified 4,964-byte code, keccak-verified against the dossier):
    setSignerWeight is owner-gated to the live Safe and writes any nonzero address; the weight signature path is
    a single ecrecover staticcall with no ERC-1271 selector in either form and no extcode or delegatecall route.
    PQ-17 migration notice, INFORMATIONAL (the row was LOW): nothing breaks until a signer key''s account takes
    real code; the Safe rotates the key first; a delegation still verifies. The Safe and both signer EOAs hold no
    ETH and no USDT at the block, so impact is liveness only: a bad-v signature reverts 0xf645eedf and a good one
    pays out. Refuter agreed with no objections (18 re-run checks); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: the payout module recovers each 65-byte signature through the precompile with all remaining gas (bytecode patterns re-read, including the half-curve-order check and the EIP-191 digest), requires the recovered keys' stored weights to reach the stored threshold of 2, and moves the Safe's funds through execTransactionFromModule; the real payout moved 100 USDT with the two weight-1 signer keys (the Safe's own owners, both codeless), and the executed probes show a bad recovery id reverting with the no-argument signature error and an unweighted recovery refused - so under EIP-8151 a signer account with real code stops recovering and payouts revert until the Safe records a replacement with setSignerWeight, which is owner-gated to the Safe itself. No ERC-1271 selector in either form; a delegation keeps working. PQ-17 and INFORMATIONAL fit; the module is enabled on the Safe (modules re-read) and the Safe held no ETH and no USDT at the block, so the impact is liveness only. The open question (whose funds the Safe holds - no public source names it) keeps the card a candidate honestly. The source fetch failure in this run is the Blockscout outage plus no Sourcify match; the code fact settles as not verified per the current tools, and the card is bytecode-level throughout. No other card covers this address."
  claims: "3bfef3a992a2049cd04880de697375e36a9b3ac0d55777f71985b050faa8c66b"
related: []
---

## What happens

The module pays a Safe's tokens or ETH out on signatures of its stored signer keys with enough stored weight. A signer account that takes real code stops recovering, so payouts revert until its owner, the Safe, records a new key; a delegation keeps working. Both signer accounts held no code.

## Evidence

- The [code](https://etherscan.io/address/0xe921fd6782e287f65e550ed41affbc9a04a32460#code) recovers each signature with the precompile and sums the recovered keys' stored weights against a threshold.
- A [payout](https://etherscan.io/tx/0xe54dd55c05f0c63cd9e794c07ff04b4008248e138ea3f82295aa46ecdf96b03c) moved 100 USDT out of the Safe with the two weight-1 signatures the threshold requires.
- The [Safe](https://etherscan.io/address/0xbb16d4a6c04855fae11e9b1531fc126bf4ebc4fc) held no ETH and no USDT at the block.

## Reviewer notes

### Mechanism

Payouts enter through one function (selector 0x29061452) that takes a token, a recipient, an amount, a nonce, a deadline and 65-byte signatures. It requires the caller to be a stored operator, the deadline to be in the future, the amount to be positive and within the token's stored threshold, and the payout's hash to be unmarked; it then marks keccak256(abi.encode(chainId, safe, token, recipient, amount, nonce, deadline)) as executed. The signing digest is the EIP-191 personal-sign hash of that payout hash. Each 65-byte signature is split into r, s and v and recovered through the precompile with all remaining gas, with s checked against half the curve order; the recovered addresses must be strictly ordered, and the sum of their stored weights must reach weightThreshold, 2 at the block, which the two weight-1 keys reach exactly. The payout then runs through the Safe: execTransactionFromModule moves the tokens from the Safe to the recipient, or sends ETH, and the real payout emitted the Safe's ExecutionFromModuleSuccess event. When a recovery returns nothing, as EIP-8151 makes it do for a signer account with real code, the recovery reports its invalid-signature error and the call reverts; a wrong recovery id already reverts with that error today. Weights are written only by setSignerWeight, an owner-only setter, and the owner is the Safe itself: the operator key transferred ownership to it at block 26,244,175, two blocks after setting the ETH payout cap to about 0.286 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a signer whose account holds code: the payout path calls only the precompile and the Safe, and both isValidSignature selectors are absent from the code.
- Ruled out: Fixed gas on the recovery: the one staticcall forwards all remaining gas to the precompile, so no payout fails from a fixed gas amount.
- Ruled out: A surviving key that could keep payouts alive without rotation: both stored weights are 1 against a threshold of 2, and the weight-refused call shows one weight-1 signature is refused.
- Ruled out: This row stands for 2 addresses with the same code; this card covers only this address, which the dossier shows in use (7 calls in the 90 days before the block).
- Ruled out: The dossier lists no replay of this family, so the EIP-8151 failure is read from the code's error path and demonstrated today with the wrong-recovery-id call.

### Questions

- Whose funds the Safe holds is not established: no public source names this contract, the Safe or its owners.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
