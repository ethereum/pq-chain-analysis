---
id: yieldvaultv2-6ad038ca-signed-shortcut-lost
format: 2
title: Hastra wYLDS permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still approve spenders directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ad038ca6c04e885630851278ca0a856ad9a66cc'
  name: YieldVaultV2
  project: hastra
  code: verified
  code_url: https://etherscan.io/address/0x06e0b9155a3cf07f41ac826ccfee7ef8413a9723#code
  proxy_of: '0x06e0b9155a3cf07f41ac826ccfee7ef8413a9723'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell wYLDS holders to approve spenders with approve() instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x06e0b9155a3cf07f41ac826ccfee7ef8413a9723'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 67
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: ecrecover
  source: '0x06e0b9155a3cf07f41ac826ccfee7ef8413a9723'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with all gas
  for:
  - what
- id: approve
  source: '0x06e0b9155a3cf07f41ac826ccfee7ef8413a9723'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0x06e0b9155a3cf07f41ac826ccfee7ef8413a9723'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running implementation has permit
  for:
  - what
- id: name
  call: '0x6ad038ca6c04e885630851278ca0a856ad9a66cc'
  fn: name()(string)
  is: Hastra wYLDS
  says: the token at this address is Hastra wYLDS
  for:
  - what
- id: supply
  call: '0x6ad038ca6c04e885630851278ca0a856ad9a66cc'
  fn: totalSupply()(uint256)
  is: '390784767870344'
  says: holders hold about 390.8 million wYLDS at the block
  for:
  - whose
- id: team
  source: '0x06e0b9155a3cf07f41ac826ccfee7ef8413a9723'
  file: contracts/YieldVault.sol
  line: 17
  has: '@author Hastra'
  says: the verified source names Hastra as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6ad038ca, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hastra''s wYLDS vault token proxy (verified YieldVaultV2), with about 390.8M wYLDS: permit checks
    the signer only with ECDSA, with no ERC-1271 path; approve stays open. A PQ-19 migration notice, INFORMATIONAL
    (added at LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA only and requires signer == owner (ERC20PermitUpgradeable.sol:64-67); approve (ERC20Upgradeable.sol:143-147) stays open; YieldVault overrides neither"
  claims: "9be4c37c1cfd332af1d95dd6d10a57b4d42bc5f2711b77580456d6c528134769"
related: []
---

## What happens

The Hastra wYLDS vault token lets a holder approve a spender with an ECDSA-signed permit. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working. The direct approve call stays open, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0x06e0b9155a3cf07f41ac826ccfee7ef8413a9723#code) recovers the signer with ECDSA and requires it to be the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x06e0b9155a3cf07f41ac826ccfee7ef8413a9723#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running YieldVaultV2, which inherits OpenZeppelin ERC20PermitUpgradeable. permit (lines 47-70) builds the EIP-712 hash, calls ECDSA.recover (ecrecover, ECDSA.sol line 148) and reverts unless the recovered address equals owner, then sets the allowance. Under EIP-8151 an owner whose account has real code recovers nothing, so its permits revert; an EIP-7702 delegation still recovers. approve (ERC20Upgradeable lines 143-147) sets the caller's allowance directly, so the holder keeps the same act. At the block the vault is not paused and wYLDS has a supply of about 390.8 million (6 decimals).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (ERC20PermitUpgradeable lines 64-67).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover through Solidity with all gas (ECDSA.sol line 148), so nothing breaks with nobody migrating.
- Ruled out: depositWithPermit (YieldVault.sol line 182) calls the asset's own permit inside try/catch and then deposits on the existing allowance; that recovery is the asset's, not this contract's.
- Ruled out: claimRewards uses a Merkle proof against msg.sender, not a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
