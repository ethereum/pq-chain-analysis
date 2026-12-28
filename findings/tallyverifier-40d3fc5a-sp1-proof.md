---
id: tallyverifier-40d3fc5a-sp1-proof
format: 2
title: TallyVerifier accepts vote tallies on SP1 proofs a quantum computer could forge
status: confirmed
severity: LOW
justification: "A forger also needs the one prover's key, 0xb265ea1b; the owner can put a new account in its place by simple calls."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867"
  name: "TallyVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4b55fa101dfa399af2fcda83bb9e77bca0009418"
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Make a post-quantum account the prover and take 0xb265ea1b off the list."
evidence_level: source
checks:
- id: not-paused
  call: '0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867'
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
  source: '0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867'
  file: TallyVerifier.sol
  line: 122
  has: sp1Verifier.verifyProof(programVKey, publicValues, proofBytes);
  says: the contract checks an SP1 proof with verifyProof
  for: [what, evidence-1]
- id: gateway-in-code
  bytecode: '0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867'
  has: 397a5f7f3dbd538f23de225b51f532c34448da9b
  says: the code holds the address of Succinct's SP1 verifier gateway
  for: [what, evidence-2]
- id: immutable-sp1
  source: '0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867'
  file: TallyVerifier.sol
  line: 55
  has: ISP1Verifier public immutable sp1Verifier;
  says: the SP1 verifier is fixed at deployment
  for: [what, notes]
- id: gateway
  call: '0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867'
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
  source: '0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867'
  file: TallyVerifier.sol
  lines: [105, 109]
  has: ') external whenNotPaused onlyProver {'
  says: only an allowlisted prover submits, and not while paused
  for: [what, justification, notes]
- id: prover
  call: '0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867'
  fn: isProver(address)(bool)
  args: ['0xb265ea1b2d7a7a85bf7d60244922da384687a2cb']
  is: true
  says: the address that submitted this contract's two tally proofs is on the allowlist
  for: [notes]
- id: prover-eoa
  code: '0xb265ea1b2d7a7a85bf7d60244922da384687a2cb'
  is: empty
  says: that prover is an account with no code, one key
  for: [notes]
- id: pause
  source: '0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867'
  file: TallyVerifier.sol
  line: 77
  has: 'function pause() external onlyOwner {'
  says: the owner can pause submissions
  for: [what, justification, action]
- id: registry
  call: '0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867'
  fn: registry()(address)
  is: '0x6e04b3430309802092e43e4079f1e50e704fa6e5'
  says: the VoteRegistry that receives verified tallies
  for: [what, notes]
- id: registry-records
  source: '0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867'
  file: TallyVerifier.sol
  line: 129
  has: 'registry.recordVerifiedTally('
  says: a verified tally is forwarded to the registry
  for: [what, notes]
- id: registry-trusts
  call: '0x6e04b3430309802092e43e4079f1e50e704fa6e5'
  fn: tallyVerifier()(address)
  is: '0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867'
  says: the registry accepts tallies only from this contract
  for: [what, notes]
- id: registry-pays
  source: '0x6e04b3430309802092e43e4079f1e50e704fa6e5'
  file: VoteRegistry.sol
  line: 784
  has: 'IERC20(r.token).safeTransfer(matchingSplitter, matchingPoolUsed);'
  says: the registry pays out a round's matching pool by the recorded amount
  for: [what, whose, notes]
- id: registry-deposits
  source: '0x6e04b3430309802092e43e4079f1e50e704fa6e5'
  file: VoteRegistry.sol
  line: 781
  has: 'stakingToken.safeTransfer(directSplitter, totalDeposited);'
  says: and the contributions deposited by voters
  for: [whose, notes]
- id: guardian-void
  source: '0x6e04b3430309802092e43e4079f1e50e704fa6e5'
  file: VoteRegistry.sol
  line: 630
  has: 'function voidTally(bytes32 roundId) external onlyRole(GUARDIAN_ROLE) {'
  says: a guardian can void a recorded tally
  for: [notes]
- id: registry-empty
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args: ['0x6e04b3430309802092e43e4079f1e50e704fa6e5']
  is: '0'
  says: the registry's staking token, WETH, held by the registry at this block
  for: [notes]
- id: "prover-key"
  nonce: "0xb265ea1b2d7a7a85bf7d60244922da384687a2cb"
  min: 5
  says: "it has sent transactions, so its public key is known"
  for: [justification, notes]
- id: "provers-all"
  logs: "0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867"
  topic: "0x56638d7a1c8c7dc19f7ef3988ea75da589ae5d168c8837098b31d62bc2ebeb20"
  from: 25330418
  to: 26588000
  count: 1
  says: "from its deployment to the block one prover was ever listed"
  for: [justification, notes]
