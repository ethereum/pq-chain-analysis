---
id: contract-005c44ab-fixed-signer
format: 2
title: Operator key fixed in this code loses its signed transfers if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the operator's signed path stops if its key moves to real code; this address holds no ETH.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x005c44ab6c89be55669b2b6b9c0b0e76bed7020d'
  code: bytecode
  code_url: https://etherscan.io/address/0x005c44ab6c89be55669b2b6b9c0b0e76bed7020d#code
  copies: 2
  family: db48ee0104500b94f36b3bd30bf268f1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 65
impact: liveness
action: Keep the operator key's account free of real code, or deploy new code with another key before that key migrates.
evidence_level: bytecode
checks:
- id: self
  bytecode: '0x005c44ab6c89be55669b2b6b9c0b0e76bed7020d'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff160315611e6a57
  says: the check routine jumps past the signature when the caller is the contract itself
  for:
  - evidence-1
  - what
- id: op
  bytecode: '0x005c44ab6c89be55669b2b6b9c0b0e76bed7020d'
  has: 73135e7a48d77953da1f973602e0af24108de56bfb73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered signer is compared with the constant operator 0x135e…6bfb
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0x005c44ab6c89be55669b2b6b9c0b0e76bed7020d'
  has: 840390855afa15
  says: the signer is recovered by a STATICCALL to the ecrecover precompile with all remaining gas
  for:
  - what
- id: xfer
  bytecode: '0x005c44ab6c89be55669b2b6b9c0b0e76bed7020d'
  has: 8484611d21565b8573ffffffffffffffffffffffffffffffffffffffff166323b872dd30
  says: a function runs the check routine, then calls transferFrom from the contract's own address
  for:
  - what
- id: getter
  call: '0x005c44ab6c89be55669b2b6b9c0b0e76bed7020d'
  data: '0x40e3529d'
  is: '0x000000000000000000000000135e7a48d77953da1f973602e0af24108de56bfb'
  says: the contract reports 0x135e…6bfb as its operator
  for:
  - action
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x005c44ab6c89be55669b2b6b9c0b0e76bed7020d'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - justification
  - what
- id: tip
  bytecode: '0x005c44ab6c89be55669b2b6b9c0b0e76bed7020d'
  has: 1461126a578361126c565b415b90505f
  says: the tip function pays a given address or block.coinbase
  for:
  - evidence-2
- id: txtip
  tx: '0x7eb2d2a08785a6a0906da0e6926b83cf1a476d081578b8cab35d174ba103a831'
  to: '0x005c44ab6c89be55669b2b6b9c0b0e76bed7020d'
  ok: true
  says: a call of the tip function to this address succeeded at block 26,232,992
  for:
  - evidence-2
- id: opnonce
  nonce: '0x135e7a48d77953da1f973602e0af24108de56bfb'
  is: 0
  says: the operator key has never sent a transaction
  for:
  - notes
- id: opcode
  code: '0x135e7a48d77953da1f973602e0af24108de56bfb'
  is: empty
  says: the operator account has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-005c44ab, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, though a notice must say what to do first and it is established; it should say:
    Keep the operator key without real code (plain or EIP-7702 delegated), or deploy new code with another key before
    migrating it. (the card was edited after this answer)'
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter objected only to the empty action; lead wrote it (keep the key without real code or deploy
    new code with another key), resubmitted and checked.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode recovers via ecrecover with all gas and compares with constant operator 0x135e\u20266bfb (op, getter); the code has no setter, no ERC-1271 selector"
  claims: "4e64c3481026bd3fc11854db95d4e5037b7ffe1645bd6e57ddcdd0ca426d4e78"
related: []
---

## What happens

This contract moves tokens it holds when it calls itself or when one operator key written into its code signs the call. It holds no ETH at the block. If the operator's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x005c44ab6c89be55669b2b6b9c0b0e76bed7020d#code) skips the signature when the caller is the contract itself, else requires the fixed operator 0x135e…6bfb.
- A [recent call](https://etherscan.io/tx/0x7eb2d2a08785a6a0906da0e6926b83cf1a476d081578b8cab35d174ba103a831) pays a builder tip through a function that needs no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. A shared routine at 0x1d21 is called from ten functions before they act. It jumps past every check when CALLER equals ADDRESS (0x1d22-0x1d55). Otherwise it requires block.timestamp not past a deadline argument, builds an EIP-712 digest (domain typehash at 0x26c6), recovers the signer with the ecrecover precompile given all remaining gas (0x266c, 0x269e), and requires the signer to be non-zero and equal to the constant 0x135e7a48d77953da1f973602e0af24108de56bfb (0x1de6-0x1e28). Example: at 0x5c2 a function calls the routine and then calls transferFrom(address(this), ...) on a token (0x5c6-0x61d). Selector 0x40e3529d returns the operator constant. The code has no SLOAD or SSTORE, so the operator cannot be changed by any call, and the tool reads no proxy. Selector 0x96b4b82f, which the latest traced calls use, pays msg.value to an address or to block.coinbase (0x11da-0x129f) with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an operator with code: neither 0x1626ba7e nor 0x20c13b0b occurs in the code, and the recovery is the only signer check (called only from 0x1da8).
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS (0x269d-0x269e), so nothing breaks with nobody migrating.
- Ruled out: the replay in the dossier: transaction 0xd9deb2a0… goes to account 0x9d24…185e, which delegated to 0x2e13de87…c845, a sibling code with a different code hash; it never reaches this address, so it is not cited.
- Ruled out: the family's 2,701 delegating accounts (for example 0x05d6c2fe…8f8b) delegate to 0x2e13de87…c845, not to this address; they belong to that code's own row.

### Questions

- Does any account delegate (EIP-7702) to 0x005c44ab6c89be55669b2b6b9c0b0e76bed7020d? The study counts two addresses running this code; if a delegating account exists, the operator's signature moves that account's assets and the card should say whose they are.
- Who holds operator key 0x135e7a48d77953da1f973602e0af24108de56bfb? It has never sent a transaction, so the action cannot be addressed to its holder yet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
