---
id: contract-8e9f05fa-7702-own-key-only
format: 2
title: Accounts on this EIP-7702 logic lock if they take it as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an account takes this logic as real code; an EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e9f05fa663339c3ea9167af9458ca88208cb8b0'
  code: bytecode
  code_url: https://etherscan.io/address/0x8e9f05fa663339c3ea9167af9458ca88208cb8b0#code
  copies: 2
  family: f57df56d76ce478f2ddd5de14154067c
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the account's funds out, before installing this logic as an account's
  real code.
evidence_level: bytecode
checks:
- id: ivs
  bytecode: '0x8e9f05fa663339c3ea9167af9458ca88208cb8b0'
  has: 5b5f306001600160a01b031661023d84848080601f0160208091040260200160405190810160405280939291908181526020018383808284375f9201919091525089939250506105db9050565b6001600160a01b031614610259576001600160e01b0319610262565b630b135d3f60e11b
  says: isValidSignature returns the ERC-1271 magic value only when the recovered address equals the account's own
    address (ADDRESS)
  for:
  - evidence-1
  - justification
  - what
- id: vuo
  bytecode: '0x8e9f05fa663339c3ea9167af9458ca88208cb8b0'
  has: 5b3061035861031c610100870187610b39565b8080601f0160208091040260200160405190810160405280939291908181526020018383808284375f9201919091525088939250506105db9050565b6001600160a01b03161461036d57600161036f565b5f5b
  says: validateUserOp returns success (0) only when the user operation's signature recovers the account's own address,
    else 1
  for:
  - evidence-1
  - justification
  - what
- id: guard
  bytecode: '0x8e9f05fa663339c3ea9167af9458ca88208cb8b0'
  has: 3330148015906103b35750336001600160a01b037f0000000000000000000000004337084d9e255ff0702461cf8895ce9e3b5ff1081614155b15
  says: execute runs only when the caller is the account itself or the EntryPoint 0x4337084d9e255ff0702461cf8895ce9e3b5ff108
  for:
  - action
  - evidence-2
  - what
- id: sel1271
  selector: '0x8e9f05fa663339c3ea9167af9458ca88208cb8b0'
  fn: isValidSignature(bytes32,bytes)
  says: the logic answers ERC-1271
  for:
  - what
- id: sel4337
  selector: '0x8e9f05fa663339c3ea9167af9458ca88208cb8b0'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the logic validates ERC-4337 user operations
  for:
  - what
- id: selexec
  selector: '0x8e9f05fa663339c3ea9167af9458ca88208cb8b0'
  fn: execute(address,uint256,bytes)
  says: the logic has an execute function
  for:
  - evidence-2
- id: selbatch
  selector: '0x8e9f05fa663339c3ea9167af9458ca88208cb8b0'
  fn: executeBatch((address,uint256,bytes)[])
  says: the logic has an executeBatch function
  for:
  - evidence-2
- id: deleg
  code: '0xde6be0ed98d9420e63821642de96c3b44bcc7e24'
  is: delegation
  target: '0x8e9f05fa663339c3ea9167af9458ca88208cb8b0'
  says: this account holds an EIP-7702 delegation to this logic
  for:
  - action
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xde6be0ed98d9420e63821642de96c3b44bcc7e24'
  is: '354209795863067'
  says: the delegating account holds about 0.00035 ETH
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8e9f05fa, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified EIP-7702 account logic that accepts user operations and ERC-1271 signatures only when
    they recover the account''s own address, with execute open only to the account or the EntryPoint. A delegation
    keeps working; an account that installs it as real code locks. A migration notice: re-rated from the study''s
    LOW to INFORMATIONAL (PQ-20). Refuter agreed. Open questions kept: other delegating accounts and their tokens,
    and the deploying team.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "a02eb819431e818645d7196299e45415c1c2f50fe0d3d1506039ef8c125ed58d"
related: []
---

## What happens

This EIP-7702 account logic accepts a signature, for user operations and for ERC-1271, only when it recovers the account's own address. A delegation keeps working. An account that takes it as real code can neither sign nor send, so its funds lock.

## Evidence

- The [bytecode](https://etherscan.io/address/0x8e9f05fa663339c3ea9167af9458ca88208cb8b0#code) accepts a signature for user operations and ERC-1271 only when it recovers the account's own address.
- Its [execute functions](https://etherscan.io/address/0x8e9f05fa663339c3ea9167af9458ca88208cb8b0#code) run only when called by the account itself or by the ERC-4337 EntryPoint 0x4337…f108.
- The account [0xde6be0ed…7e24](https://etherscan.io/address/0xde6be0ed98d9420e63821642de96c3b44bcc7e24) delegates to this logic and holds about 0.00035 ETH.

## Reviewer notes

### Mechanism

Unverified, not a proxy, 3,181 bytes. Dispatcher: execute 0xb61d27f6, executeBatch 0x34fcd5be, validateUserOp 0x19822f7c, isValidSignature 0x1626ba7e, entryPoint 0xb0d691fe, token-receiver hooks. isValidSignature (0x1f1-0x262) recovers with an OpenZeppelin-style ECDSA.recover (0x5db, 65-byte signatures, reverts on a zero result) and returns 0x1626ba7e only if the result equals ADDRESS. validateUserOp (0x26b) requires CALLER == EntryPoint 0x4337084d9e255ff0702461cf8895ce9e3b5ff108, pays the prefund to the caller, and returns 0 only if the recovered address equals ADDRESS (0x30a-0x370), else 1. execute and executeBatch require CALLER == ADDRESS or CALLER == the EntryPoint (0x37b-0x3b5). The recovery is a STATICCALL to precompile 1 with all remaining gas (0x76d-0x783), the only STATICCALL in the code. Under EIP-8151 a delegated account still recovers; an account holding this logic as real code recovers nothing, so validateUserOp and isValidSignature fail, and EIP-3607 stops it sending the self-call that execute also accepts.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: erc1271: the only STATICCALL is the ecrecover precompile; the recovered address is compared with ADDRESS only (ivs, vuo), never asked through ERC-1271 of another contract.
- Ruled out: direct-path: execute accepts the account itself or the EntryPoint only; the EntryPoint path needs validateUserOp, which needs the account's own ECDSA signature.
- Ruled out: breaks-by-itself: the recovery forwards all remaining gas; no fixed gas amount, and the dossier lists no replays. A delegated account still recovers under EIP-8151.
- Ruled out: unused-implementation: this is EIP-7702 delegate logic; the account 0xde6be0ed98d9420e63821642de96c3b44bcc7e24 delegates to it at the block (code check), and the study's run table counts one EIP-7702 account running it.
- Ruled out: wrong-code: the decompiled reading matches the code at this address (same code hash 0x1d66d0b9…, same selectors); it was used as a lead only, every claim is backed by the raw bytecode.
- Ruled out: old rating LOW: a loss that needs the account to take real code is a migration notice, INFORMATIONAL.

### Questions

- Which other accounts hold an EIP-7702 delegation to 0x8e9f05fa663339c3ea9167af9458ca88208cb8b0 at block 26,438,999, and what tokens do they (and 0xde6be0ed98d9420e63821642de96c3b44bcc7e24) hold besides ETH? Listing them needs type-4 authorizations or transfer logs.
- Which team deployed this logic? The code is unverified and names no project.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
