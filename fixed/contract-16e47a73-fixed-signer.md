---
id: contract-16e47a73-fixed-signer
format: 2
title: Master's signed step functions stop if its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the master moves its account to real code; withdraw still works by a direct call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16e47a73622ba1fad05b1b30d2b681d653b4339b'
  code: bytecode
  code_url: https://etherscan.io/address/0x16e47a73622ba1fad05b1b30d2b681d653b4339b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Finish any signed step before the master's account takes real code; withdraw needs no signature.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0x16e47a73622ba1fad05b1b30d2b681d653b4339b'
  has: 5f60017f8f1ac7531798a6309258d496089e28118aec5f579dadeb1e72c4ec27094b3925
  says: the code calls the recovery precompile (address 1) on one fixed hash
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x16e47a73622ba1fad05b1b30d2b681d653b4339b'
  has: 73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415801561262857505f8054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address must be non-zero and equal storage slot 0, the master
  for:
  - evidence-1
  - justification
  - what
- id: stepfn
  bytecode: '0x16e47a73622ba1fad05b1b30d2b681d653b4339b'
  has: 5b5f8054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461037c576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161037390612e43565b60405180910390fd5b8160025f60018361038d9190612e8e565b81526020019081526020015f205f9054906101000a900460ff166103e6576040517f08c379a00000000000000000000000000000000000000000000000000000000081526004016103dd90612f0b565b60405180910390fd5b6103ef82612520565b61042e57
  says: a step function requires caller == master, the previous step set, and the signature check, in that order
  for:
  - action
  - justification
  - what
- id: steps-all
  bytecode: '0x16e47a73622ba1fad05b1b30d2b681d653b4339b'
  has: 5b610af582612520565b610b34
  says: the second step function also calls the signature check at offset 0x2520
  for:
  - what
- id: no-addr-write
  bytecode: '0x16e47a73622ba1fad05b1b30d2b681d653b4339b'
  has: 021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  absent: true
  says: the runtime has no store of an address into storage, so the master set at deployment is never replaced
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x16e47a73622ba1fad05b1b30d2b681d653b4339b'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - evidence-1
  - what
- id: no1271-old
  bytecode: '0x16e47a73622ba1fad05b1b30d2b681d653b4339b'
  has: 0b135d3f
  absent: true
  says: nor its shifted form
  for:
  - evidence-1
  - what
- id: withdraw-owner
  bytecode: '0x16e47a73622ba1fad05b1b30d2b681d653b4339b'
  has: 5b5f8054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146110a357
  says: withdraw checks only caller == master, with no signature
  for:
  - action
  - evidence-2
  - justification
- id: withdraw-fn
  selector: '0x16e47a73622ba1fad05b1b30d2b681d653b4339b'
  fn: withdraw(address)
  says: the code has withdraw(address)
  for:
  - evidence-2
- id: master
  call: '0x16e47a73622ba1fad05b1b30d2b681d653b4339b'
  fn: master()(address)
  is: '0x5a9528dc429dfb2f1770534a569778983f21c2fe'
  says: the master at the block
  for:
  - action
  - what
- id: master-code
  code: '0x5a9528dc429dfb2f1770534a569778983f21c2fe'
  is: empty
  says: the master's account has no code at the block
  for:
  - what
- id: step0
  storage: '0x16e47a73622ba1fad05b1b30d2b681d653b4339b'
  slot: '0xac33ff75c19e70fe83507db0d683fd3465c996598dc972688b7ace676c89077b'
  is: 1
  says: steps[0] is set, so step one passes the step guard
  for:
  - what
- id: sigok
  call: '0x16e47a73622ba1fad05b1b30d2b681d653b4339b'
  fn: verifySignature(bytes)(bool)
  args:
  - '0x0f01631584459363c46d4668a1d09c62d3f819b7b335a32a7dc98897b4a927626b0ddb6ddb6b77d0a46f733f562eca3bec6477c6c5e1109faa8646161446bc781b'
  is: true
  says: the master's signature of the fixed hash, taken from its 2024 call, is still accepted at the block
  for:
  - what
- id: steps-3
  bytecode: '0x16e47a73622ba1fad05b1b30d2b681d653b4339b'
  has: 5b610edf82612520565b610f1e
  says: the third step function calls the signature check at offset 0x2520
  for:
  - what
- id: steps-4
  bytecode: '0x16e47a73622ba1fad05b1b30d2b681d653b4339b'
  has: 5b611c5182612520565b611c90
  says: the fourth step function calls the signature check at offset 0x2520
  for:
  - what
