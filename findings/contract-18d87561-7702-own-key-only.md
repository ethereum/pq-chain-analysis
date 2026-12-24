---
id: contract-18d87561-7702-own-key-only
format: 2
title: Account's funds lock if it takes this own-key logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-12-20
block: 26671451
contract:
  address: '0x18d87561e3d478454214db11d5030adf5b79e148'
  code: bytecode
  code_url: https://etherscan.io/address/0x18d87561e3d478454214db11d5030adf5b79e148#code
  copies: 6
  family: '0x74f6068cf8c37879e9145fd24512e8730680e12fc4da1627dad4684ee99d2812'
value:
  usd: 106
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x18d87561e3d478454214db11d5030adf5b79e148'
  is: delegation
  target: '0xba7a5e581a12c180742e1b6ab221d474d7e6972a'
  bytes: 23
  says: the account's code is a 23-byte EIP-7702 delegation to 0xba7a5e581a12c180742e1b6ab221d474d7e6972a
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: delegate
  code: '0xba7a5e581a12c180742e1b6ab221d474d7e6972a'
  is: contract
  bytes: 3940
  says: the delegate is a 3,940-byte contract
  for:
  - evidence-1
  - what
- id: reg
  bytecode: '0xba7a5e581a12c180742e1b6ab221d474d7e6972a'
  has: 69a3e641ad9b1790c8b0f3d162cfa968fd87162073ffffffffffffffffffffffffffffffffffffffff1663d7dfa0dd
  says: the delegate calls selector 0xd7dfa0dd on 0x69a3e641ad9b1790c8b0f3d162cfa968fd871620
  for:
  - evidence-1
  - what
- id: dcall
  bytecode: '0xba7a5e581a12c180742e1b6ab221d474d7e6972a'
  has: 5f5f365f845af4
  says: the delegate delegatecalls the address it resolves, forwarding all gas
  for:
  - evidence-1
  - what
- id: registry
  call: '0x69a3e641ad9b1790c8b0f3d162cfa968fd871620'
  data: '0xd7dfa0dd'
  is: '0x000000000000000000000000992ca5ec20ab0cdfcec10c179ae135ae8114a565'
  says: the registry call returns 0x992ca5ec20ab0cdfcec10c179ae135ae8114a565
  for:
  - evidence-1
  - what
- id: logic
  code: '0x992ca5ec20ab0cdfcec10c179ae135ae8114a565'
  is: contract
  bytes: 6308
  says: the logic is 6,308 bytes of unverified code
  for:
  - evidence-1
  - evidence-2
  - what
- id: ec
  bytecode: '0x992ca5ec20ab0cdfcec10c179ae135ae8114a565'
  has: 60019060a0016020604051602081039080840390855afa
  says: the logic calls the ecrecover precompile with all remaining gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cmp
  bytecode: '0x992ca5ec20ab0cdfcec10c179ae135ae8114a565'
  has: 73ffffffffffffffffffffffffffffffffffffffff811630146108ea57
  says: the logic masks the recovered address to 160 bits, compares it with ADDRESS and branches to a revert on
    mismatch
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rev
  bytecode: '0x992ca5ec20ab0cdfcec10c179ae135ae8114a565'
  has: 5cd5d233
  says: the mismatch revert carries selector 0x5cd5d233
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x992ca5ec20ab0cdfcec10c179ae135ae8114a565'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is absent from the logic
  for:
  - evidence-2
- id: nolegacy1271
  bytecode: '0x992ca5ec20ab0cdfcec10c179ae135ae8114a565'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the logic
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x18d87561e3d478454214db11d5030adf5b79e148'
  is: '68259834289679941'
  says: the account holds 68,259,834,289,679,941 wei (0.06826 ETH)
  for:
  - evidence-3
  - what
  - whose
