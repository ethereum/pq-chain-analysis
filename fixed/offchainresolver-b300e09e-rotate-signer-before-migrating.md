---
id: offchainresolver-b300e09e-rotate-signer-before-migrating
format: 2
title: ENS resolver stops answering if a gateway signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer's account moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb300e09e6c4f901409b809e7924cf68a2a429014'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0xb300e09e6c4f901409b809e7924cf68a2a429014#code
  copies: 1
  admin: '0xff9a176577fb42b6bc9c19fd05a241e8fcd0ca14'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new gateway key with addSigner and remove the old one with removeSigner before a signer's account
  moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb300e09e6c4f901409b809e7924cf68a2a429014'
  file: src/OffchainResolver.sol
  line: 136
  has: address recovered = ecrecover(
  says: the gateway's signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: auth
  source: '0xb300e09e6c4f901409b809e7924cf68a2a429014'
  file: src/OffchainResolver.sol
  line: 141
  has: require(authorizedSigners[recovered], "invalid signature");
  says: the recovered address must be in the stored signer list
  for:
  - evidence-1
  - justification
  - what
- id: lookup
  source: '0xb300e09e6c4f901409b809e7924cf68a2a429014'
  file: src/OffchainResolver.sol
  lines:
  - 93
  - 99
  has: revert OffchainLookup(
  says: resolve sends clients to the off-chain gateway
  for:
  - what
- id: add
  source: '0xb300e09e6c4f901409b809e7924cf68a2a429014'
  file: src/OffchainResolver.sol
  lines:
  - 152
  - 155
  has: function addSigner(address signer) external onlyOwner {
  says: the owner adds a signer
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0xb300e09e6c4f901409b809e7924cf68a2a429014'
  file: src/OffchainResolver.sol
  lines:
  - 157
  - 160
  has: authorizedSigners[signer] = false;
  says: removeSigner, owner-only, drops a signer
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  source: '0xb300e09e6c4f901409b809e7924cf68a2a429014'
  file: src/OffchainResolver.sol
  line: 46
  has: require(msg.sender == owner, "not owner");
  says: the admin functions need the owner as sender
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xb300e09e6c4f901409b809e7924cf68a2a429014'
  fn: owner()(address)
  is: '0xff9a176577fb42b6bc9c19fd05a241e8fcd0ca14'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: ownernonce
  nonce: '0xff9a176577fb42b6bc9c19fd05a241e8fcd0ca14'
  is: 610
  says: the owner is a live account that has sent 610 transactions
  for:
  - justification
- id: s1
  call: '0xb300e09e6c4f901409b809e7924cf68a2a429014'
  fn: authorizedSigners(address)(bool)
  args:
  - '0x85fa13511d170fbe173761b63d7f8dd4a6f6bf1a'
  is: true
  says: the initial signer is authorized
  for:
  - evidence-2
- id: s2
  call: '0xb300e09e6c4f901409b809e7924cf68a2a429014'
  fn: authorizedSigners(address)(bool)
  args:
  - '0x58766f90ede2419feafd97c28bb0f0ddf951dc54'
  is: true
  says: the second signer is authorized
  for:
  - evidence-2
- id: s3
  call: '0xb300e09e6c4f901409b809e7924cf68a2a429014'
  fn: authorizedSigners(address)(bool)
  args:
  - '0x2048eadf6b99549dab0c536bf52b3a7b9e540f76'
  is: true
  says: the third signer is authorized
  for:
  - evidence-2
- id: tx1
  tx: '0x271dce5a47cf434b8cc0ef7a0005e0f6be48750cbda90a1d24d1806671212d69'
  ok: true
  says: the owner deployed the resolver with its initial signer
  for:
  - evidence-2
- id: tx2
  tx: '0xc9ea7a2e178b8146e25d55339bdd0f52ed7a5dd93d1d47df930c0e54905a8751'
  to: '0xb300e09e6c4f901409b809e7924cf68a2a429014'
  ok: true
  says: the owner's addSigner of the second signer
  for:
  - evidence-2
- id: tx3
  tx: '0xeb39b9364c956af02d45c076d8225db67a257a589bcc5ef304574d32f7f655fe'
  to: '0xb300e09e6c4f901409b809e7924cf68a2a429014'
  ok: true
  says: the owner's addSigner of the third signer
  for:
  - evidence-2
- id: ens1
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x9548b253d5c2c63905c3b5df0257bf3f343582d80f4a993423664a9e09d1e980'
  is: '0xb300e09e6c4f901409b809e7924cf68a2a429014'
  says: the ENS registry points the first name at this resolver
  for:
  - evidence-3
  - what
- id: ens2
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x6449fe392d1fdebf4ea8f6695179967f5d0baea80abe0d86e9abbaf210255622'
  is: '0xb300e09e6c4f901409b809e7924cf68a2a429014'
  says: the ENS registry points the second name at this resolver
  for:
  - evidence-3
  - what
- id: ens1owner
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0x9548b253d5c2c63905c3b5df0257bf3f343582d80f4a993423664a9e09d1e980'
  is: '0xff9a176577fb42b6bc9c19fd05a241e8fcd0ca14'
  says: the resolver's owner owns the first name
  for:
  - evidence-3
  - whose
- id: ens2owner
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0x6449fe392d1fdebf4ea8f6695179967f5d0baea80abe0d86e9abbaf210255622'
  is: '0xff9a176577fb42b6bc9c19fd05a241e8fcd0ca14'
  says: the resolver's owner owns the second name
  for:
  - evidence-3
  - whose
- id: ownercode
  code: '0xff9a176577fb42b6bc9c19fd05a241e8fcd0ca14'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation, which still sends transactions
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b300e09e, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OffchainResolver, an ENS resolver with three gateway signers (all the signer events there are); its
    live owner replaces them by direct call. Two names use it. PQ-17, INFORMATIONAL. The refuter agreed without
    objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof requires an authorized signer; the three keys, the owner's setters and both names' resolver are read: PQ-17."
  claims: "13e1b24964bf69fc51961c380cd3e2d6ccbc4fc03f9311ae301855c0e40108ed"
related: []
---

## What happens

This ENS resolver serves two names with answers from an off-chain gateway, accepted when a key in its stored signer list signed them with ECDSA. If that key's account moves to real code, its answers fail; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xb300e09e6c4f901409b809e7924cf68a2a429014#code) recovers the gateway's signature with ecrecover and requires an authorized signer.
- The [owner](https://etherscan.io/address/0xff9a176577fb42b6bc9c19fd05a241e8fcd0ca14) adds and removes signers; three keys it added at deployment are authorized at the block.
- The [ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e) points two names, both owned by this owner, at this resolver.

## Reviewer notes

### Mechanism

resolve (lines 83-100) reverts with OffchainLookup pointing clients to the gateway URLs. The client calls resolveWithProof (lines 106-143), a view function: it decodes result, expiry and signature, rebuilds the signed hash, recovers the signer with ecrecover (line 136) and requires authorizedSigners[recovered] (line 141). Under EIP-8151 a signer whose account has real code recovers nothing, so the lookup reverts. addSigner, removeSigner and setSigner (lines 152-166) are onlyOwner and edit the mapping. Contenthash values set by the owner (setContenthash) are served by contenthash() without any signature, so they keep working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: resolveWithProof has none (lines 106-143).
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's precompile call, which forwards all gas (line 136).
- Ruled out: a signature checked later by another party: answers are verified in a read-only call at lookup time, and nothing on chain acts on them.
- Ruled out: dead owner: owner() is 0xff9a...ca14, an account with 610 transactions and an EIP-7702 delegation, so it can still send addSigner and removeSigner.
- Ruled out: signers already with code: the three keys added at deployment (block 25232276-25232277) have no code at the block. Later SignerAdded or SignerRemoved events were not read: the node limits log reads to 2,000 blocks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
