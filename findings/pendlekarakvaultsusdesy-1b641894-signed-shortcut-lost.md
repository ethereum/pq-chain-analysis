---
id: pendlekarakvaultsusdesy-1b641894-signed-shortcut-lost
format: 2
title: Pendle SY Karak sUSDe holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only for a holder that moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b641894e66aec7bf5ab86517e8d81763cc8e19e'
  name: PendleKarakVaultSUSDESY
  code: verified
  code_url: https://etherscan.io/address/0x7534f50366ebd527b570eb58d76249d9d11802f8#code
  proxy_of: '0x7534f50366ebd527b570eb58d76249d9d11802f8'
  copies: 2
  family: e74e94fda289cc15658ab8e3bb5d8d73
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Tell holders that permit stops working once their account takes real code, and that they can call approve
  directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0x7534f50366ebd527b570eb58d76249d9d11802f8'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x7534f50366ebd527b570eb58d76249d9d11802f8'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 52
  - 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the owner named in the call, then the allowance is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x7534f50366ebd527b570eb58d76249d9d11802f8'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 148
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x7534f50366ebd527b570eb58d76249d9d11802f8'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 121
  - 125
  has: _transfer(owner, to, amount);
  says: each holder moves its own token balance
  for:
  - whose
- id: not-paused
  call: '0x1b641894e66aec7bf5ab86517e8d81763cc8e19e'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0x1b641894e66aec7bf5ab86517e8d81763cc8e19e'
  fn: totalSupply()(uint256)
  is: '10083108414305186557905'
  says: the token has a supply held by its holders at the block
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-1b641894, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; Pendle SY Karak sUSDe permit is ECDSA only (lines 51-54), approve
    direct; not paused, supply above zero. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pendle permit recovers and requires owner, approve direct; state stated: not paused, has holders"
  claims: "fb93fced098caa37896ce0ecdcb2ea6eb28d51100fef8916278903490f3ff641"
related: []
---

## What happens

This Pendle token lets a holder approve a spender by an ECDSA-signed permit, or by calling approve directly. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve stays open. The token is not paused and has holders.

## Evidence

- [permit](https://etherscan.io/address/0x7534f50366ebd527b570eb58d76249d9d11802f8#code) recovers the signer with ECDSA and requires it to be the owner, then sets the allowance.
- [approve](https://etherscan.io/address/0x7534f50366ebd527b570eb58d76249d9d11802f8#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy runs PendleKarakVaultSUSDESY, an SY token built on PendleERC20PermitUpg. permit (PendleERC20PermitUpg.sol, lines 36-55) hashes the EIP-712 Permit struct, recovers the signer with OpenZeppelin ECDSA.recover (line 51), requires it to equal owner (line 52) and calls _approve. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so the require fails. approve (PendleERC20Upg.sol, lines 144-148) sets the allowance for msg.sender with no signature, so the act stays open by a direct call. ECDSA.recover uses the ecrecover builtin, which forwards all gas, so no fixed gas amount is involved.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 36-55), so the signed path is lost for them, while approve remains.
- Ruled out: a closed path: paused() is false at the block, and permit is not gated by the pause (only transfers are, through _beforeTokenTransfer).
- Ruled out: an unused address: the proxy is initialized (name SY Karak sUSDe, totalSupply above zero) and was called 22 times in the 90 days to the block.
- Ruled out: a fixed gas amount: ECDSA.recover calls the precompile through the ecrecover builtin with all remaining gas.
- Ruled out: a signature held by another party and checked later: a permit is consumed at once by the transaction that carries it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
