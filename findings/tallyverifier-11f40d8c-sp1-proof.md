---
id: tallyverifier-11f40d8c-sp1-proof
format: 2
title: TallyVerifier accepts vote tallies on SP1 proofs a quantum computer could forge
status: confirmed
severity: LOW
justification: "A forger also needs one of two provers' ECDSA keys, and the owner can put a new account in their place by simple calls."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x11f40d8c061c10661577d47eccefb5a153ce0190"
  name: "TallyVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x11f40d8c061c10661577d47eccefb5a153ce0190#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x31abec2d5727fcf21ea55b6ad773e273180c65cd"
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Make a post-quantum account the prover, take both present ones off the list, and move the owner to such an account too."
evidence_level: source
checks:
- id: not-paused
  call: '0x11f40d8c061c10661577d47eccefb5a153ce0190'
  fn: paused()(bool)
  is: false
  says: tally submission is not paused
  for: [what, justification, notes]
- id: groth16-verification
  source: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  file: SP1VerifierGroth16.sol
  line: 80
  has: this.verifyProof(proof, inputs);
  says: the v6.1.0 verifier checks the Groth16 proof against the public inputs
  for: [what, evidence-2, notes]
- id: gateway-routing
  source: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  file: SP1VerifierGateway.sol
  line: 33
  has: ISP1Verifier(route.verifier).verifyProof(programVKey, publicValues, proofBytes);
  says: the gateway enforces the verifier selected by the proof prefix
  for: [what, evidence-2]
- id: verify-122
  source: '0x11f40d8c061c10661577d47eccefb5a153ce0190'
  file: TallyVerifier.sol
  line: 122
  has: sp1Verifier.verifyProof(programVKey, publicValues, proofBytes);
  says: the contract checks an SP1 proof with verifyProof
  for: [what, evidence-1]
- id: gateway-in-code
  bytecode: '0x11f40d8c061c10661577d47eccefb5a153ce0190'
  has: 397a5f7f3dbd538f23de225b51f532c34448da9b
  says: the code holds the address of Succinct's SP1 verifier gateway
  for: [what, evidence-2]
- id: immutable-sp1
  source: '0x11f40d8c061c10661577d47eccefb5a153ce0190'
  file: TallyVerifier.sol
  line: 55
  has: ISP1Verifier public immutable sp1Verifier;
  says: the SP1 verifier is fixed at deployment
  for: [what, notes]
- id: gateway
  call: '0x11f40d8c061c10661577d47eccefb5a153ce0190'
  fn: sp1Verifier()(address)
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: the verifier is Succinct's SP1 gateway
  for: [what, evidence-2]
- id: route
  call: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  fn: routes(bytes4)(address,bool)
  args: ['0x4388a21c']
  is: ['0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2', false]
  says: the gateway routes v6.1.0 proofs to the v6.1.0 Groth16 verifier, unfrozen
  for: [what, evidence-2]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what]
- id: prover-only
  source: '0x11f40d8c061c10661577d47eccefb5a153ce0190'
  file: TallyVerifier.sol
  lines: [105, 109]
  has: ') external whenNotPaused onlyProver {'
  says: only an allowlisted prover submits, and not while paused
  for: [what, justification, notes]
- id: pause
  source: '0x11f40d8c061c10661577d47eccefb5a153ce0190'
  file: TallyVerifier.sol
  line: 77
  has: 'function pause() external onlyOwner {'
  says: the owner can pause submissions
  for: [notes]
- id: registry
  call: '0x11f40d8c061c10661577d47eccefb5a153ce0190'
  fn: registry()(address)
  is: '0x917682e054687226e24d4fcd7861fc81109f4ab4'
  says: the VoteRegistry that receives verified tallies
  for: [what, notes]
- id: registry-records
  source: '0x11f40d8c061c10661577d47eccefb5a153ce0190'
  file: TallyVerifier.sol
  line: 129
  has: 'registry.recordVerifiedTally('
  says: a verified tally is forwarded to the registry
  for: [what, notes]
