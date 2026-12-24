---
id: contract-941ba683-7702-own-key-only
format: 2
title: Account stops working if it takes this own-key logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the holder gives the account real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-12-20
block: 26671451
contract:
  address: '0x941ba6835e5b791d5ae5278f9535fd44f9816945'
  code: bytecode
  code_url: https://etherscan.io/address/0x941ba6835e5b791d5ae5278f9535fd44f9816945#code
  copies: 160
  family: '0xbf48cc867146acf4d521d3b8d5bdf59649d700861a1cd8fb43a6b4dd4e666fd1'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x941ba6835e5b791d5ae5278f9535fd44f9816945'
  is: delegation
  target: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  bytes: 23
  says: the account's code is a 23-byte EIP-7702 delegation to 0x000d4c8bd3fcf1d03535d14aa41e7ef560709627
  for:
  - action
  - evidence-2
  - justification
  - what
- id: logic
  code: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  is: contract
  bytes: 3924
  says: the delegate is 3,924 bytes of unverified code
  for:
  - evidence-1
  - evidence-3
  - what
- id: ec
  bytecode: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  has: 60015afa15610e7257
  says: the delegate calls the ecrecover precompile (address 1) with all remaining gas and checks its success
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  has: '30810361062957'
  says: after recovery the code compares the recovered address with ADDRESS at 0x3e5 and reverts on mismatch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel81
  bytecode: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  has: 6381d51aa9
  says: the delegate's dispatcher has selector 0x81d51aa9
  for:
  - notes
- id: sel1271
  bytecode: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  has: 1626ba7e
  absent: true
  says: the delegate's bytecode has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - evidence-3
  - what
- id: sel1271b
  bytecode: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  has: 20c13b0b
  absent: true
  says: the delegate's bytecode has no legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-3
  - what
- id: vouch
  bytecode: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  has: 0a49df071b52ad385cf3b868cfb9a22dcb15cf05316eb181a1c94a3b7ef68e19
  absent: true
  says: the delegate's bytecode carries no EIP-8151 vouch prefix
  for:
  - notes
- id: nonce
  nonce: '0x941ba6835e5b791d5ae5278f9535fd44f9816945'
  is: 58
  says: the account's nonce is 58
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x941ba6835e5b791d5ae5278f9535fd44f9816945'
  is: '676994796000'
  says: the account holds 676,994,796,000 wei at the block
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless it vouches; an EIP-7702 delegation still
    recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - justification
  - what
- id: sigrevert
  call: '0x941ba6835e5b791d5ae5278f9535fd44f9816945'
  data: '0x81d51aa900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000140000000000000000000000000d94e5264cb3af8b9255fff5af6cb89ade2f29e040000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000006b49d20000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000410000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x6d502bbf'
  says: a sweep call with valid fields and a signature recovering 0 reverts 0x6d502bbf carrying ADDRESS
  for:
  - evidence-1
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-941ba683, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: 'agree: evidence-1 / what-2: the author''s cmp check (30831461069456, at 0x7ef) is an ADDRESS comparison
    in the element-validation loop, not the signature check; the recovered-address comparison is 30810361062957
    at 0x3e5 (my sigcmp check). (the card was edited after this answer)'
- who: reader-168, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Unverified EIP-7702 delegate 0x000d4c8b (3,924 bytes): selector 0x81d51aa9 sweep calls ecrecover
    with all gas (0xe68), compares the recovered address with ADDRESS (0x3e5) and reverts on mismatch; no ERC-1271
    path, no stored key, no vouch. PQ-20 migration notice, INFORMATIONAL, funds-locked (holds 676,994,796,000 wei
    and 9,618 USDC base units; value.usd rounds to $0), bytecode candidate. Reader correction from the refuter''s
    non-blocking note: the compare check now cites the signature comparison at 0x3e5 (bytecode 30810361062957) and
    a dummy-signature call check backs the revert. Fix: keep the delegation or move to logic with another key. Refuter
    agreed.'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm a 23-byte delegation to 3,924-byte logic that recovers with ecrecover and compares to ADDRESS, no ERC-1271 path, bad-signature call reverts 0x6d502bbf; PQ-20 fits, no duplicate."
  claims: "3fb34f4b8b87724b4bd13f5cc439695c5037984379ced1d7e863a4ea93b3e64b"
