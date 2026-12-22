---
id: contract-bdcb49e9-rotate-signer-before-migrating
format: 2
title: Withdrawal signer should rotate its key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: A signer whose account takes real code stops counting; the owner can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdcb49e941615668dad186d8a95043d666fd08a5'
  code: bytecode
  code_url: https://etherscan.io/address/0xbdcb49e941615668dad186d8a95043d666fd08a5#code
  proxy_of: '0x3f2529b0312bc22152443deed440861a72c4c55d'
  copies: 2
  family: c0815231a21bca113d19c7bd66f408e1
  upgradeable: 'yes'
  admin: '0xc8baef7fb09d0c0300c4e47e0d75d5232d380219'
value:
  usd: 13255
  basis: held
activity:
  txs_90d: 153
impact: liveness
action: Replace the stored signer with the owner-only setter before the signer's account takes real code; an EIP-7702
  delegation needs no change.
evidence_level: bytecode
checks:
- id: sel-withdraw
  selector: '0x3f2529b0312bc22152443deed440861a72c4c55d'
  fn: withdraw(address,address,uint256,uint256,bytes)()
  says: the implementation has withdraw(address,address,uint256,uint256,bytes)
  for:
  - what
- id: ecdsa
  bytecode: '0x3f2529b0312bc22152443deed440861a72c4c55d'
  has: '0x60019060a0016020604051602081039080840390855afa'
  says: the implementation calls the ecrecover precompile (address 1) with the GAS opcode, so all gas is forwarded
  for:
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0xbdcb49e941615668dad186d8a95043d666fd08a5'
  slot: 5
  is: '0x9b9563fc26dca79c5e92d95af1d3c6528853e2b9'
  says: storage slot 5, the key the recovered address must equal, holds this address
  for:
  - evidence-3
  - what
- id: signer-eoa
  code: '0x9b9563fc26dca79c5e92d95af1d3c6528853e2b9'
  is: empty
  says: the stored signer is an account with no code
  for:
  - evidence-3
  - what
- id: signer-nonce
  nonce: '0x9b9563fc26dca79c5e92d95af1d3c6528853e2b9'
  is: 0
  says: the stored signer has never sent a transaction
  for:
  - evidence-3
- id: no1271
  selector: '0x3f2529b0312bc22152443deed440861a72c4c55d'
  fn: isValidSignature(bytes32,bytes)()
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - what
- id: no1271-legacy
  bytecode: '0x3f2529b0312bc22152443deed440861a72c4c55d'
  has: '0x20c13b0b'
  absent: true
  says: the implementation has no legacy isValidSignature(bytes,bytes) selector
  for:
  - what
- id: bad-sig
  call: '0xbdcb49e941615668dad186d8a95043d666fd08a5'
  fn: withdraw(address,address,uint256,uint256,bytes)()
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0x48d6529730f30573a132bd92437df0402252df75'
  - 1
  - 4102444800
  - '0x5ff04e7ff4af4bec1edbcc59f0eaf20b61e0694b3b5657b9015629cb6a497a8675558853972f10d92b016b77db4e50c6f3a3edde03185ba1dc2913a5d5673ae41b'
  from: '0x7b43feb31f4a8884e82c855b30c284d5a27fb51d'
  reverts_with: '0x8baa579f'
  says: withdraw called by the operator with a signature that does not recover the stored signer reverts with InvalidSignature
  for:
  - evidence-1
  - what
- id: tx
  tx: '0xda64dc281d3d99181e80c2f7ea64e783d842263f0cc690b93fb98a86127ba539'
  to: '0xbdcb49e941615668dad186d8a95043d666fd08a5'
  ok: true
  says: a withdraw with a 65-byte signature succeeded at this contract
  for:
  - evidence-2
  - what
- id: operator
  call: '0xbdcb49e941615668dad186d8a95043d666fd08a5'
  fn: operator()(address)
  is: '0x7b43feb31f4a8884e82c855b30c284d5a27fb51d'
  says: the operator is the address that sent that withdrawal
  for:
  - evidence-2
- id: owner
  call: '0xbdcb49e941615668dad186d8a95043d666fd08a5'
  fn: owner()(address)
  is: '0xc8baef7fb09d0c0300c4e47e0d75d5232d380219'
  says: the owner is this address
  for:
  - action