- id: "prover-new"
  call: "0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867"
  data: "0x5490b818000000000000000000000000cccccccccccccccccccccccccccccccccccccccc0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x4b55fa101dfa399af2fcda83bb9e77bca0009418"
  is: "0x"
  says: "the owner can allowlist another account"
  for: [justification, action, notes]
- id: "prover-drop"
  call: "0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867"
  data: "0x5490b818000000000000000000000000b265ea1b2d7a7a85bf7d60244922da384687a2cb0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4b55fa101dfa399af2fcda83bb9e77bca0009418"
  is: "0x"
  says: "and take 0xb265ea1b off the list"
  for: [action, notes]
- id: "prover-new-other"
  call: "0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867"
  data: "0x5490b818000000000000000000000000cccccccccccccccccccccccccccccccccccccccc0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0x118cdaa7"
  says: "another account cannot"
  for: [notes]
- id: "owner-multisig"
  call: "0x4b55fa101dfa399af2fcda83bb9e77bca0009418"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the owner is a multisig that needs three signatures"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a1f881, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitTallyProof (TallyVerifier.sol:105-122) is prover-only and pausable, and checks the SP1 proof via the immutable gateway, whose unfrozen v6.1.0 route runs a BN254 Groth16 verifier; PQ-7 fits and LOW holds."
  claims: "bd2013fc772c0b0a34722166bbbcf3376246797644be755c64972c9c342a0f36"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW: one prover was ever listed (provers-all); the owner lists a new account and drops 0xb265ea1b (prover-new, prover-drop); the owner is a 3-of-5 Safe, named in the notes."
  claims: "fc22ea920d4644995e7ac357251fef47b56bf2104922829357539efe80696e38"
related: []
---

## What happens

TallyVerifier records voting tallies in its VoteRegistry, which pays out each round's matching pool by them, once an SP1 proof passes Succinct's gateway, whose v6.1.0 route runs Groth16 on BN254. A quantum computer could forge it, but only an allowlisted prover may submit and the owner can pause.

## Evidence

- [TallyVerifier](https://etherscan.io/address/0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867#code) calls SP1's verifyProof (verified source).
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.

## Reviewer notes

### Mechanism

submitTallyProof (105-145) is open only to allowlisted provers while not paused (109), checks the round's status, calls the immutable gateway (122), validates the public values against the round and forwards the tally to the VoteRegistry (129). The registry accepts tallies only from this contract (registry 546, registry-trusts) and pays a round's matching pool and voters' deposits to its splitters by the recorded amounts (781-784); a guardian can void a tally (630). With a forged proof the prover could record a tally the votes do not support; nobody else can submit one. The prover that has submitted here is one code-less account (prover, prover-eoa), and the owner is a 171-byte contract. The owner can pause (77), and the gateway's route is chosen by the proof, so a post-quantum route on the gateway serves this contract. One known operator: LOW. The registry holds no WETH at this block (registry-empty), so nothing is at stake there now; usd stays 0.

Rated LOW (exposure rubric, step 3; the census on #5908: a role that one call gives to a new account). The owner lists a post-quantum account and removes 0xb265ea1b; a forged proof then has no way in. The owner, which could list a prover again, is the Safe 0x4b55fa10 (3 of 5 ECDSA owners). It has no card of its own; its keys are a wallet's question (PQ-12). Pausing is no fix: it stops the payouts.

### Checks

- eth_getCode at block 26,588,000: 4,429 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x4b55fa101dfa399af2fcda83bb9e77bca0009418
- Sourcify/Blockscout for 0x40d3fc5a049626f4e4f102d49e58a50ed0fc9867: verified, name TallyVerifier
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- The submitter of the contract's two tally proofs (blocks 25,437,302 and 26,246,718) was read from Blockscout's list of the contract's transactions; the allowlist itself is read on the node (prover). The registry's source is the same VoteRegistry as the registry behind tallyverifier-11f40d8c-sp1-proof, at the same lines.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read in full by CPerezz:01a1f881 for #668: the contract and its registry from verified source, and the prover from the node. Rated LOW (step 2) as its sibling tallyverifier-11f40d8c-sp1-proof is: submission is limited to allowlisted provers and the owner can pause; the registry's guardian can void a tally.
- 2026-12-28: LOW kept for another reason: one call gives the prover role to a new account. The old action waited for a proof route that doesn't exist. The reason and the action name the prover, the notes the owner multisig (the census's ruling of 04:31 UTC on #5908).