- id: registry-pays
  source: '0x917682e054687226e24d4fcd7861fc81109f4ab4'
  file: VoteRegistry.sol
  line: 784
  has: 'IERC20(r.token).safeTransfer(matchingSplitter, matchingPoolUsed);'
  says: the registry pays out a round's matching pool by the recorded amount
  for: [what, whose, notes]
- id: registry-deposits
  source: '0x917682e054687226e24d4fcd7861fc81109f4ab4'
  file: VoteRegistry.sol
  line: 781
  has: 'stakingToken.safeTransfer(directSplitter, totalDeposited);'
  says: and the contributions deposited by voters
  for: [whose, notes]
- id: guardian-void
  source: '0x917682e054687226e24d4fcd7861fc81109f4ab4'
  file: VoteRegistry.sol
  line: 630
  has: 'function voidTally(bytes32 roundId) external onlyRole(GUARDIAN_ROLE) {'
  says: a guardian can void a recorded tally
  for: [notes]
- id: "prover-1"
  call: "0x11f40d8c061c10661577d47eccefb5a153ce0190"
  fn: "isProver(address)(bool)"
  args: ["0xb265ea1b2d7a7a85bf7d60244922da384687a2cb"]
  is: true
  says: "0xb265ea1b is an allowlisted prover"
  for: [what, justification, action, notes]
- id: "prover-1-code"
  code: "0xb265ea1b2d7a7a85bf7d60244922da384687a2cb"
  is: "empty"
  says: "it has no code"
  for: [justification, notes]
- id: "prover-1-key"
  nonce: "0xb265ea1b2d7a7a85bf7d60244922da384687a2cb"
  min: 5
  says: "it has sent transactions, so its public key is known"
  for: [justification, notes]
- id: "prover-2"
  call: "0x11f40d8c061c10661577d47eccefb5a153ce0190"
  fn: "isProver(address)(bool)"
  args: ["0x8899d7f5d4237cedd58edf59a4e4cc9e4e9819ba"]
  is: true
  says: "0x8899d7f5 is an allowlisted prover"
  for: [what, justification, action, notes]
- id: "prover-2-code"
  code: "0x8899d7f5d4237cedd58edf59a4e4cc9e4e9819ba"
  is: "empty"
  says: "it has no code"
  for: [justification, notes]
- id: "prover-2-key"
  nonce: "0x8899d7f5d4237cedd58edf59a4e4cc9e4e9819ba"
  min: 4
  says: "it has sent transactions, so its public key is known"
  for: [justification, notes]
- id: "provers-all"
  logs: "0x11f40d8c061c10661577d47eccefb5a153ce0190"
  topic: "0x56638d7a1c8c7dc19f7ef3988ea75da589ae5d168c8837098b31d62bc2ebeb20"
  from: 26143271
  to: 26588000
  count: 2
  says: "from its deployment to the block the prover list was changed twice, once for each of the two"
  for: [what, notes]
- id: "prover-new"
  call: "0x11f40d8c061c10661577d47eccefb5a153ce0190"
  data: "0x5490b818000000000000000000000000cccccccccccccccccccccccccccccccccccccccc0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x31abec2d5727fcf21ea55b6ad773e273180c65cd"
  is: "0x"
  says: "the owner can allowlist another account"
  for: [justification, action, notes]
- id: "prover-new-other"
  call: "0x11f40d8c061c10661577d47eccefb5a153ce0190"
  data: "0x5490b818000000000000000000000000cccccccccccccccccccccccccccccccccccccccc0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0x118cdaa7"
  says: "another account cannot"
  for: [notes]
- id: "prover-drop-1"
  call: "0x11f40d8c061c10661577d47eccefb5a153ce0190"
  data: "0x5490b818000000000000000000000000b265ea1b2d7a7a85bf7d60244922da384687a2cb0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x31abec2d5727fcf21ea55b6ad773e273180c65cd"
  is: "0x"
  says: "the owner can take 0xb265ea1b off the list"
  for: [action, notes]
