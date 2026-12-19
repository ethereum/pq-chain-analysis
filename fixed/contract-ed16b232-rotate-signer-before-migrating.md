---
id: contract-ed16b232-rotate-signer-before-migrating
format: 2
title: Swap vouchers stop working if the keeper's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the keeper's account moves to real code; the owner can set a new keeper first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed16b232e33297943cf92d748dbe41bbcf45e667'
  code: bytecode
  code_url: https://etherscan.io/address/0xed16b232e33297943cf92d748dbe41bbcf45e667#code
  proxy_of: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4141fa6ec5c1f303159c0ea7d5918e3a05ba7061'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new keeper with setKeeper before moving the keeper's account to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: keeper-instant
  bytecode: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  has: 5b6001546001600160a01b03166111188288886119ef565b6001600160a01b03161461113f57
  says: instantSwap compares the recovered address with storage slot 1, the keeper
  for:
  - evidence-1
  - justification
  - what
- id: keeper-xchain
  bytecode: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  has: 5b6001546001600160a01b03166106c68288886119ef565b6001600160a01b0316146106ed57
  says: instantSwapCrossChain compares the recovered address with storage slot 1, the keeper
  for:
  - evidence-1
  - what
- id: keeper
  call: '0xed16b232e33297943cf92d748dbe41bbcf45e667'
  fn: keeper()(address)
  is: '0x4141fa6ec5c1f303159c0ea7d5918e3a05ba7061'
  says: the keeper at the block is 0x4141…7061
  for:
  - evidence-2
  - what
- id: owner
  call: '0xed16b232e33297943cf92d748dbe41bbcf45e667'
  fn: owner()(address)
  is: '0x4141fa6ec5c1f303159c0ea7d5918e3a05ba7061'
  says: the owner is the same account as the keeper
  for:
  - evidence-2
  - what
- id: keeper-code
  code: '0x4141fa6ec5c1f303159c0ea7d5918e3a05ba7061'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the keeper's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: no1271
  bytecode: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  has: 631626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: setkeeper-sel
  selector: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  fn: setKeeper(address)
  says: the code has setKeeper
  for:
  - action
- id: setkeeper-store
  bytecode: '0x8386b18726274330c2ee304b0198a2a4bfb69f90'
  has: 5b610f4e612151565b600180546001600160a01b0319166001600160a01b038316908117909155
  says: setKeeper runs the owner check and writes the new keeper into slot 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-ok
  call: '0xed16b232e33297943cf92d748dbe41bbcf45e667'
  data: '0x748747e6000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x4141fa6ec5c1f303159c0ea7d5918e3a05ba7061'
  is: 0x
  says: the owner can call setKeeper at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-denied
  call: '0xed16b232e33297943cf92d748dbe41bbcf45e667'
  data: '0x748747e6000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: anyone else calling setKeeper is refused as not the owner
  for:
  - evidence-2
  - what
- id: keeper-live
  nonce: '0x4141fa6ec5c1f303159c0ea7d5918e3a05ba7061'
  is: 218
  says: the keeper and owner account has sent 218 transactions, so its key is live
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ed16b232, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row (proxy running unverified 0x8386b187). PQ-17 INFORMATIONAL, a candidate (bytecode evidence):
    instantSwap and instantSwapCrossChain accept a voucher only when ECDSA recovers the keeper in slot 1, no ERC-1271,
    all gas; the owner (same account, EIP-7702 delegated, 218 txs) can setKeeper. The refuter disassembled the code
    independently and agrees. The author''s second issue (fillOrder recovers the order maker''s signature) has its
    own added row.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source or the disassembled code and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored key or role, no ERC-1271 path exists, and the stated party can replace the key or upgrade as the calls show; candidates keep their open questions; no other card covers this address."
  claims: "cf60b37f79991302db41b2bfd82e66f70b5ea5ec1375ccc2e381efc12b24e37c"
related: []
---

## What happens

This swap contract accepts a voucher only if the ECDSA signature on it recovers to the stored keeper. If the keeper's account moves to real code, every voucher fails; its EIP-7702 delegation today keeps working. The owner, the same address, can set a new keeper.

## Evidence

- The [contract's code](https://etherscan.io/address/0x8386b18726274330c2ee304b0198a2a4bfb69f90#code) compares the address recovered from a voucher signature with the stored keeper.
- [setKeeper](https://etherscan.io/address/0xed16b232e33297943cf92d748dbe41bbcf45e667#readProxyContract) replaces the keeper and only the owner can call it; owner and keeper are one account.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy for unverified code, read from its disassembly. instantSwap and instantSwapCrossChain each take a voucher and a signature: one internal routine checks the signature is 65 bytes with v 27 or 28 and calls the ecrecover precompile with all remaining gas, reverting on a zero result; the caller then compares the result with storage slot 1 (keeper()) and reverts if it differs. instantSwap first requires the caller to be the voucher's user and checks a deadline and a used-voucher map. setKeeper (selector 0x748747e6) runs the owner check (OwnableUnauthorizedAccount for anyone else) and writes slot 1. owner() and keeper() both return 0x4141fa6e…7061, an account with an EIP-7702 delegation and 218 transactions, so the key is live and EIP-8151 still recovers it today. The code also has upgradeToAndCall (UUPS), gated by the same owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a keeper with code: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) selector is pushed in the code.
- Ruled out: a fixed gas amount: the ecrecover call passes GAS, all remaining gas, so the new recovery price breaks nothing by itself.
- Ruled out: a signature another party relied on: a voucher holder who cannot use it after the keeper migrates only does not swap, and the owner can install a new keeper to sign new vouchers.
- Ruled out: fillOrder is callable only by the keeper and recovers the order maker's signature, compared with an address in the order: that is a separate issue about makers (not this card), for the reader to file as its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
