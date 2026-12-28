---
id: henrypeg93-b3e89db2-signed-shortcut-lost
format: 2
title: Henry Peg holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for such holders; approve by a direct call keeps working, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb3e89db2e9b910b031724a643b91ba81ae163132'
  name: HenryPeg93
  code: verified
  code_url: https://etherscan.io/address/0xb3e89db2e9b910b031724a643b91ba81ae163132#code
  copies: 1
  upgradeable: 'no'
  admin: '0x52e27634c1c7e32037062ad73bcc4c23838b17a6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to grant allowances with approve, which needs no signature.
evidence_level: source
checks:
- id: permit-fn
  source: '0xb3e89db2e9b910b031724a643b91ba81ae163132'
  file: src/v92/SoladyERC20.sol
  line: 389
  has: function permit(
  says: the token has an EIP-2612 permit
  for:
  - what
- id: permit-recover
  source: '0xb3e89db2e9b910b031724a643b91ba81ae163132'
  file: src/v92/SoladyERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer through the ecrecover precompile with all gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0xb3e89db2e9b910b031724a643b91ba81ae163132'
  file: src/v92/SoladyERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xb3e89db2e9b910b031724a643b91ba81ae163132'
  file: src/v92/SoladyERC20.sol
  lines:
  - 186
  - 205
  has: mstore(0x00, caller())
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: selector-permit
  selector: '0xb3e89db2e9b910b031724a643b91ba81ae163132'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the runtime code
  for:
  - notes
- id: supply
  call: '0xb3e89db2e9b910b031724a643b91ba81ae163132'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: the supply is 10,000 tokens
  for:
  - what
- id: owner-bal
  call: '0xb3e89db2e9b910b031724a643b91ba81ae163132'
  fn: balanceOf(address)(uint256)
  args:
  - '0x52e27634c1c7e32037062ad73bcc4c23838b17a6'
  is: '9992015440700735450030'
  says: the owner holds about 9,992 tokens
  for:
  - what
- id: pool
  call: '0xb3e89db2e9b910b031724a643b91ba81ae163132'
  fn: pool()(address)
  is: '0x000000000004444c5dc75cB358380D2e3dE08A90'
  says: the token is started on the Uniswap v4 PoolManager
  for:
  - notes
- id: pool-bal
  call: '0xb3e89db2e9b910b031724a643b91ba81ae163132'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cB358380D2e3dE08A90'
  is: '5'
  says: the PoolManager holds 5 wei of the token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-b3e89db2, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HenryPeg93, an ERC-20 token with an ECDSA-only permit. PQ-19, INFORMATIONAL. The owner''s account
    holds almost all of it. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit takes only the holder's ECDSA signature, approve sets the same allowance directly, both cited: PQ-19, INFORMATIONAL. Owner balance and supply are read."
  claims: "36c750c8770cb64a9bfce932d9d7d2083f24abff7d6427c7594dd0c5510a3a5b"
related: []
---

## What happens

The Henry Peg token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open. The owner holds about 9,992 of the 10,000 tokens.

## Evidence

- [permit](https://etherscan.io/address/0xb3e89db2e9b910b031724a643b91ba81ae163132#code) recovers the signer with ecrecover and reverts unless it equals the holder named in the call.
- [approve](https://etherscan.io/address/0xb3e89db2e9b910b031724a643b91ba81ae163132#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

HenryPeg93 inherits Solady's ERC20. permit (SoladyERC20.sol, lines 389-466) builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 448) and reverts with InvalidPermit unless the returned address equals the owner argument (line 454); there is no ERC-1271 branch. approve (lines 186-209) writes the allowance of caller() with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for such a holder; approve, transfer and transferFrom are unchanged. At the block the token is started (pool is the Uniswap v4 PoolManager, which holds 5 wei of it), the owner EOA holds 9,992.0154 HPEG and the contract holds no HPEG of its own.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery forwards gas() (line 448), so the gas price change does not break it.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 389-466).
- Ruled out: Permit2: approve and permit fix Permit2's allowance at infinity (lines 186-196, 396-404); signed transfers through Permit2 are checked by Permit2, not by this contract.
- Ruled out: a rated issue: no party holds a permit signature that this contract rechecks later; a holder can always approve directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