- id: nonce
  nonce: '0x18d87561e3d478454214db11d5030adf5b79e148'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-18d87561, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-168, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Unverified EIP-7702 account logic: delegate 0xba7a5e58 (3,940 bytes) resolves 0x992ca5ec (6,308
    bytes) from registry 0x69a3e641 (0xd7dfa0dd) and delegatecalls it; its state-changing entry 0x8cc597ef calls
    ecrecover with all gas, compares the recovered address with ADDRESS and reverts 0x5cd5d233 on mismatch; no ERC-1271
    path, stored key or vouch slot. PQ-20 migration notice, INFORMATIONAL, funds-locked (holds 0.06826 ETH, value.usd
    106, whose users), bytecode candidate. Fix: keep the delegation or move to account logic with another key. Refuter
    agreed.'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the account's 23-byte EIP-7702 delegation resolves to logic calling ecrecover and requiring the recovered address to equal ADDRESS, with no ERC-1271; it holds 0.06826 ETH, fitting PQ-20."
  claims: "1aa1d0d697cccb0872fb06a613e7a48dae217a9da7d8866c8db2010db1c1f97a"
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which keeps working. The logic executes calls when a signature recovers the account's own address; another key is refused. As real code its own key would recover nothing and it could not send transactions, so its funds lock.

## Evidence

- The [account](https://etherscan.io/address/0x18d87561e3d478454214db11d5030adf5b79e148) delegates to 0xba7a5e58, which resolves 0x992ca5ec from 0x69a3e641 and delegatecalls it.
- The [logic](https://etherscan.io/address/0x992ca5ec20ab0cdfcec10c179ae135ae8114a565#code) calls ecrecover with all gas, requires the recovered address to be the account, and has no ERC-1271 selector.
- The [account](https://etherscan.io/address/0x18d87561e3d478454214db11d5030adf5b79e148) holds 0.06826 ETH ($106) and its nonce is 1.

## Reviewer notes

### Mechanism

The account's code is the 23-byte EIP-7702 delegation 0xef0100 || 0xba7a5e58. The delegate (3,940 bytes, unverified) sends every call to its fallback at 0x2d2: it STATICCALLs 0x69a3e641 with selector 0xd7dfa0dd, reads the returned implementation address (0x992ca5ec at the block; reverts if zero) and DELEGATECALLs it with all gas. The implementation (6,308 bytes, unverified) maps selector 0x8cc597ef to 0x5f0: it sets a reentrancy lock with TSTORE at slot 0, reads paused() and isSponsorAllowed(caller) from external contracts, requires caller to be a sponsor or the account itself, checks a deadline and a nonce bitmap, builds an EIP-712 digest, recovers the signer in a helper that calls ecrecover with all remaining gas (0x11c5-0x11d5), masks the result to 160 bits and requires it to equal ADDRESS (0x8b3; mismatch reverts with 0x5cd5d233), marks the nonce used (SSTORE 0x922) and runs the calls (CALL 0x9e9, LOG3 0xad1). This is the only ecrecover call in the code; no stored key exists and neither ERC-1271 selector is present. Under EIP-8151 ecrecover returns empty for an account with real code (a delegation still recovers), so the ADDRESS comparison fails; EIP-3607 stops an account with code from sending transactions.

### Checks

- Header facts: this address alone, at block 26,671,451.
- Ruled out: breaks by itself: the account's code is an EIP-7702 delegation, which EIP-8151 still recovers, and the logic calls ecrecover with all remaining gas (no fixed gas amount).
- Ruled out: another key: the recovered address is masked to 160 bits and compared with ADDRESS; a mismatch reverts with 0x5cd5d233, and neither ERC-1271 selector exists.
- Ruled out: vouch: the implementation's two TSTORE instructions write the reentrancy lock at slot 0, not the EIP-8151 vouch slot derived from keccak256("EIP-8151 vouch") and the signature words; this logic never vouches.
- Ruled out: another fund path: the only CALL in the implementation is inside the execute loop after the ADDRESS check; the only other external calls are STATICCALLs to config contracts; the only SSTORE writes the nonce.
- Ruled out: in use: the account's nonce is 1 and it holds 68,259,834,289,679,941 wei (0.06826 ETH, $106); 90-day activity was not read.
- Ruled out: upgradeable: the delegate resolves the implementation from 0x69a3e641 on every call; what controls that registry was not read. This card describes the code at the block.
- Ruled out: team not stated: no verified source or on-chain name for the account, delegate or logic; no project field.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1 -> 6, every account on the delegate at block 26,671,451 (#3670).
