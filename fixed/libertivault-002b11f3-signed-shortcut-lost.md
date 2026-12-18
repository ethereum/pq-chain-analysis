---
id: libertivault-002b11f3-signed-shortcut-lost
format: 2
title: Share holders whose accounts take real code lose permit; approve stays
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses permit, and it can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x002b11f39303b7669add9eb6bd142ef4b7cb5337'
  name: LibertiVault
  code: verified
  code_url: https://etherscan.io/address/0x2610d161cb8cefbb9687fb4a8ac8e5a6bf440c20#code
  proxy_of: '0x2610d161cb8cefbb9687fb4a8ac8e5a6bf440c20'
  copies: 21
  family: 97559c07dddd30b43656e5a4a250b27d
  upgradeable: 'no'
  admin: '0x484f6cec15080ba2efb2c9ccbe84372aed577138'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve by a direct call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x2610d161cb8cefbb9687fb4a8ac8e5a6bf440c20'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 74
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and approves only if it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2610d161cb8cefbb9687fb4a8ac8e5a6bf440c20'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile with no ERC-1271 fallback
  for:
  - what
- id: approve
  source: '0x2610d161cb8cefbb9687fb4a8ac8e5a6bf440c20'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 144
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x2610d161cb8cefbb9687fb4a8ac8e5a6bf440c20'
  file: contracts/LibertiVault.sol
  line: 408
  has: _mint(receiver, shares - feeAmount);
  says: depositors receive the shares, so the vault's holdings are its users'
  for:
  - whose
- id: asset
  call: '0x002b11f39303b7669add9eb6bd142ef4b7cb5337'
  fn: asset()(address)
  is: '0x111111111117dC0aa78b770fA6A738034120C302'
  says: the vault's asset is the 1INCH token
  for:
  - what
- id: other
  call: '0x002b11f39303b7669add9eb6bd142ef4b7cb5337'
  fn: other()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the vault's other asset is USDT
  for:
  - what
- id: supply
  call: '0x002b11f39303b7669add9eb6bd142ef4b7cb5337'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: maxdep
  call: '0x002b11f39303b7669add9eb6bd142ef4b7cb5337'
  fn: maxDeposit()(uint256)
  is: '100000000000000000000000'
  says: the deposit cap is above zero, so deposits are open
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-002b11f3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Vault share permit is ECDSA-only and approve does the same by direct call: INFORMATIONAL under
    PQ-19 (was LOW). No shares yet; deposits open. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover with no ERC-1271 path (draft-ERC20PermitUpgradeable.sol:71-74, ECDSAUpgradeable.sol:152); approve (ERC20Upgradeable.sol:141-144) stays; node reads match"
  claims: "052dd8c2df5f3b72c12e6edbf35a0f990081c5d3987cba5f5e2dca264a8b8f71"
related: []
---

## What happens

This vault of 1INCH and USDT issues shares that a holder can approve by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No shares exist at the block and deposits are open.

## Evidence

- [permit](https://etherscan.io/address/0x2610d161cb8cefbb9687fb4a8ac8e5a6bf440c20#code) recovers the signer with ECDSA and requires it to be the owner; approve sets the same allowance directly.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the verified LibertiVault. Its shares are an ERC-20 with permit: permit (draft-ERC20PermitUpgradeable.sol, lines 56-75) builds the EIP-712 hash, recovers the signer through ECDSAUpgradeable.recover (ecrecover, line 152) and requires signer == owner before _approve. approve and increaseAllowance (ERC20Upgradeable.sol, lines 141-145 and 186-190) set the same allowance for the caller directly. The allowance is what redeem spends when a spender redeems for an owner (LibertiVault.sol, lines 427-428); the owner can also redeem or exit itself. Under EIP-8151 a holder whose account has real code no longer recovers, so only permit stops working for it.

### Checks

- Header facts: this address alone, at block 26,438,999; 21 addresses run this code.
- Ruled out: an ERC-1271 path in permit: lines 56-75 compare the recovered address with the owner only.
- Ruled out: a signature other parties already rely on: the permit is checked in the same call that sets the allowance, so this is not a rechecked signature.
- Ruled out: any other recovery in the vault's own code: LibertiVault.sol and LibertiAggregationRouterV4.sol call neither ecrecover nor recover.
- Ruled out: a gas amount fixed in the code: the recovery goes through Solidity's ecrecover with all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
