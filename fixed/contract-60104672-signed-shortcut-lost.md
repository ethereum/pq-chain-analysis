---
id: contract-60104672-signed-shortcut-lost
format: 2
title: Liquidity holders whose accounts take real code lose this pair's permit
status: candidate
severity: INFORMATIONAL
justification: A holder that moves to real code loses only the signed approval; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60104672760d267c013f2346bcc1969438eca697'
  code: bytecode
  code_url: https://etherscan.io/address/0x60104672760d267c013f2346bcc1969438eca697#code
  copies: 2
  family: e2e4b14f241aa37d9feecaf2f8209ae0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Point holders whose accounts take real code to approve instead of permit; an EIP-7702 delegation keeps permit
  working.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x60104672760d267c013f2346bcc1969438eca697'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - action
  - what
- id: typehash
  bytecode: '0x60104672760d267c013f2346bcc1969438eca697'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - what
- id: ecrecover
  bytecode: '0x60104672760d267c013f2346bcc1969438eca697'
  has: 60015afa15610d49576102f49261167173ffffffffffffffffffffffffffffffffffffffff600051168015159081611676575b5061223b565b612b3a56
  says: permit calls ecrecover with all gas, requires a non-zero signer and then runs the allowance step
  for:
  - evidence-1
  - justification
  - what
- id: owner-match
  bytecode: '0x60104672760d267c013f2346bcc1969438eca697'
  has: 905073ffffffffffffffffffffffffffffffffffffffff8316143861166b56
  says: the recovered address is compared with the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig
  bytecode: '0x60104672760d267c013f2346bcc1969438eca697'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'a signer that does not match reverts with ''UniswapV2: INVALID_SIGNATURE'''
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x60104672760d267c013f2346bcc1969438eca697'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x60104672760d267c013f2346bcc1969438eca697'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: approve-sel
  selector: '0x60104672760d267c013f2346bcc1969438eca697'
  fn: approve(address,uint256)
  says: the code has an approve function
  for:
  - evidence-2
  - what
- id: approve-direct
  bytecode: '0x60104672760d267c013f2346bcc1969438eca697'
  has: 6024359033612b3a56
  says: approve passes the caller as owner to the same allowance step permit uses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: origin-guard
  bytecode: '0x60104672760d267c013f2346bcc1969438eca697'
  has: '3214612051'
  says: mint and burn require tx.origin to equal the stored controller address
  for:
  - notes
- id: init-guard
  bytecode: '0x60104672760d267c013f2346bcc1969438eca697'
  has: '60055416331461205156'
  says: initialize requires msg.sender to equal the address in slot 5
  for:
  - notes
- id: controller
  storage: '0x60104672760d267c013f2346bcc1969438eca697'
  slot: 5
  is: '0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618'
  says: the address that alone can mint, burn and initialize is 0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618
  for:
  - notes
- id: supply
  call: '0x60104672760d267c013f2346bcc1969438eca697'
  fn: totalSupply()(uint256)
  is: 1000
  says: the liquidity token's total supply
  for:
  - evidence-3
  - what
- id: burned
  call: '0x60104672760d267c013f2346bcc1969438eca697'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the part of the supply held by the zero address
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-60104672, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate). Dormant: the only LP supply is the 1,000-unit minimum
    at the zero address, stated with checks. Refuter agreed; Card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ecrecover-only with no 1271 selector and approve passes msg.sender to the same allowance step (checks pass); supply 1000 all at 0x0; set-aside rule fails: dossier tokens_held 1"
  claims: "de1c4c83291ee2f553e4a5d53f2b56e6183f3c4d5489905c9cc4cd0151d8ac81"
related: []
---

## What happens

This pair's liquidity token grants an allowance by ECDSA-signed permit or by a direct approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Its only supply is the 1,000-unit minimum held by the zero address: no holder uses it today.

## Evidence

- [permit](https://etherscan.io/address/0x60104672760d267c013f2346bcc1969438eca697#code) recovers the signer with ecrecover and requires it to be the owner; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x60104672760d267c013f2346bcc1969438eca697#code) sets the caller's own allowance through the same step permit uses, with no signature.
- The [token](https://etherscan.io/token/0x60104672760d267c013f2346bcc1969438eca697)'s total supply is 1,000 units, all held by the zero address.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (0xd505accf) checks the deadline, builds the EIP-712 digest from the stored domain separator (slot 3) and the EIP-2612 permit typehash with the owner's nonce (slot 4, incremented), calls ecrecover with all remaining gas, requires the result to be non-zero and equal to the owner argument (else 'UniswapV2: INVALID_SIGNATURE'), and then runs the same internal allowance step (allowance mapping at slot 2, Approval event) that approve (0x095ea7b3) runs with msg.sender as owner. There is no ERC-1271 path. The code is a Uniswap V2-style pair with a lending hook (it calls deposit/withdraw on the address in slot 7 or 8); its revert messages carry the 'UniswapV2:' prefix, which says nothing about whose pair it is. mint and burn both pass through one guard that requires tx.origin to equal the address in slot 5 (else 'UniswapV2: FORBIDDEN'); initialize requires msg.sender to equal that address and can be called again to re-point token0 and token1. Only that fixed address can add or remove liquidity.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A failure with nobody migrating: the only ecrecover call forwards all remaining gas (PUSH1 1, GAS, STATICCALL), so no fixed gas amount; no replay is listed for this code.
- Ruled out: A signature another party holds and acts on later: permit is checked in the same call that uses it.
- Ruled out: An ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: Liquidity changes by anyone but one fixed address: mint and burn require tx.origin to be the address in slot 5 (0x9bac1cd658b6c1f2680bbdf5a8f3e36d5e045618 at the block), and initialize requires msg.sender to be it; this path is open to that address only and is not a signature path.
- Ruled out: Copies: the dossier lists one more address with this code; its state is its own and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
