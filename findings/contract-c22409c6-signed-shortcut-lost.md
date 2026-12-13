---
id: contract-c22409c6-signed-shortcut-lost
format: 2
title: FRUIT holders whose accounts take real code lose delegation by signature
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses delegateBySig; it can still call delegate
  itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc22409c6d24fe4eab01285548843307aa68602be'
  code: bytecode
  code_url: https://etherscan.io/address/0xc22409c6d24fe4eab01285548843307aa68602be#code
  proxy_of: '0xf78130551535fd325b1396c3e21e680a3765d0c0'
  copies: 5
  family: eb622a42624ac2c571e9515e6bffff92
  upgradeable: 'yes'
  admin: '0xea025fdb0b05761919d2aaa2103a5bfc43d681fa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to delegate votes by calling delegate directly, not by signature, once their accounts run real
  code.
evidence_level: bytecode
checks:
- id: symbol
  call: '0xc22409c6d24fe4eab01285548843307aa68602be'
  fn: symbol()(string)
  is: FRUIT
  says: the token's symbol is FRUIT
  for:
  - what
- id: proxy
  storage: '0xc22409c6d24fe4eab01285548843307aa68602be'
  slot: '0x10'
  is: '0x000000000000000000000000f78130551535fd325b1396c3e21e680a3765d0c0'
  says: slot 16 holds the implementation the delegator forwards calls to
  for:
  - evidence-1
  - proxy_of
  - name
  - what
- id: impl-call
  call: '0xc22409c6d24fe4eab01285548843307aa68602be'
  fn: implementation()(address)
  is: '0xf78130551535fd325b1396c3e21e680a3765d0c0'
  says: the token reports this implementation
  for:
  - proxy_of
- id: setimpl
  bytecode: '0xc22409c6d24fe4eab01285548843307aa68602be'
  has: 5f736574496d706c656d656e746174696f6e3a2043616c6c6572206d75737420626520676f76
  says: the delegator's _setImplementation is restricted to gov
  for:
  - admin
  - upgradeable
- id: gov
  call: '0xc22409c6d24fe4eab01285548843307aa68602be'
  fn: gov()(address)
  is: '0xea025fdb0b05761919d2aaa2103a5bfc43d681fa'
  says: gov, who can set the implementation, at the block
  for:
  - admin
  - upgradeable
- id: sel-sig
  selector: '0xc22409c6d24fe4eab01285548843307aa68602be'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token exposes delegateBySig
  for:
  - what
- id: sel-del
  selector: '0xc22409c6d24fe4eab01285548843307aa68602be'
  fn: delegate(address)
  says: the token exposes delegate
  for:
  - what
- id: recover
  bytecode: '0xf78130551535fd325b1396c3e21e680a3765d0c0'
  has: 7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe08301929081900390910190855afa
  says: the implementation calls the recovery precompile with all remaining gas
  for:
  - justification
  - what
- id: invalid
  call: '0xc22409c6d24fe4eab01285548843307aa68602be'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '0'
  - '0x1234567812345678123456781234567812345678123456781234567812345678'
  - '0x1234567812345678123456781234567812345678123456781234567812345678'
  reverts_with: 'YAM::delegateBySig: invalid signature'
  says: a signature that recovers no address is rejected by delegateBySig
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xf78130551535fd325b1396c3e21e680a3765d0c0'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a holder's code through ERC-1271
  for:
  - what
- id: direct
  call: '0xc22409c6d24fe4eab01285548843307aa68602be'
  data: '0x5c19a95c0000000000000000000000002222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a holder can delegate by a direct call to delegate, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-c22409c6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; FRUIT YAM-style proxy delegateBySig is ECDSA only, delegate direct;
    no permit. Bytecode, candidate; proxy_of, upgradeable and admin backed by checks. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode delegateBySig reverts on invalid recovery, delegate direct succeeds; proxy facts backed by checks"
  claims: "e7759c93b33aba26675a45fa9e820839583703d4eb88fe9847452cccc8b82a80"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the slot-16 delegator's all-gas ECDSA delegateBySig with its live invalid-signature revert, the direct delegate and the blank name backed by the slot read are checked"
  claims: "e233acf7a53b288667ff0bb83126555ebf2cbd33e0e6a6661321bd169b507fdf"
related: []
---

## What happens

This FRUIT token lets a holder delegate its votes by an ECDSA-signed message or by calling delegate directly. A holder whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working.

## Evidence

- The [token's code](https://etherscan.io/address/0xc22409c6d24fe4eab01285548843307aa68602be#code) runs delegateBySig, which rejects a signature that recovers no address, and a direct delegate.

## Reviewer notes

### Mechanism

The address is a YAM-style delegator: storage slot 16 holds the implementation 0xf78130551535fd325b1396c3e21e680a3765d0c0, and each function, delegateBySig and delegate included, is forwarded to it by DELEGATECALL; _setImplementation is callable by gov only (0xea025fdb..., a contract with a timelock interface). The implementation's delegateBySig builds the EIP-712 Delegation digest, calls the ecrecover precompile with all remaining gas, reverts 'YAM::delegateBySig: invalid signature' when it gets the zero address, then checks the signer's nonce and the expiry and delegates the signer's votes. delegate(address) delegates msg.sender's votes with no signature. Under EIP-8151 a holder with real code recovers nothing, so its signature hits the invalid-signature revert. Symbol FRUIT, 18 decimals, total supply 5,000,000 FRUIT at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither the proxy nor the implementation contains selector 0x1626ba7e.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile passes GAS, all remaining gas.
- Ruled out: a closed path: delegateBySig is callable at the block (a signature that recovers nothing reaches the signer check and reverts there).
- Ruled out: an unused implementation: this address is the proxy holding state (5,000,000 FRUIT supply), not the implementation; the study counts 5 addresses running the YAMDelegate code, which the dossier does not list.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
