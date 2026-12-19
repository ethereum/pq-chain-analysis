---
id: stealthnameresolver-9556d898-rotate-signer-before-migrating
format: 2
title: 'StealthNameResolver: replace the gateway signer before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a listed signer's account takes real code, and the owner can add another signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9556d898d410c0c8c162aee69ed49ff53d20693e'
  name: StealthNameResolver
  project: ephemeral
  code: verified
  code_url: https://etherscan.io/address/0x9556d898d410c0c8c162aee69ed49ff53d20693e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new gateway signer with setGatewaySigner, and remove the old one, before the current signer's account
  moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9556d898d410c0c8c162aee69ed49ff53d20693e'
  file: contracts/names/StealthNameResolver.sol
  line: 50
  has: address signer = ECDSA.recover(digest, sig);
  says: resolveWithProof recovers the signer of the gateway's answer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9556d898d410c0c8c162aee69ed49ff53d20693e'
  file: contracts/names/StealthNameResolver.sol
  line: 51
  has: if (!registry.isGatewaySigner(signer)) revert UntrustedSigner(signer);
  says: resolveWithProof reverts unless the registry lists the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: serves
  source: '0x9556d898d410c0c8c162aee69ed49ff53d20693e'
  file: contracts/names/StealthNameResolver.sol
  line: 15
  has: '`*.ephmrl.eth`'
  says: the resolver is written for names under ephmrl.eth
  for:
  - what
- id: oz-ecrecover
  source: '0x9556d898d410c0c8c162aee69ed49ff53d20693e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls ecrecover with no fixed gas amount
  for:
  - what
