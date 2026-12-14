---
id: sequencerinbox-12ad349e-operator-bls-bn254
format: 2
title: "Orbit sequencer inbox accepts EigenDA batches on BN254 quorums quantum can forge"
status: confirmed
severity: LOW
justification: "A forged EigenDA quorum lets a batch poster add a batch nobody can read; the rollup owner can set another verifier."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x12ad349e5d72b582856290736e0f13fe5fa57aa4"
  name: "SequencerInbox"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x12ad349e5d72b582856290736e0f13fe5fa57aa4#code
  proxy_of: "0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x481d290473e4f6929aa45cfb7ef7c7847abed007"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Point setEigenDACertVerifier at a verifier of post-quantum operator certificates; until one exists, keep posting batches as blobs."
evidence_level: source
checks:
- id: call
  source: '0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18'
  file: "src/bridge/SequencerInbox.sol"
  line: 501
  has: "eigenDACertVerifier.verifyDACertV1(cert.blobHeader, cert.blobVerificationProof);"
  says: "the EigenDA path verifies the certificate with the verifier"
  for:
  - what
  - evidence-1
- id: origin
  source: '0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18'
  file: "src/bridge/SequencerInbox.sol"
  line: 513
  has: "if (!CallerChecker.isCallerCodelessOrigin()) revert NotCodelessOrigin();"
  says: "the caller must be an account without code that calls directly"
  for:
  - notes
- id: gate
  source: '0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18'
  file: "src/bridge/SequencerInbox.sol"
  line: 514
  has: "if (!isBatchPoster[msg.sender]) revert NotBatchPoster();"
  says: "only a batch poster may add a batch"
  for:
  - what
  - notes
- id: drift
  source: '0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18'
  file: "src/bridge/SequencerInbox.sol"
  line: 140
  has: "uint256 internal constant MAX_EIGENDA_CERTIFICATE_DRIFT = 100;"
  says: "a certificate must be for a batch confirmed at most 100 blocks earlier"
  for:
  - notes
- id: setter
  source: '0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18'
  file: "src/bridge/SequencerInbox.sol"
  line: 922
  has: "function setEigenDACertVerifier(address newCertVerifier) external onlyRollupOwner {"
  says: "the rollup owner can replace the verifier"
  for:
  - evidence-2
  - justification
  - action
- id: owner-rule
  source: '0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18'
  file: "src/bridge/SequencerInbox.sol"
  line: 101
  has: "if (msg.sender != rollup.owner()) revert NotOwner(msg.sender, rollup.owner());"
  says: "the rollup owner is whoever the rollup contract's owner() names"
  for:
  - notes
- id: blobs
  source: '0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18'
  file: "src/bridge/SequencerInbox.sol"
  line: 420
  has: "function addSequencerL2BatchFromBlobs("
  says: "a batch poster can also post a batch as blobs, without EigenDA"
  for:
  - action
  - notes
- id: verifier
  call: '0x12ad349e5d72b582856290736e0f13fe5fa57aa4'
  fn: "eigenDACertVerifier()(address)"
  is: '0x787c88e70900f6ae10e7b9d18024482895ebd1eb'
  says: "the verifier is EigenDA certificate verifier 0x787c88e7"
  for:
  - what
  - notes
- id: v1
  source: '0x787c88e70900f6ae10e7b9d18024482895ebd1eb'
  file: "src/libraries/EigenDACertVerificationUtils.sol"
  line: 35
  has: "batchIdToBatchMetadataHash(blobVerificationProof.batchId)"
  says: "the verifier's V1 check compares the certificate with a batch held by its batch store"
  for:
  - what
  - notes
- id: v1-store
  call: '0x787c88e70900f6ae10e7b9d18024482895ebd1eb'
  fn: "eigenDABatchMetadataStorage()(address)"
  is: '0x870679e138bcdf293b7ff14dd44b70fc97e12fc0'
  says: "that batch store is EigenDA's ServiceManager"
  for:
  - what
  - notes
- id: sm-impl
  storage: '0x870679e138bcdf293b7ff14dd44b70fc97e12fc0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ae448d008b6f69033afda361b46b36c472b6fee0'
  says: "the ServiceManager runs the implementation 0xae448d00 at the block"
  for:
  - notes
- id: sm-pairing
  source: '0xae448d008b6f69033afda361b46b36c472b6fee0'
  file: "lib/eigenlayer-middleware/src/BLSSignatureChecker.sol"
  line: 327
  has: "(pairingSuccessful, siganatureIsValid) = BN254.safePairing("
  says: "the ServiceManager's checkSignatures verifies the aggregate BLS signature with a BN254 pairing"
  for:
  - what
  - justification
  - notes
- id: sm-gate
  source: '0xae448d008b6f69033afda361b46b36c472b6fee0'
  file: "src/core/EigenDAServiceManager.sol"
  line: 91
  has: ") external onlyWhenNotPaused(PAUSED_CONFIRM_BATCH) onlyBatchConfirmer {"
  says: "only a batch confirmer may have the ServiceManager store a batch, and only while that is not paused"
  for:
  - notes
