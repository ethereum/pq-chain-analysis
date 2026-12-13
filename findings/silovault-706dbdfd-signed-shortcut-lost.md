---
id: silovault-706dbdfd-signed-shortcut-lost
format: 2
title: SiloVault share permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder whose account takes real code can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x706dbdfdcfe8e06d148f10be370526180bb1197d'
  name: SiloVault
  code: verified
  code_url: https://etherscan.io/address/0x706dbdfdcfe8e06d148f10be370526180bb1197d#code
  copies: 22
  family: e3702e5b2af06e71450ccc68040a6d7d
  admin: '0x1b35727072435bb97fbe8cc378eb6973c98faab3'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to approve spenders directly once their accounts take real code; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: permit-inherit
  source: '0x706dbdfdcfe8e06d148f10be370526180bb1197d'
  file: silo-vaults/contracts/SiloVault.sol
  line: 40
  has: contract SiloVault is ERC4626, ERC20Permit, Ownable2Step, Multicall
  says: the vault's shares are an ERC20Permit token
  for:
  - what
- id: permit-recover
  source: '0x706dbdfdcfe8e06d148f10be370526180bb1197d'
  file: gitmodules/openzeppelin-contracts-5/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then approves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x706dbdfdcfe8e06d148f10be370526180bb1197d'
  file: gitmodules/openzeppelin-contracts-5/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 136
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-mint
  source: '0x706dbdfdcfe8e06d148f10be370526180bb1197d'
  file: silo-vaults/contracts/SiloVault.sol
  lines:
  - 564
  - 575
  has: _deposit(_msgSender(), _receiver, _assets, shares);
  says: shares are minted to depositors for the assets they put in
  for:
  - whose
- id: supply-zero
  call: '0x706dbdfdcfe8e06d148f10be370526180bb1197d'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: assets-zero
  call: '0x706dbdfdcfe8e06d148f10be370526180bb1197d'
  fn: totalAssets()(uint256)
  args: []
  is: '0'
  says: the vault holds no assets at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-706dbdfd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed; approve stays open; vault empty at the block; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and requires signer == owner (ERC20Permit.sol:61-66); approve sets the caller's allowance with no signature (ERC20.sol:132-136)"
  claims: "7d3576e8a82559735c0e46ed9cb7227e244a1b1d251505e81a93b4b92558aa4e"
related: []
---

## What happens

This Silo vault's shares accept permit: an ECDSA-signed approval that must recover to the holder. A holder whose account takes real code loses permit and can still call approve; an EIP-7702 delegation keeps working. At the block the vault has issued no shares and holds no assets.

## Evidence

- [permit](https://etherscan.io/address/0x706dbdfdcfe8e06d148f10be370526180bb1197d#code) recovers the signer with ECDSA and requires it to be the owner; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0x706dbdfdcfe8e06d148f10be370526180bb1197d#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

SiloVault inherits OpenZeppelin 5 ERC20Permit (SiloVault.sol line 40). permit (ERC20Permit.sol lines 44-67) hashes the EIP-712 struct, calls ECDSA.recover and reverts unless the recovered address equals owner, then calls _approve(owner, spender, value). ERC20.approve (ERC20.sol lines 132-136) calls _approve(_msgSender(), spender, value), the same allowance with no signature. Under EIP-8151 a holder whose account has real code no longer recovers, so only permit and flows built on it (gasless approvals, routers that call permit) stop for that holder. Vault shares are minted to depositors through ERC4626 deposit. At block 26,438,999 totalSupply and totalAssets are zero; the owner is a Safe (0x1b35...aab3).

### Checks

- Header facts: this address alone, at block 26,438,999; 22 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol lines 57-64), and no isValidSignature appears in the verified source.
- Ruled out: anything that breaks with nobody migrating: permit forwards all gas to the recovery through ECDSA.recover, no fixed gas amount; the dossier lists no replays and no recoveries in the trace window.
- Ruled out: a lost right: approve and transferFrom remain open by direct call, so nothing is locked.
- Ruled out: unused implementation: the address is a configured vault (owner, asset and one withdraw-queue market set), not a proxy implementation; it has no shares at the block. The other 21 addresses running this code are separate rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