- id: steps-5
  bytecode: '0x16e47a73622ba1fad05b1b30d2b681d653b4339b'
  has: 5b61203a82612520565b612079
  says: the fifth step function calls the signature check at offset 0x2520
  for:
  - what
- id: swap
  bytecode: '0x16e47a73622ba1fad05b1b30d2b681d653b4339b'
  has: 60055f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1663022c0d9f5f670de0b6b3a7640000600154
  says: a step calls swap on the pair in slot 5 with amount0Out 0 and amount1Out slot 1 minus 1e18
  for:
  - what
- id: pair
  storage: '0x16e47a73622ba1fad05b1b30d2b681d653b4339b'
  slot: '0x5'
  is: '0xf047ee812b21050186f86106f6cabdfec35366c6'
  says: the stored pair at the block
  for:
  - what
- id: base
  storage: '0x16e47a73622ba1fad05b1b30d2b681d653b4339b'
  slot: '0x1'
  is: '932793707656293342588'
  says: slot 1, so a step borrows 931.79e18 of the pair's token1
  for:
  - what
- id: pair-code
  code: '0xf047ee812b21050186f86106f6cabdfec35366c6'
  is: contract
  bytes: 11293
  says: the pair has code at the block
  for:
  - what
- id: reserves
  call: '0xf047ee812b21050186f86106f6cabdfec35366c6'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '287523601426789831688518'
  - '1139898578102960595741'
  - '1794893531'
  says: the pair's token1 reserve, 1,139.9e18, covers the 931.79e18 a step borrows
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-16e47a73, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''step one is open'' rests on steps[0] alone; each step flash-swaps through the slot-5
    pair (slot1-1e18 out) with a callback, unread, so the card should say only the step flag and signature were
    read, or read those guards (the card was edited after this answer)'
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from signed-shortcut-lost (LOW) to fixed-signer, INFORMATIONAL PQ-17 (candidate): Master''s
    signed step functions stop if its account moves to real code. The master can never be replaced. The refuter
    disagreed on the step state; after its answer (kept as refute-before-edit.json) the card read the stored pair
    and its reserve (live) and dropped an unbacked removeLiquidity claim; the third card check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Brief checks settle it: ecrecover of a fixed hash must equal the unchangeable master (no address store, no ERC-1271), the master has no code, step 0 is set and its signature verifies"
  claims: "95b40bd29a75778e26e7b3652e60b3e7a6f45e67354b4acbd42a57a4ed94ed62"
related: []
---

## What happens

Five step functions need the master's call and ECDSA signature of a fixed hash; the master is fixed. If the master's account takes real code, they revert; an EIP-7702 delegation still works. Live at the block: the master has no real code, step 0 is set, its signature verifies and the pair can lend.

## Evidence

- [The code](https://etherscan.io/address/0x16e47a73622ba1fad05b1b30d2b681d653b4339b#code) recovers a fixed hash and accepts only the stored master; it never asks a signer through ERC-1271.
- [The code](https://etherscan.io/address/0x16e47a73622ba1fad05b1b30d2b681d653b4339b#code) has no write of a new master, and its master-only withdraw needs no signature.

## Reviewer notes

### Mechanism

Runtime bytecode only. The internal function at offset 0x2520 recovers the constant hash 0x8f1ac753...3925 with the 0x01 precompile (all gas forwarded) and returns true only when the result is non-zero and equals storage slot 0, the master. Five step functions (selectors 075dc95c, 30013739, 511b1f63, b9bc675d, d5e0c184) each require caller == master, steps[k-1] in the mapping at slot 2, and that signature, then take a flash swap from the pair in slot 5, pass the proceeds on and set steps[k]. The constructor sets the master to the deployer and steps[0] to true; the runtime has no write of an address to storage, so the master cannot change. verifySignature(bytes) exposes the same check as a view. withdraw(address) is master-only and needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e, its shifted form 0x0b135d3f, nor the legacy 0x20c13b0b is in the runtime code.
- Ruled out: a direct twin of the signed act: withdraw needs no signature but does not take the flash swap the step functions take, so the signed act has no direct twin (not PQ-19).
- Ruled out: a setter or upgrade for the master: no address store in the runtime, not a proxy.
- Ruled out: use as an implementation: not a proxy target; it was set up by its own constructor at this address.
- Ruled out: withdraw's ETH branch pays the caller by a 2,300-gas transfer; not claimed as locking anything, since holdings beyond value.usd were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
