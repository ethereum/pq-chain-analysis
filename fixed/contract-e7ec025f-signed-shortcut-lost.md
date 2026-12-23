---
id: contract-e7ec025f-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7ec025f3a2f4d3f8f32e428d05ea8c0808d0c7c'
  code: bytecode
  code_url: https://etherscan.io/address/0xe7ec025f3a2f4d3f8f32e428d05ea8c0808d0c7c#code
  proxy_of: '0x84efd7f0c7496063cdec354300003e0d9431fb71'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1958ebc02dd2deb00c60290c38720fec22242b65'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to use approve instead of permit; an EIP-7702 delegation keeps
  permit working.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xe7ec025f3a2f4d3f8f32e428d05ea8c0808d0c7c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000084efd7f0c7496063cdec354300003e0d9431fb71'
  says: the proxy's EIP-1967 implementation slot names 0x84efd7f0, whose code it runs
  for:
  - evidence-1
  - evidence-2
  - what
- id: initialized
  storage: '0xe7ec025f3a2f4d3f8f32e428d05ea8c0808d0c7c'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy's initializer has run (version 1), so the token is set up at this address
  for:
  - what
- id: permit-sel
  selector: '0x84efd7f0c7496063cdec354300003e0d9431fb71'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has permit
  for:
  - what
- id: approve-sel
  selector: '0x84efd7f0c7496063cdec354300003e0d9431fb71'
  fn: approve(address,uint256)
  says: the implementation has approve
  for:
  - what
- id: permit-entry
  bytecode: '0x84efd7f0c7496063cdec354300003e0d9431fb71'
  has: 5b834211156118bf
  says: permit's body (0x186f) starts with the deadline check, with no pause or role read before it
  for:
  - what
- id: nonce-use
  bytecode: '0x84efd7f0c7496063cdec354300003e0d9431fb71'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 permit typehash, with the owner's nonce
  for:
  - what
- id: ecrecover-call
  bytecode: '0x84efd7f0c7496063cdec354300003e0d9431fb71'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: recover-cmp
  bytecode: '0x84efd7f0c7496063cdec354300003e0d9431fb71'
  has: 6119568287878761251d565b9050896001600160a01b0316816001600160a01b0316146119b957
  says: permit recovers the signer and continues only if it equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x84efd7f0c7496063cdec354300003e0d9431fb71'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'a signer other than the owner reverts with ''ERC20Permit: invalid signature'''
  for:
  - evidence-1
  - what
- id: permit-approve
  bytecode: '0x84efd7f0c7496063cdec354300003e0d9431fb71'
  has: 5b6119c48a8a8a611eff565b505050
  says: after the signature matches, permit calls the shared _approve (0x1eff)
  for:
  - what
- id: approve-body
  bytecode: '0x84efd7f0c7496063cdec354300003e0d9431fb71'
  has: 5b5f33610b2b818585611eff56
  says: approve calls the same _approve with the caller as owner and no signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x84efd7f0c7496063cdec354300003e0d9431fb71'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0x84efd7f0c7496063cdec354300003e0d9431fb71'
  has: 0b135d3f
  absent: true
  says: nor its shifted form
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x84efd7f0c7496063cdec354300003e0d9431fb71'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - what
- id: approve-call
  call: '0xe7ec025f3a2f4d3f8f32e428d05ea8c0808d0c7c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: approve called through the proxy from a plain address succeeds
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
- who: r-e7ec025f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate, bytecode): this token proxy runs unverified
    code whose permit checks ECDSA only; approve succeeds by direct call. Live: the proxy is set up and the permit
    path has no guard beyond deadline and nonce. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show permit recovers via precompile 1 and requires the owner, no ERC-1271 selector, approve shares _approve (0x1eff), and approve through the proxy succeeds at the block."
  claims: "7288e4915f2ba00edaad31e5f11ab045a9f488cb1787f536e27209c8ab1fdc4e"
related: []
---

## What happens

This token sets allowances by approve or by a permit it checks only with ECDSA against the holder, never through ERC-1271. Permit is live: it checks only the deadline, the nonce and the signature. Holders whose accounts take real code lose permit and keep approve; EIP-7702 delegations keep permit.

## Evidence

- The [code this token runs](https://etherscan.io/address/0x84efd7f0c7496063cdec354300003e0d9431fb71#code) recovers the permit signer with ECDSA, requires the holder, and has no ERC-1271 selector.
- [This token](https://etherscan.io/address/0xe7ec025f3a2f4d3f8f32e428d05ea8c0808d0c7c#code) runs that code, and approve called from a plain address succeeds there.

## Reviewer notes

### Mechanism

The address is a transparent proxy; its EIP-1967 implementation slot names 0x84efd7f0, which has no verified source and was read from its runtime bytecode. Dispatcher: permit (0xd505accf) jumps to 0x186f. Permit reverts if the deadline has passed (first instruction block at 0x186f), builds the struct hash with the permit typehash and the owner's nonce, which 0x24c9 reads and increments (mapping slot 0x1c5), hashes it under EIP-712 (0x24f1), recovers the signer (0x251d, then 0x2aac: STATICCALL to precompile 1 with all remaining gas), and reverts with 'invalid signature' unless the recovered address equals the owner argument (0x196d). It then jumps to the shared _approve (0x1eff), which checks only that owner and spender are non-zero and writes the allowance mapping (slot 0x160). approve (0x095ea7b3) jumps to 0x0b1e, which calls the same _approve with CALLER as owner and no signature. Neither path reads a pause flag or a role. The proxy is initialized (slot 0), so permit runs through it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e, its shifted form 0x0b135d3f and the legacy 0x20c13b0b are all absent from the implementation's code.
- Ruled out: a fixed gas amount to the precompile: the recovery passes GAS to the STATICCALL (0x2b22).
- Ruled out: other recoveries: the implementation has one call into the recovery routine, inside permit; the bytes[] arguments of its vault functions are not recovered here.
- Ruled out: the implementation itself as the address in use: it is locked by its constructor and run by this proxy; its own row was removed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
