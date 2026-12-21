---
id: offchainresolver-f11eb8f6-rotate-signer-before-migrating
format: 2
title: Name resolver refuses its gateway signer if that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; the owner can allow another key with setSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5a578eddd28bac066464bb2462ff052a65103602'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Allow a replacement signer with setSigner before any trusted signer's account takes real code.
evidence_level: source
checks:
- id: purpose
  source: '0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0'
  file: contracts/OffchainResolver.sol
  line: 4
  has: offchain resolver for *.x402card.eth
  says: the resolver serves names under x402card.eth
  for:
  - what
- id: recover
  source: '0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0'
  file: contracts/OffchainResolver.sol
  line: 55
  has: address signer = ecrecover(hash, v, r, s);
  says: the gateway signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0'
  file: contracts/OffchainResolver.sol
  line: 56
  has: 'require(signer != address(0), "SignatureVerifier: invalid signature");'
  says: a recovery that returns nothing reverts
  for:
  - evidence-1
  - justification
  - what
- id: trust
  source: '0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0'
  file: contracts/OffchainResolver.sol
  line: 124
  has: 'require(signers[signer], "SignatureVerifier: Invalid signature");'
  says: the recovered address must be in the allowed list
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0'
  file: contracts/OffchainResolver.sol
  lines:
  - 94
  - 97
  has: function setSigner(address signer, bool allowed) external onlyOwner {
  says: the owner can allow or remove a signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: modifier
  source: '0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0'
  file: contracts/OffchainResolver.sol
  lines:
  - 73
  - 76
  has: if (msg.sender != owner) revert NotOwner();
  says: onlyOwner admits only the stored owner
  for:
  - action
  - evidence-2
- id: owner
  call: '0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0'
  fn: owner()(address)
  is: '0x5a578eddd28bac066464bb2462ff052a65103602'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x5a578eddd28bac066464bb2462ff052a65103602'
  is: contract
  says: the owner is a contract, not a dead or empty address
  for:
  - action
  - evidence-2
- id: threshold
  call: '0x5a578eddd28bac066464bb2462ff052a65103602'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs 2 owner approvals
  for:
  - action
  - evidence-2
- id: deploysigner
  logs: '0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0'
  topic: '0x70f1a3dba165402559aaa92407aa69ed152f584fde0bc213bcf1c47acef771b6'
  from: 26128085
  to: 26128085
  count: 1
  has: 10d95862957943f0b488ceab7043ada8d23e123a
  says: the constructor allowed one signer, 0x10d9...123a, in the deployment block
  for:
  - evidence-2
- id: signerallowed
  call: '0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0'
  fn: signers(address)(bool)
  args:
  - '0x10d95862957943f0b488ceab7043ada8d23e123a'
  is: true
  says: that key is still allowed at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f11eb8f6, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Name resolver refuses its gateway signer if that account takes real code. This ENS resolver for x402card.eth
    names accepts an answer only if it is ECDSA-signed by a key its owner has allowed. A signer whose account takes
    real code stops counting; if it is the only one, lookups fail until the owner allows another key. An EIP-7702
    delegation keeps working. Allow a replacement signer with setSigner before any trusted signer''s account takes
    real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

This ENS resolver for x402card.eth names accepts an answer only if it is ECDSA-signed by a key its owner has allowed. A signer whose account takes real code stops counting; if it is the only one, lookups fail until the owner allows another key. An EIP-7702 delegation keeps working.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xf11eb8f6fbd761c25bd01064bab2e48ad90792a0#code) recovers the signature with ecrecover and requires the signer to be in the allowed list.
- The [owner](https://etherscan.io/address/0x5a578eddd28bac066464bb2462ff052a65103602), a 2-of-3 Safe, calls setSigner; the key set at deployment is still allowed.

## Reviewer notes

### Mechanism

resolve always reverts with OffchainLookup; the client fetches from the gateway and calls resolveWithProof (OffchainResolver.sol 121-126). SignatureVerifier.recover (42-58) calls ecrecover and requires a non-zero address; resolveWithProof then requires signers[signer] (124). Under EIP-8151 ecrecover returns nothing for an account with real code, so the zero-address require reverts. setSigner (94-97, onlyOwner) allows or removes a key; the owner is a Safe 1.5.0 with threshold 2. The constructor allowed one signer, 0x10d9...e123a, an EOA with nonce 0 and no code. Later SignerChanged events were not scanned; the contract received one call in the last 90 days, transferOwnership to the Safe.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: recover and resolveWithProof have none (lines 42-58, 121-126).
- Ruled out: a direct-call path that skips the signature: resolveWithProof always checks signers[signer] (line 124).
- Ruled out: a fixed gas amount: ecrecover is a plain Solidity call in a view function, so it forwards all gas; nothing here fails under EIP-8151 by itself.
- Ruled out: the owner being unable to act: it is a Safe with real code and threshold 2 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
