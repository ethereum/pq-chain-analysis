---
id: resolverforwarder-c33abee9-signed-shortcut-lost
format: 2
title: Domain owners whose accounts take real code lose gasless record updates
status: confirmed
severity: INFORMATIONAL
justification: A domain owner loses only the gasless path, and only by moving that account to real code; direct
  updates stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc33abee943be2a2da50708bab61f47d581ee450d'
  name: ResolverForwarder
  project: unstoppable-domains
  code: verified
  code_url: https://etherscan.io/address/0xc33abee943be2a2da50708bab61f47d581ee450d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell domain owners that gasless record updates stop once an account takes real code; direct calls and EIP-7702
  delegations keep working.
evidence_level: source
checks:
- id: author
  source: '0xc33abee943be2a2da50708bab61f47d581ee450d'
  file: contracts/metatx/ResolverForwarder.sol
  line: 1
  has: // @author Unstoppable Domains, Inc.
  says: the verified source names Unstoppable Domains, Inc. as the author
  for:
  - project
- id: execute
  source: '0xc33abee943be2a2da50708bab61f47d581ee450d'
  file: contracts/metatx/ResolverForwarder.sol
  lines:
  - 42
  - 46
  has: function execute(ForwardRequest calldata req, bytes calldata signature) external override returns (bytes
    memory)
  says: execute is external with no caller check and forwards the request to the domain's resolver
  for:
  - evidence-2
  - what
- id: append-sig
  source: '0xc33abee943be2a2da50708bab61f47d581ee450d'
  file: contracts/metatx/ResolverForwarder.sol
  line: 61
  has: routeData = abi.encodeWithSelector(selector, p1, signature);
  says: the forwarder appends the signature to the call it relays
  for:
  - evidence-2
- id: routes
  source: '0xc33abee943be2a2da50708bab61f47d581ee450d'
  file: contracts/metatx/ResolverForwarder.sol
  lines:
  - 22
  - 25
  has: _addRoute('set(string,string,uint256)', 'setFor(string,string,uint256,bytes)');
  says: the relayed calls mirror the resolver's set-style functions, which the owner can also call directly
  for:
  - evidence-2
- id: verify-fn
  source: '0xc33abee943be2a2da50708bab61f47d581ee450d'
  file: contracts/metatx/ResolverForwarder.sol
  lines:
  - 37
  - 40
  has: address target = _cnsRegistry.resolverOf(req.tokenId);
  says: verify checks the signature against the domain's own resolver
  for:
  - notes
- id: recover
  source: '0xc33abee943be2a2da50708bab61f47d581ee450d'
  file: contracts/metatx/BaseForwarder.sol
  line: 29
  has: return keccak256(abi.encodePacked(digest, target, nonce)).toEthSignedMessageHash().recover(signature);
  says: the signer is recovered with plain ECDSA from an Ethereum signed message
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match-from
  source: '0xc33abee943be2a2da50708bab61f47d581ee450d'
  file: contracts/metatx/BaseForwarder.sol
  lines:
  - 18
  - 20
  has: return nonce == req.nonce && signer == req.from;
  says: verify requires the recovered signer to be the owner named in the request, with the resolver's current nonce
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xc33abee943be2a2da50708bab61f47d581ee450d'
  has: 1626ba7e
  absent: true
  says: neither encoding of the final ERC-1271 isValidSignature selector is in the code
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xc33abee943be2a2da50708bab61f47d581ee450d'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector is not in the code either
  for:
  - evidence-1
- id: oz-zero
  source: '0xc33abee943be2a2da50708bab61f47d581ee450d'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 80
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: the ECDSA library verify uses reverts when the recovery returns no signer
  for:
  - notes
- id: wired-registry
  storage: '0xc33abee943be2a2da50708bab61f47d581ee450d'
  slot: '1'
  is: '0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe'
  says: the forwarder resolves domains in the .crypto registry it stores
  for:
  - what
- id: wired-resolver
  storage: '0xc33abee943be2a2da50708bab61f47d581ee450d'
  slot: '2'
  is: '0xb66dce2da6afaaa98f2013446dbcb0f4b0ab2842'
  says: a domain without a resolver falls back to this resolver
  for:
  - what
- id: route-installed
  storage: '0xc33abee943be2a2da50708bab61f47d581ee450d'
  slot: '0xdc138de224807be243ee38fe9e746cce5d437a256b87be90b80240e0811ad043'
  is: '0xc5974073'
  says: the route from set(string,string,uint256) to setFor(string,string,uint256,bytes) the constructor sets is
    in storage
  for:
  - what
- id: live-nonce
  call: '0xc33abee943be2a2da50708bab61f47d581ee450d'
  fn: nonceOf(uint256)(uint256)
  args:
  - '79355964165937877356185166474463227952673545481826123165086958057882045579605'
  is: 24
  says: the forwarder reads a live domain's nonce from its resolver at the block
  for:
  - what
- id: domain-resolver
  call: '0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe'
  fn: resolverOf(uint256)(address)
  args:
  - '79355964165937877356185166474463227952673545481826123165086958057882045579605'
  is: '0xA1cAc442Be6673C49f8E74FFC7c4fD746f3cBD0D'
  says: the tested domain resolves to the legacy resolver at the block, the call the forwarder would relay to
  for:
  - notes
- id: direct-set
  source: '0xb66dce2da6afaaa98f2013446dbcb0f4b0ab2842'
  file: Resolver.sol
  line: 1447
  has: function set(string calldata key, string calldata value, uint256 tokenId) external whenApprovedOrOwner(tokenId)
  says: the resolver's direct set writes a record from the caller's own approval, no signature
  for:
  - action
  - justification
  - what
