---
id: recometforwarder-9123dfe6-signed-shortcut-lost
format: 2
title: Relayed calls stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a user moves its account to real code; that user can still call the market directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9123dfe6cf35f81d3368fe683aa311386abde4a1'
  name: RecometForwarder
  code: verified
  code_url: https://etherscan.io/address/0x9123dfe6cf35f81d3368fe683aa311386abde4a1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users whose accounts will take real code to call the market directly instead of signing relayed requests.
evidence_level: source
checks:
- id: recover
  source: '0x9123dfe6cf35f81d3368fe683aa311386abde4a1'
  file: '@openzeppelin/contracts-upgradeable/metatx/MinimalForwarderUpgradeable.sol'
  line: 43
  has: ).recover(signature);
  says: verify recovers the signer of the request's EIP-712 hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9123dfe6cf35f81d3368fe683aa311386abde4a1'
  file: '@openzeppelin/contracts-upgradeable/metatx/MinimalForwarderUpgradeable.sol'
  line: 44
  has: return _nonces[req.from] == req.nonce && signer == req.from;
  says: the recovered signer must be the request's from address, and the nonce must match
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0x9123dfe6cf35f81d3368fe683aa311386abde4a1'
  file: '@openzeppelin/contracts-upgradeable/metatx/MinimalForwarderUpgradeable.sol'
  line: 52
  has: 'require(verify(req, signature), "MinimalForwarder: signature does not match request");'
  says: execute's only gate before the call is verify
  for:
  - what
- id: nonce-bump
  source: '0x9123dfe6cf35f81d3368fe683aa311386abde4a1'
  file: '@openzeppelin/contracts-upgradeable/metatx/MinimalForwarderUpgradeable.sol'
  line: 53
  has: _nonces[req.from] = req.nonce + 1;
  says: the only state execute changes is the user's nonce
  for:
  - what
- id: ctor-init
  source: '0x9123dfe6cf35f81d3368fe683aa311386abde4a1'
  file: contracts/forwarder/RecometForwarder.sol
  line: 35
  has: __RecometForwarderBase_init(name, version);
  says: the constructor runs the initializer
  for:
  - notes
- id: initialized
  storage: '0x9123dfe6cf35f81d3368fe683aa311386abde4a1'
  slot: '0x0'
  is: 1
  says: the initialized flag is set and initializing is clear, so the initializer cannot run again
  for:
  - what
- id: code
  code: '0x9123dfe6cf35f81d3368fe683aa311386abde4a1'
  is: contract
  says: the forwarder's code is deployed at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x9123dfe6cf35f81d3368fe683aa311386abde4a1'
  has: 1626ba7e
  absent: true
  says: the runtime holds no ERC-1271 selector
  for:
  - notes
- id: market-trusts
  call: '0x2027d285a5f9a27ab0d7d9848a04b6b2dfb5effd'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0x9123dfe6cf35f81d3368fe683aa311386abde4a1'
  is: true
  says: the market trusts this forwarder at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: market-direct
  source: '0x2027d285a5f9a27ab0d7d9848a04b6b2dfb5effd'
  file: contracts/market/extensions/ERC2771Context.sol
  lines:
  - 35
  - 41
  has: return super._msgSender();
  says: the market takes the appended address only from its trusted forwarder, and msg.sender for any other caller
  for:
  - action
  - evidence-2
  - justification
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
- who: r-9123dfe6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this minimal forwarder relays a call only
    when the ECDSA signer matches the request''s from; the market it serves trusts it and accepts the same act by
    direct call. Live: no owner, pause or setter. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify recovers ECDSA and requires signer == req.from (MinimalForwarderUpgradeable.sol:43-44); market trusts it and uses msg.sender otherwise (ERC2771Context.sol:35-41)"
  claims: "d8ed58541ffcf430c5badff2546312a3dc6f08b3ed97cf9cc1fbb2eff1af412b"
related: []
---

## What happens

This forwarder relays a call when the user named in the request signs it with ECDSA. Nothing owns or pauses it, so the path is live. A user whose account takes real code can no longer sign; an EIP-7702 delegation still works. The market that trusts it still takes the user's direct calls.

## Evidence

- [verify](https://etherscan.io/address/0x9123dfe6cf35f81d3368fe683aa311386abde4a1#code) recovers the request's ECDSA signature and requires the signer to be the request's from address.
- [The market](https://etherscan.io/address/0x2027d285a5f9a27ab0d7d9848a04b6b2dfb5effd#code) trusts this forwarder and takes any other caller as itself, so a direct call does the same act.

## Reviewer notes

### Mechanism

execute (MinimalForwarderUpgradeable.sol, lines 47-71) requires verify, which hashes the ForwardRequest with EIP-712, recovers the signer with ECDSA (line 43, ecrecover at ECDSAUpgradeable.sol line 169) and requires signer == req.from and the stored nonce of req.from to equal req.nonce (line 44). It then bumps the nonce and calls req.to with req.from appended. A target using ERC-2771 takes the appended address as the sender when the caller is its trusted forwarder, and msg.sender otherwise. The constructor runs the only initializer (RecometForwarder.sol line 35), so it cannot run again. The contract has no owner, no pause and no setter; its only state is the per-user nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify recovers with ECDSA only, and the runtime has no ERC-1271 selector.
- Ruled out: a proxy: the address runs its own code, set up in its constructor; no address is known to run this code as an implementation.
- Ruled out: a re-run of the initializer: the initialized flag is set at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
