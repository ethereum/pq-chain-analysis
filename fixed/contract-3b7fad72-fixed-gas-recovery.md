---
id: contract-3b7fad72-fixed-gas-recovery
format: 2
title: This wallet's signed calls fail under EIP-8151; a direct owner call still works
status: candidate
severity: LOW
justification: No update path, but an owner keeps the same act by calling the wallet directly, which skips every
  signature check.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1'
  code: bytecode
  code_url: https://etherscan.io/address/0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Execute from an owner's account by calling the wallet directly; calls carrying owner signatures revert once
  EIP-8151 is live.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1'
  has: 6001610bb8f150
  says: the call to precompile 0x01 gets a constant 3,000 gas and its success flag is dropped
  for:
  - action
  - evidence-1
  - justification
  - what
- id: revert
  bytecode: '0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1'
  has: 60605182811115813314171560c0578889fd
  says: the word at 0x60 must be above the previous signer and differ from the caller, else the call reverts
  for:
  - action
  - evidence-1
  - what
- id: direct
  bytecode: '0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1'
  has: 33545b305481101560d557
  says: the weight counter starts at the caller's weight; the loop is skipped once it reaches the stored threshold
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec
  bytecode: '0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1'
  has: 5b505050508160010184558384848360e05161010051f4
  says: the loop's exit at 0xd5 is a JUMPDEST that increments the nonce and runs the call by DELEGATECALL
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  storage: '0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1'
  slot: '0x0000000000000000000000003b7fad72773e034a62a595fa59f53f6a5ddd1fc1'
  is: 1
  says: the threshold is 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: counter
  storage: '0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1'
  slot: '0x0'
  is: 0
  says: 'the nonce, incremented on every execution, is 0: the wallet never ran a call'
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1'
  is: 10000000
  says: the wallet holds 10,000,000 wei
  for:
  - what
- id: no-proxy
  storage: '0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: noupgrade
  selector: '0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151 at the study''s pinned commit: a successful recovery costs 3,200 gas (warm) or 6,100 (cold)'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-3b7fad72, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Unverified 249-byte wallet: its recovery loop gives the precompile a fixed 3,000 gas (fails under
    EIP-8151), but a CALLER branch skips the loop when the caller''s stored weight meets the threshold (1); its
    one owner (0xf498...45ff, weight 1, no code) still executes directly. The same act stays open: re-rated HIGH
    to LOW, PQ-14. Refuter agreed with no objection.'
related: []
---

## What happens

This wallet runs a call for its owners, either when an owner calls it or on owner signatures checked with a fixed 3,000 gas. Under EIP-8151 every signed call reverts; with the threshold at 1, an owner's own call still works. It has never run a call and holds 10 million wei.

## Evidence

- [Bytecode](https://etherscan.io/address/0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1#code) calls the precompile with a fixed 3,000 gas and reverts unless a new, higher address comes back.
- [Bytecode](https://etherscan.io/address/0x3b7fad72773e034a62a595fa59f53f6a5ddd1fc1#code) skips all signature checks when the caller's stored weight reaches the threshold, which is 1.

## Reviewer notes

### Mechanism

With calldata, the code builds an EIP-712 digest over (typehash, this address, nonce in slot 0, target, value, keccak of data). It starts a weight counter at sload(CALLER) and loops while counter < sload(ADDRESS) (the threshold, 1 at the block): offsets 0x92-0x9b, CALLER SLOAD JUMPDEST ADDRESS SLOAD DUP2 LT ISZERO PUSH1 0xd5 JUMPI; byte 0xd5 is 0x5b. Inside the loop each (v, r, s) is sent to 0x01 with PUSH2 0x0bb8 (3,000) gas and the call flag is POPped (0xa8-0xad); the word at 0x60 is the recovered address, which must be above the previous one and differ from CALLER, else REVERT (0xae-0xbf); its stored weight is added. After the loop the nonce is incremented and the call runs by DELEGATECALL (0xd5-0xf3). Under EIP-8151 the 3,000-gas call fails, the word at 0x60 stays 0 on the first signature (and repeats the previous address after), so the order check reverts: every signed execution dies, with nobody migrating. An address whose own weight reaches the threshold jumps straight to 0xd5 and executes with no recovery; with threshold 1 that is any address with a nonzero weight. The code has no upgrade or proxy, so the 3,000 gas is permanent; owners could still change storage through their own DELEGATECALL, not the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old claim that nothing can be executed: the CALLER branch at 0x92-0x9b jumps past the recovery loop to the DELEGATECALL when the caller's weight reaches the threshold (1).
- Ruled out: a wrong verdict instead of a revert: a failed recovery leaves 0 (or the previous address) at 0x60, which fails the strictly-increasing check and reverts.
- Ruled out: a proxy: the code is 249 bytes with no proxy slot and no upgrade function.

### Questions

- Which addresses did the creation transaction give a nonzero weight (the storage slot keyed by the address itself), and are any of them live accounts? The card's direct path holds for every such owner, but no read at the block names them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
