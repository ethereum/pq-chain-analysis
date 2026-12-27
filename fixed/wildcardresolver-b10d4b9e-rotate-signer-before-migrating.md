---
id: wildcardresolver-b10d4b9e-rotate-signer-before-migrating
format: 2
title: Name resolver refuses gateway answers once its signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Answers stop only if the signer's account takes real code, and the owner can install a new signer
  key at any time.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb10d4b9ede6850e5690beed30ec63c05c6faccb6'
  name: WildCardResolver
  code: verified
  code_url: https://etherscan.io/address/0xb10d4b9ede6850e5690beed30ec63c05c6faccb6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1d84ad46f1ec91b4bb3208f645ad2fa7abec19f8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new signer key with setSigners before any current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xb10d4b9ede6850e5690beed30ec63c05c6faccb6'
  file: contracts/L1Resolver.sol
  lines:
  - 206
  - 209
  has: address signer = ECDSA.recover(
  says: the gateway's answer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb10d4b9ede6850e5690beed30ec63c05c6faccb6'
  file: contracts/L1Resolver.sol
  lines:
  - 156
  - 158
  has: if (!versionable_signers[signers_version][signer]) {
  says: resolveWithProof reverts unless the recovered address is in the current signer set
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb10d4b9ede6850e5690beed30ec63c05c6faccb6'
  file: contracts/L1Resolver.sol
  lines:
  - 237
  - 243
  has: function setSigners(address[] memory _signers) public onlyOwner {
  says: the owner installs a new signer set by a direct call, which bumps the version and drops the old keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xb10d4b9ede6850e5690beed30ec63c05c6faccb6'
  fn: owner()(address)
  is: '0x1d84ad46f1ec91b4bb3208f645ad2fa7abec19f8'
  says: the owner that can call setSigners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x1d84ad46f1ec91b4bb3208f645ad2fa7abec19f8'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x1d84ad46f1ec91b4bb3208f645ad2fa7abec19f8'
  min: 306
  says: the owner has sent 306 transactions, so it is a live key
  for:
  - notes
- id: version
  storage: '0xb10d4b9ede6850e5690beed30ec63c05c6faccb6'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'signers_version is 1: the set installed at deployment has not been replaced'
  for:
  - notes
- id: ctor
  source: '0xb10d4b9ede6850e5690beed30ec63c05c6faccb6'
  file: contracts/L1Resolver.sol
  line: 96
  has: setSigners(_signers);
  says: the constructor installs the first signer set
  for:
  - notes
- id: installed
  logs: '0xb10d4b9ede6850e5690beed30ec63c05c6faccb6'
  topic: '0xaf1646002fe3d76b6c6626b35e84dff5c401d73bc4c00fbdeea2eb595b048a5f'
  from: 23947764
  to: 23947764
  has: ad51858c04335abe8d5584d98bbfad24a2066f95
  says: the deployment installed one signer key, 0xad51858c
  for:
  - what
- id: signercode
  code: '0xad51858c04335abe8d5584d98bbfad24a2066f95'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - what
- id: filpay
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x5b3e90c0b4bc4ea7bc19444e2015a6c8b3004e50305f9b519cceab25e3b03903'
  is: '0xf29100983e058b709f3d539b0c765937b804ac15'
  says: the ENS registry names another resolver for filpay.eth, this contract's root name
  for:
  - what
- id: rootflag
  storage: '0xb10d4b9ede6850e5690beed30ec63c05c6faccb6'
  slot: '0xc98688b6ad0e0592eb7cf380840ac644bfecf3770c69b58ffa5616e5211bfc71'
  is: '0x1'
  says: the contract stores filpay.eth as its root name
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
- who: r-b10d4b9e, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the card presents a resolver in use, but its own root name filpay.eth resolves through
    0xf29100983e058b709f3d539b0c765937b804ac15 at the block and no name read uses this one; the card should state
    this dormancy, or the row be judged as a retired copy (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The refuter''s objection is fixed: the card now says that the resolver''s own name uses another resolver'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof needs the installed signer; the live owner installs another; filpay.eth uses another resolver at the block: PQ-17, INFORMATIONAL."
  claims: "60e19313220939d0880704186751f774608ad417a53249ae7259964ae875a058"
related: []
---

## What happens

This ENS resolver takes answers from an off-chain gateway and accepts them only with its stored signer's ECDSA signature. If the signer's account takes real code, answers are refused; an EIP-7702 delegation keeps working. Its own name, filpay.eth, uses another resolver today.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xb10d4b9ede6850e5690beed30ec63c05c6faccb6#code) recovers the gateway's signature with ECDSA and reverts unless the signer is in the current set.
- [setSigners](https://etherscan.io/address/0xb10d4b9ede6850e5690beed30ec63c05c6faccb6#code) lets the [owner](https://etherscan.io/address/0x1d84ad46f1ec91b4bb3208f645ad2fa7abec19f8), an account without code, install a new signer set.

## Reviewer notes

### Mechanism

resolve (L1Resolver.sol, lines 109-119) reverts with OffchainLookup for names outside its root names, sending clients to the stored gateway URL. The client then calls resolveWithProof (lines 150-161), a view function: verify (lines 194-216) recovers the signature over the gateway's answer with OpenZeppelin ECDSA.recover, which calls ecrecover, and resolveWithProof reverts with InvalidSignature unless versionable_signers[signers_version][signer] is true. setSigners (lines 237-243, onlyOwner) increments signers_version and marks the new keys, so a call drops every old key at once. The constructor calls setSigners once (line 96); signers_version (slot 6) reads 1 at the block, so the set has not been replaced since deployment. The owner is an account without code with nonce 306. The deployment installed one signer key, 0xad51858c04335abe8d5584d98bbfad24a2066f95, an account without code at the block. No name in the ENS registry was ever set to this resolver (NewResolver logs, XATU, blocks 15,000,000 to 26,720,000).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verify and resolveWithProof have none (lines 150-161, 194-216).
- Ruled out: funds at stake: resolveWithProof is a view function and the contract holds no ETH or listed tokens; a refused answer only fails a name lookup.
- Ruled out: a break with nobody migrating: the recovery runs with all the gas of the call, at no fixed amount.
- Ruled out: a key replaceable only by its own holders: setSigners is a direct owner call, so the owner can rotate before or after a signer migrates.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