- id: owner-eoa
  code: '0xc8baef7fb09d0c0300c4e47e0d75d5232d380219'
  is: empty
  says: the owner is an account with no code, so it can send transactions
  for:
  - action
  - justification
- id: setter-body
  bytecode: '0x3f2529b0312bc22152443deed440861a72c4c55d'
  has: '0x5b610be1611521565b806001600160a01b038116610c095760405163e6c4247b60e01b815260040160405180910390fd5b600580546001600160a01b038481166001600160a01b031983168117909355'
  says: the function at selector 82b54433 runs the owner check, rejects the zero address and writes storage slot
    5
  for:
  - action
  - justification
  - what
- id: setter-nonowner
  call: '0xbdcb49e941615668dad186d8a95043d666fd08a5'
  data: '0x82b544330000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: the setter refuses a caller that is not the owner
  for:
  - action
- id: setter-owner
  call: '0xbdcb49e941615668dad186d8a95043d666fd08a5'
  data: '0x82b54433000000000000000000000000deadbeefdeadbeefdeadbeefdeadbeefdeadbeef'
  from: '0xc8baef7fb09d0c0300c4e47e0d75d5232d380219'
  is: 0x
  says: the setter succeeds when the owner calls it
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bdcb49e9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified withdrawal contract (bytecode): withdraw recovers one ECDSA signature and requires it
    to equal one stored signer (a no-code account with nonce 0); the live owner replaces it through an owner-only
    setter (selector 0x82b54433, cited by selector); 153 calls in 90 days; whose unestablished; candidate INFORMATIONAL
    PQ-17; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks pass: withdraw recovers via ecrecover and requires equality with slot-5 signer (InvalidSignature 8baa579f), no 1271, owner-only setter replaces signer; signer and owner codeless"
  claims: "6190e4f01d10650c98665f9c2918a848b672bc2d97d6f938ebf2f8e2891ae2ab"
related: []
---

## What happens

Withdrawals need a signature that the contract recovers with ECDSA and matches to one stored signer key. If that signer's account takes real code, withdrawals revert until the owner replaces the key. An EIP-7702 delegation keeps working.

## Evidence

- [The implementation's bytecode](https://etherscan.io/address/0x3f2529b0312bc22152443deed440861a72c4c55d#code) recovers the signature with ECDSA; a wrong signer makes withdraw revert with InvalidSignature.
- [A withdrawal](https://etherscan.io/tx/0xda64dc281d3d99181e80c2f7ea64e783d842263f0cc690b93fb98a86127ba539) with a 65-byte signature succeeded, sent by the operator.
- The stored signer, [0x9b9563fc…](https://etherscan.io/address/0x9b9563fc26dca79c5e92d95af1d3c6528853e2b9), is an account with no code and no transactions.

## Reviewer notes

### Mechanism

Unverified implementation 0x3f2529b0 behind an EIP-1967 UUPS proxy; read from bytecode. withdraw (074540da: token, to, amount, deadline, bytes signature) first requires the caller to be the owner or the operator (slot 4, revert 82b42900), then that the deadline has not passed and the digest is unused (mapping at slot 7), builds the Ethereum-signed-message hash, recovers the signature with OpenZeppelin ECDSA (the single ecrecover STATICCALL in the code, forwarding all gas) and requires the result to equal the signer in slot 5 (revert InvalidSignature 8baa579f), then pays out. The signer is read at slot 5 (getter d2e114b8) and replaced by setter 82b54433 (onlyOwner, rejects the zero address). The other STATICCALLs in the code are balanceOf and proxiableUUID. Read at block 26,438,999: signer 0x9b95…e2b9 (no code, nonce 0), owner 0xc8ba…0219 and operator 0x7b43…b51d (both no code, both have sent transactions).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the code has no isValidSignature selector (1626ba7e) or its legacy form (20c13b0b), and its only other STATICCALLs are balanceOf and proxiableUUID; a signer with code is never asked.
- Ruled out: Fixed gas: ecrecover is called with the GAS opcode (all gas forwarded), so no PQ-14 fault.
- Ruled out: A direct-call shortcut for the signer: the signer, the owner and the operator are three different addresses; the signer is not a caller of withdraw.
- Ruled out: Dormancy: the contract is in use (153 calls in the 90 days to the block; the operator's withdrawal above succeeded).
- Ruled out: Another address (a copy) runs the same code; it is not examined here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
