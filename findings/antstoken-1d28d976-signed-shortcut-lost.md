---
id: antstoken-1d28d976-signed-shortcut-lost
format: 2
title: AntsToken holders whose accounts take real code lose signed delegation
status: candidate
severity: INFORMATIONAL
justification: An account with real code loses the gasless delegation; sending the transaction itself still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6'
  name: AntsToken
  code: bytecode
  code_url: https://etherscan.io/address/0x1d28d97657e7ccbfd151b0b278f69cb8894509c6#code
  copies: 2
  family: e5c8b13fd18bcced37d5c21e0cc6a727
  admin: '0xecdf15558f9b065be82680b9823c1cba16bf337f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 66
impact: liveness
action: Tell holders whose accounts take real code to set their delegate by a direct call before they migrate.
evidence_level: bytecode
checks:
- id: signed-entry
  selector: '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has a delegateBySig entry point
  for:
  - evidence-1
  - what
- id: direct-entry
  selector: '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6'
  fn: delegate(address)
  says: the runtime code has a direct delegate(address) entry point
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6'
  has: 600060018288888860405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa
  says: the delegation is recovered by the ecrecover precompile with all gas forwarded
  for:
  - evidence-1
  - justification
  - what
- id: zero-signer
  bytecode: '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6'
  has: 600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415
  says: the recovered address is compared only with zero before it is used
  for:
  - justification
  - what
- id: nonce-slot
  bytecode: '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6'
  has: 600960008273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168152602001908152602001600020600081548092919060010191905055
  says: the nonce counter is read and bumped for the recovered address in slot 9
  for:
  - notes
- id: no-1271
  selector: '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 signature check is in the runtime code
  for:
  - evidence-1
  - what
- id: no-permit
  selector: '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: no EIP-2612 permit sits beside the delegation
  for:
  - notes
- id: sig-accepted
  call: '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6'
  data: '0xc3cda520000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c13a7b388228c1215b6a72187c3c474e497a68e5d2bb6bab88730549198dd29cd5c9e1559ab210545869f908d3c5ac2c7ce87ecc3a9bddd4812f057a9a4fbc4eb'
  is: 0x
  says: a delegation signature for the current nonce is accepted at the block
  for:
  - evidence-2
  - what
- id: nonce-keyed
  call: '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6'
  data: '0xc3cda520000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c02fcca781fe734d2161eb3933ade41a2af1e35014fad9fd4fe4a12331d8d6668776cda3b0c79d64f99767385998124efd67854806f2b0304ad0f1a3d913dc2de'
  is: 0x
  override:
    '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6':
      stateDiff:
        '0xcb8911fb82c2d10f6cf1d31d1e521ad3f4e3f42615f6ba67c454a9a2fdb9b6a7': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with the signer's stored nonce set to 1, its signature for nonce 1 is accepted
  for:
  - evidence-2
- id: nonce-moved
  call: '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6'
  data: '0xc3cda520000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c02fcca781fe734d2161eb3933ade41a2af1e35014fad9fd4fe4a12331d8d6668776cda3b0c79d64f99767385998124efd67854806f2b0304ad0f1a3d913dc2de'
  reverts_with: invalid nonce
  says: without that stored nonce the same signature for nonce 1 reverts
  for:
  - evidence-2
- id: expiry-guard
  call: '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6'
  data: '0xc3cda520000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b1415beda88819ad8cc07f4722daa8387157b2e71bdc3d8b4f5ffaea89f865e1e298333bd148316e9539ec8679a83d1942e22448dfd250e1d209cd43e4ccee12a'
  reverts_with: signature expired
  says: a signature whose expiry has passed is refused
  for:
  - notes
- id: direct-from-code
  call: '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6'
  from: '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6'
  is: 0x
  says: an account that has code can still set its delegate by a direct call
  data: '0x5c19a95c0000000000000000000000001111111111111111111111111111111111111111'
  for:
  - action
  - evidence-3
  - what
- id: has-code
  code: '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6'
  is: contract
  bytes: 12056
  says: the sender of that call is a contract with code
  for:
  - evidence-3
- id: name
  call: '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6'
  fn: name()(string)
  is: AntsToken
  says: the contract's name() answers AntsToken
  for:
  - name
