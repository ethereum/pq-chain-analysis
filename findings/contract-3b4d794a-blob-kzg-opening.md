---
id: contract-3b4d794a-blob-kzg-opening
format: 2
title: A quantum attacker can commit rollup batches whose blob lacks users' data
status: candidate
severity: MEDIUM
justification: Through this blob check exits can be frozen, not funds taken; the batch proof verifier is its own
  card. Upgrade only.
category: classical-exposure
pattern: PQ-8
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  name: ZkLighter
  code: verified
  code_url: https://etherscan.io/address/0x9b4a5f3cf3bc80494fb02dd2eb5f20f86b27ec4f#code
  proxy_of: '0x9b4a5f3cf3bc80494fb02dd2eb5f20f86b27ec4f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67'
value:
  usd: 488023977
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Have the 3-of-5 Safe move commitBatch off the blob path, to calldata or a post-quantum commitment.
evidence_level: source
checks:
- id: tx-commit
  tx: '0x1d740559e636cab7a8031986d80326284ae4e8b43f432cef7871601446310893'
  to: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  ok: true
  says: a batch commit to the proxy succeeded at block 26,438,995
  for:
  - evidence-1
  - what
- id: src-commit
  source: '0x9b4a5f3cf3bc80494fb02dd2eb5f20f86b27ec4f'
  file: contracts/ZkLighter.sol
  line: 298
  has: function commitBatch(CommitBatchInfo calldata newBatchData, StoredBatchInfo calldata lastStoredBatch) external nonReentrant onlyActive
  says: the implementation has commitBatch (0xe415f0f4)
  for:
  - evidence-1
  - what
