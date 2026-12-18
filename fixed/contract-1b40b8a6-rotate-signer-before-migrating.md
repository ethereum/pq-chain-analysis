---
id: contract-1b40b8a6-rotate-signer-before-migrating
format: 2
title: Signed messages stop if the signer moves to real code without ERC-1271
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code without ERC-1271; the admin can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b40b8a6a253739c7659d6c94410f73302da5d95'
  code: bytecode
  code_url: https://etherscan.io/address/0x1b40b8a6a253739c7659d6c94410f73302da5d95#code
  proxy_of: '0x3910c88afb8bcf52a2a7d17d4bb1e3eecad2cf33'
  copies: 2
  family: d572488a9880f26769a909cad3697a1d
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Before a signer's account moves to real code, replace the key with the signer setter or make sure its new
  code answers ERC-1271.
evidence_level: bytecode
checks:
- id: slot-unset
  storage: '0x1b40b8a6a253739c7659d6c94410f73302da5d95'
  slot: '0x105'
  is: '0x0'
  says: the stored signer slot of the proxy is zero at the block
  for:
  - what
- id: signed-fn-reverts
  call: '0x1b40b8a6a253739c7659d6c94410f73302da5d95'
  data: '0x10426ae90000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x183f469a'
  says: the signed function reverts with the signer-unset error at the block
  for:
  - what
- id: signer-load
  bytecode: '0x3910c88afb8bcf52a2a7d17d4bb1e3eecad2cf33'
  has: 6105da848261237f565b6101055490936001600160a01b039091169283156108a157
  says: the signed function loads slot 0x105 as an address and jumps to 0x08a1 when it is zero
  for:
  - evidence-1
  - what
- id: unset-revert
  bytecode: '0x3910c88afb8bcf52a2a7d17d4bb1e3eecad2cf33'
  has: 5b630c1fa34d60e11b60005260046000fd
  says: 0x08a1 reverts with error 0x183f469a
  for:
  - what
- id: erc1271-fallback
  bytecode: '0x3910c88afb8bcf52a2a7d17d4bb1e3eecad2cf33'
  has: 5b906138a28382614cb4565b600581959295101561130a57159384613950575b5083156138c4575b50505090565b60009350906136876138fd8594936040519283916020830195630b135d3f60e11b87
  says: the signature check runs ecrecover first and calls isValidSignature (0x1626ba7e) on the signer only when
    that does not match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare-stored
  bytecode: '0x3910c88afb8bcf52a2a7d17d4bb1e3eecad2cf33'
  has: 5b6001600160a01b038481169116149350386138b656
  says: the recovered address is compared with the signer passed in, which is the slot-0x105 address
  for:
  - evidence-1
  - what
- id: facet-slot
  storage: '0x1b40b8a6a253739c7659d6c94410f73302da5d95'
  slot: '0x104'
  is: '0x8bd8461441e7848629a6cf7ed0e0daea666717ee'
  says: the facet the implementation delegates the setter to is 0x8bd84614
  for:
  - what
- id: facet-sstore
  bytecode: '0x8bd8461441e7848629a6cf7ed0e0daea666717ee'
  has: 35600080a36001600160a01b0319161761010555
  says: the facet's setter writes the new signer address to slot 0x105
  for:
  - action
  - what
- id: facet-guard
  bytecode: '0x8bd8461441e7848629a6cf7ed0e0daea666717ee'
  has: 61010154604051632474521560e21b8152600060
  says: the setter asks the role contract in slot 0x101 hasRole(0x00, caller)
  for:
  - what
- id: setter-admin
  call: '0x1b40b8a6a253739c7659d6c94410f73302da5d95'
  data: '0x0f8867dd0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd0f6c33de5ab51301845b75835a1ae0d9f6ad294'
  is: 0x
  says: the admin role holder can set a new signer at the block
  for:
  - action
  - justification
  - what
- id: setter-others
  call: '0x1b40b8a6a253739c7659d6c94410f73302da5d95'
  data: '0x0f8867dd0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000abc'
  reverts_with: '0x1d4231d8'
  says: another caller cannot set the signer
  for:
  - what
- id: admin-role
  call: '0xf6ea1e12f61f942564876cdc3c1e0f6191332f7e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd0f6c33de5ab51301845b75835a1ae0d9f6ad294'
  is: true
  says: 0xd0f6c33d holds the admin role on the role contract the setter asks
  for:
  - justification
  - what
