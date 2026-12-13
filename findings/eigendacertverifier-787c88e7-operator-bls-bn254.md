---
id: eigendacertverifier-787c88e7-operator-bls-bn254
format: 2
title: "EigenDA V1/V2 certificate verifier trusts BN254 quorums quantum can forge"
status: confirmed
severity: MEDIUM
justification: "A forged operator quorum passes any V2 certificate; the verifier is fixed, so its users must move to a new one."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x787c88e70900f6ae10e7b9d18024482895ebd1eb"
  name: "EigenDACertVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x787c88e70900f6ae10e7b9d18024482895ebd1eb#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Deploy a verifier that checks post-quantum operator certificates, and have the inboxes that use this one move to it."
evidence_level: source
checks:
- id: entry
  source: '0x787c88e70900f6ae10e7b9d18024482895ebd1eb'
  file: "src/core/EigenDACertVerifier.sol"
  line: 115
  has: "function verifyDACertV2("
  says: "the V2 entry point"
  for:
  - evidence-1
- id: call
  source: '0x787c88e70900f6ae10e7b9d18024482895ebd1eb'
  file: "src/libraries/EigenDACertVerificationUtils.sol"
  line: 188
  has: "signatureVerifier.checkSignatures("
  says: "the V2 check calls checkSignatures on the signature verifier"
  for:
  - what
  - evidence-1
- id: fixed
  source: '0x787c88e70900f6ae10e7b9d18024482895ebd1eb'
  file: "src/core/EigenDACertVerifier.sol"
  line: 30
  has: "IEigenDASignatureVerifier public immutable eigenDASignatureVerifier;"
  says: "the signature verifier is immutable"
  for:
  - evidence-2
  - justification
  - action
- id: sigver
  call: '0x787c88e70900f6ae10e7b9d18024482895ebd1eb'
  fn: "eigenDASignatureVerifier()(address)"
  is: '0x870679e138bcdf293b7ff14dd44b70fc97e12fc0'
  says: "the signature verifier is EigenDA's ServiceManager"
  for:
  - what
  - evidence-2
- id: v1-entry
  source: '0x787c88e70900f6ae10e7b9d18024482895ebd1eb'
  file: "src/core/EigenDACertVerifier.sol"
  line: 75
  has: "function verifyDACertV1("
  says: "the V1 entry point, a view open to any caller"
  for:
  - notes
- id: v1
  source: '0x787c88e70900f6ae10e7b9d18024482895ebd1eb'
  file: "src/libraries/EigenDACertVerificationUtils.sol"
  line: 35
  has: "batchIdToBatchMetadataHash(blobVerificationProof.batchId)"
  says: "the V1 check compares the certificate with a batch held by the batch store"
  for:
  - what
  - notes
- id: v1-fixed
  source: '0x787c88e70900f6ae10e7b9d18024482895ebd1eb'
  file: "src/core/EigenDACertVerifier.sol"
  line: 26
  has: "IEigenDABatchMetadataStorage public immutable eigenDABatchMetadataStorage;"
  says: "the V1 batch store is immutable"
  for:
  - justification
  - notes
- id: v1-store
  call: '0x787c88e70900f6ae10e7b9d18024482895ebd1eb'
  fn: "eigenDABatchMetadataStorage()(address)"
  is: '0x870679e138bcdf293b7ff14dd44b70fc97e12fc0'
  says: "the V1 batch store is EigenDA's ServiceManager too"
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
- id: reader
  call: '0x12ad349e5d72b582856290736e0f13fe5fa57aa4'
  fn: "eigenDACertVerifier()(address)"
  is: '0x787c88e70900f6ae10e7b9d18024482895ebd1eb'
  says: "the sequencer inbox 0x12ad349e uses this verifier"
  for:
  - notes
- id: reader-v1
  source: '0xf3dacb6e4d53b21dbeea21dc76378bf84cd92e18'
  file: "src/bridge/SequencerInbox.sol"
  line: 501
  has: "eigenDACertVerifier.verifyDACertV1(cert.blobHeader, cert.blobVerificationProof);"
  says: "that inbox calls the V1 check before it adds an EigenDA batch"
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
  note: "tools/verify_card.py, another model, from --prepare: verifyDACertV2 calls checkSignatures (Utils line 188) and V1 reads the batch store (line 35), both the immutable ServiceManager 0x870679e1; path state stated from batchId and batchCount reads"
  claims: "ff288c7a1698cae2a3a4d340cf76ae124eaf7245342a4105dc58def81f85ff02"
related: []
---

## What happens

This verifier checks EigenDA V1 and V2 data certificates for rollups. V2 calls EigenDA's ServiceManager to check the operators' aggregate BLS signature on BN254; V1 relies on the batch the ServiceManager stored after the same check. Forged operator keys pass certificates for data nobody stores.

## Evidence

- [verifyDACertV2](https://etherscan.io/address/0x787c88e70900f6ae10e7b9d18024482895ebd1eb#code) checks the quorum with signatureVerifier.checkSignatures.
- Its [signature verifier](https://etherscan.io/address/0x870679e138bcdf293b7ff14dd44b70fc97e12fc0#code) is EigenDA's ServiceManager, fixed in this contract.

## Reviewer notes

### Mechanism

verifyDACertV2 (EigenDACertVerifier.sol line 115) runs EigenDACertVerificationUtils, which calls checkSignatures on the immutable signature verifier (line 188). verifyDACertV1 (line 75) compares the blob's batch with batchIdToBatchMetadataHash of the immutable batch store (line 35). Both are EigenDA's ServiceManager 0x870679e1 (implementation 0xae448d00): its confirmBatch, for batch confirmers only (line 91), checks the operators' aggregate signature (line 112, BN254.safePairing in BLSSignatureChecker.sol line 327) and then stores the batch (line 133); its own card covers that check. Every function here is a view; the V2 thresholds and quorums are set in the constructor.

### Checks

- Path state, V2: open. A view with no guard; no contract that calls it was found.
- Path state, V1: open but idle. It needs a batch the ServiceManager stored: confirmBatch is not paused and 0x454ef2f6 is a batch confirmer, but batchId() reads 153,155 at block 24,386,995 and at the card's block, so none was stored since. A forger needs a batch confirmer's key besides the operators' keys.
- Readers on Ethereum: the sequencer inbox 0x12ad349e (eigenDACertVerifier()), through V1 (SequencerInbox.sol line 501); it has its own card. Its batchCount() reads 37,447 at block 25,628,295 and at the card's block: no batch since. A view's other callers cannot be listed from logs.
- Fix: nothing here can be changed; a user replaces it by pointing its own contract at another verifier, as that inbox's rollup owner can.
- upgradeable is left empty as the tool read it (a DELEGATECALL byte in the code); the rating treats the contract as one nobody can change.
- eth_getCode at block 26,590,000: 19,639 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x787c88e70900f6ae10e7b9d18024482895ebd1eb: verified, name EigenDACertVerifier
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading on #1693: MEDIUM kept (fixed code; its users must move). The V1 batch store and the ServiceManager's confirmBatch read; path state corrected from live to idle (no V1 batch since block 24,386,995; its inbox took no batch since block 25,628,295).
