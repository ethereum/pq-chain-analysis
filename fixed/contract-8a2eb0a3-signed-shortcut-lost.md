---
id: contract-8a2eb0a3-signed-shortcut-lost
format: 2
title: Bot contract's signatures stop if its key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the one key moves to real code; that key can still act by calling the contract directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a2eb0a3736518bf4879639735b7207c9bb36711'
  code: bytecode
  code_url: https://etherscan.io/address/0x8a2eb0a3736518bf4879639735b7207c9bb36711#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: sel1271
  selector: '0x8a2eb0a3736518bf4879639735b7207c9bb36711'
  fn: isValidSignature(bytes32,bytes)
  says: the contract has isValidSignature(bytes32,bytes)
  for:
  - what
- id: rec
  bytecode: '0x8a2eb0a3736518bf4879639735b7207c9bb36711'
  has: 60208460808360015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b218451141561013a57630b135d3f60e11b
  says: the ecrecover precompile is called with all gas and its result compared with a constant key before returning
    the ERC-1271 magic value
  for:
  - evidence-1
  - justification
  - what
- id: direct
  bytecode: '0x8a2eb0a3736518bf4879639735b7207c9bb36711'
  has: 6100723373ad7149152a65e6ec97add7b1b1f917dcafcf9b211461014d565b
  says: the delegatecall function is open to a direct call by the same constant key
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: signer
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the key's account holds an EIP-7702 delegation, which still recovers
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8a2eb0a3736518bf4879639735b7207c9bb36711'
  is: '0'
  says: the contract holds no ETH
  for:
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
- who: r-8a2eb0a3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified 351-byte account: isValidSignature recovers with all gas and accepts only a key constant
    in the code (0xad7149152a65e6ec97add7b1b1f917dcafcf9b21, holds an EIP-7702 delegation today); no storage, no
    proxy, so nothing replaces it. The same key calls the contract directly (delegatecall 0xc89e4361, gated on CALLER),
    so a migrated key loses only the signed path: moved from signer-upgrade-only MEDIUM to signed-shortcut-lost,
    INFORMATIONAL PQ-19. Holds $0. Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers via ecrecover against PUSH20 key 0xad71\u20269b21 (rec); same key may call directly (direct); key is a 7702 delegation, still recovers (signer)"
  claims: "b37ba6b0ce82f6df49c4b5bcb2246564ef168d58a406378df6bcca097c991593"
related: []
---

## What happens

This contract answers signature checks for itself only when one key fixed in its code signed, recovered with ECDSA. If that key's account takes real code, the signed path stops; an EIP-7702 delegation keeps working, and the key can still call the contract directly.

## Evidence

- The [bytecode](https://etherscan.io/address/0x8a2eb0a3736518bf4879639735b7207c9bb36711#code) recovers the signer and compares it with a constant address; the same address alone may call the contract directly.

## Reviewer notes

### Mechanism

Unverified 351-byte contract, no storage, no proxy. isValidSignature(bytes32,bytes) (0x1626ba7e) needs a 65-byte signature, rejects high s, calls the ecrecover precompile with all remaining gas, and returns the magic value when the result equals the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21. Two other functions (0x83197ef0 selfdestruct, 0xc89e4361 delegatecall to an address in calldata) are open only to CALLER == the same constant, so the key holder can act directly without a signature. The key cannot be replaced: it is a PUSH20 constant and nothing in the code writes storage the check reads.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the precompile call passes GAS (all remaining), not a constant.
- Ruled out: ERC-1271 for the signer: the check only compares the recovered address; it never asks the signer's code.
- Ruled out: key-state: the constant key is an account with an EIP-7702 delegation at the block, which still recovers, and it has sent over 16,000 transactions.
- Ruled out: a replaceable signer (the old root issue): the key is a constant in the code with no setter or proxy; the delegatecall path runs other code but cannot change this check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
