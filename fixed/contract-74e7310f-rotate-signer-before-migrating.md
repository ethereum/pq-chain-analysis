---
id: contract-74e7310f-rotate-signer-before-migrating
format: 2
title: Signed swaps stop if the owner key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's account moves to real code; the owner can hand ownership to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74e7310fb27932cad8ec1df09b224043603a7a84'
  code: bytecode
  code_url: https://etherscan.io/address/0x74e7310fb27932cad8ec1df09b224043603a7a84#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Ask the owner key's holder to call transferOwnership to a new key before moving that account to real code.
evidence_level: bytecode
checks:
- id: signfn
  bytecode: '0x74e7310fb27932cad8ec1df09b224043603a7a84'
  has: 635a042fda14
  says: the code dispatches a function with selector 0x5a042fda, the one that carries the signature check
  for:
  - what
- id: swap
  bytecode: '0x74e7310fb27932cad8ec1df09b224043603a7a84'
  has: 696e76616c696420737761702063616c6c6261636b20616d6f756e7473
  says: 'the code holds the text ''invalid swap callback amounts'': it carries out swaps'
  for:
  - what
- id: msghash
  bytecode: '0x74e7310fb27932cad8ec1df09b224043603a7a84'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code builds the standard signed-message hash, prefix 'Ethereum Signed Message' for a 32-byte hash
  for:
  - what
- id: ecrecover
  bytecode: '0x74e7310fb27932cad8ec1df09b224043603a7a84'
  has: 60015afa15611de9575f516001600160a01b03
  says: the code staticcalls address 1 (the ecrecover precompile) with all gas and reads an address back
  for:
  - evidence-1
  - justification
  - what
- id: cmpowner
  bytecode: '0x74e7310fb27932cad8ec1df09b224043603a7a84'
  has: 5f546001600160a01b03908116911603611df45734
  says: the recovered address is compared with the address in storage slot 0; a difference jumps to the 'invalid
    signature' revert
  for:
  - evidence-1
  - what
- id: revertmsg
  bytecode: '0x74e7310fb27932cad8ec1df09b224043603a7a84'
  has: 5b60405162461bcd60e51b8152602060048201526011602482015270696e76616c6964207369676e617475726560781b60
  says: the jump target of that comparison reverts with 'invalid signature'
  for:
  - evidence-1
  - what
- id: no1271a
  bytecode: '0x74e7310fb27932cad8ec1df09b224043603a7a84'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271b
  bytecode: '0x74e7310fb27932cad8ec1df09b224043603a7a84'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: ownerslot
  storage: '0x74e7310fb27932cad8ec1df09b224043603a7a84'
  slot: 0
  is: '0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9'
  says: slot 0 holds the owner, 0x4f11...16f9
  for:
  - evidence-1
- id: ownercall
  call: '0x74e7310fb27932cad8ec1df09b224043603a7a84'
  fn: owner()(address)
  is: '0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9'
  says: owner() returns the same address
  for:
  - action
  - evidence-2
- id: ownereoa
  code: '0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9'
  is: empty
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - evidence-2
  - justification
  - what
- id: ownerlive
  nonce: '0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9'
  min: 1
  says: 'the owner account has sent transactions: its key is in use'
  for:
  - evidence-2
- id: transfersel
  bytecode: '0x74e7310fb27932cad8ec1df09b224043603a7a84'
  has: 63f2fde38b14
  says: the code dispatches transferOwnership(address), selector 0xf2fde38b
  for:
  - action
  - evidence-2
  - justification
- id: transferbody
  bytecode: '0x74e7310fb27932cad8ec1df09b224043603a7a84'
  has: 5b3461012a57602036600319011261012a576100b7612079565b6100bf612395565b6001600160a01b03908116908115610111575f54826bffffffffffffffffffffffff60a01b8216175f55167f8be0079c53165914
  says: that function runs the owner check, rejects the zero address and writes the new owner into slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercheck
  bytecode: '0x74e7310fb27932cad8ec1df09b224043603a7a84'
  has: 5b5f546001600160a01b031633036123a85756
  says: the owner check reverts unless the caller is the address in slot 0
  for:
  - action
  - evidence-2
  - justification
- id: ethheld
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x74e7310fb27932cad8ec1df09b224043603a7a84'
  is: 1
  says: the contract holds 1 wei of ETH
  for:
  - what
- id: usdcheld
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x74e7310fb27932cad8ec1df09b224043603a7a84'
  is: 1
  says: the contract holds 0.000001 USDC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-74e7310f, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Signed swaps stop if the owner key''s account moves to real code. This contract carries out swaps,
    and its swap function takes an order signed by the owner''s ECDSA key. If the owner''s account moves to real
    code, those signatures stop being accepted (an EIP-7702 delegation keeps working) until ownership moves to another
    key. It holds almost nothing. Ask the owner key''s holder to call transferOwnership to a new key before moving
    that account to real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

This contract carries out swaps, and its swap function takes an order signed by the owner's ECDSA key. If the owner's account moves to real code, those signatures stop being accepted (an EIP-7702 delegation keeps working) until ownership moves to another key. It holds almost nothing.

## Evidence

- The unverified [code](https://etherscan.io/address/0x74e7310fb27932cad8ec1df09b224043603a7a84#code) recovers a signature with ecrecover and reverts with 'invalid signature' unless it matches the owner in storage slot 0.
- The [owner](https://etherscan.io/address/0x4f114c3cfe296a4add2c75076f2cc90c5dae16f9) is an account without code, and only it can call transferOwnership to hand the role to a new key.

## Reviewer notes

### Mechanism

The swap function (selector 0x5a042fda) checks a deadline, hashes the order, applies the signed-message prefix and recovers the signer through the ecrecover precompile (an OpenZeppelin-style recover that reverts on an invalid signature). It reverts with 'invalid signature' unless the recovered address equals the owner kept in slot 0. The owner is the OpenZeppelin Ownable owner: transferOwnership (0xf2fde38b) is guarded by a caller check against slot 0 and writes a new owner. There is no ERC-1271 selector in the code. Read from bytecode (unverified; no source), so the card is a candidate.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code (checks no_1271a, no_1271b).
- Ruled out: an unset key or a signer that already has code: slot 0 holds an account without code that has sent transactions (owner_slot, owner_eoa, owner_live).
- Ruled out: an unused implementation: the address is called directly and holds its own owner; the dossier shows no proxy and no copy.
- Ruled out: a fixed gas amount on the recovery: the call forwards all gas (GAS before STATICCALL), so no gas finding.
- Ruled out: a signature held by another party and re-checked later: the signature is checked in the same call that uses it.

### Questions

- Which team runs this contract and who holds the owner key? Neither is shown by the code or the chain.
- The source is unverified, so the swap function's exact steps after the signature check are read from bytecode only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
