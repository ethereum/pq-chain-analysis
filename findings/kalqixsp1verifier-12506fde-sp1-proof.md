---
id: kalqixsp1verifier-12506fde-sp1-proof
format: 2
title: KalqiXSP1Verifier passes SP1 proofs a quantum computer could forge
status: confirmed
severity: LOW
justification: "A forger also needs the batcher's key, 0x856e57b3; the admin 0x46cedc4d can give that role to a new account by one call."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95"
  name: "KalqiXSP1Verifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 23147
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Give the batcher role to a post-quantum account, revoke 0x856e57b3, and move the admin roles of 0x46cedc4d to such an account."
evidence_level: trace
checks:
- id: kalqix-uses
  call: '0xff53125b3ca2bb2879c26248d28c8ea8c05b0345'
  fn: verifier()(address)
  is: '0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95'
  says: KalqiX uses this wrapper as its verifier
  for: [what, notes]
- id: verify-114
  source: '0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95'
  file: SP1Verifier.sol
  line: 114
  has: ISP1Verifier(sp1Verifier).verifyProof(vk, abi.encode(publicValues), proof);
  says: the contract checks an SP1 proof with verifyProof
  for: [what, evidence-1]
- id: selector
  bytecode: '0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: wrapper-gateway
  call: '0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95'
  fn: sp1Verifier()(address)
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: the wrapper calls Succinct's SP1 gateway
  for: [what, evidence-2]
- id: change-sp1
  source: '0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95'
  file: SP1Verifier.sol
  line: 76
  has: function changeSP1Verifier(ISP1Verifier _sp1Verifier) external onlyRole(_MANAGER_ROLE) {
  says: the manager can change the SP1 verifier
  for: [what, justification, action, notes]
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
- id: kalqix-bridge
  call: '0xff53125b3ca2bb2879c26248d28c8ea8c05b0345'
  fn: bridge()(address)
  is: '0x3adfbdceec009cd6a99b6c8f9d80522598c7c8ac'
  says: KalqiX, the only known consumer of this wrapper, uses this bridge
  for: [notes]
- id: verify-tx
  tx: '0xc13513428d2b0f07fe57c048f957416d293505679e178bdb0c4672819256cb1a'
  to: '0xff53125b3ca2bb2879c26248d28c8ea8c05b0345'
  ok: true
  says: the trusted batcher verified a block; KalqiX called the wrapper, which called the gateway and v6.1.0
  for: [what, evidence-1, evidence-2]
- id: batcher-only
  source: '0xf10744b51bcbf948aaba852f6bf7a86cb09ceaba'
  file: KalqiX.sol
  lines: [139, 149]
  has: ') external ifNotEmergencyState onlyRole(_TRUSTED_BATCHER_ROLE) {'
  says: only the trusted batcher submits a block and its proof
  for: [what, justification, notes]
- id: batcher
  call: '0xff53125b3ca2bb2879c26248d28c8ea8c05b0345'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x738c5807d9595b642def2e9ae50414fd24e180746253a1419bafdab805be629c', '0x856e57b368c24383ce4b6f05947558e4e6bac9c4']
  is: true
  says: the transaction's sender holds the trusted batcher role
  for: [notes]
- id: council-admin
  call: '0xff53125b3ca2bb2879c26248d28c8ea8c05b0345'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x9b6f082d8d3644ae2f24a3c32e356d6f2d9b2844d9b26164fbc82663ff285951', '0x46cedc4d9cc1cc1e9744b1cd47e0fd6a03196462']
  is: true
  says: the team's deployer key holds the role that changes KalqiX's verifier
  for: [justification, action, notes]
- id: wrapper-manager
  call: '0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xc18f2675f3bb29302205ed6f013c8043d9ea0d91edbc858cacd21d3fb3dc3f53', '0x46cedc4d9cc1cc1e9744b1cd47e0fd6a03196462']
  is: true
  says: the same key holds the wrapper's manager role, which changes its SP1 verifier
  for: [justification, action, notes]
- id: wrapper-verify-w
  source: '0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95'
  file: SP1Verifier.sol
  line: 114
  has: 'ISP1Verifier(sp1Verifier).verifyProof(vk, abi.encode(publicValues), proof);'
  says: the wrapper passes the proof to its SP1 verifier
  for: [what, evidence-1]
- id: groth16-v6
  source: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  file: SP1VerifierGroth16.sol
  line: 80
  has: this.verifyProof(proof, inputs);
  says: the v6.1.0 verifier checks the Groth16 proof against the public inputs
  for: [what, evidence-2]