- id: sm-check
  source: '0xae448d008b6f69033afda361b46b36c472b6fee0'
  file: "src/core/EigenDAServiceManager.sol"
  line: 112
  has: "(QuorumStakeTotals memory quorumStakeTotals, bytes32 signatoryRecordHash) = checkSignatures("
  says: "the ServiceManager's confirmBatch checks the operators' aggregate BLS signature"
  for:
  - what
  - notes
- id: sm-store
  source: '0xae448d008b6f69033afda361b46b36c472b6fee0'
  file: "src/core/EigenDAServiceManager.sol"
  line: 133
  has: "batchIdToBatchMetadataHash[batchIdMemory] ="
  says: "and then stores the batch that V1 certificates are compared with"
  for:
  - what
  - notes
- id: sm-unpaused
  call: '0x870679e138bcdf293b7ff14dd44b70fc97e12fc0'
  data: '0x5c975abb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: "paused() reads 0 on the ServiceManager, so confirmBatch is not paused"
  for:
  - notes
- id: sm-confirmer
  call: '0x870679e138bcdf293b7ff14dd44b70fc97e12fc0'
  fn: "isBatchConfirmer(address)(bool)"
  args:
  - "0x454ef2f69f91527856e06659f92a66f464c1ca4e"
  is: true
  says: "0x454ef2f6, the sender of the ServiceManager's latest batch, is a batch confirmer at the block"
  for:
  - notes
- id: sm-batches
  call: '0x870679e138bcdf293b7ff14dd44b70fc97e12fc0'
  fn: "batchId()(uint32)"
  is: 153155
  says: "the ServiceManager has stored 153,155 batches at the card's block"
  for:
  - notes
- id: sm-batches-then
  call: '0x870679e138bcdf293b7ff14dd44b70fc97e12fc0'
  fn: "batchId()(uint32)"
  is: 153155
  at: 24386995
  says: "it had stored as many at block 24,386,995, so no V1 batch was stored since"
  for:
  - notes
- id: poster
  call: '0x12ad349e5d72b582856290736e0f13fe5fa57aa4'
  fn: "isBatchPoster(address)(bool)"
  args:
  - "0x54dd1659c232dec31386c52507982a4983d9bcb8"
  is: true
  says: "0x54dd1659 is a batch poster"
  for:
  - notes
- id: batches
  call: '0x12ad349e5d72b582856290736e0f13fe5fa57aa4'
  fn: "batchCount()(uint256)"
  is: 37447
  says: "37,447 batches have been added"
  for:
  - notes
- id: batches-then
  call: '0x12ad349e5d72b582856290736e0f13fe5fa57aa4'
  fn: "batchCount()(uint256)"
  is: 37447
  at: 25628295
  says: "as many had been added at block 25,628,295, so the inbox took no batch since"
  for:
  - notes
- id: latest
  tx: '0x7810e5cf77b67905f5d9e4383766a544e0cb0814c7bdf4b0f262982fa3a0e0d5'
  to: '0x12ad349e5d72b582856290736e0f13fe5fa57aa4'
  ok: true
  says: "the latest batch, sent to the inbox in block 25,628,295"
  for:
  - notes
- id: rollup
  call: '0x12ad349e5d72b582856290736e0f13fe5fa57aa4'
  fn: "rollup()(address)"
  is: '0x451bd7813909b899da6ebec55e8ff823c057e14a'
  says: "the inbox belongs to rollup 0x451bd781"
  for:
  - notes
- id: owner
  call: '0x451bd7813909b899da6ebec55e8ff823c057e14a'
  fn: "owner()(address)"
  is: '0xfa4d1d308f4b4f6e6f836db2b77db549606a460c'
  says: "the rollup's owner, who may set the verifier, is the UpgradeExecutor 0xfa4d1d30"
  for:
  - justification
  - action
  - notes
- id: executor-impl
  storage: '0xfa4d1d308f4b4f6e6f836db2b77db549606a460c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004231dd9e6717ab9a9abc5618d8a4fcf1a432f698'
  says: "the UpgradeExecutor runs the implementation 0x4231dd9e at the block"
  for:
  - notes
- id: executor-call
  source: '0x4231dd9e6717ab9a9abc5618d8a4fcf1a432f698'
  file: "src/UpgradeExecutor.sol"
  line: 76
  has: "onlyRole(EXECUTOR_ROLE)"
  says: "its executeCall passes on a call from any holder of the executor role, with no delay in the code"
  for:
  - notes
- id: executor-key
  call: '0xfa4d1d308f4b4f6e6f836db2b77db549606a460c'
  fn: "hasRole(bytes32,address)(bool)"
  args:
  - "0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63"
  - "0x9a64b61bdfb2375d43a90e7bbf09efe18bd6cadc"
  is: true
  says: "0x9a64b61b holds the executor role"
  for:
  - notes
- id: executor-key-code
  code: '0x9a64b61bdfb2375d43a90e7bbf09efe18bd6cadc'
  is: "empty"
  says: "0x9a64b61b is an account without code"
  for:
  - notes