- id: oz-zero
  source: '0x9556d898d410c0c8c162aee69ed49ff53d20693e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 191
  - 193
  has: if (signer == address(0)) {
  says: a zero recovery is an invalid signature, on which recover reverts
  for:
  - what
- id: no-1271
  bytecode: '0x9556d898d410c0c8c162aee69ed49ff53d20693e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9556d898d410c0c8c162aee69ed49ff53d20693e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: registry
  call: '0x9556d898d410c0c8c162aee69ed49ff53d20693e'
  fn: registry()(address)
  is: '0x1b65d46f5c4fdbd7c0f7b97e76ea655199942e1d'
  says: the resolver asks registry 0x1b65…e1d
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9556d898d410c0c8c162aee69ed49ff53d20693e'
  file: contracts/names/StealthNameRegistry.sol
  lines:
  - 94
  - 98
  has: function setGatewaySigner(address signer, bool allowed) external onlyOwner {
  says: setGatewaySigner, owner only, marks or unmarks a gateway signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x1b65d46f5c4fdbd7c0f7b97e76ea655199942e1d'
  fn: owner()(address)
  is: '0x6df6af852b01a346704a502e799c2b909c40e7e0'
  says: the registry's owner is 0x6df6…e7e0
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
- id: owner-eoa
  code: '0x6df6af852b01a346704a502e799c2b909c40e7e0'
  is: empty
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
- id: owner-nonce
  nonce: '0x6df6af852b01a346704a502e799c2b909c40e7e0'
  is: 47
  says: the owner's key has sent 47 transactions
  for:
  - justification
- id: is-signer
  call: '0x1b65d46f5c4fdbd7c0f7b97e76ea655199942e1d'
  fn: isGatewaySigner(address)(bool)
  args:
  - '0x6df6af852b01a346704a502e799c2b909c40e7e0'
  is: 'true'
  says: the registry lists 0x6df6…e7e0 as a gateway signer
  for:
  - action
  - evidence-3
- id: signer-set
  logs: '0x1b65d46f5c4fdbd7c0f7b97e76ea655199942e1d'
  topic: '0x18d0fb510b0011277ca33fdd76c55f8b37f632275df801a216d201ff2892d0ad'
  from: 26330323
  to: 26330323
  has: 6df6af852b01a346704a502e799c2b909c40e7e0
  says: the registry marked 0x6df6…e7e0 a gateway signer at block 26,330,323
  for:
  - evidence-3
- id: ens-resolver
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x659b3ffe612ccc582cf159b5faaec9d7a1d23aa42b43a4a62a9408fbe9e8d536'
  is: '0xf29100983e058b709f3d539b0c765937b804ac15'
  says: the ENS registry gives ephmrl.eth another resolver, 0xf291…ac15
  for:
  - what
- id: ens-owner
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0x659b3ffe612ccc582cf159b5faaec9d7a1d23aa42b43a4a62a9408fbe9e8d536'
  is: '0x352dcc61b13996af6bfbd47e891f32175af4f355'
  says: the owner of ephmrl.eth in the ENS registry is 0x352d…f355
  for:
  - notes
- id: ens-owner-eoa
  code: '0x352dcc61b13996af6bfbd47e891f32175af4f355'
  is: empty
  says: the name's owner is an account without code, so it can set the resolver itself
  for:
  - notes
- id: team
  source: '0x9556d898d410c0c8c162aee69ed49ff53d20693e'
  file: contracts/names/StealthNameResolver.sol
  line: 3
  has: ephemeral — the private receive layer for Ethereum
  says: the verified source names the team ephemeral
  for:
  - project
- id: team-web
  call: '0x9556d898d410c0c8c162aee69ed49ff53d20693e'
  fn: web()(string)
  is: https://ephemeral.money/
  says: the contract names its team's site, ephemeral.money
  for:
  - project
- id: view
  source: '0x9556d898d410c0c8c162aee69ed49ff53d20693e'
  file: contracts/names/StealthNameResolver.sol
  line: 45
  has: view
  says: resolveWithProof is a view function
  for:
  - notes
- id: urls
  call: '0x1b65d46f5c4fdbd7c0f7b97e76ea655199942e1d'
  fn: gatewayUrls()(string[])
  is:
  - https://gateway.ephemeral.money/{sender}/{data}.json
  says: the registry lists one gateway URL, on gateway.ephemeral.money
  for:
  - notes
- id: lookup
  source: '0x9556d898d410c0c8c162aee69ed49ff53d20693e'
  file: contracts/names/StealthNameResolver.sol
  lines:
  - 34
  - 39
  has: registry.gatewayUrls()
  says: resolve always reverts with OffchainLookup carrying the registry's gateway URLs
  for:
  - notes
- id: callback
  source: '0x9556d898d410c0c8c162aee69ed49ff53d20693e'
  file: contracts/names/StealthNameResolver.sol
  lines:
  - 43
  - 54
  has: function resolveWithProof(bytes calldata response, bytes calldata extraData)
  says: resolveWithProof is the callback that takes the gateway's signed answer
  for:
  - notes
- id: immutable
  source: '0x9556d898d410c0c8c162aee69ed49ff53d20693e'
  file: contracts/names/StealthNameResolver.sol
  line: 23
  has: StealthNameRegistry public immutable registry;
  says: the registry address is immutable
  for:
  - notes
- id: ctor
  source: '0x9556d898d410c0c8c162aee69ed49ff53d20693e'
  file: contracts/names/StealthNameResolver.sol
  lines:
  - 29
  - 31
  has: registry = StealthNameRegistry(registry_);
  says: the constructor sets the registry
  for:
  - notes
- id: own-code
  source: '0x9556d898d410c0c8c162aee69ed49ff53d20693e'
  file: contracts/names/StealthNameResolver.sol
  line: 19
  has: contract StealthNameResolver is IExtendedResolver, ERC165 {
  says: the verified code is the resolver itself, not a proxy
  for:
  - notes
- id: set-urls
  source: '0x9556d898d410c0c8c162aee69ed49ff53d20693e'
  file: contracts/names/StealthNameRegistry.sol
  lines:
  - 100
  - 106
  has: function setGatewayUrls(string[] calldata urls) external onlyOwner {
  says: the registry's owner can replace the gateway URLs
  for:
  - notes
- id: signer-map
  source: '0x9556d898d410c0c8c162aee69ed49ff53d20693e'
  file: contracts/names/StealthNameRegistry.sol
  line: 26
  has: mapping(address signer => bool) public isGatewaySigner;
  says: the registry keeps its gateway signers in a mapping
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
- who: r-9556d898, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StealthNameResolver 0x9556d898: resolveWithProof recovers the gateway answer''s signer with OZ
    ECDSA.recover (reverts on zero recovery) and reverts with UntrustedSigner unless registry 0x1b65…e1d isGatewaySigner
    lists it; no ERC-1271 selector in the code. Under EIP-8151 a signer with code recovers nothing, so its answers
    are refused. Registry owner 0x6df6…e7e0 (no code, nonce 47 at block 26,438,999) can add or remove signers with
    setGatewaySigner; 0x6df6…e7e0 was added as a gateway signer at block 26,330,323 and is listed at block 26,438,999.
    Dormant: ENS gives ephmrl.eth resolver 0xf291…ac15; the name''s owner 0x352d…f355 (no code) can point it here.
    resolveWithProof is a view and holds no funds. Rating INFORMATIONAL, liveness, PQ-17 rotate-signer-before-migrating,
    confirmed. A refuter objected; the author corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm ECDSA-only gateway answers, owner-controlled signer rotation, and dormant ENS routing that a live owner can restore; no duplicate is filed."
  claims: "e50e5d2267fcb602fdd5de2e0c1ac0d00bf8c27cfa64f5286db74e5d38a55d26"
related: []
---

## What happens

StealthNameResolver accepts a gateway's signed name answer only from a signer its registry lists, recovered with ECDSA. If that signer's account takes real code, its answers are refused; an EIP-7702 delegation keeps working. It is dormant: ephmrl.eth uses another resolver.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x9556d898d410c0c8c162aee69ed49ff53d20693e#code) recovers the signer with ECDSA and reverts unless the registry lists it; it never asks that account.
- [setGatewaySigner](https://etherscan.io/address/0x9556d898d410c0c8c162aee69ed49ff53d20693e#code) adds or removes a signer; only the registry's owner can call it.
- [0x6df6…e7e0](https://etherscan.io/address/0x6df6af852b01a346704a502e799c2b909c40e7e0), an account without code, owns the registry and was added as a gateway signer at block 26,330,323 and is listed at the block.

## Reviewer notes

### Mechanism

resolve (StealthNameResolver.sol, lines 34-39) always reverts with OffchainLookup and the registry's gateway URLs (one, on gateway.ephemeral.money, at the block). The client then calls resolveWithProof (lines 43-54) with the gateway's signed answer. It recovers the signer with ECDSA.recover (line 50), which calls ecrecover with all remaining gas (ECDSA.sol, line 190) and reverts on a zero result (lines 191-193); line 51 reverts with UntrustedSigner unless the registry's isGatewaySigner marks the address. Neither isValidSignature selector is in the code. Under EIP-8151 a signer with real code recovers nothing, so resolveWithProof reverts and its answers are refused. The registry (0x1b65…e1d, an immutable set at construction) lets its owner add or remove signers with setGatewaySigner (StealthNameRegistry.sol, lines 94-98). The owner is 0x6df6…e7e0, an account without code with 47 transactions, and the registry marked it a gateway signer at block 26,330,323 and lists it at the block. In the ENS registry, ephmrl.eth (the names the source serves) uses resolver 0xf291…ac15 at the block, so no lookup of that name reaches this resolver; the name's owner, 0x352d…f355, an account without code, can point it here. resolveWithProof is a view (line 45): it changes no state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: neither isValidSignature selector is in the code; resolveWithProof has no such branch.
- Ruled out: a failure with nobody migrating: ecrecover gets no fixed gas amount (ECDSA.sol, line 190).
- Ruled out: unused implementation code: this contract's own verified code runs resolve and resolveWithProof, and its constructor set the registry; the registry has an owner and a gateway signer.
- Ruled out: a closed path: the ENS name's owner can point ephmrl.eth at this resolver, and the registry owner can change the signers and URLs.
- Ruled out: a direct path: an answer comes only through a signed gateway response; there is no direct call that returns a name's address.
- Ruled out: other signers: the registry's signer list is a mapping; only 0x6df6…e7e0 was read, so other listed signers are not claimed either way.
- Ruled out: copies: the dossier names none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
