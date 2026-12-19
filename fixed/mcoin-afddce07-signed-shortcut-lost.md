---
id: mcoin-afddce07-signed-shortcut-lost
format: 2
title: MCOIN holders whose accounts take real code lose signed permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the permit shortcut is lost when a holder moves to real code; approve still sets allowances.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xafddce07021fb51d8d197fddcbe810c267dbe749'
  name: MCOIN
  code: verified
  code_url: https://etherscan.io/address/0xafddce07021fb51d8d197fddcbe810c267dbe749#code
  copies: 3
  family: 3217d7f7a91a41bfad3a8125c51ee968
  upgradeable: 'no'
  admin: '0xaf2587b7e09d7816fc0867ea3a8b3058bbaaa16f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to set allowances with approve, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xafddce07021fb51d8d197fddcbe810c267dbe749'
  fn: name()(string)
  is: MCOIN
  says: the token's name is MCOIN
  for:
  - what
- id: permit-ok
  call: '0xafddce07021fb51d8d197fddcbe810c267dbe749'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b97ed7dd0de0d1334d5ceb95805eadc4c8db449828bb5856cc89dad149a7d2b833217fdad957318ae8ea091dbd5910abdffbf64bc3cd406f51cd7f4ec0d155be5'
  is: 0x
  says: permit accepts an ECDSA signature by test key 1 (holder 0x7e5f...5bdf) at the block
  for:
  - justification
  - what
- id: approve-ok
  call: '0xafddce07021fb51d8d197fddcbe810c267dbe749'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: a holder sets an allowance by calling approve directly, without a signature
  for:
  - action
  - justification
  - what
- id: paused
  call: '0xafddce07021fb51d8d197fddcbe810c267dbe749'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: permit-when-paused
  call: '0xafddce07021fb51d8d197fddcbe810c267dbe749'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b97ed7dd0de0d1334d5ceb95805eadc4c8db449828bb5856cc89dad149a7d2b833217fdad957318ae8ea091dbd5910abdffbf64bc3cd406f51cd7f4ec0d155be5'
  override:
    '0xafddce07021fb51d8d197fddcbe810c267dbe749':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: 'with the paused flag (slot 11) set, permit still passes: pause does not gate it'
  for:
  - what
- id: paused-slot
  call: '0xafddce07021fb51d8d197fddcbe810c267dbe749'
  fn: paused()(bool)
  override:
    '0xafddce07021fb51d8d197fddcbe810c267dbe749':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: true
  says: slot 11 is the paused flag
  for:
  - what
- id: permit-when-blacklisted
  call: '0xafddce07021fb51d8d197fddcbe810c267dbe749'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b97ed7dd0de0d1334d5ceb95805eadc4c8db449828bb5856cc89dad149a7d2b833217fdad957318ae8ea091dbd5910abdffbf64bc3cd406f51cd7f4ec0d155be5'
  override:
    '0xafddce07021fb51d8d197fddcbe810c267dbe749':
      stateDiff:
        '0xd688dd33c450e76458d774a966e0224c94ea6c2ed25f24d1708b07e3712bfccb': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: 'with the holder blacklisted, permit still passes: the blacklist does not gate it'
  for:
  - what
- id: blacklist-slot
  call: '0xafddce07021fb51d8d197fddcbe810c267dbe749'
  fn: isBlacklisted(address)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0xafddce07021fb51d8d197fddcbe810c267dbe749':
      stateDiff:
        '0xd688dd33c450e76458d774a966e0224c94ea6c2ed25f24d1708b07e3712bfccb': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: true
  says: the overridden slot is the holder's blacklist entry
  for:
  - what
