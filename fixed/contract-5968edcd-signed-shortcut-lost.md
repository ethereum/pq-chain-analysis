---
id: contract-5968edcd-signed-shortcut-lost
format: 2
title: Pool token holders whose accounts take real code lose this pair's permit
status: candidate
severity: INFORMATIONAL
justification: Holders who move to real code lose signed approvals; approving by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5968edcdc807817dc92df5bdaff6db147471f7b6'
  code: bytecode
  code_url: https://etherscan.io/address/0x5968edcdc807817dc92df5bdaff6db147471f7b6#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to approve spenders directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: permitsel
  selector: '0x5968edcdc807817dc92df5bdaff6db147471f7b6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: approvesel
  selector: '0x5968edcdc807817dc92df5bdaff6db147471f7b6'
  fn: approve(address,uint256)
  says: the code has an approve function
  for:
  - what
- id: ecrec
  bytecode: '0x5968edcdc807817dc92df5bdaff6db147471f7b6'
  has: 601f1981019281900390910190855afa
  says: permit calls the ecrecover precompile (address 1) forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: permitcmp
  bytecode: '0x5968edcdc807817dc92df5bdaff6db147471f7b6'
  has: 6001600160a01b03811615801590611fb85750886001600160a01b0316816001600160a01b0316145b61200957
  says: permit requires the recovered address to be non-zero and equal to the owner argument, else it reverts with
    INVALID_SIGNATURE
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  bytecode: '0x5968edcdc807817dc92df5bdaff6db147471f7b6'
  has: 5b6000610e5633848461276c56
  says: approve passes msg.sender, spender and value straight to the internal _approve, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x5968edcdc807817dc92df5bdaff6db147471f7b6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271old
  selector: '0x5968edcdc807817dc92df5bdaff6db147471f7b6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks an owner through the legacy ERC-1271 selector
  for:
  - what
- id: supply
  call: '0x5968edcdc807817dc92df5bdaff6db147471f7b6'
  fn: totalSupply()(uint256)
  is: 1000
  says: the pool token supply is 1,000 units
  for:
  - what
- id: minimum
  call: '0x5968edcdc807817dc92df5bdaff6db147471f7b6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: all 1,000 units are the minimum locked at the zero address
  for:
  - what
- id: code-here-notes
  code: '0x5968edcdc807817dc92df5bdaff6db147471f7b6'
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
- who: r-5968edcd, the row's refuter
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
    open. Unverified pair code read from bytecode (candidate). Dormant: the only LP supply is the 1,000-unit minimum
    at the zero address, stated with checks. Refuter agreed. Reader added a code check so the reviewer notes are
    backed; Card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks permitcmp, approve, no1271 and no1271old show permit is ECDSA-only beside a direct approve; supply and minimum back the dormant state."
  claims: "601ab0fd73bbe0c1bf497bd5824b9fd3cf1965dd780a229b44e0e458fcfc080b"
related: []
---

## What happens

This pair lets a pool token holder approve a spender by an ECDSA-signed permit or by calling approve. Its only supply is the 1,000-unit minimum at the zero address: the pair is dormant. A holder whose account takes real code would lose the permit, not approve; an EIP-7702 delegation keeps both.

## Evidence

- In the [contract's code](https://etherscan.io/address/0x5968edcdc807817dc92df5bdaff6db147471f7b6#code) permit requires the ecrecover result to equal the owner; approve takes no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (0xd505accf, body at 0x1e1d) checks the deadline, increments nonces[owner] (slot 4), builds the EIP-712 digest from DOMAIN_SEPARATOR (slot 3) and the standard Permit typehash, and calls precompile 0x01 with all remaining gas (DUP6 GAS STATICCALL at 0x1f6f). It requires the recovered address to be non-zero and equal to owner (0x1f90-0x1fbc, else 'UniswapV2: INVALID_SIGNATURE'), then calls the internal _approve (0x276c). approve (0x095ea7b3, body at 0x0e49) calls the same _approve with msg.sender and no other guard. The pool token transfer (0x27ce) has no restriction. No ERC-1271 selector (0x1626ba7e or 0x20c13b0b) is in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code; permit compares the ecrecover result with owner and nothing else.
- Ruled out: a fixed gas amount to the precompile: the call forwards all remaining gas (GAS before STATICCALL at 0x1f6f), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: the direct path: approve (0x0e49) writes allowance[msg.sender][spender] through the same _approve with no signature and no list or flag check.
- Ruled out: a Uniswap attribution: the card does not call this pair Uniswap's; no factory getPair check was made.
- Ruled out: live holders: totalSupply is 1,000 and balanceOf(0x0) is 1,000 at the block, so no account holds pool tokens today; the notice applies to any later liquidity provider.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
