---
id: multisiggenverifier-27d7b391-rotate-signer-before-migrating
format: 2
title: Franklin Templeton multisig signers must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer moves to real code; signers holding the high threshold can then replace that
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27d7b391e493bcc7fd81d317b0ac2e013f0b1ad6'
  name: MultiSigGenVerifier
  project: franklin-templeton
  label: 'deployed by Franklin Templeton BENJI: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x27d7b391e493bcc7fd81d317b0ac2e013f0b1ad6#code
  copies: 3
  family: d2f0a7be8047ae25d5ee860439484078
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a signer's key with updateSigners, approved at the high threshold, before that signer's account
  moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x27d7b391e493bcc7fd81d317b0ac2e013f0b1ad6'
  file: contracts/FT/infrastructure/multisig/MultiSigGenVerifier.sol
  line: 146
  has: address signerRecovered = ecrecover(hash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0x27d7b391e493bcc7fd81d317b0ac2e013f0b1ad6'
  file: contracts/FT/infrastructure/multisig/MultiSigGenVerifier.sol
  line: 148
  has: if (signersSet.contains(signerRecovered)) {
  says: only a recovered address in the stored signer set counts
  for:
  - evidence-1
  - justification
  - what
- id: weight-add
  source: '0x27d7b391e493bcc7fd81d317b0ac2e013f0b1ad6'
  file: contracts/FT/infrastructure/multisig/MultiSigGenVerifier.sol
  line: 156
  has: acquiredThreshold += signersMap[signerRecovered];
  says: a counted signer adds its stored weight
  for:
  - evidence-1
- id: threshold
  source: '0x27d7b391e493bcc7fd81d317b0ac2e013f0b1ad6'
  file: contracts/FT/infrastructure/multisig/MultiSigGenVerifier.sol
  lines:
  - 165
  - 167
  has: INSUFICIENT_THRESHOLD_ACQUIRED
  says: the call reverts below the required threshold
  for:
  - what
- id: high-target
  source: '0x27d7b391e493bcc7fd81d317b0ac2e013f0b1ad6'
  file: contracts/FT/infrastructure/multisig/MultiSigGenVerifier.sol
  lines:
  - 287
  - 290
  has: target == address(this)
  says: a call to the multisig itself needs the high threshold, any other target the normal one
  for:
  - evidence-2
- id: rotate
  source: '0x27d7b391e493bcc7fd81d317b0ac2e013f0b1ad6'
  file: contracts/FT/infrastructure/multisig/MultiSigGenVerifier.sol
  lines:
  - 204
  - 214
  has: _setupSigner(signers[i], weights[i]);
  says: updateSigners adds signers or sets their weights
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x27d7b391e493bcc7fd81d317b0ac2e013f0b1ad6'
  file: contracts/FT/infrastructure/multisig/MultiSigGenVerifier.sol
  lines:
  - 321
  - 323
  has: _removeSigner(signer);
  says: a weight of 0 removes a signer
  for:
  - action
- id: only-self
  source: '0x27d7b391e493bcc7fd81d317b0ac2e013f0b1ad6'
  file: contracts/FT/infrastructure/multisig/MultiSigGenVerifier.sol
  line: 62
  has: require(msg.sender == address(this), "INVALID_CALLER");
  says: updateSigners and the other setters can be called only by the multisig itself
  for:
  - action
  - evidence-2
  - justification
- id: count
  call: '0x27d7b391e493bcc7fd81d317b0ac2e013f0b1ad6'
  fn: getSignersCount()(uint256)
  is: 6
  says: six signers are stored at the block
  for:
  - what
- id: weights
  call: '0x27d7b391e493bcc7fd81d317b0ac2e013f0b1ad6'
  fn: getSignersInfo()(address[],uint256[])
  is:
  - - '0x3d99659202bcf02d1de9ffafd25df016feba7a6f'
    - '0x42cc1586f9013a4b33e8f2f521bb890183d4a2d6'
    - '0x64d465f21a255612e648ed5197d07193953523e6'
    - '0xb293ab489a929e3729d17fc90c6b9b38992c19c8'
    - '0xb671dd4908eee20ebc8e76c535505c09e2c0b24f'
    - '0xe69c632875a83c759482f4cfd0c78295509ddc6d'
  - - 3
    - 3
    - 3
    - 3
    - 3
    - 3
  says: the six signers each have weight 3
  for:
  - what
- id: high
  call: '0x27d7b391e493bcc7fd81d317b0ac2e013f0b1ad6'
  fn: getHighThresholdValue()(uint256)
  is: 6
  says: the high threshold is 6
  for:
  - action
  - justification
  - what
- id: normal
  call: '0x27d7b391e493bcc7fd81d317b0ac2e013f0b1ad6'
  fn: getNormalThresholdValue()(uint256)
  is: 5
  says: the normal threshold is 5
  for:
  - what
- id: gnonce
  call: '0x27d7b391e493bcc7fd81d317b0ac2e013f0b1ad6'
  fn: getNonce(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: no call with the global nonce has run
  for:
  - what
- id: submitters
  call: '0x27d7b391e493bcc7fd81d317b0ac2e013f0b1ad6'
  fn: getSubmitters()(address[])
  is:
  - '0x6bc31f60551ed7831915978a9227e422d8dc601d'
  - '0xf0e262a62aeb8ae3c771ad49708726a9547cc0b2'
  says: two submitters are stored
  for:
  - notes
- id: sub1
  nonce: '0x6bc31f60551ed7831915978a9227e422d8dc601d'
  min: 1
  says: the first submitter has sent transactions
  for:
  - notes
- id: sub2
  nonce: '0xf0e262a62aeb8ae3c771ad49708726a9547cc0b2'
  min: 1
  says: the second submitter has sent transactions
  for:
  - notes
- id: copy-nonce
  call: '0xe9cac1be0dfcaf655e0193385800b9daf9b723e2'
  fn: getNonce(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1361
  says: the copy has run 1,361 calls with the global nonce
  for:
  - notes
- id: team
  source: '0x27d7b391e493bcc7fd81d317b0ac2e013f0b1ad6'
  file: contracts/FT/infrastructure/multisig/MultiSigGenVerifier.sol
  line: 8
  has: '@author Franklin Templeton'
  says: the verified source names Franklin Templeton as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-27d7b391, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultisigGenVerifier: 6 stored ECDSA signers (weight 3, thresholds 5 and 6), plain ecrecover with
    no ERC-1271 path; the multisig can replace a signer through updateSigners at the high threshold. A signer that
    moves to real code stops counting until replaced: INFORMATIONAL PQ-17 (re-rated from LOW), kept a candidate
    because whether this address ever ran a call and whom it serves are open. Its copy 0xe9cac1be is in active use
    and has no card (listed on the task). Author and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecdsa and member (MultiSigGenVerifier.sol:146,148) count only stored signers; rotate and only-self show updateSigners at the high threshold"
  claims: "b9cfe1f5f2e2ce85f75fd050cfcd3e058d9a169454cd900820ee34b6c2d8a260"
related: []
---

## What happens

This multisig runs a call only when ECDSA signatures from its six stored signers, each of weight 3, reach the threshold: 5 for other contracts, 6 for its own settings. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. Its global nonce is 0 at this date.

## Evidence

- [signedDataExecution](https://etherscan.io/address/0x27d7b391e493bcc7fd81d317b0ac2e013f0b1ad6#code) recovers each signature with ecrecover and adds the weight of stored signers only.
- [updateSigners](https://etherscan.io/address/0x27d7b391e493bcc7fd81d317b0ac2e013f0b1ad6#code) can be called only by the multisig itself, through a call signed at the high threshold.

## Reviewer notes

### Mechanism

signedDataExecution (lines 120-179) is callable by a stored submitter. It hashes account, target, payload, chain id and a nonce (the global one when account is zero), then for each 65-byte signature calls ecrecover (line 146) and, if the recovered address is in signersSet (line 148), adds its weight (line 156). It reverts below the required threshold (lines 165-167): HIGH when the target is the multisig itself, NORMAL otherwise (lines 284-291). Signers with code are never asked through ERC-1271, so under EIP-8151 a signer whose account takes real code recovers nothing and adds no weight. updateSigners (lines 204-221) is onlyVerifier (msg.sender == this, lines 61-64), so it runs only through signedDataExecution with target = this, at the high threshold (6). A weight of 0 removes a signer (lines 321-325). At the block: 6 signers of weight 3 each, high 6, normal 5, so any two signers reach either threshold; two submitters, both keys without code that have sent transactions. If one signer migrates, the other five can still remove or replace it.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: the loop at lines 144-162 has none.
- Ruled out: a direct path: updateSigners, the threshold setters and the submitter setters are all onlyVerifier, reachable only through a signed call; submitters only relay.
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin with all remaining gas (line 146).
- Ruled out: breaks by itself: the family's replay 0x661405362da31b88465cd33c1fa3deceebaa12f45f261e48487058fd2749c13f is on the copy 0xe9cac1be0dfcaf655e0193385800b9daf9b723e2, not this address, and succeeds under EIP-8151 and with code at a signer.
- Ruled out: an implementation or a retired copy: this address has its own constructor-set state (6 signers, 2 submitters), no proxy, and was deployed at block 25,396,909, after the copy 0xe9cac1be0dfcaf655e0193385800b9daf9b723e2 (block 22,118,506), which at the block has 11 signers, the same two submitters and a global nonce of 1,361. A third copy in the family was not identified.

### Questions

- Has this multisig ever executed a call? Its global nonce is 0 and the dossier lists no call in the 90 days to the block, but per-account nonces cannot be listed; TransactionExecuted logs from block 25,396,909 to 26,438,999 would show it.
- Which contracts trust this multisig (as owner, admin or role holder), and so whose funds or service it controls? This decides whose; it needs logs or the BENJI contracts' role events.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
