---
id: contract-b5f68dbe-rotate-signer-before-migrating
format: 2
title: Claims stop if the claim signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5f68dbefd33db345355da8699b4b9cbd17aac0f'
  code: bytecode
  code_url: https://etherscan.io/address/0xb5f68dbefd33db345355da8699b4b9cbd17aac0f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x796cb3f3354000506f22951c3e184f3873fbddce'
value:
  usd: 356
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the claim signer with updateSigner before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: claim-sel
  selector: '0xb5f68dbefd33db345355da8699b4b9cbd17aac0f'
  fn: claim(address,address,uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has the claim function
  for:
  - what
- id: claim
  bytecode: '0xb5f68dbefd33db345355da8699b4b9cbd17aac0f'
  has: 6102668789888888888888610753565b6102718888886106dd565b7f865ca08d
  says: claim runs the signature check at 0x753, then the payout at 0x6dd, then emits its event
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xb5f68dbefd33db345355da8699b4b9cbd17aac0f'
  has: 855afa1580156108c5573d6000803e3d6000fd5b505050602060405103519050600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614158015610957575060036000
  says: the ecrecover staticcall forwards all gas, and the recovered address must be non-zero and set in the signers
    mapping (slot 3)
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0xb5f68dbefd33db345355da8699b4b9cbd17aac0f'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the claim hash is wrapped in the Ethereum signed-message prefix, an ECDSA personal signature
  for:
  - what
- id: rotate-sel
  selector: '0xb5f68dbefd33db345355da8699b4b9cbd17aac0f'
  fn: updateSigner(address,bool)
  says: the contract has updateSigner
  for:
  - action
  - evidence-2
- id: rotate
  bytecode: '0xb5f68dbefd33db345355da8699b4b9cbd17aac0f'
  has: 5b6105b86106d5565b73ffffffffffffffffffffffffffffffffffffffff166105d6610360565b73ffffffffffffffffffffffffffffffffffffffff161461062c
  says: updateSigner requires msg.sender to be the owner before it writes the signers mapping
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-write
  bytecode: '0xb5f68dbefd33db345355da8699b4b9cbd17aac0f'
  has: 5b80600360008473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060006101000a81548160ff0219169083151502179055
  says: updateSigner writes the given flag into signers[address] (slot 3)
  for:
  - what
- id: owner
  call: '0xb5f68dbefd33db345355da8699b4b9cbd17aac0f'
  fn: owner()(address)
  is: '0x796cb3f3354000506f22951c3e184f3873fbddce'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x796cb3f3354000506f22951c3e184f3873fbddce'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x796cb3f3354000506f22951c3e184f3873fbddce'
  min: 3
  says: the owner account has sent transactions
  for:
  - notes
- id: signer
  call: '0xb5f68dbefd33db345355da8699b4b9cbd17aac0f'
  fn: signers(address)(bool)
  args:
  - '0xa49cc1e26a476f469edd8d76f19a6b006df57422'
  is: true
  says: the key recovered in past claims is in the signer list at the block
  for:
  - what
- id: signercode
  code: '0xa49cc1e26a476f469edd8d76f19a6b006df57422'
  is: empty
  says: the signer's account has no code today
  for:
  - what
- id: no1271
  selector: '0xb5f68dbefd33db345355da8699b4b9cbd17aac0f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call for a signer with code
  for:
  - notes
- id: withdraw
  bytecode: '0xb5f68dbefd33db345355da8699b4b9cbd17aac0f'
  has: 5b6101d26106d5565b73ffffffffffffffffffffffffffffffffffffffff166101f0610360565b73ffffffffffffffffffffffffffffffffffffffff1614610246
  says: withdrawToken is gated by the owner
  for:
  - notes
- id: payout
  bytecode: '0xb5f68dbefd33db345355da8699b4b9cbd17aac0f'
  has: 5b600160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168373ffffffffffffffffffff
  says: the payout compares the token with the stored marker in slot 1 to choose an ETH or a token transfer
  for:
  - what
- id: native
  storage: '0xb5f68dbefd33db345355da8699b4b9cbd17aac0f'
  slot: 1
  is: '0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  says: slot 1 holds the usual native-ETH marker address
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb5f68dbefd33db345355da8699b4b9cbd17aac0f'
  is: '197200000000000000'
  says: the contract holds 0.1972 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5f68dbe, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified contract paying claims signed by a key in its signer list, which the owner (a live
    key) replaces with updateSigner: INFORMATIONAL under PQ-17 (was LOW). Read from bytecode, so a candidate. Refuter
    agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show claim gates ecrecover on signers (slot 3), no 1271; updateSigner is owner-gated (CALLER at 0x6d5 vs slot 0); owner is a live EOA; signer set"
  claims: "a291e9904fb0f21f0a9d15b2bd25beae1078aeb9ac04d8b88aa32e930b7d9706"
related: []
---

## What happens

This contract pays out ETH and tokens on claims signed with ECDSA by a key in its stored signer list, which the owner can change. If that key's account moves to real code, its claims fail until the owner adds a new key; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0xb5f68dbefd33db345355da8699b4b9cbd17aac0f#code): claim recovers the signer with ecrecover and reverts unless it is in the signer list.
- [Bytecode](https://etherscan.io/address/0xb5f68dbefd33db345355da8699b4b9cbd17aac0f#code): updateSigner, callable by the owner only, adds or removes a signer; the owner is an account without code.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. claim(token, to, amount, deadline, nonce, v, r, s) (selector 0x189389fd) runs the check at 0x753: it requires block.timestamp <= deadline, requires the nonce unused in mapping slot 2 and marks it used, hashes token, to, the contract's own address, amount, deadline and nonce, wraps it with the Ethereum signed-message prefix, calls ecrecover with all remaining gas, and requires the result to be non-zero and true in mapping slot 3 (signers). It then pays through 0x6dd: ETH when the token equals the stored marker 0xEeee...EEeE (slot 1), with a call forwarding all gas, otherwise an ERC-20 transfer. updateSigner(address,bool) (0xf460590b) checks msg.sender against owner (slot 0) and writes signers[address]. At the block, owner() is 0x796cb3f3354000506f22951c3e184f3873fbddce, an account without code with nonce 3, and signers(0xa49cc1e26a476f469edd8d76f19a6b006df57422), the only address recovered in its past claims, is true and has no code. The contract holds 0.1972 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature(bytes32,bytes) is not in the code, and the recovered address goes straight to the signers mapping (bytes at 0x8b2-0x90e).
- Ruled out: a fixed gas amount: the ecrecover staticcall forwards GAS (bytes 85 5a fa at 0x8b2), so nothing fails with nobody migrating.
- Ruled out: a path closed for good: the signer 0xa49c... is set at the block and the owner is an account without code that has sent transactions, so claims and rotation are both open.
- Ruled out: a direct path for users: none; the owner alone can move funds without a signature through withdrawToken (0x01e33667, owner-gated at 0x1ca), which does not replace a user's claim.
- Ruled out: a rechecked signature: a claim is checked in the same call that pays it, and no check shows a party acting on a signed claim beforehand.
- Ruled out: the dossier's example claim 0xb408835a65a490597f848b9875a8d842d8834d73797a8816a778e35ff2483146 failed using 119,435 of its 120,000 gas under today's rules; it is not cited and its cause was not traced.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