- id: owner-check
  source: '0xb66dce2da6afaaa98f2013446dbcb0f4b0ab2842'
  file: Resolver.sol
  line: 1356
  has: require(_registry.isApprovedOrOwner(msg.sender, tokenId)
  says: the direct path checks the caller is the domain's owner or approved
  for:
  - action
  - justification
  - what
- id: for-validate
  source: '0xb66dce2da6afaaa98f2013446dbcb0f4b0ab2842'
  file: Resolver.sol
  line: 1190
  has: address signer = keccak256(abi.encodePacked(hash, address(this), nonce)).toEthSignedMessageHash().recover(signature);
  says: the resolver's setFor checks the same signature with plain ECDSA when the relayed call lands
  for:
  - notes
- id: last-tx
  tx: '0xb53a48f4297beb3800259b5b425f18d169e7abc268b31c53daeb68144f03bfb2'
  to: '0xc33abee943be2a2da50708bab61f47d581ee450d'
  ok: true
  says: the last relayed call on record, an execute of a signed setMany, succeeded at this forwarder
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c33abee9, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: UNS ResolverForwarder (Unstoppable Domains'' gasless record-update forwarder, dormant since 2022-03-31,
    0 transactions in 90 days, holds nothing): a domain owner relays a signed set/setMany through execute, which
    recovers the owner''s ECDSA signature, and the same record update is a direct call on the domain''s resolver
    (0xA1cAc442), which succeeds from the owner and reverts for a stranger. Kept as a PQ-19 migration notice, INFORMATIONAL:
    a domain owner whose account takes real code loses only the gasless path, direct updates stay open, and an EIP-7702
    delegation still recovers; the forwarder holds nothing and no signature is checked after the fact. Fix: tell
    domain owners gasless record updates stop once their account takes real code. No corrections: author and refuter
    agreed; the refuter re-ran 20 checks at the block, confirmed the cited 2022 transaction is the relayed setMany
    at block 14,496,136, confirmed PQ-19 over PQ-16 (the direct call exists), and measured the 2022 tx''s unused
    gas at about 44.8k of 214.9k, far above EIP-8151''s +3,100, so it would not have broken by itself.'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 19 checks re-ran ok; source shows plain ECDSA recover with req.from match (BaseForwarder.sol 29), open execute routing set/setMany to the domain's resolver (42-61), no ERC-1271 selectors, and the resolver's direct set needs only isApprovedOrOwner(msg.sender)"
  claims: "96388e2f57d54af89e796817318f22840a191166c062b7870adc1c50ddf914d8"
related: []
---

## What happens

Anyone can relay a domain owner's record update; the owner signs the request. Its last relayed call on record succeeded in March 2022; the wiring to the .crypto registry still works. An owner whose account takes real code loses the relayed path; a direct resolver call still works.

## Evidence

- [verify](https://etherscan.io/address/0xc33abee943be2a2da50708bab61f47d581ee450d#code) recovers the signer with plain ECDSA and requires it to equal the owner named in the request; the code holds no ERC-1271 selector.
- [execute](https://etherscan.io/address/0xc33abee943be2a2da50708bab61f47d581ee450d#code) is open to any caller and forwards the signed request to the domain's resolver with the signature appended.
- [Its last relayed call on record](https://etherscan.io/tx/0xb53a48f4297beb3800259b5b425f18d169e7abc268b31c53daeb68144f03bfb2), a signed setMany of a Bitcoin address, succeeded in March 2022.

## Reviewer notes

### Mechanism

verify resolves the domain's resolver from the .crypto registry and calls _verify: it reads the resolver's nonce through nonceOf, recovers the signer from keccak256(request calldata, resolver, nonce) as an Ethereum signed message with plain ECDSA, and requires the recovered address to equal req.from, the owner named in the request, with that nonce. execute has no caller check: it forwards the request to the domain's resolver with the signature appended, routing set to setFor and its siblings (setMany, reset, reconfigure), so a relayer pays the gas. The resolver then checks the same signature itself: its setFor calls _validate, which recovers with plain ECDSA and requires the .crypto registry's isApprovedOrOwner(signer, tokenId), while the direct set requires only isApprovedOrOwner(msg.sender) with no signature. Under EIP-8151 the recovery finds no signer when the owner's account holds real code: the forwarder's verify reverts (the OpenZeppelin recover it calls requires a non-zero signer) and the resolver's setFor reverts INVALID_SIGNATURE; an EIP-7702 delegation still recovers. Nothing else in the forwarder's code recovers a signature, and nothing can change its code. Blockscout lists four transactions to this address: the deployment in January 2022 and three execute calls, the last on 2022-03-31 (block 14,496,136), a signed setMany of a Bitcoin address for the domain's owner; the row's tables hold no call in the 90 days before the block either.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for the signer: neither encoding of the final isValidSignature selector nor the legacy one is in the forwarder's code, and its source recovers with plain ECDSA only; the resolver's _validate is the same.
- Ruled out: another recovery or a second path: the only recovery in the forwarder's source is _recover on verify's path; execute forwards without checking.
- Ruled out: a fixed gas amount at the recovery: the recovery is the Solidity ecrecover builtin, which forwards all gas, and execute forwards all its gas to the resolver, so no call is fixed below the new price.
- Ruled out: a break for everyone with nobody migrating: nothing in the code fails unless the owner's account itself has real code, and the dossier holds no trace or replay for this address (a row added in review).
- Ruled out: a detached or dead configuration: the storage at the block holds the .crypto registry, a live default resolver and the four routes, and the forwarder reads a live domain's nonce at the block.
- Ruled out: a copy in use elsewhere: the tool found no other address running this code, and this address's own relayed calls stopped in 2022.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