- id: bridge-addr-k
  call: '0xff53125b3ca2bb2879c26248d28c8ea8c05b0345'
  fn: bridge()(address)
  is: '0x3adfbdceec009cd6a99b6c8f9d80522598c7c8ac'
  says: KalqiX's bridge is this address
  for: [notes]
- id: set-root
  source: '0xf10744b51bcbf948aaba852f6bf7a86cb09ceaba'
  file: project/contracts/KalqiX.sol
  line: 214
  has: 's.outputRoots[s.totalVerifiedProofs] = KalqiXStorage.OutputRoots('
  says: a verified block stores the caller-given globalExitRoot and accountRoot
  for: [notes]
- id: verify-leaf
  source: '0x41a7fc571c0e30f4dc8ae229f71eb2db993bde0c'
  file: project/contracts/KalqiXBridge.sol
  line: 928
  has: 'bytes32 rollupExitRoot = IKalqiX(s.kalqiX).globalExitRoot();'
  says: the bridge checks a claim's Merkle proof against KalqiX's stored root
  for: [notes]
- id: claim-pay
  source: '0x41a7fc571c0e30f4dc8ae229f71eb2db993bde0c'
  file: project/contracts/KalqiXBridge.sol
  line: 421
  has: 'IERC20(tokenAddress).safeTransfer('
  says: a passing claim pays the claimed token out of the bridge
  for: [notes]
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0x3adfbdceec009cd6a99b6c8f9d80522598c7c8ac']
  is: '15174514269'
  says: USDT held by the bridge, in raw token units
  for: [notes]
- id: bal-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args: ['0x3adfbdceec009cd6a99b6c8f9d80522598c7c8ac']
  is: '548183610590000000000'
  says: LINK held by the bridge, in raw token units
  for: [notes]
- id: bal-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args: ['0x3adfbdceec009cd6a99b6c8f9d80522598c7c8ac']
  is: '43576389990000000000'
  says: AAVE held by the bridge, in raw token units
  for: [notes]
- id: "batcher-plain"
  code: "0x856e57b368c24383ce4b6f05947558e4e6bac9c4"
  is: empty
  says: "the batcher is an account with no code, one ECDSA key"
  for: [justification, notes]
- id: "batcher-key"
  nonce: "0x856e57b368c24383ce4b6f05947558e4e6bac9c4"
  min: 3376
  says: "it has sent transactions, so its public key is known"
  for: [justification, notes]
- id: "batchers-all"
  logs: "0xff53125b3ca2bb2879c26248d28c8ea8c05b0345"
  topic: "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d"
  topics: ["0x738c5807d9595b642def2e9ae50414fd24e180746253a1419bafdab805be629c"]
  from: 26225632
  to: 26588000
  count: 1
  says: "from its deployment to the block the batcher role was granted once"
  for: [justification, notes]
- id: "role-admin"
  call: "0xff53125b3ca2bb2879c26248d28c8ea8c05b0345"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x46cedc4d9cc1cc1e9744b1cd47e0fd6a03196462"]
  is: true
  says: "the team's key 0x46cedc4d is KalqiX's default admin"
  for: [justification, action, notes]
- id: "role-admin-plain"
  code: "0x46cedc4d9cc1cc1e9744b1cd47e0fd6a03196462"
  is: empty
  says: "that key is an account with no code"
  for: [action, notes]
- id: "batcher-new"
  call: "0xff53125b3ca2bb2879c26248d28c8ea8c05b0345"
  data: "0x2f2ff15d738c5807d9595b642def2e9ae50414fd24e180746253a1419bafdab805be629c000000000000000000000000cccccccccccccccccccccccccccccccccccccccc"
  from: "0x46cedc4d9cc1cc1e9744b1cd47e0fd6a03196462"
  is: "0x"
  says: "it can give the batcher role to a new account"
  for: [justification, action, notes]
- id: "batcher-drop"
  call: "0xff53125b3ca2bb2879c26248d28c8ea8c05b0345"
  data: "0xd547741f738c5807d9595b642def2e9ae50414fd24e180746253a1419bafdab805be629c000000000000000000000000856e57b368c24383ce4b6f05947558e4e6bac9c4"
  from: "0x46cedc4d9cc1cc1e9744b1cd47e0fd6a03196462"
  is: "0x"
  says: "and take it from the present one"
  for: [action, notes]
