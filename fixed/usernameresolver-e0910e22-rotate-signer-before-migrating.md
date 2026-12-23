---
id: usernameresolver-e0910e22-rotate-signer-before-migrating
format: 2
title: World App username resolver refuses answers from signers moved to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a trusted signer moves its account to real code; the owner can replace signers first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0910e22f55b25864a3e113704076c63d769c3c5'
  name: UsernameResolver
  project: worldcoin
  code: verified
  code_url: https://etherscan.io/address/0xe0910e22f55b25864a3e113704076c63d769c3c5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0c892815f0b058e69987920a23fbb33c834289cf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer key with setSigner, and retire the old one, before moving any signer's account to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xe0910e22f55b25864a3e113704076c63d769c3c5'
  file: contracts/UsernameResolver.sol
  line: 120
  has: address signer = ECDSA.recover(
  says: resolveWithProof recovers the gateway reply's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xe0910e22f55b25864a3e113704076c63d769c3c5'
  file: contracts/UsernameResolver.sol
  line: 137
  has: if (!canSignResponses[signer]) revert InvalidSignature();
  says: the reply is refused unless the recovered address is a trusted signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe0910e22f55b25864a3e113704076c63d769c3c5'
  file: contracts/UsernameResolver.sol
  lines:
  - 171
  - 172
  has: function setSigner(address signer, bool enabled) external onlyOwner {
  says: the owner can add or remove any trusted signer
  for:
  - action
  - evidence-2
  - justification
- id: title
  source: '0xe0910e22f55b25864a3e113704076c63d769c3c5'
  file: contracts/UsernameResolver.sol
  lines:
  - 9
  - 11
  has: An off-chain ENS resolver mapping World App usernames to ENS subdomains
  says: the verified source names it the World App resolver for usernames
  for:
  - project
  - what
- id: gateway
  call: '0xe0910e22f55b25864a3e113704076c63d769c3c5'
  fn: gatewayURL()(string)
  is: https://usernames.worldcoin.dev/api/v1/ens
  says: the gateway that answers lookups is on Worldcoin's domain
  for:
  - project
  - what
- id: owner
  call: '0xe0910e22f55b25864a3e113704076c63d769c3c5'
  fn: owner()(address)
  is: '0x0c892815f0b058e69987920a23fbb33c834289cf'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x0c892815f0b058e69987920a23fbb33c834289cf'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: ownersigner
  call: '0xe0910e22f55b25864a3e113704076c63d769c3c5'
  fn: canSignResponses(address)(bool)
  args:
  - '0x0c892815f0b058e69987920a23fbb33c834289cf'
  is: true
  says: the owner's account is a trusted signer
  for:
  - evidence-2
  - what
- id: worldid-resolver
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x6ed3f739f0ea9c0305dcf4690eef804294a470a9648dea90c1ca046e1889ac89'
  is: '0xb4e36a6c3403137d8fdaf4e91b91d1abc2caf3dd'
  says: the ENS registry gives world.id another resolver, not this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e0910e22, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the address is not the resolver World App lookups use today. ENS points world.id (owned
    by the same owner) to 0xb4e36a6c…f3dd with the usernames.worldcoin.org gateway, while this one uses worldcoin.dev.
    The card should say it is dormant, and that the owner could point world.id back here (the card was edited after
    this answer)'
- who: reader-132, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: World App UsernameResolver: resolveWithProof accepts an off-chain gateway reply only when ECDSA
    recovers an address in canSignResponses; the owner, an account without code that is itself a signer, can change
    signers with setSigner. PQ-17 migration notice, re-rated from LOW to INFORMATIONAL; the fix is to rotate signers
    before any moves its account to real code. Corrections: (1) the refuter''s objection, which I checked: the first
    sentence now says the resolver uses the worldcoin.dev gateway and that ENS sends world.id to another resolver
    (0xb4e36a6c), backed by a registry resolver() call; (2) the card check found the notes wrong that the owner
    cannot change: solady''s completeOwnershipHandover still hands ownership over, and the notes now say so. Stays
    a candidate on the open question of the full signer set.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Line 120 recovers with solady ECDSA and line 137 requires canSignResponses; setSigner (171-172) is onlyOwner; the owner has no code and is a trusted signer at the block"
  claims: "6a3448b06c73390290e0f3dafcf9d5d5a7180d69594d20576bd497edadc2eea9"
related: []
---

## What happens

This World App username resolver uses a worldcoin.dev gateway; ENS sends world.id to another resolver. It accepts a gateway reply only when ECDSA recovers a trusted signer; the owner's own account is one. A signer whose account takes real code is refused; an EIP-7702 delegation keeps working.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xe0910e22f55b25864a3e113704076c63d769c3c5#code) recovers the gateway's signature with ECDSA and reverts unless the signer is trusted.
- The [owner](https://etherscan.io/address/0x0c892815f0b058e69987920a23fbb33c834289cf), an account without code, is a trusted signer and can add or remove signers with setSigner.

## Reviewer notes

### Mechanism

resolve() reverts with an EIP-3668 OffchainLookup that sends clients to the stored gatewayURL. The client then calls resolveWithProof(response, extraData), a view function: it decodes the reply, its expiry and a signature, builds the EIP-712 GatewayResponse hash and recovers the signer with solady ECDSA.recover (UsernameResolver.sol line 120), which forwards all remaining gas to the precompile and reverts when nothing comes back. Line 137 reverts InvalidSignature unless canSignResponses[signer] is true. Under EIP-8151 a signer whose account has real code recovers nothing, so its replies are refused and name lookups fail. setSigner (lines 171-173, onlyOwner) sets or clears any address in canSignResponses; owner() is 0x0c89...89cf, an account without code at the block, transferOwnership and renounceOwnership revert (lines 184-192), but solady's two-step completeOwnershipHandover (onlyOwner) can still hand ownership to an account that requested it. onlyOwner checks the caller, so the owner can still call setSigner after its own account takes code. At the block the ENS registry gives world.id (owned by this contract's owner) the resolver 0xb4e36a6c, which uses the usernames.worldcoin.org gateway, so this one looks idle; the owner could point a name back here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: solady ECDSA.recover passes gas() to the precompile (ECDSA.sol lines 60-69).
- Ruled out: an ERC-1271 path for a signer with code: resolveWithProof has none (lines 105-141).
- Ruled out: a path without a signature: resolution goes only through resolveWithProof; resolve() always reverts with OffchainLookup.
- Ruled out: an owner unable to act: owner() is an account without code and nonce 15 at the block, and ownership cannot be renounced (lines 190-192).

### Questions

- Which addresses besides the owner are in canSignResponses at block 26,438,999? They were set in the constructor or by setSigner, which emits no event, so the full set needs the creation transaction and the owner's setSigner calls.
- Does any ENS name use this contract as its resolver at block 26,438,999? world.id resolves through 0xb4e36a6c3403137d8fdaf4e91b91d1abc2caf3dd, and world.eth, worldcoin.eth and worldapp.eth do not point here; the ENS registry's NewResolver logs would show which names do.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
