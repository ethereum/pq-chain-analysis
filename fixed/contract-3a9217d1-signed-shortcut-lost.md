---
id: contract-3a9217d1-signed-shortcut-lost
format: 2
title: Liquidity token permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Moving to real code costs a holder only the signed permit; a direct approve keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a9217d148dba292aa6e9fd35cd62814ab035e04'
  code: bytecode
  code_url: https://etherscan.io/address/0x3a9217d148dba292aa6e9fd35cd62814ab035e04#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x3a9217d148dba292aa6e9fd35cd62814ab035e04'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: permit-typehash
  bytecode: '0x3a9217d148dba292aa6e9fd35cd62814ab035e04'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit signs the EIP-2612 Permit type
  for:
  - what
- id: recover-owner
  bytecode: '0x3a9217d148dba292aa6e9fd35cd62814ab035e04'
  has: 6001600160a01b038116158015906114b05750886001600160a01b0316816001600160a01b0316145b
  says: the recovered address must be non-zero and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  bytecode: '0x3a9217d148dba292aa6e9fd35cd62814ab035e04'
  has: 5b61150c898989611a1b56
  says: after the signature check permit calls the internal approve with owner, spender and value
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x3a9217d148dba292aa6e9fd35cd62814ab035e04'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - what
- id: approve-direct
  bytecode: '0x3a9217d148dba292aa6e9fd35cd62814ab035e04'
  has: 60006108ad338484611a1b56
  says: approve calls the same internal approve with the caller as owner, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-store
  bytecode: '0x3a9217d148dba292aa6e9fd35cd62814ab035e04'
  has: '60026020908152604080832094871680845294825291829020859055'
  says: the internal approve writes allowance[owner][spender] in slot 2
  for:
  - action
  - justification
- id: no-1271
  bytecode: '0x3a9217d148dba292aa6e9fd35cd62814ab035e04'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner with code through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x3a9217d148dba292aa6e9fd35cd62814ab035e04'
  has: 20c13b0b
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: supply
  call: '0x3a9217d148dba292aa6e9fd35cd62814ab035e04'
  fn: totalSupply()(uint256)
  is: 1000
  says: the liquidity token's total supply at the block
  for:
  - evidence-2
  - what
- id: zero-holds
  call: '0x3a9217d148dba292aa6e9fd35cd62814ab035e04'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the minimum liquidity locked at the zero address
  for:
  - evidence-2
  - what
- id: code-here-notes
  code: '0x3a9217d148dba292aa6e9fd35cd62814ab035e04'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3a9217d1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); paths only a fixed address can use are in the reviewer
    notes, not on the card. Dormant: the only LP supply is the 1,000-unit minimum at the zero address, stated with
    checks. Refuter agreed. Reader added a code check so the reviewer notes are backed; card check ran on the final
    text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; only the 1,000-unit minimum supply at the zero address"
  claims: "e657c680d3e1e112a303c445f6b1eb8da6f624e01903416c2dcb63b77b9cbf75"
related: []
---

## What happens

This pair's liquidity token lets a spender move a holder's tokens after an ECDSA-signed permit or a direct approve. A holder whose account takes real code loses permit only; approve still works, and so does an EIP-7702 delegation. Its only supply is the 1,000-unit minimum at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x3a9217d148dba292aa6e9fd35cd62814ab035e04#code) approves only if the recovered address is not zero and equals the named owner; approve takes no signature.
- [totalSupply and balanceOf(0x0)](https://etherscan.io/address/0x3a9217d148dba292aa6e9fd35cd62814ab035e04#code) are both 1,000 units.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (0xd505accf) checks the deadline, builds the EIP-712 digest with PERMIT_TYPEHASH 0x6e71edae... and nonces[owner]++, and calls the ecrecover precompile with all gas (GAS STATICCALL at 0x1468). At 0x1488-0x14af it requires the recovered address to be non-zero and equal to the owner argument, else reverts 'UniswapV2: INVALID_SIGNATURE'; then it calls _approve(owner, spender, value) (0x1501 -> 0x1a1b), which writes allowance slot 2 [owner][spender]. approve (0x095ea7b3, body at 0x08a0) calls the same _approve with msg.sender as owner and no signature, so a holder with real code keeps the act by a direct call. transferFrom honours max allowance and otherwise subtracts. swap, mint, burn, sync and skim each require msg.sender == the address in slot 12 (router()), and initialize(address,address,address) requires msg.sender == slot 5 (factory()); these are fixed-address paths and not on the card. The domain name in the constructor is the string 'Uniswap V2', but this is a fork (router gate, 3-argument initialize); nothing on the card names its team. At the block totalSupply and balanceOf(0x0) are both 1000: the only supply is the minimum liquidity, so no holder exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor the legacy 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount to the precompile: the recovery STATICCALL forwards GAS (bytes 5afa at 0x1468), so no rated gas issue.
- Ruled out: a signature checked later by another party: permit is checked and used in the same call, so no rated finding.
- Ruled out: swap, mint, burn, sync, skim (router only, slot 12) and initialize (factory only, slot 5): fixed-address paths, kept off the card.
- Ruled out: a Uniswap V2 pair: not claimed; the code has router() and a 3-argument initialize that Uniswap's pairs lack.
- Ruled out: replays: the dossier lists none for this family, and no recovery is on record for this address.
- Ruled out: the pair's reserves, token balances and router address were not read: no card sentence rests on them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