related: []
---

## What happens

This account delegates by EIP-7702 to unverified logic that keeps working. That logic accepts a signature only when ecrecover recovers the account's own address and has no ERC-1271 path. As real code its own key recovers nothing, EIP-3607 stops its transactions, and its funds lock.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0x000d4c8bd3fcf1d03535d14aa41e7ef560709627#code) recovers with ecrecover and compares the recovered address with ADDRESS.
- The [account](https://etherscan.io/address/0x941ba6835e5b791d5ae5278f9535fd44f9816945) holds a 23-byte EIP-7702 delegation to that code, nonce 58, and 676,994,796,000 wei.
- The [delegate's bytecode](https://etherscan.io/address/0x000d4c8bd3fcf1d03535d14aa41e7ef560709627#code) has neither ERC-1271 selector, so it never asks an account with real code.

## Reviewer notes

### Mechanism

The account's code at block 26,671,451 is a 23-byte EIP-7702 delegation (0xef0100 || 0x000d4c8bd3fcf1d03535d14aa41e7ef560709627). The delegate is 3,924 bytes of unverified code, not a proxy (no DELEGATECALL). Its dispatcher has 13 selectors including 0x81d51aa9 (0x67), which jumps to 0x293. That function takes a signature and a list of token transfers: it sets a transient reentrancy guard on slot 0xf2be... (TLOAD at 0x30b, TSTORE at 0x333), recovers the signer through the helper at 0xdea-0xe71 (length 0x41, s <= n/2, v 27 or 28, then STATICCALL to precompile 1 with all remaining gas at 0xe65-0xe68, returning mload(0) or 0), compares the recovered address with ADDRESS (0x3e4-0x3eb; the shared check routine also compares with ADDRESS at 0x7ef), reverts on mismatch (0x629, 0x7ff), bumps a stored nonce (SSTORE at 0x406) and calls transfer(address,uint256) on each listed token (0xa9059cbb at 0x463, CALL at 0x47f). Neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the bytecode. Under EIP-8151 ecrecover returns nothing when the recovered account has real code (a delegation still recovers), and EIP-3607 stops an account with real code sending transactions.

### Checks

- Header facts: this address alone, at block 26,671,451.
- Ruled out: No ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the delegate's bytecode.
- Ruled out: No fixed gas: the ecrecover call forwards all remaining gas (PUSH1 1, GAS, STATICCALL at 0xe65-0xe68), so no gas amount fixed in the code fails for senders.
- Ruled out: No stored-key or owner path seen: the recovered address is compared with ADDRESS (and the delegate's own address at 0x7bb); no ERC-1271 selector is present.
- Ruled out: Not a proxy: the delegate has no DELEGATECALL opcode; the account's 23-byte code is the delegation itself.
- Ruled out: The amended text's vouch does not apply: the delegate's TSTORE at 0x333 and 0x613 writes its own transient guard slot 0xf2be109e2efe6091da8d4a07f19912386effccb40f96e0c3907e85594e09e89b, and the EIP-8151 vouch prefix 0x0a49df071b52ad385cf3b868cfb9a22dcb15cf05316eb181a1c94a3b7ef68e19 is absent from its bytecode.
- Ruled out: In use: the account's nonce is 58 and it holds 676,994,796,000 wei (value $0 at the block: 0 ETH priced plus 1 priced token worth $0). 90-day activity was not read.
- Ruled out: No team stated: no verified source or on-chain name for the account or the delegate.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1 -> 160, every account on the delegate at block 26,650,000 (#3670); 2 left out, in another delegate's list.
