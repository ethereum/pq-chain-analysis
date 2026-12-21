---
id: contract-a4c96a90-wallets-fixed-signers
format: 2
title: Multisig wallet locks once two of its three fixed owners take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless two of the three owners move their accounts to real code; no function replaces
  an owner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4c96a9012a3aa9ca88a25815ca4aab5eb31a279'
  code: bytecode
  code_url: https://etherscan.io/address/0xa4c96a9012a3aa9ca88a25815ca4aab5eb31a279#code
  copies: 2
  family: 84905537889ab61bbfa72bd1a094057a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Move out anything the wallet holds, with two owner signatures, before two of its three owners move their
  accounts to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xa4c96a9012a3aa9ca88a25815ca4aab5eb31a279'
  has: 6020604051602081039080840390855afa
  says: the recovery STATICCALL to the precompile pushed earlier (PUSH1 0x01) forwards all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0xa4c96a9012a3aa9ca88a25815ca4aab5eb31a279'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash carries the Ethereum Signed Message prefix of an ECDSA signature
  for:
  - what
- id: ownercheck
  bytecode: '0xa4c96a9012a3aa9ca88a25815ca4aab5eb31a279'
  has: '6003600084838151811061160357611603612232'
  says: each recovered address is looked up in the owner mapping at slot 3
  for:
  - evidence-1
  - justification
  - what
- id: maxsigs
  bytecode: '0xa4c96a9012a3aa9ca88a25815ca4aab5eb31a279'
  has: '600454861115'
  says: the signature count is compared with the owner count in slot 4
  for:
  - what
- id: minsigs
  bytecode: '0xa4c96a9012a3aa9ca88a25815ca4aab5eb31a279'
  has: '6005548610'
  says: the signature count is compared with the required count in slot 5
  for:
  - evidence-1
  - what
- id: owners
  call: '0xa4c96a9012a3aa9ca88a25815ca4aab5eb31a279'
  fn: getOwners()(address[])
  is:
  - '0x083bf11982fc072e3c08e7ecdd60422601aaa14e'
  - '0x438e319185fd9a8e08566442f7650e514060d80e'
  - '0x0e92278e7f4a4c713d4f1fc555d86e8f93becc1b'
  says: the wallet's three owners
  for:
  - action
  - evidence-1
  - what
- id: required
  call: '0xa4c96a9012a3aa9ca88a25815ca4aab5eb31a279'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are required
  for:
  - action
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xa4c96a9012a3aa9ca88a25815ca4aab5eb31a279'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xa4c96a9012a3aa9ca88a25815ca4aab5eb31a279'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: factoryonly
  bytecode: '0xa4c96a9012a3aa9ca88a25815ca4aab5eb31a279'
  has: 336001600160a01b037f000000000000000000000000f33d99c4b513b3ea278d873b6fdb1674e24fa16c1614
  says: the owner setter compares msg.sender with the factory address fixed in the code
  for:
  - evidence-2
  - justification
  - what
- id: forbidden
  call: '0xa4c96a9012a3aa9ca88a25815ca4aab5eb31a279'
  data: '0x74f9b9e80000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Fintoch: FORBIDDEN'
  says: the owner setter refuses a caller that is not the factory
  for:
  - evidence-2
  - what
- id: factory
  call: '0xa4c96a9012a3aa9ca88a25815ca4aab5eb31a279'
  fn: factory()(address)
  is: '0xf33d99c4b513b3ea278d873b6fdb1674e24fa16c'
  says: the factory that alone may set the owners
  for:
  - evidence-2
  - what
- id: fcreate2
  bytecode: '0xf33d99c4b513b3ea278d873b6fdb1674e24fa16c'
  has: f5604051630e9f373d60e31b81529091506001600160a01b038216906374f9b9e8
  says: the factory calls the owner setter on the address CREATE2 just returned
  for:
  - evidence-2
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa4c96a9012a3aa9ca88a25815ca4aab5eb31a279'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa4c96a9012a3aa9ca88a25815ca4aab5eb31a279'
  is: 0
  says: the wallet holds no USDT, the token named in its stored borrow info
  for:
  - what