- id: supply
  call: '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6'
  fn: totalSupply()(uint256)
  is: '15988125435483870967741753'
  says: the token has a live supply at the block
  for:
  - whose
- id: own-balance
  call: '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6'
  is: '0'
  says: the contract holds none of its own token
  for:
  - whose
- id: not-proxy
  storage: '0x1d28d97657e7ccbfd151b0b278f69cb8894509c6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty, so this address runs this code itself
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1d28d976, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AntsToken 0x1d28d976, unverified code read at the block: delegateBySig (0xc3cda520) recovers
    the signer with precompile 1 (all gas forwarded, the code''s only STATICCALL) and reverts on a zero recovery,
    and delegate(address) sets the same delegate by direct call; a delegation signature for the current nonce is
    accepted at the block and the same signature reverts after the nonce changes, so only the nonce and the per-signature
    expiry guard it, and the direct delegate was called from an account with code. PQ-19 migration notice, INFORMATIONAL
    rather than the study''s LOW: a holder whose account takes real code loses only the gasless form and keeps the
    direct call. The refuter re-read the recovery, the direct path and the guards and agreed with no objection.
    The code is unverified, so the card is a candidate at bytecode evidence. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover and reverts on a zero result, a nonce-0 delegation is accepted at the block, and delegate sets the same delegate by direct call."
  claims: "c1fcf725d32b33c0fc5228db32b1fa80e4580abac511d8530d6bac2f783f19ee"
related: []
---

## What happens

AntsToken records vote delegations. The signed form is live: a signature for the holder's current nonce is accepted. A holder can still set the delegate by sending the transaction itself. An account with real code loses the signed form; an EIP-7702 delegation still recovers.

## Evidence

- The runtime code has delegateBySig and delegate; delegateBySig recovers an EIP-712 Delegation with the ecrecover precompile, with no ERC-1271: [code](https://etherscan.io/address/0x1d28d97657e7ccbfd151b0b278f69cb8894509c6#code).
- A delegation signature for the current nonce is accepted at the block, and the same signature reverts once the stored nonce differs: [the contract](https://etherscan.io/address/0x1d28d97657e7ccbfd151b0b278f69cb8894509c6).
- Setting the delegate by a direct call succeeds from an account that has code: [the contract](https://etherscan.io/address/0x1d28d97657e7ccbfd151b0b278f69cb8894509c6).

## Reviewer notes

### Mechanism

delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32) (entry 0xc3cda520, body at 0x16ea) builds the EIP-712 domain from DOMAIN_TYPEHASH, keccak256("AntsToken"), the chain id and address(this), then the Delegation struct from DELEGATION_TYPEHASH, delegatee, nonce and expiry, hashes 0x1901 with both and calls precompile 1 with GAS, all gas forwarded and no fixed budget. It requires the recovered address to be non-zero (revert "invalid signature"), requires nonce == nonces[signatory]++ (slot 9, revert "invalid nonce") and block.timestamp <= expiry (revert "signature expired"), then _delegate(signatory, delegatee) writes delegates[signatory] (slot 6) and emits DelegateChanged. No ERC-1271 call and no call to the signer's code: the only STATICCALL in the runtime code is the ecrecover one. delegate(address) (entry 0x5c19a95c, body 0xe81) calls _delegate(msg.sender, delegatee), the same state change without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or other code-aware path for a signer with code: the isValidSignature selector is absent, and the whole runtime code has one STATICCALL, the ecrecover precompile (disassembly).
- Ruled out: a fixed gas amount on the recovery: the precompile call forwards all gas (GAS before STATICCALL), so the higher recovery cost under the change does not break it.
- Ruled out: an EIP-2612 permit beside the delegation: the permit selector is absent from the runtime code.
- Ruled out: a pause, a cap or an unset key on the signed path: the only guards are the signer's nonce and the signature's expiry, and a signature for the current nonce is accepted at the block.
- Ruled out: an upgrade: the EIP-1967 implementation slot is empty and this address runs this code itself.
- Ruled out: another party already holding a signature and acting on it: the signature is checked in the same call that uses it, so this is a notice, not a rated re-check.
- Ruled out: the dossier's replay list is empty: no transaction of this address was replayed, so nothing here rests on a replay.
- Ruled out: a second address running the same code (the study's family lists two): this card is this address's own, and every fact here is read at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
