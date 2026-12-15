---
id: contract-2f3d7cde-signed-shortcut-lost
format: 2
title: Pair token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder whose account takes real code still approves by calling
  approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f3d7cde994500e41e75a514ea718ced7b2baac6'
  code: bytecode
  code_url: https://etherscan.io/address/0x2f3d7cde994500e41e75a514ea718ced7b2baac6#code
  copies: 2
  family: 22da13efe348d329a37fdc2a950c75be
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity holders that permit stops once their account takes real code; a direct approve call keeps
  working.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0x2f3d7cde994500e41e75a514ea718ced7b2baac6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - what
- id: sel-approve
  selector: '0x2f3d7cde994500e41e75a514ea718ced7b2baac6'
  fn: approve(address,uint256)
  says: the code dispatches approve
  for:
  - evidence-2
  - what
- id: permit-path
  bytecode: '0x2f3d7cde994500e41e75a514ea718ced7b2baac6'
  has: 60015afa15610d49576102f49261182a73ffffffffffffffffffffffffffffffffffffffff60005116801515908161182f575b506123ec565b612b3e565b905073ffffffffffffffffffffffffffffffffffffffff83161438
  says: permit runs ecrecover with all gas, requires a non-zero signer equal to owner, then the shared internal
    approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x2f3d7cde994500e41e75a514ea718ced7b2baac6'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the revert text ''UniswapV2: INVALID_SIGNATURE'' is in the code'
  for:
  - evidence-1
- id: approve-direct
  bytecode: '0x2f3d7cde994500e41e75a514ea718ced7b2baac6'
  has: 6024359033612b3e56
  says: approve passes msg.sender as owner to the same internal approve at 0x2b3e that permit uses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x2f3d7cde994500e41e75a514ea718ced7b2baac6'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2f3d7cde994500e41e75a514ea718ced7b2baac6'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 selector either
  for:
  - what
- id: supply
  call: '0x2f3d7cde994500e41e75a514ea718ced7b2baac6'
  fn: totalSupply()(uint256)
  is: 1000
  says: the liquidity token's total supply is 1,000 units
  for:
  - what
- id: zero-holder
  call: '0x2f3d7cde994500e41e75a514ea718ced7b2baac6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds those 1,000 units, so no other holder exists
  for:
  - what
- id: mint-gate
  bytecode: '0x2f3d7cde994500e41e75a514ea718ced7b2baac6'
  has: 610a75610a6e610a5560055473ffffffffffffffffffffffffffffffffffffffff1690565b73ffffffffffffffffffffffffffffffffffffffff1690565b321461220256
  says: mint loads the address in slot 5 and requires it to equal tx.origin (jump to 0x2202, which reverts FORBIDDEN
    on false)
  for:
  - what
- id: minter
  storage: '0x2f3d7cde994500e41e75a514ea718ced7b2baac6'
  slot: '0x5'
  is: '0x0000000000000000000000009bac1cd658b6c1f2680bbdf5a8f3e36d5e045618'
  says: the address that alone may mint is 0x9bac1cd6
  for:
  - what
- id: code-here
  code: '0x2f3d7cde994500e41e75a514ea718ced7b2baac6'
  is: contract
  says: the address runs the code the notes read
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f3d7cde, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: it speaks to a holder (''once your account takes real code''), not to the contract''s
    team; it should read like ''Tell liquidity holders to set allowances with approve; permit stops once their account
    takes real code''; what-3 / path-closed: the card omits that only the address in storage slot 5 can mint liquidity
    (mint requires tx.origin == it, else FORBIDDEN), so the shortcut is dormant until that address adds liquidity;
    slot 5 could not be read in the cache-only window, so whether the path (the card was edited after this answer)'
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); deployer-only paths are in the reviewer notes, not
    on the card. Dormant: the only LP supply is the 1,000-unit minimum at the zero address, stated with checks.
    Refuter objections resolved: the action now addresses the team, and the card states that only one fixed address
    can mint, with the mint-gate bytecode check and the slot-5 read. Card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; only the minimum supply; mint gated to the slot-5 address"
  claims: "793f348583b8b83711c47f64b1322096e64a47aa81a64aa0dbf1eda141ab5e66"
related: []
---

## What happens

This pair's liquidity token lets a holder approve a spender by a signed permit or by calling approve. A holder whose account takes real code can no longer sign a permit. Its only supply is the 1,000-unit minimum at the zero address; only one fixed address can mint more.

## Evidence

- [permit](https://etherscan.io/address/0x2f3d7cde994500e41e75a514ea718ced7b2baac6#code) recovers the signer with ecrecover and reverts unless it is the owner; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x2f3d7cde994500e41e75a514ea718ced7b2baac6#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (0xd505accf, handler at 0x1628) requires deadline >= block.timestamp, increments nonces[owner] (slot 4), builds the EIP-2612 digest from the stored DOMAIN_SEPARATOR (slot 3) and the standard PERMIT_TYPEHASH, calls the ecrecover precompile with all remaining gas (no fixed gas amount), requires the recovered address to be non-zero and equal to owner (else 'UniswapV2: INVALID_SIGNATURE'), then runs the internal approve (0x2b3e: allowance in slot 2, Approval event). approve (0x095ea7b3, handler 0x566) runs the same internal approve with msg.sender as owner. Liquidity tokens are minted and burned only when tx.origin equals the address in slot 5 (mint 0x9e3 and burn 0xe96 share the tx.origin check at 0xa6e, revert 'UniswapV2: FORBIDDEN'); initialize also requires msg.sender to be that address; skim ignores its argument and pays the address in slot 5; sync always reverts FORBIDDEN. factory() returns slot 6, token0()/token1() slots 7/8. swap calls external contracts (selectors 0x09f6442c, 0x47e7ef24, 0x69328dec) on token0's address; those paths need no signature and are outside this issue.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards GAS (bytes 60015afa), so EIP-8151's higher price breaks nothing by itself.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor the legacy 0x20c13b0b is in the runtime code.
- Ruled out: a proxy or clone: the code has no DELEGATECALL; the dossier lists no proxy pointing here.
- Ruled out: mint, burn and skim: usable only by the address in storage slot 5 (a tx.origin check), so they are not a path for holders and stay off the card.
- Ruled out: a copy: the code family has one other address, 0x8f256f2b58e76d0e3f2d6c9adc74c5eb98bb1993, with its own state; it is its own row, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