- id: "prover-drop-2"
  call: "0x11f40d8c061c10661577d47eccefb5a153ce0190"
  data: "0x5490b8180000000000000000000000008899d7f5d4237cedd58edf59a4e4cc9e4e9819ba0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x31abec2d5727fcf21ea55b6ad773e273180c65cd"
  is: "0x"
  says: "the owner can take 0x8899d7f5 off the list"
  for: [action, notes]
- id: "owner-code"
  code: "0x31abec2d5727fcf21ea55b6ad773e273180c65cd"
  is: delegation
  says: "the owner is an account with an EIP-7702 delegation, which keeps its ECDSA key"
  for: [action, notes]
- id: "owner-hands"
  call: "0x11f40d8c061c10661577d47eccefb5a153ce0190"
  data: "0xf2fde38b000000000000000000000000cccccccccccccccccccccccccccccccccccccccc"
  from: "0x31abec2d5727fcf21ea55b6ad773e273180c65cd"
  is: "0x"
  says: "the owner can hand its role on"
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-cd08-7525-ac55-8cf75701e02b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TallyVerifier.sol:97-132 gates tally submission by prover permission and SP1 verification; pinned route checks and SP1VerifierGroth16.sol:80 establish the live Groth16 path."
  claims: "ff77efe467a96a3ef0f3c71d87bf384f7f7e3417e772f6f75deb3bfb58330b8e"
- who: "skylenet:T-01a25b7d-4c67-75ec-b1c1-ed04ce5b3a90, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: route check settles it: gateway routes 0x4388a21c to the unfrozen v6.1.0 Groth16/BN254 verifier; TallyVerifier.sol:122 calls it; prover-only and pause gates confirmed in source"
  claims: "5dbe75685a820b3fe89a6194b931928a6040fe9a79a48aebb2c5fceda9d2f453"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW: two provers were ever listed (provers-all); the owner lists a new account and drops both (prover-new, prover-drop-1, -2), and the owner, an ECDSA key, can hand its role on (owner-hands)."
  claims: "7e380ef06f6be34f02b92049d3ddb96118619d1e2920000c4be42bd9483c5d84"
related: []
---

## What happens

TallyVerifier records vote tallies in its VoteRegistry, which pays out each round's matching pool by them, once an SP1 proof passes Succinct's gateway (Groth16 on BN254). A quantum computer could forge the proof. Only two allowlisted accounts may submit, so a forger needs an ECDSA key of one too.

## Evidence

- [TallyVerifier](https://etherscan.io/address/0x11f40d8c061c10661577d47eccefb5a153ce0190#code) calls SP1's verifyProof (verified source).
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.

## Reviewer notes

### Mechanism

submitTallyProof (105-145) is open only to allowlisted provers while not paused (109), checks the round's status, calls the immutable gateway (122), validates the public values against the round and forwards the tally to the VoteRegistry (129). The registry accepts tallies only from this contract (registry 546) and pays a round's matching pool and voters' deposits to its splitters by the recorded amounts (781-784); a guardian can void a tally (630). A forged proof records a tally the votes do not support, but only a prover can submit it. Two are listed, 0xb265ea1b and 0x8899d7f5, both plain accounts whose keys are public: either key opens this lock for a quantum attacker, not for a classical one who breaks only BN254.

Rated LOW (exposure rubric, step 3; the census on #5908, 2026-12-28: a role that one call gives to a new account). The owner allowlists a post-quantum account (prover-new) and removes both present ones (prover-drop-1, prover-drop-2); a forged proof then has no way in. The owner is itself an ECDSA key that can list a prover again, so it moves too (owner-hands), before its key can be forged. Pausing (77) is no fix: it stops the payouts. A post-quantum route of the gateway would also serve this contract, but none exists yet.

### Checks

- eth_getCode at block 26,588,000: 4,429 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x31abec2d5727fcf21ea55b6ad773e273180c65cd
- Sourcify/Blockscout for 0x11f40d8c061c10661577d47eccefb5a153ce0190: verified, name TallyVerifier
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: rated LOW (step 2): submission is limited to allowlisted provers and the owner can pause; the registry's guardian can void a tally.
- 2026-12-28: LOW kept for another reason (#5908): the card named no prover, and there are two. The old fix waited for a proof route that does not exist.
