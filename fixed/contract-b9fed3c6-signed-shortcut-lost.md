---
id: contract-b9fed3c6-signed-shortcut-lost
format: 2
title: UI Meme holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell holders that move their accounts to real code to approve spenders with a direct approve call; permit
  stops working for them.
evidence_level: bytecode
checks:
- id: token-name
  call: '0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5'
  fn: name()(string)
  args: []
  is: UI Meme
  says: the token's name on chain is UI Meme
  for:
  - what
  - notes
- id: supply
  call: '0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000000'
  says: the token has a supply of 1e27 base units
  for:
  - whose
  - notes
- id: holder-balance
  call: '0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2d55ff35f78eeaf4ba0f07d5c64b4cc71584a969'
  is: '999999999999999999999999999'
  says: one account without code holds all but one base unit of the supply
  for:
  - whose
  - notes
- id: pool-balance
  call: '0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: '1'
  says: the Uniswap v4 PoolManager holds one base unit
  for:
  - notes
- id: holder-eoa
  code: '0x2d55ff35f78eeaf4ba0f07d5c64b4cc71584a969'
  is: empty
  says: the main holder has no code
  for:
  - whose
  - notes
- id: no-mint
  selector: '0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5'
  fn: mint(address,uint256)
  absent: true
  says: the code has no mint function
  for:
  - notes
- id: no-owner
  selector: '0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - notes
- id: no-paused
  selector: '0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5'
  fn: paused()
  absent: true
  says: the code has no paused function
  for:
  - notes
- id: permit-sel
  selector: '0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: permit-hash
  bytecode: '0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code pushes the EIP-2612 Permit typehash
  for:
  - what
- id: recent-transfers
  logs: '0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26438000
  to: 26438999
  count: 0
  says: no token transfer in the last 1,000 blocks before the pinned block
  for:
  - notes
- id: ec-target
  bytecode: '0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5'
  has: 5f6001610547
  says: permit pushes address 1, the ecrecover precompile, as the call target
  for:
  - evidence-1
  - what
- id: recover-cmp
  bytecode: '0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5'
  has: 5afa15801561064f573d5f5f3e3d5ffd5b5050604051601f1901519150506001600160a01b038116158015906106855750876001600160a01b0316816001600160a01b0316145b
  says: the precompile is called with all remaining gas, and the recovered address must be nonzero and equal to
    the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5'
  has: 6d24a72b20a624a22fa9a4a3a722a9
  says: a failed comparison reverts with the INVALID_SIGNER reason
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-oz
  bytecode: '0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is absent too
  for:
  - what
- id: approve-sel
  selector: '0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  bytecode: '0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5'
  has: 335f8181526004602090815260408083206001600160a01b0387168085529252808320859055
  says: approve stores the allowance under the caller's own address (CALLER), with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: "skylenet:T-01a262f8"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers owner via ecrecover only (recover-cmp, no ERC-1271 selectors) beside direct approve (approve-direct); dormant state stated from no-mint/owner/paused, EOA holder, no transfers."
  claims: "c121bf057e93ddcf60fe9bbf43d19081c3e20a04f29d3a22817b833409333e32"
related:
- contract-d0c6c51c-signed-shortcut-lost
---

## What happens

UI Meme lets a holder approve a spender by signed permit or by a direct approve call. Permit accepts only an ECDSA signature that recovers the holder; it never asks an account with code. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation still works.

## Evidence

- The [contract code](https://etherscan.io/address/0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5#code) recovers the permit signer with ecrecover and reverts with INVALID_SIGNER unless it equals the holder.
- The same [code](https://etherscan.io/address/0xb9fed3c68da0e6a55a29fdd2e7824477f29ed0c5#code) has approve, which sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Unverified bytecode of an ERC-20 (name UI Meme). permit(0xd505accf) checks the deadline, increments the owner's nonce, hashes the EIP-2612 Permit typehash under the domain separator and calls the ecrecover precompile (target 1) with STATICCALL forwarding all remaining gas. It requires the recovered address to be nonzero and equal to owner, else reverts INVALID_SIGNER, then writes the allowance. approve(0x095ea7b3) writes the caller's allowance with no signature. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for it while approve by direct call still works.

### Checks

- eth_getCode at block 26,438,999: 2,651 bytes of runtime code at this address itself; the permit, comparison, INVALID_SIGNER and approve checks above read this address's own code.
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone.
- No owner, mint or other admin selector in the runtime code; owner() reverts. Supply is fixed at 1e27 base units; nobody can mint.
- Holders at block 26,438,999: one account without code holds 999,999,999,999,999,999,999,999,999 base units, and the Uniswap v4 PoolManager holds 1.
- Sourcify/Blockscout for this address: not verified.
- State: no paused() or owner function; the one holder is an account without code; no Transfer log in the 1,000 blocks to the pinned block (check recent-transfers); the token is not used for trading beyond one base unit in the PoolManager. Treated as dormant: nothing moves, so nobody relies on permit today.
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x0b135d3f occurs in the runtime code.
- Ruled out: a fixed gas amount: the STATICCALL to the precompile takes its gas from the GAS opcode.
- Ruled out: a signature another party holds and the contract rechecks later: a permit is used at once and only sets an allowance the holder can also set directly.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-11: judgment written, every fact re-read at this address.
- 2026-12-12: #1971: removed hash, symbol and parent-comparison sentences; stated the dormant state with a log check.
- 2026-12-12: #1971: second reader kept it a candidate (unverified code) after an independent reviewer pass.