- id: src-blobhash
  source: '0x9b4a5f3cf3bc80494fb02dd2eb5f20f86b27ec4f'
  file: contracts/ZkLighter.sol
  lines:
  - 815
  - 818
  has: blobVersionedHash := blobhash(i) } if (blobVersionedHash == bytes32(0)) { revert ZkLighter_InvalidBlobCommitmentParams();
  says: the code reads BLOBHASH of the indexed blob and reverts when it is zero
  for:
  - evidence-2
  - what
- id: src-pointeval
  source: '0x9b4a5f3cf3bc80494fb02dd2eb5f20f86b27ec4f'
  file: contracts/ZkLighter.sol
  lines:
  - 762
  - 765
  has: (bool success, bytes memory data) = POINT_EVALUATION_PRECOMPILE_ADDRESS.staticcall(precompileInput);
  says: the implementation staticcalls the point-evaluation precompile to verify the blob commitment
  for:
  - evidence-2
  - justification
  - what
- id: src-pointeval-revert
  source: '0x9b4a5f3cf3bc80494fb02dd2eb5f20f86b27ec4f'
  file: contracts/ZkLighter.sol
  lines:
  - 769
  - 771
  has: if (!success) { revert ZkLighter_InvalidPointEvaluationParams(); }
  says: the point-evaluation call reverts when it fails
  for:
  - evidence-2
  - justification
  - what
- id: target
  call: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  fn: getTarget()(address)
  is: '0x9b4a5f3cf3bc80494fb02dd2eb5f20f86b27ec4f'
  says: the proxy runs this implementation
  for:
  - evidence-2
- id: validator
  call: '0xa464da0b43f80ee3ffc4795cbbfc78472b5c81a1'
  data: '0x40550a1c000000000000000000000000191ff0ec830f83916a427d169a234c33e48aa79f'
  is: 0x
  says: Governance accepts the committer as an active validator
  for:
  - evidence-1
  - what
- id: nonvalidator
  call: '0xa464da0b43f80ee3ffc4795cbbfc78472b5c81a1'
  data: '0x40550a1c0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xe4e4145d'
  says: isActiveValidator reverts for an address that is not a validator
  for:
  - evidence-1
- id: val-code
  code: '0x191ff0ec830f83916a427d169a234c33e48aa79f'
  is: empty
  says: the validator is an account with no code (an ECDSA key)
  for:
  - evidence-1
  - what
- id: val-nonce
  nonce: '0x191ff0ec830f83916a427d169a234c33e48aa79f'
  min: 167692
  says: the validator key has signed many transactions, so its public key is known
  for:
  - what
- id: src-desert
  source: '0x9b4a5f3cf3bc80494fb02dd2eb5f20f86b27ec4f'
  file: contracts/ZkLighter.sol
  line: 205
  has: function performDesert
  says: the implementation has the desert-mode exit
  for:
  - what
- id: desert
  call: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  fn: desertMode()(bool)
  is: false
  says: desert mode is not active
  for:
  - what
- id: batches
  call: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  fn: committedBatchesCount()(uint256)
  is: 270644
  says: '270,644 batches committed: the proxy is in use'
  for:
  - notes
- id: upgrade-src
  source: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  file: contracts/proxy/Proxy.sol
  lines:
  - 56
  - 61
  has: requireMaster(msg.sender); setTarget(newTarget);
  says: the master can replace the implementation
  for:
  - action
  - justification
- id: master
  call: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  fn: getMaster()(address)
  is: '0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67'
  says: the proxy's master is the upgrade gatekeeper
  for:
  - action
  - evidence-3
  - justification
- id: gk-master
  call: '0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67'
  fn: getMaster()(address)
  is: '0x97a90ec950b6bcd9b190b566525b2bb92a2c03a2'
  says: the gatekeeper's master is a Safe
  for:
  - action
  - evidence-3
  - justification
- id: threshold
  call: '0x97a90ec950b6bcd9b190b566525b2bb92a2c03a2'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs 3 signatures
  for:
  - action
  - evidence-3
  - justification
- id: owners
  call: '0x97a90ec950b6bcd9b190b566525b2bb92a2c03a2'
  fn: getOwners()(address[])
  is:
  - '0x2994d343b6b17ec23e9e4a08082184fd43f763a3'
  - '0x67d6c2569ab98a1f535e36b3bab1fbd825fa536e'
  - '0xa0b3781b830df57b1f018c434c58551c2fc6b3af'
  - '0x6fee6cdd595d12ec6cd1803474b3615f1d2fb9ed'
  - '0xf65f409d8f3fa3635287783256394d7eb7ad7835'
  says: the Safe has 5 owners
  for:
  - evidence-3
- id: notice
  call: '0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67'
  fn: approvedUpgradeNoticePeriod()(uint256)
  is: 1814400
  says: upgrades wait 3 weeks unless cut
  for:
  - notes
- id: council
  call: '0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67'
  fn: securityCouncilAddress()(address)
  is: '0x92b12c9d85bf7bd2ef5d2f53f4cd4ce0be432045'
  says: the security council that can cut the notice
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  is: '11247831009790000000000'
  says: the proxy holds 11,247.83 ETH
  for:
  - evidence-3
- id: tx-deposit
  tx: '0x14a979ea5f192bb4a36781175a2e842ee6576abac334a48b6af6459c7efcadc2'
  to: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  ok: true
  says: an outside account pays ETH in (selector 0x8a857083, 0.906 ETH) at block 26,438,998
  for:
  - whose
- id: depositor-not-validator
  call: '0xa464da0b43f80ee3ffc4795cbbfc78472b5c81a1'
  data: '0x40550a1c000000000000000000000000e11e390307538e28c35470aaa87e743a0354c90c'
  reverts_with: '0xe4e4145d'
  says: that depositor is not a validator
  for:
  - whose
- id: src-verify
  source: '0x9b4a5f3cf3bc80494fb02dd2eb5f20f86b27ec4f'
  file: contracts/ZkLighter.sol
  line: 383
  has: function verifyBatch(StoredBatchInfo memory batch, bytes calldata proof) external nonReentrant onlyActive
  says: the implementation has verifyBatch (0x23ff50e1)
  for:
  - what
- id: src-execute
  source: '0x9b4a5f3cf3bc80494fb02dd2eb5f20f86b27ec4f'
  file: contracts/ZkLighter.sol
  line: 477
  has: function executeBatches(StoredBatchInfo[] memory batches, bytes[] memory onChainOperationsPubData) external nonReentrant onlyActive
  says: the implementation has executeBatches (0x2d320e28)
  for:
  - what
- id: gk-cut
  selector: '0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67'
  fn: cutUpgradeNoticePeriod(uint256)
  says: the gatekeeper has cutUpgradeNoticePeriod (0x389b8b3a), the council's way to shorten the notice
  for:
  - notes
- id: verified-count
  call: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  fn: verifiedBatchesCount()(uint64)
  is: 270634
  says: '270,634 batches verified: fewer than the 270,644 committed'
  for:
  - notes
- id: root
  call: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  fn: stateRoot()(uint256)
  is: '71546390387619651915710706734400605806859775950091968608392468740822526601921'
  says: the rollup's current state root
  for:
  - notes
- id: root-verified
  call: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  fn: lastVerifiedStateRoot()(uint256)
  is: '71546390387619651915710706734400605806859775950091968608392468740822526601921'
  says: 'equals stateRoot: no committed-but-unproven state is live at the block'
  for:
  - notes
- id: slot4
  storage: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  slot: 4
  is: '0x000000000000000000000000ac3ce44b6ff4e402858c99d5699ff63131572baa'
  says: storage slot 4 holds the batch-proof verifier's address
  for:
  - notes
- id: ver-target
  call: '0xac3ce44b6ff4e402858c99d5699ff63131572baa'
  fn: getTarget()(address)
  is: '0x329d7d7f7b3f2879991b83e1a53bce6d7ce63e6f'
  says: the verifier proxy runs this implementation
  for:
  - notes
- id: ver-sel
  selector: '0x329d7d7f7b3f2879991b83e1a53bce6d7ce63e6f'
  fn: Verify(bytes,uint256[])
  says: the verifier implementation has Verify (0x7e4f7a8a)
  for:
  - notes
- id: ver-pairing
  bytecode: '0x329d7d7f7b3f2879991b83e1a53bce6d7ce63e6f'
  has: 60085afa
  says: a STATICCALL to the pairing precompile 0x08, the BN254 check a quantum computer could forge
  for:
  - notes
- id: slot7
  storage: '0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7'
  slot: 7
  is: '0x0000000000000000001e60fca40ecafe53abae5c62014f60819d6f907e58dfe6'
  says: storage slot 7 holds a second facet address
  for:
  - notes
- id: addl-verify
  bytecode: '0xa40ecafe53abae5c62014f60819d6f907e58dfe6'
  has: 7e4f7a8a
  says: 'that facet builds a call with the verifier''s Verify selector: this is where verifyBatch calls into the
    PLONK check'
  for:
  - notes
- id: second-need
  call: "0x97a90ec950b6bcd9b190b566525b2bb92a2c03a2"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the Safe behind the second route needs 3 of its owners"
  for: [evidence-3, notes]
- id: second-1
  call: "0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67"
  fn: "getMaster()(address)"
  is: "0x97a90ec950b6bcd9b190b566525b2bb92a2c03a2"
  says: "the escrow's upgrade contract obeys the Safe"
  for: [evidence-3, notes]
- id: second-2
  call: "0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67"
  fn: "approvedUpgradeNoticePeriod()(uint256)"
  is: 1814400
  says: "an upgrade waits three weeks, in seconds"
  for: [evidence-3, notes]
- id: second-power
  call: "0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67"
  from: "0x97a90ec950b6bcd9b190b566525b2bb92a2c03a2"
  data: "0x31a94da300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009b4a5f3cf3bc80494fb02dd2eb5f20f86b27ec4f"
  is: "0x"
  says: "the Safe can start an upgrade of the escrow"
  for: [evidence-3, notes]
- id: second-stranger
  call: "0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67"
  from: "0x9999999999999999999999999999999999999999"
  data: "0x31a94da300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009b4a5f3cf3bc80494fb02dd2eb5f20f86b27ec4f"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: second-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c1c6fc3e2a84e3f6c6b468de15ce3e75d989bd1e/multisig-power/fork/ten-largest.txt"
  says: "the run on a fork: the forged owner keys take what the contract holds"
  for: [evidence-3, notes]
- id: second-cut-rule
  source: "0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67"
  file: "contracts/UpgradeableMaster.sol"
  line: 90
  has: "require(msg.sender == securityCouncilAddress, \"p3\");"
  says: "the security council can end the notice period"
  for: [evidence-3, notes]
- id: second-council
  call: "0x94da8a995d0d82ef0fe7e509c6d76c22603b6f67"
  fn: "securityCouncilAddress()(address)"
  is: "0x92b12c9d85bf7bd2ef5d2f53f4cd4ce0be432045"
  at: 26740000
  says: "this Safe is the security council"
  for: [evidence-3, notes]
- id: second-council-need
  call: "0x92b12c9d85bf7bd2ef5d2f53f4cd4ce0be432045"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26740000
  says: "it needs four signatures"
  for: [evidence-3, notes]
- id: second-council-owners
  call: "0x92b12c9d85bf7bd2ef5d2f53f4cd4ce0be432045"
  fn: "getOwners()(address[])"
  is: ["0xd80037fade5d25b9c8b23e5c43bb0577c165dcf9", "0xb08564c7fc68c3ab1cd81300c8ad150e04411f85", "0xec589ee2df6dd2e7e0873f229d18e024b97d0fa6", "0x57ccc925f54ac946c3423808929fe77265c9045d", "0x0bf05aa3b821eaa341fad0a674081a02d3db169d", "0x8b0190046d7b366642d4ff091c100d84ec4ab6f6", "0x6e889ad7803f9bd2537710250d046675e9ea2d79"]
  at: 26740000
  says: "its seven owners; none of them owns the other Safe"
  for: [evidence-3, notes]
- id: second-run-2
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c1c6fc3e2a84e3f6c6b468de15ce3e75d989bd1e/multisig-power/fork/lighter-cut.txt"
  says: "a second run: with four keys of the council too, it leaves without a wait"
  for: [evidence-3, notes]
- id: holds-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7"]
  is: "462981236225150"
  says: "the proxy holds 462,981,236 USDC"
  for: [evidence-3, notes]
- id: holds-lit
  call: "0x232ce3bd40fcd6f80f3d55a522d03f25df784ee2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7"]
  is: "137165757798994620000000000"
  says: "the proxy holds 137.2 million LIT"
  for: [evidence-3, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review11 (Claude), finding review
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: r-3b4d794a, the row's refuter
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row (also its author)
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Kev''s first-study finding, MEDIUM candidate (PQ-8): zkLighter''s commitBatch accepts only blob mode
    and binds each blob through a KZG point-evaluation opening; with the setup trapdoor and a validator key a batch
    can be committed and honestly proven while its blob lacks the data, stranding desert-mode exits (funds-locked;
    the batch verifier is its own card). No alternative path, so MEDIUM: the 3-of-5 Safe''s upgrade through the
    gatekeeper is the fix. Claude corrected its own earlier wrong feedback; the fifth version has two agreeing refuters
    (R-3b4d794a-6, -7). Claude read the sheet.'
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok: the source shows the blob-hash read and point-evaluation precompile with its revert, a live commit ran at the block, and the upgrade path through the 3-of-5 Safe is read on chain."
  claims: "5332e707f2eecaa33f6c83d35a50e1da00d789b4d870b3dc36701af732d19774"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The verified source shows the blob-hash read and the point-evaluation precompile call with its revert; the commit tx is real and the 3-of-5 Safe upgrade path is read on chain."
  claims: "edc8e47cbd7e9e173ced7da07220baac580257fcf85b9260d8290496ec3eccdb"
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the blob-hash read and point-evaluation call with its revert in the implementation's verified source, the batch commit, the escrow's upgrade contract obeying the 3-of-5 Safe, the three-week notice, the Safe starting an upgrade while another sender reverts, all re-read; the forged-owner fork run read from its record; MEDIUM: the owners can swap their keys, and exits can be frozen through the blob check"
  claims: "8c7650f5a04f33e5657f35b3f50f85943966ffbf8427c15bf9c01514fdbd34bb"
- who: "skylenet:T-01a2caaa-7b99-7105-8783-3714cd41a767, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran: the blob-hash read and point-evaluation precompile, the 3-of-5 Safe with a three-week notice, and a 4-of-7 council of plain keys that can cut the notice to zero."
  claims: "dcef47048e5ee5f91dd6c5a017bee83fd25cb16e0fac12d6a748e4800cb77d7f"
- who: "skylenet:T-01a2d0ac-c4d9-763e-8797-cb2b059ba4d8, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran: the blob-hash read and point-evaluation call with its revert, the 3-of-5 Safe upgrade with a three-week notice and 4-of-7 council cut, and 463.0M USDC and 137.2M LIT held."
  claims: "4cd95c6c1f92cca48981d8e82dcd097c4ca7e74474ada8fec0cd16af899e8607"
related: [safe-97a90ec9-admin-owner-keys]
---

## What happens

This rollup commits each batch with a blob and checks a KZG opening of that blob. With the KZG setup's secret and a validator key, an attacker can commit, prove and execute a batch whose blob lacks its data; if the operator then stops, users cannot rebuild their balances for desert-mode exits.

## Evidence

- [A batch commit](https://etherscan.io/tx/0x1d740559e636cab7a8031986d80326284ae4e8b43f432cef7871601446310893) is sent by an active validator, an account with no code.
- The [implementation's verified source](https://etherscan.io/address/0x9b4a5f3cf3bc80494fb02dd2eb5f20f86b27ec4f#code) reads the blob's hash and calls the point-evaluation precompile, and reverts when the opening fails.
- The [contract](https://etherscan.io/address/0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7) holds 463.0 million USDC, 137.2 million LIT and 11,247 ETH. A 3-of-5 Safe runs its upgrades: three forged keys replace the code after three weeks, or at once with four council keys.

## Reviewer notes

### Mechanism

Proxy 0x3b4d794a (verified zkSync-style Proxy) delegates to 0x9b4a5f3c (ZkLighter.sol, verified on Etherscan). commitBatch (0xe415f0f4) first calls Governance 0xa464da0b isActiveValidator(msg.sender) (0x40550a1c, empty for a validator, reverts 0xe4e4145d otherwise). Its trailing bytes field holds 160-byte chunks, one per blob; for each the code requires BLOBHASH(i) != 0 (ZkLighter.sol lines 815-818), builds versioned hash || chunk and calls the point-evaluation precompile through _pointEvaluationPrecompile (lines 762-776), reverting when the precompile fails or the BLS modulus check mismatches. The real commit at block 26,438,995 is a type-3 tx with one blob. A KZG trapdoor lets the committer open the blob to the expected value at the challenge point while publishing other data. The withholding validator still knows the real data, so it proves the transition honestly via verifyBatch and executes it with executeBatches; no forged proof is needed. Nothing is minted, but the published blob no longer lets users rebuild state for performDesert exits. Upgrades: Proxy.upgradeTarget requires master UpgradeGatekeeper 0x94da8a99, whose master is Safe 0x97a90ec9 (3 of 5), with a 1,814,400 s notice a council (0x92b12c9d, 4 of 7) can cut.

### Checks

- Ruled out: unused implementation: the proxy is in use; committedBatchesCount is 270,644 and a batch was committed at block 26,438,995.
- Ruled out: an EIP-8151 gas/ecrecover issue: the 0x0a call forwards all gas; this card is about the KZG setup only.
- Ruled out: desert mode already active: desertMode() is false at the block.
- Ruled out: a forged opening alone moving funds: stateRoot equals lastVerifiedStateRoot; state changes only via verifyBatch's own PLONK check, which the withholding validator need not break.
- Ruled out: the batch-proof verifier: zklighter-3b4d794a-plonk-proof-release.
- Ruled out: commitBatch allows zero chunks (calldata-only path): even so any validator could still choose blobs, so the rating holds.
- `value.usd` leaves out the LIT, which our tool does not price: 136.0 million were worth about $299M at block 26,738,500. The price is DefiLlama's at block 26,738,500, which no check re-runs.

### Questions

- Is the value opened at the challenge point the data commitment verifyBatch's proof takes, decoupling the published blob from the proven state (inferred from bytecode)?
- The contract also keeps a validiumRoot: is part of state never published in blobs, changing what users can rebuild for desert exits?

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-13: the implementation's code re-read as verified source (Routescan); bytecode and selector checks replaced with source checks.
- 2026-12-30: a second route added (#209): the forged owners of Safe 0x97a90ec9 reach the same money. Rating unchanged.
- 2026-12-31: who can end the three-week notice (#209).
- 2026-12-31: the USDC and the LIT it holds named (#209).
