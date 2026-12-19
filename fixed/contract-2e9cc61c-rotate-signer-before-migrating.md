---
id: contract-2e9cc61c-rotate-signer-before-migrating
format: 2
title: Pass sale signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the pass signer's account takes real code; the owner can replace it until the sale
  opens.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e9cc61cf4fa6302e82333efc03df30ee0e40496'
  code: bytecode
  code_url: https://etherscan.io/address/0x2e9cc61cf4fa6302e82333efc03df30ee0e40496#code
  proxy_of: '0x066d9fb82de3b0ccbaa5ca71f6b5739f778b371f'
  copies: 1
  upgradeable: 'no'
  admin: '0xdca8975825ae1489fd2654fb67c51be6fd68794a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have owner 0xdca8...794a replace pass signer 0xf6c0...efdc before it takes real code; the setter works until
  2026-12-18 12:00 UTC.
evidence_level: bytecode
checks:
- id: clone-target
  bytecode: '0x2e9cc61cf4fa6302e82333efc03df30ee0e40496'
  has: 363d3d373d3d3d363d73066d9fb82de3b0ccbaa5ca71f6b5739f778b371f5af4
  says: every call is delegated to 0x066d9fb8...371f, with no upgrade slot
  for:
  - evidence-1
  - what
- id: elig
  call: '0x2e9cc61cf4fa6302e82333efc03df30ee0e40496'
  data: '0x0dc14000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: this sale's eligibility mode is 2, a pass sale
  for:
  - what
- id: elig-check
  bytecode: '0x066d9fb82de3b0ccbaa5ca71f6b5739f778b371f'
  has: 5b60ff6005541660038110156109425760020361093357
  says: the pass mint reads the eligibility byte of slot 5 and reverts unless it is 2
  for:
  - what
- id: pub-revert
  call: '0x2e9cc61cf4fa6302e82333efc03df30ee0e40496'
  data: '0xa71bbebe0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xec319c77'
  says: the public mint refuses this pass sale with the wrong-eligibility error
  for:
  - what
- id: one-rec
  bytecode: '0x066d9fb82de3b0ccbaa5ca71f6b5739f778b371f'
  has: 82805260015afa15611c2057
  says: the code's one ecrecover call, a STATICCALL to address 1 with GAS
  for:
  - evidence-1
  - justification
  - what
- id: rec-caller
  bytecode: '0x066d9fb82de3b0ccbaa5ca71f6b5739f778b371f'
  has: 613e9056
  says: the pass mint jumps to the recovery wrapper 0x3e90, its only caller
  for:
  - evidence-1
  - what
- id: signer-slot
  bytecode: '0x066d9fb82de3b0ccbaa5ca71f6b5739f778b371f'
  has: 5b6008546001600160a01b039182169116141590505f
  says: the recovered address is compared with the pass signer in slot 8
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x066d9fb82de3b0ccbaa5ca71f6b5739f778b371f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x066d9fb82de3b0ccbaa5ca71f6b5739f778b371f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x2e9cc61cf4fa6302e82333efc03df30ee0e40496'
  data: '0x957b638d'
  is: '0x000000000000000000000000f6c03082a485f52093abc297fc59c63e0adaefdc'
  says: the pass signer is 0xf6c03082...efdc
  for:
  - action
  - what
- id: signer-code
  code: '0xf6c03082a485f52093abc297fc59c63e0adaefdc'
  is: empty
  says: the pass signer has no code at the block, so its passes recover today
  for:
  - what
- id: start
  call: '0x2e9cc61cf4fa6302e82333efc03df30ee0e40496'
  data: '0xbe9a6555'
  is: '0x000000000000000000000000000000000000000000000000000000006b252040'
  says: the pass window starts at 1,797,595,200 (2026-12-18 12:00 UTC)
  for:
  - action
  - justification
  - what
- id: end
  call: '0x2e9cc61cf4fa6302e82333efc03df30ee0e40496'
  data: '0xefbe1c1c'
  is: '0x000000000000000000000000000000000000000000000000000000006b2671c0'
  says: the pass window ends at 1,797,681,600 (2026-12-19 12:00 UTC)
  for:
  - what
- id: clock-today
  call: '0x2e9cc61cf4fa6302e82333efc03df30ee0e40496'
  data: '0x91ddadf4'
  is: '0x000000000000000000000000000000000000000000000000000000006b0f6d470000000000000000000000000000000000000000000000000000000000000000'
  at: 26538999
  says: 'at 26,538,999 the sale clock reads 2026-12-02 00:58 UTC: the sale is still ahead'
  for:
  - what
- id: owner
  call: '0x2e9cc61cf4fa6302e82333efc03df30ee0e40496'
  data: '0x8da5cb5b'
  is: '0x000000000000000000000000dca8975825ae1489fd2654fb67c51be6fd68794a'
  says: the owner is 0xdca89758...794a
  for:
  - action
  - evidence-2
  - what
- id: owner-code
  nonce: '0xdca8975825ae1489fd2654fb67c51be6fd68794a'
  min: 160
  says: the owner is an active account that sends transactions
  for:
  - action
  - evidence-2
- id: setter-ok
  call: '0x2e9cc61cf4fa6302e82333efc03df30ee0e40496'
  data: '0xd38f579800000000000000000000000000000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111'
  from: '0xdca8975825ae1489fd2654fb67c51be6fd68794a'
  is: 0x
  says: the owner's setter accepts a new pass signer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-ok-today
  call: '0x2e9cc61cf4fa6302e82333efc03df30ee0e40496'
  data: '0xd38f579800000000000000000000000000000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111'
  from: '0xdca8975825ae1489fd2654fb67c51be6fd68794a'
  is: 0x
  at: 26538999
  says: the owner's setter still accepts a new pass signer at 26,538,999
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-other
  call: '0x2e9cc61cf4fa6302e82333efc03df30ee0e40496'
  data: '0xd38f579800000000000000000000000000000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: any caller but the owner is refused
  for:
  - action
