---
id: ethoriavault-03b834b3-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for holders whose accounts take real code; a direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03b834b3e4703ea6ea2472546d040c995694b123'
  name: ETHoriaVault
  code: verified
  code_url: https://etherscan.io/address/0x03b834b3e4703ea6ea2472546d040c995694b123#code
  copies: 2
  family: fd10ce8ef42584f064ddd2c0325365d9
  upgradeable: 'no'
value:
  usd: 20
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to approve spenders by a direct call once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x03b834b3e4703ea6ea2472546d040c995694b123'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 64
  - 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x03b834b3e4703ea6ea2472546d040c995694b123'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - justification
  - what
- id: asset
  call: '0x03b834b3e4703ea6ea2472546d040c995694b123'
  fn: asset()(address)
  is: '0xae7ab96520DE3A18E5e111B5EaAb095312D7fE84'
  says: the vault's asset is stETH
  for:
  - what
- id: supply
  call: '0x03b834b3e4703ea6ea2472546d040c995694b123'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: queue
  call: '0x03b834b3e4703ea6ea2472546d040c995694b123'
  fn: depositQueueSize()(uint256)
  is: '1'
  says: one user deposit waits in the queue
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
- who: r-03b834b3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ETHoriaVault (verified): the share token''s permit is ECDSA only; a holder whose account takes
    real code can still approve directly. The vault''s own depositWithPermit and mintWithPermit always revert. Dormant
    (no shares, round 0) but deposits are open and one deposit is queued (users). Re-rated from LOW to INFORMATIONAL
    PQ-19. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks confirm that the share token's permit requires ECDSA recovery to equal the owner and that a direct approve covers the same act, so it is PQ-19, an INFORMATIONAL migration notice with liveness impact. The asset, supply and queue facts all match the node at the block."
  claims: "67188689b4b4bb9a52dee73301c77302ba79367e256ae20a1e1a0e1b767100f6"
related: []
---

## What happens

This stETH vault's share token accepts an ECDSA-signed permit that must recover the holder named in the call. A holder whose account takes real code can no longer permit; a direct approve still works, and an EIP-7702 delegation keeps working. No shares exist; one deposit waits in the queue.

## Evidence

- [permit](https://etherscan.io/address/0x03b834b3e4703ea6ea2472546d040c995694b123#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

ERC20Permit.permit (draft-ERC20Permit.sol, lines 49-68) hashes the EIP-712 Permit struct, recovers the signer with ECDSA.recover and requires signer == owner, then sets the allowance. ERC20.approve (ERC20.sol, lines 136-140) sets the same allowance for msg.sender with no signature. Under EIP-8151 a holder whose account has real code recovers nothing and loses only permit. The vault's own depositWithPermit and mintWithPermit always revert (ETHoriaVault.sol, lines 82-105), so the vault never uses the stETH permit. At the block totalSupply is 0, deposits are open (maxDeposit is the maximum) and one deposit is queued.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: permit has no path for a signer with code (lines 49-68).
- Ruled out: depositWithPermit / mintWithPermit: they revert unconditionally, so no signed deposit path exists.
- Ruled out: fixed gas: OpenZeppelin 4.8 ECDSA uses the ecrecover builtin with all gas; the scanner found no gas constant.
- Ruled out: the other copy of this code is a separate row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
