---
id: offchainresolver-6d7e57a2-rotate-signer-before-migrating
format: 2
title: ENS resolver rejects a signer's key once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code; any current signer can replace a key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d7e57a214945a1be3edf4fb3493c52afaeed6ed'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x6d7e57a214945a1be3edf4fb3493c52afaeed6ed#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace any signer key with setSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: ens
  call: '0x6d7e57a214945a1be3edf4fb3493c52afaeed6ed'
  fn: supportsInterface(bytes4)(bool)
  args:
  - '0x9061b923'
  is: true
  says: the contract answers the ENS extended resolver interface
  for:
  - what
- id: recover
  source: '0x6d7e57a214945a1be3edf4fb3493c52afaeed6ed'
  file: src/ens/OffChainResolver.sol
  line: 149
  has: address signer = ECDSA.recover(_makeSignatureHash(sender, expires, extraData, result), sig);
  says: the answer's signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signerlist
  source: '0x6d7e57a214945a1be3edf4fb3493c52afaeed6ed'
  file: src/ens/OffChainResolver.sol
  lines:
  - 82
  - 84
  has: signers[signer],
  says: the recovered address must be in the signer mapping
  for:
  - evidence-1
  - what
- id: mapping
  source: '0x6d7e57a214945a1be3edf4fb3493c52afaeed6ed'
  file: src/ens/OffChainResolver.sol
  line: 29
  has: mapping(address=>bool) public signers;
  says: the trusted signers are kept in a public mapping
  for:
  - evidence-1
  - what
- id: allgas
  source: '0x6d7e57a214945a1be3edf4fb3493c52afaeed6ed'
  file: lib/solady/src/utils/ECDSA.sol
  line: 63
  has: gas(), // Amount of gas left for the transaction.
  says: the recovery forwards all remaining gas to ecrecover
  for:
  - action
  - evidence-3
  - justification
  - what
