---
id: contract-bf74626a-rotate-signer-before-migrating
format: 2
title: Order signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the order signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf74626a5b2b4ef8ea4bb0034b0d9cb4680c588c'
  code: bytecode
  code_url: https://etherscan.io/address/0xbf74626a5b2b4ef8ea4bb0034b0d9cb4680c588c#code
  proxy_of: '0x29018413d8cdc946363ded1eb89e74fc2516ae99'
  copies: 1
  upgradeable: 'yes'
  admin: '0x364f981290114b38a390e4669458589b5a6262ee'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new order signer with updateOrderSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: sel-1271
  selector: '0x29018413d8cdc946363ded1eb89e74fc2516ae99'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation has an isValidSignature entry point
  for:
  - evidence-1
- id: recover
  bytecode: '0x29018413d8cdc946363ded1eb89e74fc2516ae99'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x29018413d8cdc946363ded1eb89e74fc2516ae99'
  has: 6002546001600160a01b0391821691160361231157
  says: the recovered address is compared with the address in storage slot 2
  for:
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x29018413d8cdc946363ded1eb89e74fc2516ae99'
  has: 6020630b135d3f60e11b
  says: on a match the code returns the ERC-1271 magic value 0x1626ba7e
  for:
  - what
- id: slot2
  storage: '0xbf74626a5b2b4ef8ea4bb0034b0d9cb4680c588c'
  slot: '0x2'
  is: '0x000000000000000000000000994cc8ef6ac289d0016dc28e691cf75eae4e776b'
  says: storage slot 2 holds the order signer
  for:
  - notes
- id: signer
  call: '0xbf74626a5b2b4ef8ea4bb0034b0d9cb4680c588c'
  fn: orderSigner()(address)
  is: '0x994Cc8Ef6aC289d0016dC28E691CF75eaE4e776b'
  says: the stored order signer at the block
  for:
  - notes
- id: signer-eoa
  code: '0x994cc8ef6ac289d0016dc28e691cf75eae4e776b'
  is: empty
  says: the order signer has no code at the block
  for:
  - what
- id: sim-ok
  call: '0xbf74626a5b2b4ef8ea4bb0034b0d9cb4680c588c'
  data: '0x1626ba7e1c8aff950685c2ed4bc3174f3472287b56d9517b9c948127319a09a7a36deac80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004173eebf81a611136662d65778960c853fdcaf6eca86793ed9cabc30f2195937af78a07e601627da5b4cc80c0ab35f6894da19b4a01759d90c101d9c9dd1c6745d1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xbf74626a5b2b4ef8ea4bb0034b0d9cb4680c588c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: with a test key stored as order signer, its ECDSA signature is accepted
  for:
  - what
- id: sim-no
  call: '0xbf74626a5b2b4ef8ea4bb0034b0d9cb4680c588c'
  data: '0x1626ba7e1c8aff950685c2ed4bc3174f3472287b56d9517b9c948127319a09a7a36deac80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004173eebf81a611136662d65778960c853fdcaf6eca86793ed9cabc30f2195937af78a07e601627da5b4cc80c0ab35f6894da19b4a01759d90c101d9c9dd1c6745d1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same signature is refused while another key is the order signer
  for:
  - what
- id: rotate
  bytecode: '0x29018413d8cdc946363ded1eb89e74fc2516ae99'
  has: 7fd0eaca066dcad6475231b378a5902742964eff4c8a1f2d85a094fb173cf3edc2
  says: updateOrderSigner emits its event and writes the new signer to slot 2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-owner
  call: '0xbf74626a5b2b4ef8ea4bb0034b0d9cb4680c588c'
  fn: updateOrderSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x661b6f4267412ef999b54573caa45e3e2605521b'
  is: ''
  says: the owner can call updateOrderSigner at the block
  for:
  - action
  - evidence-2
  - justification
- id: rotate-other
  call: '0xbf74626a5b2b4ef8ea4bb0034b0d9cb4680c588c'
  fn: updateOrderSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: another caller is refused with the owner check
  for:
  - evidence-2
- id: owner
  call: '0xbf74626a5b2b4ef8ea4bb0034b0d9cb4680c588c'
  fn: owner()(address)
  is: '0x661b6f4267412ef999b54573CaA45e3E2605521b'
  says: the owner at the block
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-bf74626a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: ''Rebalancer'' is not a name from the chain or verified source (the contract is unnamed;
    rebalancer() is a role held by another address); the title should name no contract, e.g. ''Order signer must
    be replaced before its account takes real code'' (the card was edited after this answer)'
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified proxy (implementation 0x29018413, added): isValidSignature counts a hash as signed only
    when its ECDSA signature recovers to the stored orderSigner (no code, 7,238 transactions); the owner (EIP-7702
    delegation, also ProxyAdmin owner) can replace it with updateOrderSigner. Migration notice, PQ-17, INFORMATIONAL,
    candidate on bytecode evidence. The refuter objected to the title''s contract name (Rebalancer), which nothing
    on chain or in verified source gives; the reader rewrote the title without a name.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sim-ok/sim-no show isValidSignature accepts only the slot-2 order signer (an EOA); rotate-owner/rotate-other show only owner 0x661b\u2026 can call updateOrderSigner"
  claims: "ba364ce35f0f5f0e4782d42c1b7d5f953c223b6450da2d1a663b3e6681b7df29"
related: []
---

## What happens

This contract answers ERC-1271 checks for itself: a hash counts as signed when its ECDSA signature recovers to the stored order signer. If that signer's account takes real code, no signature counts until the owner sets a new one; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x29018413d8cdc946363ded1eb89e74fc2516ae99#code) recovers the signer with ecrecover and compares it with the stored order signer.
- The [proxy's owner](https://etherscan.io/address/0xbf74626a5b2b4ef8ea4bb0034b0d9cb4680c588c#readProxyContract) can replace the order signer with updateOrderSigner; anyone else is refused.

## Reviewer notes

### Mechanism

isValidSignature(bytes32,bytes) (selector 0x1626ba7e, handler at 0x228d) runs OpenZeppelin ECDSA.recover (0x3047, 0x325d): a 65-byte signature, the low-s check, then STATICCALL to precompile 1 with all gas (60015afa). The recovered address is compared with storage slot 2 (orderSigner); equal returns 0x1626ba7e, else zero. A zero recovery reverts. updateOrderSigner (0x0299) checks the caller with the Ownable owner check (error 0x118cdaa7), refuses zero (0xe9ec8129), emits UpdateOrderSigner and writes slot 2. At the block the order signer is an EOA (nonce 7,238) and the owner, also ProxyAdmin owner, is an EOA with an EIP-7702 delegation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: the handler has none, a mismatch returns zero (bytecode 0x22de to 0x2318).
- Ruled out: a fixed gas amount: the only precompile call forwards all gas (60015afa).
- Ruled out: an unused address: this is a proxy with owner and order signer set at the block, not the implementation.
- Ruled out: the key unset or already a contract: orderSigner reads an EOA with no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