- id: borrowtoken
  storage: '0xa4c96a9012a3aa9ca88a25815ca4aab5eb31a279'
  slot: 2
  is: '0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
  says: the stored borrow info names USDT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-a4c96a90, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified 2-of-3 ECDSA wallet created by factory 0xf33d99c4: all seven fund paths need ECDSA
    signatures from 2 of 3 distinct owners, with no ERC-1271 path and no unsigned owner path; only the factory sets
    owners, right after CREATE2, so no function replaces one. The recovery gets all remaining gas. Re-rated from
    HIGH to INFORMATIONAL (PQ-17, migration notice): it locks once two owners move their accounts to real code.
    It holds 0 ETH and 0 USDT at the block; project left empty (only revert strings name Fintoch). The refuter agrees;
    no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and header fact holds on the node. The wallet's owners or signers are fixed at creation with no setter and no ERC-1271 path, they have no code, and the recovery is not gas-capped, so nothing breaks until enough key holders move their accounts to real code: a migration notice (INFORMATIONAL, PQ-17), as AGENTS.md rules. Holdings match the reads."
  claims: "10c1b5fab616ca8ee496ad382f573aff3c0957a9fc31a948594228adcab95f47"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet moves funds only when two of its three fixed owners sign with ECDSA. No function replaces an owner, so once two owners' accounts take real code nothing leaves; an EIP-7702 delegation keeps working. It holds no ETH or USDT now.

## Evidence

- The [bytecode](https://etherscan.io/address/0xa4c96a9012a3aa9ca88a25815ca4aab5eb31a279#code) recovers each signature with ecrecover and needs 2 distinct addresses from its list of 3 owners.
- Only the [factory](https://etherscan.io/address/0xf33d99c4b513b3ea278d873b6fdb1674e24fa16c) may set the owners, and it does so on the wallet its CREATE2 has just created.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The seven non-view functions besides the owner setter (selectors 0x01173672, 0xa24f31e1, 0x3bc33417, 0xb7d5e564, 0x85b2566a, 0xddb74ed9, 0x671a2559) go through one of two signature checks. Each requires the number of signatures to be at most the owner count (slot 4, 3) and at least required (slot 5, 2), hashes the call under the Ethereum Signed Message prefix, recovers each (v+27, r, s) through a STATICCALL to precompile 1 that forwards all remaining gas, and passes the recovered list to one routine (0x15cb) that requires every address to be an owner (mapping slot 3) and all to be distinct; otherwise it reverts. The owner setter 0x74f9b9e8 requires msg.sender to equal the immutable factory 0xf33d99c4... (revert 'Fintoch: FORBIDDEN') and writes owners, required and borrowInfo. The factory calls 0x74f9b9e8 only on the address its CREATE2 has just returned, in both of its creating functions. The wallet code has no SELFDESTRUCT, so CREATE2 cannot redeploy at this address and the setter cannot run here again. With two owners' accounts holding real code, at most one owner recovers and every signed path reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a direct call by an owner instead of signatures: the code reads CALLER only in the receive path (deposit event) and in the factory guard of the owner setter.
- Ruled out: a fixed gas amount to the precompile: both recovery STATICCALLs forward GAS, so nothing breaks with nobody migrating.
- Ruled out: a function that moves funds without signatures: eth_call of each of the seven fund and config functions at the block, with 1 ETH and 1 USDT unit overridden into the wallet, from a non-owner, with no signatures or with two junk signatures, reverted in every case.
- Ruled out: replacing owners: the only writer is 0x74f9b9e8, which reverts 'Fintoch: FORBIDDEN' for any caller but the factory; the factory calls it only on a fresh CREATE2 result.
- Ruled out: a recovery that cannot run today: all three owners hold no code at the block; owner 0x083bf119... has sent 15 transactions, the other two none and are presumed live.
- Ruled out: the project: the revert strings name Fintoch, but no verified source or team record confirms it, so the project is left unset.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