- id: permit-1271-refused
  call: '0xafddce07021fb51d8d197fddcbe810c267dbe749'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c97ed7dd0de0d1334d5ceb95805eadc4c8db449828bb5856cc89dad149a7d2b833217fdad957318ae8ea091dbd5910abdffbf64bc3cd406f51cd7f4ec0d155be5'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  reverts_with: '0x4b800e46'
  says: with holder code answering the ERC-1271 magic value, a signature not recovering to the holder is still refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xafddce07021fb51d8d197fddcbe810c267dbe749'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xafddce07021fb51d8d197fddcbe810c267dbe749'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the supply is 100,000,000 MCOIN (18 decimals)
  for:
  - evidence-2
- id: owner-balance
  call: '0xafddce07021fb51d8d197fddcbe810c267dbe749'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaf2587b7e09d7816fc0867ea3a8b3058bbaaa16f'
  is: '100000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - evidence-2
- id: owner
  call: '0xafddce07021fb51d8d197fddcbe810c267dbe749'
  fn: owner()(address)
  is: '0xaf2587b7e09d7816fc0867ea3a8b3058bbaaa16f'
  says: the owner is 0xaf25...16f
  for:
  - evidence-2
- id: gas-all
  bytecode: '0xafddce07021fb51d8d197fddcbe810c267dbe749'
  has: 855afa1580156125
  says: the recovery STATICCALL forwards all remaining gas
  for:
  - justification
- id: contract-name
  source: '0xafddce07021fb51d8d197fddcbe810c267dbe749'
  file: MCOIN.sol
  line: 5155
  has: contract MCOIN is ERC20, ERC20Burnable, ERC20Permit
  says: the verified source names the contract MCOIN
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-afddce07, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MCOIN token: permit checks only ECDSA (reverts ERC2612InvalidSigner), no ERC-1271; a holder whose
    account takes real code loses permit and keeps approve, which pause and blacklist do not block. INFORMATIONAL
    PQ-19 candidate at bytecode level; live (simulated with the pause flag and the holder''s blacklist set). Refuter
    agreed. Corrections: the notes now say Etherscan has the verified source, and the header names the contract
    MCOIN from that source (it was empty).'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (MCOIN.sol:4124) checks only ECDSA.recover, no isValidSignature; approve (427) and permit are not gated by pause/blacklist (5220-5240), matching the node checks; path live"
  claims: "e3a0d6aa50b8e9db4867bc458a9e472b6c462e26c6582abd93992eef73389329"
related: []
---

## What happens

MCOIN lets a holder approve a spender with an ECDSA-signed permit or by calling approve. Permit is live: pause and the blacklist do not stop it. Permit never asks a holder's account (ERC-1271), so a holder whose account takes real code loses it; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xafddce07021fb51d8d197fddcbe810c267dbe749#code) refuses a signature that does not recover to the holder, even when the holder's account answers ERC-1271.
- The [owner](https://etherscan.io/address/0xaf2587b7e09d7816fc0867ea3a8b3058bbaaa16f) holds the whole supply of 100,000,000 MCOIN at the block.

## Reviewer notes

### Mechanism

Judged from the bytecode (13,911 bytes, no proxy) and simulations; Etherscan has verified source that the dossier did not fetch. permit (0xd505accf) builds the EIP-712 digest for domain MCOIN version 1, recovers the signer with ecrecover through a STATICCALL to the precompile that forwards all gas, and reverts with ERC2612InvalidSigner (0x4b800e46) when it is not the owner argument; it then sets the allowance. The code holds no isValidSignature selector, so an account with real code is never asked. Simulated at the block with a test key: a valid permit passes; it still passes with paused set (slot 11) and with the owner blacklisted (mapping at slot 12), so neither guard gates permit; only the deadline and the nonce do. approve from the holder passes in the same states. With code at the holder answering the ERC-1271 magic value for any call, a bad signature still reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS (bytecode 855afa15...), so the higher recovery price breaks nothing by itself.
- Ruled out: an ERC-1271 fallback: the 0x1626ba7e selector is absent and the ERC-1271 override simulation still reverts.
- Ruled out: pause or blacklist closing the path: simulated with each set, permit and approve still pass.
- Ruled out: no replay of this code is in the study's record; evidence stays bytecode and simulation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
