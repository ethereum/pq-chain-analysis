---
id: picnicresolver-4aace034-rotate-signer-before-migrating
format: 2
title: Picnic ENS lookups fail if its signing key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account moves to real code, and the signer manager can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4aace0346142eddfec1c897d218bcca59b621a8a'
  name: PicnicResolver
  project: picnic
  code: verified
  code_url: https://etherscan.io/address/0x4aace0346142eddfec1c897d218bcca59b621a8a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x580d0d0c52fee405c0fa7447edeb9625d4a3fa3b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signing key with addSigners and remove the old one before the old key's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4aace0346142eddfec1c897d218bcca59b621a8a'
  file: contracts/ens-offchain-resolver/SignatureVerifier.sol
  line: 70
  has: address signer = ECDSA.recover(sigHash, sig);
  says: the gateway's answer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: contains
  source: '0x4aace0346142eddfec1c897d218bcca59b621a8a'
  file: contracts/PicnicResolver.sol
  lines:
  - 192
  - 195
  has: _signers.contains(signer),
  says: resolveWithProof rejects an answer whose signer is not in the stored list
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x4aace0346142eddfec1c897d218bcca59b621a8a'
  file: contracts/PicnicResolver.sol
  lines:
  - 107
  - 112
  has: function addSigners(address[] calldata signersToAdd) external onlySignerManager { _addSigners(signersToAdd);
    }
  says: the signer manager can add signer keys
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x4aace0346142eddfec1c897d218bcca59b621a8a'
  file: contracts/PicnicResolver.sol
  lines:
  - 119
  - 126
  has: function removeSigners(address[] calldata signersToRemove) external onlySignerManager
  says: the signer manager can remove signer keys
  for:
  - action
  - evidence-2
  - justification
- id: chmgr
  source: '0x4aace0346142eddfec1c897d218bcca59b621a8a'
  file: contracts/Manageable.sol
  lines:
  - 78
  - 81
  has: function changeSignerManager(address newSignerManager) external virtual onlyOwner
  says: the owner can replace the signer manager
  for:
  - evidence-2
- id: mgr
  call: '0x4aace0346142eddfec1c897d218bcca59b621a8a'
  fn: signerManager()(address)
  is: '0x66cdc21b5db131e3f8e8af0cdb4e455a8393604a'
  says: the signer manager at the block
  for:
  - action
  - evidence-2
  - justification
- id: mgrcode
  code: '0x66cdc21b5db131e3f8e8af0cdb4e455a8393604a'
  is: empty
  says: the signer manager is a key account without code, able to call the setters
  for:
  - action
- id: owner
  call: '0x4aace0346142eddfec1c897d218bcca59b621a8a'
  fn: owner()(address)
  is: '0x580d0d0c52fee405c0fa7447edeb9625d4a3fa3b'
  says: the owner at the block
  for:
  - evidence-2
  - evidence-3
- id: signers
  call: '0x4aace0346142eddfec1c897d218bcca59b621a8a'
  fn: signers()(address[])
  is:
  - '0xe0321413ceb8805ea04a143e3cf8fdc7a08ebea9'
  says: one signer key is listed at the block
  for:
  - what
- id: url
  call: '0x4aace0346142eddfec1c897d218bcca59b621a8a'
  fn: url()(string)
  is: https://usepicnic.com/api/ens/v1/{sender}/{data}
  says: the gateway is Picnic's own site
  for:
  - project
  - what
- id: picnic
  source: '0x4aace0346142eddfec1c897d218bcca59b621a8a'
  file: contracts/PicnicResolver.sol
  line: 13
  has: Picnic Offchain ENS Resolver.
  says: the verified source names the contract Picnic's resolver
  for:
  - project
- id: ens
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x9a00c718c842f8cd6c1e04c06b0fffd41f73fd853ce4f01e9bdfa1a46f72e66e'
  is: '0x4aace0346142eddfec1c897d218bcca59b621a8a'
  says: an ENS name uses this resolver at the block
  for:
  - evidence-3
  - what
- id: ensowner
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0x9a00c718c842f8cd6c1e04c06b0fffd41f73fd853ce4f01e9bdfa1a46f72e66e'
  is: '0x580d0d0c52fee405c0fa7447edeb9625d4a3fa3b'
  says: that name belongs to the resolver's owner
  for:
  - evidence-3
- id: signernonce
  nonce: '0xe0321413ceb8805ea04a143e3cf8fdc7a08ebea9'
  is: 0
  says: 'the signer key has never sent a transaction: an off-chain signing key, presumed live'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-4aace034, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PicnicResolver, an ENS resolver with one listed gateway signer; a live manager replaces it by direct
    call. One name still uses it. PQ-17, INFORMATIONAL. The refuter agreed and confirmed that the signer list holds
    this one key.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof requires a listed signer; the manager replaces it directly; the registry names this resolver at the block: PQ-17."
  claims: "264432bc42950ac054b93f05b15b8512bea5fe4fc2e24a1d94779d0d893b365c"
related: []
---

## What happens

This resolver answers ENS lookups through Picnic's gateway and accepts an answer only if a key in its stored signer list signed it with ECDSA. One key is listed, and an ENS name uses this resolver. If that key's account takes real code, lookups fail; an EIP-7702 delegation keeps working.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x4aace0346142eddfec1c897d218bcca59b621a8a#code) recovers the gateway's signature with ECDSA and rejects it unless the signer is in the stored list.
- [addSigners and removeSigners](https://etherscan.io/address/0x4aace0346142eddfec1c897d218bcca59b621a8a#code) let the signer manager replace the key; the owner can replace the manager.
- The [ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e) names this contract as the resolver of a name owned by this contract's owner.

## Reviewer notes

### Mechanism

resolve (PicnicResolver.sol 154-174) reverts with OffchainLookup pointing clients to the gateway URL stored in the contract. Clients then call resolveWithProof (183-197), a view function: SignatureVerifier.verify (lines 420-444) decodes (result, expires, sig), requires expires >= block.timestamp, and recovers the signer with OpenZeppelin ECDSA.recover (line 441); resolveWithProof requires _signers.contains(signer) (lines 192-195). Under EIP-8151, a key whose account has real code recovers nothing, so every lookup reverts until another key is listed. addSigners and removeSigners (107-130) are onlySignerManager; changeSignerManager (Manageable.sol 78-88) is onlyOwner. At the block the single signer 0xe0321413ceb8805ea04a143e3cf8fdc7a08ebea9 has no code and nonce 0 (an off-chain signing key, presumed live); the signer and gateway manager 0x66cdc21b5db131e3f8e8af0cdb4e455a8393604a has no code and nonce 15; the owner 0x580d0d0c52fee405c0fa7447edeb9625d4a3fa3b is a contract. The ENS registry gives node 0x9a00c718c842f8cd6c1e04c06b0fffd41f73fd853ce4f01e9bdfa1a46f72e66e this resolver at the block. The contract holds no ETH or priced tokens; it moves no funds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: SignatureVerifier.verify uses ECDSA.recover only (line 441), and resolveWithProof has no other branch (lines 192-195).
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA.recover, which forwards all gas; nothing breaks with nobody migrating.
- Ruled out: the path closed: an ENS name points here at the block and the signer list is non-empty; any name can point at this resolver again even if idle.
- Ruled out: a rechecked signature: answers are fresh gateway signatures checked in a view call, not signatures another party holds and acted on.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
