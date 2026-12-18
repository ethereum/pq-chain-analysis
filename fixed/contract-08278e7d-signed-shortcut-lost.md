---
id: contract-08278e7d-signed-shortcut-lost
format: 2
title: Trading bot accepts ERC-1271 signatures only from one fixed key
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
  address: '0x08278e7d05589bc52417c0340c12dcd0e54b200a'
  code: decompiled
  code_url: code/0x623c909b13ecf866fcd1f1651b73ab9c8377cec4dce68a1b1e0c4fda9ea093f4.sol
  copies: 1
value:
  usd: 5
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
  selector: '0x08278e7d05589bc52417c0340c12dcd0e54b200a'
  fn: isValidSignature(bytes32,bytes)
  says: the contract answers ERC-1271 isValidSignature
  for:
  - justification
  - what
- id: key
  bytecode: '0x08278e7d05589bc52417c0340c12dcd0e54b200a'
  has: 73ad7149152a65e6ec97add7b1b1f917dcafcf9b21
  says: the key 0xad71…9b21 is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: badsig
  call: '0x08278e7d05589bc52417c0340c12dcd0e54b200a'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041222222222222222222222222222222222222222222222222222222222222222233333333333333333333333333333333333333333333333333333333333333331b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: a signature that does not recover the key returns zero, not a revert
  for:
  - justification
  - what
- id: seldel
  selector: '0x08278e7d05589bc52417c0340c12dcd0e54b200a'
  fn: delegate()
  says: the delegate() entry point is in the code
  for:
  - justification
  - what
- id: guard
  bytecode: '0x08278e7d05589bc52417c0340c12dcd0e54b200a'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114
  says: the code compares the caller with the constant key (CALLER PUSH20 EQ), as delegate() does before its DELEGATECALL
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: signer
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  says: the key's account holds an EIP-7702 delegation at the block, so it still recovers
  for:
  - action
  - what
- id: usetx
  tx: '0x0061eae1882a854fdbe122677eccddf137f1939dbc9df98671b84b124d63b839'
  to: '0x08278e7d05589bc52417c0340c12dcd0e54b200a'
  ok: true
  says: a 2024 transaction called this contract
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-08278e7d, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified bot, sibling of 0xd1742b3c: its ERC-1271 check accepts only the fixed key 0xad71...9b21,
    which keeps acting by calling delegate() directly; no proxy or slot holds the key. Moved to signed-shortcut-lost
    (PQ-19), INFORMATIONAL. Refuter agreed.'
related: []
---

## What happens

isValidSignature says yes only when ECDSA recovers 0xad71…9b21, a key fixed in the code, else returns zero. If that account takes real code its signatures stop counting; its EIP-7702 delegation today works. It still moves the funds by calling delegate().

## Evidence

- [Bytecode](https://etherscan.io/address/0x08278e7d05589bc52417c0340c12dcd0e54b200a#code) compares the recovered address with the constant 0xad71…9b21 in isValidSignature and the caller with it in delegate().
- [A May 2024 transaction](https://etherscan.io/tx/0x0061eae1882a854fdbe122677eccddf137f1939dbc9df98671b84b124d63b839) used the contract; nothing called it in the 90 days before the block.

## Reviewer notes

### Mechanism

isValidSignature (0x1626ba7e, dispatcher at 0x61 jumping to 0x5ee) takes a 65-byte or 64-byte (EIP-2098) signature, rejects high s, recovers with ecrecover and returns 0x1626ba7e only when the result equals the PUSH20 constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21; any other result returns zero, never a revert (a junk signature returns 0 at the block). No storage holds the key and nothing replaces it: the contract has no proxy slot and no setter. delegate() (0xc89e4361, body at 0x335) compares CALLER with the same constant (0x339-0x34f) and then DELEGATECALLs code chosen by that caller with all gas (0x371), so the key's account moves anything the contract holds by a direct call, with or without real code. The key's account holds an EIP-7702 delegation at the block (nonce 16,957), which still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade path for the key: it is a PUSH20 constant (5 places), no proxy, no storage key; the key holder acts directly through delegate(), so the signature is only a shortcut.
- Ruled out: a locked fund: delegate() checks the caller, not a signature, so EIP-8151 does not reach it.
- Ruled out: the tx.origin allowlists in other functions: EIP-8151 does not change a tx.origin check.
- Ruled out: the owner-only selfdestruct: since EIP-6780 it no longer removes the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