- id: "batcher-new-other"
  call: "0xff53125b3ca2bb2879c26248d28c8ea8c05b0345"
  data: "0x2f2ff15d738c5807d9595b642def2e9ae50414fd24e180746253a1419bafdab805be629c000000000000000000000000cccccccccccccccccccccccccccccccccccccccc"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0xec2b7c3e"
  says: "another account cannot"
  for: [notes]
- id: "admin-moves"
  call: "0xff53125b3ca2bb2879c26248d28c8ea8c05b0345"
  data: "0x2f2ff15d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000cccccccccccccccccccccccccccccccccccccccc"
  from: "0x46cedc4d9cc1cc1e9744b1cd47e0fd6a03196462"
  is: "0x"
  says: "the admin role can move to another account as well"
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: kalqix-uses: KalqiX.verifier() is this wrapper; bridge 0x3adfbdce holds 23,146.93 USD at the block by the repo valuer, rounding to 23,147"
  claims: "7c2fba650b261de0b6a906eeb8956ae75ceba92c6d887a1e7b54e8682192ee5c"
- who: "skylenet:T-01a25b7d-4c67-75ec-b1c1-ed04ce5b3a90, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: all claims settled: node checks ok and source confirms verify() calls the gateway whose v6.1.0 route is a BN254 Groth16 verifier (trace shows pairing), used by KalqiX; no finding for this address"
  claims: "bbb37647089324c324d8a0570384065de05a3378c8778be50ea8b893cb45d080"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW: the batcher role was granted once (batchers-all); the admin key 0x46cedc4d gives it to a new account, drops 0x856e57b3 and can move its own role (batcher-new, batcher-drop, admin-moves)."
  claims: "a1ee9b234b0db983eae71a93a12ed21c303a3c0198cae516df3f5470f04a0280"
related:
- kalqix-ff53125b-sp1-proof
---

## What happens

KalqiXSP1Verifier is the wrapper KalqiX uses to check its blocks' SP1 proofs: it calls Succinct's SP1 gateway, whose v6.1.0 route goes to a Groth16 verifier on BN254. A quantum computer could forge such a proof and set an exit root KalqiX's bridge pays claims against.

## Evidence

- [KalqiXSP1Verifier](https://etherscan.io/address/0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95#code) calls SP1's verifyProof (verified source).
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.

## Reviewer notes

### Mechanism

verifyBlock (KalqiX.sol 139-226) is open only to the trusted batcher (149). It calls the stored verifier, the wrapper KalqiXSP1Verifier (185), which encodes the public values and calls its sp1Verifier, Succinct's gateway (wrapper 114); the gateway's v6.1.0 route runs Groth16 on BN254. KalqiX then stores the new global exit root (214), which the bridge's claimAsset checks claims against before paying tokens out (bridge 928, 421). With a forged proof the batcher could set an exit root that pays claims nobody made; no one else can submit a block. The team's deployer key holds EMERGENCY_COUNCIL_ADMIN, which changes KalqiX's verifier (388-390), and the wrapper's manager role, which changes its SP1 verifier (76). Rated LOW (exposure rubric, step 3; the census on #5908: a role that one call gives to a new account). The batcher 0x856e57b3 is a plain account whose key is public, so its key stops a classical attacker who breaks BN254, not a quantum one. The deployer key, also the default admin, can give the role to a post-quantum account and revoke this one. It is a plain key that could grant the role back or switch the verifier, so its roles move too. A post-quantum proof system would also do, but none is there to switch to yet.

### Checks

- eth_getCode at block 26,588,000: 2,738 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x12506fdeb8d4cca2403bf390acbfd04bb5a6ec95: verified, name KalqiXSP1Verifier
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Escrow: this wrapper's only known consumer is KalqiX (kalqix-uses check elsewhere on this card), whose card (kalqix-ff53125b) checks the forged-root path into its bridge's 23,147 USD (kalqix-bridge here); same value, not additive.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: valued at KalqiX's bridge escrow (was 0, held), as its own card values it; not additive.
- 2026-12-09: linked to the gateway by transaction 0xc1351342: KalqiX called the wrapper, which called the gateway and v6.1.0.
- 2026-12-09: rated LOW (step 2): only the trusted batcher submits, and the team's key can switch the verifier on KalqiX or on the wrapper.
- 2026-12-28: LOW kept for another reason: one call gives the batcher role to a new account. The old action waited for a post-quantum proof system. The reason and the action name both keys (the census's ruling of 04:31 UTC on #5908).
