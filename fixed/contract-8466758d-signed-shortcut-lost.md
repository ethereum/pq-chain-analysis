---
id: contract-8466758d-signed-shortcut-lost
format: 2
title: Contract's ERC-1271 signatures stop if its one fixed key takes real code
status: candidate
severity: INFORMATIONAL
justification: Only signatures stop if the key's account takes real code; the key still acts here by a direct delegate()
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8466758dca63c2b2a111883c33b4fca0c0281216'
  code: bytecode
  code_url: https://etherscan.io/address/0x8466758dca63c2b2a111883c33b4fca0c0281216#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving key 0xad71…9b21 to real code, deploy a contract that checks its new signatures; delegate()
  still works.
evidence_level: bytecode
checks:
- id: sel1271
  selector: '0x8466758dca63c2b2a111883c33b4fca0c0281216'
  fn: isValidSignature(bytes32,bytes)
  says: the contract answers ERC-1271 isValidSignature
  for:
  - what
- id: recover
  bytecode: '0x8466758dca63c2b2a111883c33b4fca0c0281216'
  has: 60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b21
  says: the ecrecover precompile is called with all gas and its result compared with the constant key 0xad71…9b21
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x8466758dca63c2b2a111883c33b4fca0c0281216'
  has: 630b135d3f60e11b
  says: on a match the code returns the ERC-1271 magic value 0x1626ba7e
  for:
  - what
- id: badsig
  call: '0x8466758dca63c2b2a111883c33b4fca0c0281216'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041222222222222222222222222222222222222222222222222222222222222222233333333333333333333333333333333333333333333333333333333333333331b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: a signature that does not recover the key returns zero, not a revert
  for:
  - what
- id: seldel
  selector: '0x8466758dca63c2b2a111883c33b4fca0c0281216'
  fn: delegate()
  says: the dispatcher has the delegate() entry point 0xc89e4361
  for:
  - justification
  - what
- id: guard
  bytecode: '0x8466758dca63c2b2a111883c33b4fca0c0281216'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114
  says: delegate() compares the caller with the constant key (CALLER PUSH20 EQ)
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: dcall
  bytecode: '0x8466758dca63c2b2a111883c33b4fca0c0281216'
  has: 60401c6001600160a01b03165af4
  says: delegate() then delegate-calls, with all gas, an address taken from calldata
  for:
  - action
  - justification
  - what
  - whose
- id: signer
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  says: the key's account holds an EIP-7702 delegation, not real code, so it still recovers
  for:
  - action
  - what
- id: signer-nonce
  nonce: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: 16957
  says: 'the key''s account is live: it has sent 16,957 transactions'
  for:
  - notes
- id: no-proxy
  storage: '0x8466758dca63c2b2a111883c33b4fca0c0281216'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8466758dca63c2b2a111883c33b4fca0c0281216'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-8466758d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified trading contract whose ERC-1271 accepts only the constant key 0xad71..9b21; that key
    keeps delegate() by direct call. Moved from signer-upgrade-only to signed-shortcut-lost (PQ-19), INFORMATIONAL
    from MEDIUM, like 0x08278e7d and the lane''s 0x3b5236f4. Refuter agrees. Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-1271 accepts only constant 0xad71..9b21; delegate() is key-only: the direct path PQ-19 names; key is a 7702 delegation"
  claims: "a304df3a0f0ea78d8379b7171bac377768d812576899e93f9470bbbc08ebab29"
related: []
---

## What happens

isValidSignature says yes only when ECDSA recovers 0xad71…9b21, a key fixed in the code; other signatures get zero. If that account takes real code its signatures stop counting; its EIP-7702 delegation works today. The key still acts for the contract by calling delegate() directly. It holds no ETH.

## Evidence

- [Bytecode](https://etherscan.io/address/0x8466758dca63c2b2a111883c33b4fca0c0281216#code) compares the recovered address with the constant 0xad71…9b21 in isValidSignature and the caller with it in delegate().

## Reviewer notes

### Mechanism

Unverified bytecode. isValidSignature (0x1626ba7e, dispatcher to 0x87) takes a 65- or 64-byte signature, rejects a high s, calls the ecrecover precompile by STATICCALL with all remaining gas (0xf9-0xfa), compares the result with the PUSH20 constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21 (0xfc-0x113) and returns 0x1626ba7e on a match, else a zero word (a junk signature returns zero at the block). No storage holds the key: it is a constant, and the EIP-1967 slot is empty. delegate() (0xc89e4361, body at 0x26a) compares CALLER with the same constant (0x271-0x287, revert at 0x302 otherwise) and DELEGATECALLs, with all gas, an address taken from calldata (0x299-0x2a6), so the key's account can do any act of the contract, including token approvals, by a direct call, with or without real code. The key's account holds an EIP-7702 delegation at the block and has sent 16,957 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas budget for the recovery: the precompile call forwards GAS (PUSH1 1, GAS, STATICCALL).
- Ruled out: the row's old issue signer-upgrade-only: no proxy slot and no upgrade path; the key is a code constant, and the key holder keeps a direct path through delegate(), so only the signed shortcut is lost.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature only recovers with ECDSA and compares with the constant.
- Ruled out: the other entry points (selectors 0x3b50d421, 0xfa461e33, 0x1944799f and a fallback on a leading 0x02 byte) check CALLER or tx.origin against a list of constants, or CALLER against 0xa888…7647; EIP-8151 does not change those checks.
- Ruled out: funds locked: the contract holds no ETH and the tool counts no priced tokens; delegate() is gated by the caller, not by a signature.
- Ruled out: sibling contracts with the same key run their own cards; this card covers this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