- id: executor-safe
  call: '0xfa4d1d308f4b4f6e6f836db2b77db549606a460c'
  fn: "hasRole(bytes32,address)(bool)"
  args:
  - "0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63"
  - "0xa4fb12d15eb85dc9284a7df0adbc8b696edbbf1d"
  is: true
  says: "0xa4fb12d1 holds the executor role"
  for:
  - notes
- id: executor-safe-threshold
  call: '0xa4fb12d15eb85dc9284a7df0adbc8b696edbbf1d'
  fn: "getThreshold()(uint256)"
  is: 3
  says: "0xa4fb12d1 is a Safe that needs 3 owner approvals"
  for:
  - notes
- id: proxy-admin-owner
  call: '0x481d290473e4f6929aa45cfb7ef7c7847abed007'
  fn: "owner()(address)"
  is: '0xfa4d1d308f4b4f6e6f836db2b77db549606a460c'
  says: "the same UpgradeExecutor owns the inbox's proxy admin"
  for:
  - notes
- id: bridge
  call: '0x12ad349e5d72b582856290736e0f13fe5fa57aa4'
  fn: "bridge()(address)"
  is: '0x3c8cf0ae6e89ac0796f29b3a58e7dea1cd072277'
  says: "the chain's bridge"
  for:
  - notes
- id: bridge-syn
  call: '0x1bab804803159ad84b8854581aa53ac72455614e'
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x3c8cf0ae6e89ac0796f29b3a58e7dea1cd072277"
  is: 473722258461452200010000
  says: "the bridge holds 473,722.2584614522 of the chain's native token 0x1bab8048 (SYND)"
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2637f-bfbf-75eb-9095-b6567ece5eb0, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addSequencerL2BatchFromEigenDA calls verifyDACertV1 (line 501) on verifier 0x787c88e7, which the rollup owner 0xfa4d1d30 can replace (line 922); dormant state stated from batchCount and batchId reads"
  claims: "eb12efabc54528f7b44533d627838179d4e89513a526f3036201e0e92a178d9c"
related: []
---

## What happens

This Arbitrum Orbit chain's sequencer inbox adds an EigenDA batch only after its verifier matches the certificate with a batch EigenDA's ServiceManager stored on its operators' BN254 BLS quorum. Forged operator keys, with a batch confirmer's and a batch poster's key, add a batch nobody can read.

## Evidence

- [addSequencerL2BatchFromEigenDA](https://etherscan.io/address/0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18#code) verifies the certificate with eigenDACertVerifier.verifyDACertV1.
- The rollup owner can [set the verifier](https://etherscan.io/address/0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18#code) with setEigenDACertVerifier.

## Reviewer notes

### Mechanism

addSequencerL2BatchFromEigenDA (SequencerInbox.sol line 505) requires a batch poster that is an account without code (lines 513-514), verifies the certificate through verifyEigenDACert (line 486), which calls verifyDACertV1 on eigenDACertVerifier (line 501), then adds the batch (line 532). The verifier compares the certificate with a batch held by EigenDA's ServiceManager, which stores one only after its BN254 quorum check (confirmBatch, lines 91, 112 and 133 of its implementation 0xae448d00), and the batch must have been confirmed at most 100 blocks earlier (line 140). setEigenDACertVerifier (line 922) is onlyRollupOwner.

### Checks

- Path state: dormant. Open: the verifier is set, 0x54dd1659 is a batch poster, and the ServiceManager's confirmBatch is not paused and has a batch confirmer, 0x454ef2f6. Unused: batchCount() reads 37,447 at block 25,628,295 and at the card's block, so no batch of any kind since; the latest, 0x7810e5cf, calls addSequencerL2BatchFromBlobs (its selector 0x3e5aa082, read from the transaction); and the ServiceManager stored no V1 batch since block 24,386,995. With the 100-block window, a forger needs the operators' keys, a batch confirmer's key to store a batch, and a batch poster's key.
- Fix: a setting. The rollup's owner is UpgradeExecutor 0xfa4d1d30; the executor role is held by 0x9a64b61b, an account without code, and 0xa4fb12d1, a Safe that needs 3 owner approvals, and executeCall passes their call on with no delay in the code. The same executor owns the inbox's proxy admin.
- The chain's bridge 0x3c8cf0ae holds 473,722 SYND (unpriced here). A batch whose data nobody holds cannot be replayed by validators; what that does to withdrawals was not judged.
- eth_getCode at block 26,590,000: 2,147 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18
- EIP-1967 admin slot at block 26,590,000: 0x481d290473e4f6929aa45cfb7ef7c7847abed007
- Sourcify/Blockscout for 0x12ad349e5d72b582856290736e0f13fe5fa57aa4: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18: verified, name SequencerInbox
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading on #1693: re-rated from the proposed MEDIUM to LOW at step 3 of the rating rule (the fix is a setting, setEigenDACertVerifier, by one known operator, the rollup owner; as onestepproverhostio-6d25e739 on this rollup). Path state corrected from live to dormant; the batch confirmer's key added to what a forger needs; the owner chain read.