- id: emptyrevert
  source: '0x6d7e57a214945a1be3edf4fb3493c52afaeed6ed'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 72
  - 75
  has: if iszero(returndatasize()) { mstore(0x00, 0x8baa579f)
  says: when ecrecover returns no data the recovery reverts
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rotate
  source: '0x6d7e57a214945a1be3edf4fb3493c52afaeed6ed'
  file: src/ens/OffChainResolver.sol
  lines:
  - 107
  - 109
  has: function setSigner(address signer, bool permission) external { require(signers[msg.sender], "Not a signer");
    signers[signer] = permission;
  says: any current signer can set or clear any address in the signer mapping
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add
  source: '0x6d7e57a214945a1be3edf4fb3493c52afaeed6ed'
  file: src/ens/OffChainResolver.sol
  lines:
  - 97
  - 101
  has: function setSigners(address[] calldata _signers) external { require(signers[msg.sender], "Not a signer");
  says: any current signer can add signer addresses in bulk
  for:
  - evidence-2
  - what
- id: signer1
  call: '0x6d7e57a214945a1be3edf4fb3493c52afaeed6ed'
  fn: signers(address)(bool)
  args:
  - '0x8601a8569d52b76d869256b9309e910634c23aca'
  is: true
  says: the first address is a signer at the block
  for:
  - evidence-2
- id: signer2
  call: '0x6d7e57a214945a1be3edf4fb3493c52afaeed6ed'
  fn: signers(address)(bool)
  args:
  - '0x328ebc7bb2ca4bf4216863042a960e3c64ed4c10'
  is: true
  says: the second address is a signer at the block
  for:
  - evidence-2
- id: eoa1
  code: '0x8601a8569d52b76d869256b9309e910634c23aca'
  is: empty
  says: the first signer holds no code at the block
  for:
  - notes
- id: eoa2
  code: '0x328ebc7bb2ca4bf4216863042a960e3c64ed4c10'
  is: empty
  says: the second signer holds no code at the block
  for:
  - notes
- id: nonce1
  nonce: '0x8601a8569d52b76d869256b9309e910634c23aca'
  is: 0
  says: the first signer has never sent a transaction at the block
  for:
  - notes
- id: nonce2
  nonce: '0x328ebc7bb2ca4bf4216863042a960e3c64ed4c10'
  is: 1494
  says: the second signer's transaction count at the block is 1,494
  for:
  - notes
- id: constructor
  source: '0x6d7e57a214945a1be3edf4fb3493c52afaeed6ed'
  file: src/ens/OffChainResolver.sol
  lines:
  - 43
  - 49
  has: signers[_signers[i]] = true;
  says: the constructor registers the signer addresses it is given
  for:
  - notes
- id: url
  call: '0x6d7e57a214945a1be3edf4fb3493c52afaeed6ed'
  fn: url()(string)
  is: https://vss-degen.visionio.workers.dev/lookup/{sender}/{data}.json
  says: the resolver's gateway URL is set at the block
  for:
  - notes
- id: deploy
  logs: '0x6d7e57a214945a1be3edf4fb3493c52afaeed6ed'
  topic: '0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7'
  from: 19922505
  to: 19924504
  count: 1
  has: 0000000000000000000000008601a8569d52b76d869256b9309e910634c23aca
  says: the constructor's NewSigners event registered the first signer at deployment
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
- who: r-6d7e57a2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: OffChainResolver.resolveWithProof recovers the gateway signer with ECDSA
    (OffChainResolver.sol 149) and requires signers[signer] (82); setSigner and setSigners let a current signer
    rotate the key (107, 97). Both signers have no code at the block. One ruled-out line was reworded before filing;
    refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof recovers with Solady ECDSA (OffChainResolver.sol:149) and requires signers[signer] (82); setSigner (107) lets a signer rotate; both signers true, no code, at block."
  claims: "ea0aa23edee1942c1eb23a8ab6e02c71b9cef9d5a9516340febed48f7ffdeade"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof recovers with Solady ECDSA (OffChainResolver.sol:149) and requires signers[signer] (82); setSigner (107) lets a signer rotate; both signers true, no code, at block."
  claims: "ea0aa23edee1942c1eb23a8ab6e02c71b9cef9d5a9516340febed48f7ffdeade"
related: []
---

## What happens

This ENS resolver returns a record only after recovering an ECDSA signature. The recovered address must be in its signer set; any current signer can replace keys. If a signer moves its account to real code before rotating its key, its answers stop verifying; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x6d7e57a214945a1be3edf4fb3493c52afaeed6ed#code) recovers each answer's signer with ECDSA and requires that address in its signer mapping.
- The [verified source](https://etherscan.io/address/0x6d7e57a214945a1be3edf4fb3493c52afaeed6ed#code) lets any current signer replace keys; at the block, 0x8601…3aca and 0x328e…4c10 are both signers.
- Solady's recovery in the [verified source](https://etherscan.io/address/0x6d7e57a214945a1be3edf4fb3493c52afaeed6ed#code) forwards all gas to ecrecover and reverts when ecrecover returns no data.

## Reviewer notes

### Mechanism

resolve() reverts with OffchainLookup carrying url and callback resolveWithProof (OffChainResolver.sol lines 55-71). resolveWithProof decodes the gateway response (result, expires, sig) and extraData, recovers the signer with Solady ECDSA.recover over _makeSignatureHash(sender, expires, request, result), requires expires >= block.timestamp, then requires signers[signer] and returns result (lines 77-86, 140-154). Solady's recover calls the ecrecover precompile with all remaining gas and reverts InvalidSignature when it returns no data (ECDSA.sol lines 60-75). The signers mapping (line 29) is filled in the constructor (lines 43-49); any current signer can add keys with setSigners (lines 97-103) or set or clear one key with setSigner (lines 107-110). At block 26,438,999 the url is set, 0x8601a8569d52b76d869256b9309e910634c23aca and 0x328ebc7bb2ca4bf4216863042a960e3c64ed4c10 both answer true in signers(), and both have no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: resolveWithProof only calls ECDSA.recover and checks signers[signer] (OffChainResolver.sol lines 77-86, 140-154).
- Ruled out: a fixed gas amount on the recovery: Solady forwards gas() to the ecrecover precompile (ECDSA.sol lines 62-69).
- Ruled out: a dead or inactive signer set: signers() is true for both registered addresses at the block and both have no code (nonces 0 and 1,494).
- Ruled out: a second path that returns a resolution without a signature: resolve() only reverts with OffchainLookup and resolveWithProof is the only function returning a result (OffChainResolver.sol lines 55-86).
- Ruled out: a proxy or upgrade path: the address is not a proxy; the signer set is changed only through setSigner and setSigners.
- Ruled out: a replay or trace for this address: the dossier's scan and use are empty; the finding rests on verified source and state at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
