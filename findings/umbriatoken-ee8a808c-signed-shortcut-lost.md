---
id: umbriatoken-ee8a808c-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose signed vote delegation
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; the holder can still delegate by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee8a808c478d14aec57f874351177d80d02ce454'
  name: UmbriaToken
  code: bytecode
  code_url: https://etherscan.io/address/0xee8a808c478d14aec57f874351177d80d02ce454#code
  copies: 2
  family: 9a8be55155c54604c67052a2ddddb155
  upgradeable: 'no'
  admin: '0x070f038b0b3bf829354809417628f5e02c1db5fa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders whose accounts take real code to call delegate directly instead of signing delegateBySig.
evidence_level: bytecode
checks:
- id: code
  code: '0xee8a808c478d14aec57f874351177d80d02ce454'
  is: contract
  bytes: 7134
  says: the address holds the 7,134-byte runtime code read here
  for:
  - notes
- id: sel-bysig
  selector: '0xee8a808c478d14aec57f874351177d80d02ce454'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches delegateBySig
  for:
  - what
- id: twin
  selector: '0xee8a808c478d14aec57f874351177d80d02ce454'
  fn: delegate(address)
  says: the code dispatches delegate, the direct twin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: typehash
  bytecode: '0xee8a808c478d14aec57f874351177d80d02ce454'
  has: e48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf
  says: the signed message is the Compound Delegation(delegatee,nonce,expiry) typehash
  for:
  - what
- id: recover
  bytecode: '0xee8a808c478d14aec57f874351177d80d02ce454'
  has: 855afa
  says: the recovery is a STATICCALL that forwards all gas (DUP6 GAS STATICCALL at 0xe73)
  for:
  - evidence-1
  - justification
  - what
- id: sig-check
  bytecode: '0xee8a808c478d14aec57f874351177d80d02ce454'
  has: 554d425249413a3a64656c656761746542795369673a20696e76616c6964207369676e6174757265
  says: 'a zero recovered address reverts with UMBRIA::delegateBySig: invalid signature'
  for:
  - evidence-1
  - justification
  - what
- id: nonce-check
  bytecode: '0xee8a808c478d14aec57f874351177d80d02ce454'
  has: '6009602052604090208054600181019091558914'
  says: nonces[signatory] (mapping slot 9) is incremented and its old value must equal the nonce argument
  for:
  - what
- id: expiry-check
  bytecode: '0xee8a808c478d14aec57f874351177d80d02ce454'
  has: 554d425249413a3a64656c656761746542795369673a207369676e61747572652065787069726564
  says: 'a signature past its expiry reverts with UMBRIA::delegateBySig: signature expired'
  for:
  - what
- id: bysig-body
  bytecode: '0xee8a808c478d14aec57f874351177d80d02ce454'
  has: 5b610f9d818b6116c656
  says: delegateBySig ends by jumping to the internal delegate step at 0x16c6 with the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: twin-body
  bytecode: '0xee8a808c478d14aec57f874351177d80d02ce454'
  has: 5b61086533826116c656
  says: delegate jumps to the same step at 0x16c6 with CALLER
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xee8a808c478d14aec57f874351177d80d02ce454'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xee8a808c478d14aec57f874351177d80d02ce454'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is not in the code either
  for:
  - evidence-1
  - what
- id: no-pause
  selector: '0xee8a808c478d14aec57f874351177d80d02ce454'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-paused
  selector: '0xee8a808c478d14aec57f874351177d80d02ce454'
  fn: paused()
  absent: true
  says: the code has no paused flag getter
  for:
  - what
- id: supply
  call: '0xee8a808c478d14aec57f874351177d80d02ce454'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000
  says: 10 million tokens (18 decimals) exist at this address, so it was set up and used on its own
  for:
  - what
- id: name
  call: '0xee8a808c478d14aec57f874351177d80d02ce454'
  fn: name()(string)
  is: UmbriaToken
  says: the token names itself UmbriaToken
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ee8a808c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): Token holders whose accounts take real
    code lose signed vote delegation. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks show delegateBySig and delegate both jump to the 0x16c6 delegate step (signer vs CALLER), ECDSA via all-gas STATICCALL, no ERC-1271 or pause selector; no other card for this address"
  claims: "607c755a0b5dbf167c3866ad672126eba6ecf4b90aa7ccb643c68bb1622a5f49"
related: []
---

## What happens

This token lets a holder delegate its votes by signing a message that anyone can submit, or by calling delegate itself. A holder whose account takes real code loses the signed path; the direct call still works, and an EIP-7702 delegation keeps both. The signed path is live: it has no pause.

## Evidence

- [The code](https://etherscan.io/address/0xee8a808c478d14aec57f874351177d80d02ce454#code) recovers the delegateBySig signer with ecrecover and rejects a zero result; it never asks the signer's account.
- [delegate](https://etherscan.io/address/0xee8a808c478d14aec57f874351177d80d02ce454#code) moves the caller's votes through the same internal step that delegateBySig uses for the signer.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. delegateBySig (0xc3cda520, entry 0x4ea, body 0xce0) builds an EIP-712 digest from the stored name, chainid and the contract address with the Delegation(address delegatee,uint256 nonce,uint256 expiry) typehash, recovers it with a STATICCALL to 0x01 with all gas (0xe75), and reverts with 'invalid signature' when the result is zero. It then increments nonces[signatory] (mapping slot 9) and requires the old value to equal the nonce argument, requires block.timestamp <= expiry, and jumps to the internal delegate step at 0x16c6 with (signatory, delegatee). delegate(address) (0x5c19a95c, body 0x85b) jumps to the same 0x16c6 with (msg.sender, delegatee). No owner flag, pause or cap is read on the path between 0xce0 and 0xf9d.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with real code: neither 0x1626ba7e nor its shifted form 0x0b135d3f is in the code, and the only external call is the STATICCALL to the precompile.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL forwards GAS.
- Ruled out: a permit: the dispatcher has no permit selector, so no token allowance depends on a signature.

### Questions

- Which verified source matches this code: the study lists one verified code in its family, but this address has no verified source at Blockscout or Sourcify.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