- id: setter-write
  bytecode: '0x066d9fb82de3b0ccbaa5ca71f6b5739f778b371f'
  has: 600880546001600160a01b0319166001600160a01b038316179055
  says: the setter writes the new address into the pass signer slot 8
  for:
  - action
  - evidence-2
  - justification
  - what
- id: frozen-gate
  bytecode: '0x066d9fb82de3b0ccbaa5ca71f6b5739f778b371f'
  has: 5b506005549064ffffffffff8260081c1611801590611ea457
  says: the setter compares the clock with the start; once the sale opens it reverts 0xfe829257
  for:
  - action
  - evidence-2
  - justification
  - what
- id: slot-e
  storage: '0x2e9cc61cf4fa6302e82333efc03df30ee0e40496'
  slot: '0xe'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: slot 0xe, which also freezes the setter when set, is zero here
  for:
  - action
  - what
- id: creation
  logs: '0x2e9cc61cf4fa6302e82333efc03df30ee0e40496'
  topic: '0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2'
  from: 26426491
  to: 26426491
  count: 1
  says: the sale was initialized at block 26,426,491 (2026-11-16)
  for:
  - evidence-3
- id: sold-block
  call: '0x2e9cc61cf4fa6302e82333efc03df30ee0e40496'
  data: '0x02c7e7af'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: nothing was sold at the block
  for:
  - evidence-3
- id: sold-today
  call: '0x2e9cc61cf4fa6302e82333efc03df30ee0e40496'
  data: '0x02c7e7af'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  at: 26538999
  says: nothing was sold by block 26,538,999
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2e9cc61cf4fa6302e82333efc03df30ee0e40496'
  is: 0
  says: the sale holds no ETH
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2e9cc61c, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Copy row added in this review (sale clone family dc2aee69): a pass sale opening 2026-12-18 (signer
    0xf6c03082, no code), set up in the study window; the owner''s signer setter works until the start, so filed
    as rotate-signer-before-migrating INFORMATIONAL PQ-17, liveness, candidate (bytecode), not fixed-signer. Refuter
    agreed.'
related: []
---

## What happens

This pass sale, open from 2026-12-18 12:00 UTC for a day, mints only for passes signed with ECDSA by stored signer 0xf6c0...efdc. If that account takes real code, pass mints fail; an EIP-7702 delegation keeps working. The owner can replace the signer until the sale opens.

## Evidence

- [The pass mint](https://etherscan.io/address/0x066d9fb82de3b0ccbaa5ca71f6b5739f778b371f#code), run here through a fixed clone, recovers the pass with ECDSA and compares it with the stored signer; it never asks that account.
- [The owner](https://etherscan.io/address/0xdca8975825ae1489fd2654fb67c51be6fd68794a) can call the signer setter at the block and later; the setter refuses once the sale opens.
- [The sale](https://etherscan.io/address/0x2e9cc61cf4fa6302e82333efc03df30ee0e40496) was created on 2026-11-16, holds no ETH and has sold nothing up to block 26,538,999.

## Reviewer notes

### Mechanism

Unverified EIP-1167 clone of 0x066d9fb8 (no upgrade path); read from bytecode and calls, the decompile only as a lead. The one ecrecover (STATICCALL to address 1 with GAS, pc 0x4159) is reached only from the pass mint 0xff9b3c99 (wrapper 0x3e90), after the eligibility check (slot 5, must be 2; it is 2 here); the recovered address is compared with the pass signer in slot 8 (0xf6c0...efdc, no code, nonce 0). The pass mint then checks the sale clock against start and end (2026-12-18 12:00 to 2026-12-19 12:00 UTC). The owner's setter d38f5798 (pc 0x1d83) writes slot 8 when its first argument is 0 (pc 0x1e39) and reverts 0xfe829257 when the clock has reached the start or slot 0xe is set (pc 0x1daf-0x1dc8, 0x1ea4); slot 0xe is written only by the initializer and is zero here, so the setter succeeds from the owner (an account without code) at 26,438,999 and 26,538,999, and reverts for any other caller. The public mint reverts 0xec319c77 on a pass sale. The factory 0xe00c...22aa can postpone the window while it has not started. Created at block 26,426,491 by the owner through the factory; its only logs to 26,538,999 are the creation transaction's.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed signer (the row's old issue): the owner's setter writes the pass signer and succeeds at the block and at 26,538,999; it freezes only when the sale opens or slot 0xe is set, and slot 0xe is zero here.
- Ruled out: an ERC-1271 route for a signer with code: the code holds neither isValidSignature selector, and the recovery is a plain ecrecover.
- Ruled out: a fixed gas amount: the recovery's STATICCALL takes GAS; and no mint has run here, so there is no tight sender (sold() is 0 at 26,538,999).
- Ruled out: a direct path for buyers: the public mint reverts 0xec319c77 on this pass sale; eligibility 2 is written from input only by the initializer.
- Ruled out: the path closed for good: the sale opens 2026-12-18, after block 26,538,999, whose sale clock reads 2026-12-02.
- Ruled out: copy 0x0025d1f470b337fd2a3930b8531c1ae2441f93a3 (same owner and pass signer, pass sale 2026-12-18 11:00-12:00 UTC, nothing sold) has slot 0xe set and its owner's setter reverts 0xfe829257 at 26,538,999: a fixed-signer row to add; the same signer also serves sale 0x13b6e634 of owner 0x7b10...f186.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