- id: admin-live
  nonce: '0xd0f6c33de5ab51301845b75835a1ae0d9f6ad294'
  min: 4165
  says: the admin role holder has sent 4,165 transactions
  for:
  - what
- id: admin-delegation
  code: '0xd0f6c33de5ab51301845b75835a1ae0d9f6ad294'
  is: delegation
  says: the admin role holder holds an EIP-7702 delegation, not real code
  for:
  - what
- id: facet-no-1271
  bytecode: '0x8bd8461441e7848629a6cf7ed0e0daea666717ee'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  absent: true
  says: the admin facet has no ECDSA s-bound constant
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-1b40b8a6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17 dormant notice. Stored signer slot 0x105 unset, settable by a live
    admin; check is ECDSA first, then ERC-1271. First author''s not-affected was redone (LESSONS reader-27, reader-57
    rule); bytecode evidence, candidate. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode loads slot 0x105, ecrecover first then ERC-1271 on mismatch; state stated: key unset (dormant), admin role holder can set it via facet setter"
  claims: "ff44667d5cd060e36a886120510c798b2ce66eae003728d62c1272c1bf7afb66"
related: []
---

## What happens

It accepts a signed message from one key it stores; no key is set at the block, so that path is dormant. An admin can set one. A signer whose account then takes real code counts only if that code answers ERC-1271; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation code](https://etherscan.io/address/0x3910c88afb8bcf52a2a7d17d4bb1e3eecad2cf33#code) checks the stored key with ecrecover first and asks it through ERC-1271 only when that fails.

## Reviewer notes

### Mechanism

Proxy 0x1b40b8a6 (EIP-1967) runs unverified implementation 0x3910c88a. Selector 0x10426ae9 (entry 0x055a) loads slot 0x105 at 0x05db, reverts with 0x183f469a when it is zero (0x05ee -> 0x08a1), builds an EIP-712 digest and calls 0x3897. 0x3897 is the OpenZeppelin 4.x/5.0 shape of SignatureChecker.isValidSignatureNow (ECDSA first, no code-size branch): tryRecover (0x4cb4 -> 0x50c9, ecrecover at 0x5117 with all gas), compare with the slot-0x105 address (0x3950), and only on a mismatch STATICCALL isValidSignature(bytes32,bytes) (0x1626ba7e) on that address (0x38c4-0x3901). Under EIP-8151 a signer with real code recovers nothing, so its signature counts only through ERC-1271. Selector 0x0f8867dd in the implementation (0x0373 -> 0x03dd -> 0x03ad) delegatecalls the facet in slot 0x104 (0x8bd84614); the facet (0x16b3) checks hasRole(0x00, msg.sender) on the role contract in slot 0x101 (0xf6ea1e12, at 0x1bb2), then writes the new signer to slot 0x105 (0x1719). 0xd0f6c33d holds that role at the block, has sent 4,165 transactions and holds an EIP-7702 delegation; an eth_call from it to the setter succeeds, from another address it reverts with 0x1d4231d8.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path that makes this not affected: the check tries ECDSA first and asks ERC-1271 only after a mismatch (bytes 0x3897-0x3966), so a signer whose new code does not answer ERC-1271 stops counting; this is the 4.x/5.0 library shape, not 5.1's code-size branch.
- Ruled out: a path closed for good: the key is unset at the block, but the setter 0x0f8867dd works for the live admin role holder 0xd0f6c33d (setter-admin), so the path is dormant, not closed.
- Ruled out: the cancel-by-signature function 0x86156e56 checks the signer named in the message, not a stored key, with the same fallback; it is another root issue and not this card.
- Ruled out: the admin facet 0x8bd8461441e7848629a6cf7ed0e0daea666717ee holds no ECDSA s-bound constant (facet-no-1271), so no recovery runs there.
- Ruled out: a fixed gas amount: the ecrecover staticcall at 0x5117 passes all remaining gas.
- Ruled out: the old note's registerBridgeAdapter, registerBridgeAdapterBatch and removeBridgeAdapter: no such stored-key check appears in the implementation; the only stored-key recovery is the one above.
- Ruled out: the one other address running this code is not named in the dossier (copies is empty); it is not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
