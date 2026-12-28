---
id: contract-11fc92ea-7702-own-key-only
format: 2
title: Obsidian sweep logic stops working if an account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an account takes this logic as real code; its holder can keep the delegation or move
  first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11fc92eaad758a0bf6299686a41ff36179632b86'
  code: bytecode
  code_url: https://etherscan.io/address/0x11fc92eaad758a0bf6299686a41ff36179632b86#code
  copies: 2
  family: 5d58c9f7064e196b2decc81b12f9e5bc
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic with another key, before the account takes real code.
evidence_level: bytecode
checks:
- id: selsweep
  selector: '0x11fc92eaad758a0bf6299686a41ff36179632b86'
  fn: executeSweep(address,address[],uint256,uint256,bytes,uint256)
  says: the code dispatches executeSweep, the function that moves ETH and tokens out
  for:
  - evidence-1
  - what
- id: natfail
  bytecode: '0x11fc92eaad758a0bf6299686a41ff36179632b86'
  has: 447261696e4578656375746f723a206e6174697665207377656570
  says: 'the code has a native sweep revert (DrainExecutor: native sweep ...), so it sends the account''s ETH out'
  for:
  - what
- id: ecr
  bytecode: '0x11fc92eaad758a0bf6299686a41ff36179632b86'
  has: 447261696e4578656375746f723a2065637265636f766572206661696c6564
  says: the code reverts with ecrecover failed when the recovery gives no address
  for:
  - action
  - justification
  - what
- id: stranger
  call: '0x11fc92eaad758a0bf6299686a41ff36179632b86'
  fn: executeSweep(address,address[],uint256,uint256,bytes,uint256)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - []
  - '0'
  - '4102444800'
  - 0x
  - '0'
  from: '0x00000000000000000000000000000000000000bb'
  reverts_with: 'DrainExecutor: not executor'
  says: any other caller is refused before the signature is read
  for:
  - evidence-2
  - what
- id: exec
  call: '0x11fc92eaad758a0bf6299686a41ff36179632b86'
  fn: executor()(address)
  is: '0xc6148F06df42a82fdCfD01D7b85203BCeaB42281'
  says: the fixed executor is 0xc6148f06df42a82fdcfd01d7b85203bceab42281
  for:
  - evidence-2
  - what
- id: execconst
  bytecode: '0x11fc92eaad758a0bf6299686a41ff36179632b86'
  has: 7f000000000000000000000000c6148f06df42a82fdcfd01d7b85203bceab4228116
  says: the caller check masks CALLER to 20 bytes and ANDs it with the executor as a constant in the code
  for:
  - evidence-2
- id: badsig
  call: '0x11fc92eaad758a0bf6299686a41ff36179632b86'
  fn: executeSweep(address,address[],uint256,uint256,bytes,uint256)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - []
  - '0'
  - '4102444800'
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  - '0'
  from: '0xc6148F06df42a82fdCfD01D7b85203BCeaB42281'
  reverts_with: 'DrainExecutor: bad signature'
  says: even from the executor a 65-byte signature that does not recover to this account is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nobal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x11fc92eaad758a0bf6299686a41ff36179632b86'
  is: '0'
  says: this address holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-11fc92ea, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified EIP-7702 delegate logic: executeSweep sweeps the account''s ETH and tokens only when
    one fixed executor calls it with a signature that recovers to the account itself; no stored key, no setter,
    no ERC-1271 path. Real code at the account would stop it, while a delegation keeps working: LOW to INFORMATIONAL,
    PQ-20, a candidate on bytecode. Which accounts delegate to it is not readable through the node and stays a question
    on the card, so impact is liveness. The refuter agreed.'
- who: "reader-123"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSweep (0xabec840c) needs the fixed executor and a signature recovering to ADDRESS ('bad signature'); no 1271, no stored key, no other fund-moving function; checks all pass on the node."
  claims: "6bb6e1f268d1f88df9ead697117eb62e0f9080496812c6ef43a00117c29bbe49"
related: []
---

## What happens

This is EIP-7702 delegate logic that sweeps an account's ETH and tokens when its one fixed executor submits a signature made by the account itself. With real code at the account, that signature no longer recovers, so the sweep stops; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x11fc92eaad758a0bf6299686a41ff36179632b86#code) of executeSweep refuses a signature that does not recover to the account itself (bad signature).
- The same [bytecode](https://etherscan.io/address/0x11fc92eaad758a0bf6299686a41ff36179632b86#code) lets only one fixed executor address call executeSweep.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode (opcode walk and a decompiler). Eight selectors dispatch: executeSweep(address,address[],uint256,uint256,bytes,uint256) 0xabec840c, two views that check a signature or build its digest (0x15b077d9, 0xceeb8f26), executor(), domainSeparator(), NAME() 'Obsidian', VERSION() '1', and a constant 0x57bb624b (0.05 ETH, the largest ETH reserve a sweep may leave). executeSweep requires CALLER to equal a fixed executor constant, a deadline not passed, a 65-byte signature with v 27 or 28 and low s, runs ecrecover over an EIP-712 digest that names address(this), and requires the recovered address to equal ADDRESS (revert 'bad signature'). It then sends the ETH balance above the reserve and each listed token's balance to the destination. The opcodes have no SLOAD, SSTORE, DELEGATECALL or ORIGIN; the only STATICCALLs are ecrecover and balanceOf. So no stored key, no ERC-1271 path, no setter. Under EIP-8151 an account with real code recovers nothing, so the check can never pass there.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: no isValidSignature selector and no call besides ecrecover and balanceOf (opcode walk), so a signer with real code is never asked.
- Ruled out: stored key or setter: no SLOAD or SSTORE in the code, and the executor is a constant; nothing can replace either.
- Ruled out: direct path without a signature: the executor call needs a valid signature too (an empty one reverts 'bad signature length'); no other function moves funds.
- Ruled out: this address itself is a deployed contract (nonce 1, no key), holds 0 ETH and 0 of the 60 priced tokens at the block; it is the delegate, and the card stands for the accounts that delegate to it.
- Ruled out: a fixed gas amount for the recovery: ecrecover is called with all gas forwarded (no PUSH2 0x0bb8 before the STATICCALL), so no gas finding sits beside this notice.

### Questions

- Which accounts delegate to this address at block 26,438,999, what do they hold, and are they used? A delegation is not logged, and I cannot list accounts from the node; the holdings of those accounts decide whether impact is funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
