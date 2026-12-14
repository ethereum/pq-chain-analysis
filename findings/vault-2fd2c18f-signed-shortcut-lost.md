---
id: vault-2fd2c18f-signed-shortcut-lost
format: 2
title: Vault share holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost when a holder takes real code; approve does the same, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fd2c18f79f93ef299b20b681ab2a61f5f28a6ff'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x841af31c35fce829dbb939466239dc32f96840ae#code
  proxy_of: '0x841af31c35fce829dbb939466239dc32f96840ae'
  copies: 18
  family: 59350dde28de278a80c10dcf1b1757a8
  upgradeable: 'no'
  admin: '0x564fbe59c448743fa9382e691a0320458f6dcde5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x841af31c35fce829dbb939466239dc32f96840ae'
  file: src/vault/Vault.sol
  line: 756
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the Permit message with ecrecover
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x841af31c35fce829dbb939466239dc32f96840ae'
  file: src/vault/Vault.sol
  line: 780
  has: if (recoveredAddress == address(0) || recoveredAddress != owner)
  says: permit reverts unless the recovered address is the share owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x841af31c35fce829dbb939466239dc32f96840ae'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: in-use
  call: '0x2fd2c18f79f93ef299b20b681ab2a61f5f28a6ff'
  fn: asset()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the clone is initialized with USDC as its underlying asset
  for:
  - what
- id: supply
  call: '0x2fd2c18f79f93ef299b20b681ab2a61f5f28a6ff'
  fn: totalSupply()(uint256)
  is: '0'
  says: no vault shares exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2fd2c18f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A vault clone initialized with USDC: permit requires ecrecover to return the owner, beside approve
    for the caller; no shares at the block. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed.
    The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (permit-recover, permit-owner); approve direct (approve); clone initialized with USDC (in-use); no shares at the block (supply)"
  claims: "079dcc354f04aa0044380c1aab34654cdd0c10042e524f3d0b611f5468d1c610"
related: []
---

## What happens

This USDC vault's shares support permit, which lets a holder approve a spender with an ECDSA signature. No shares exist at the block. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x841af31c35fce829dbb939466239dc32f96840ae#code) accepts only an ECDSA signature that recovers to the share owner; approve needs none.

## Reviewer notes

### Mechanism

The address is a minimal clone of the Vault implementation. permit (Vault.sol, lines 742-785) checks the deadline, recovers the signer of the EIP-712 Permit message with ecrecover (line 756), requires it to be non-zero and equal to owner (line 780), then sets the allowance (line 783). No pause or other guard sits on this path. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner. The same allowance can be set by approve (ERC20Upgradeable, lines 141-143), which uses the caller, and withdraw and redeem spend that allowance (Vault.sol, lines 267-268 and 299-300). The clone is initialized at the block: asset() returns USDC (0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48). Its share supply is 0 at the block, so no holder has shares to permit today; the path stays open for future holders.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: permit uses Solidity's ecrecover, which forwards the available gas.
- Ruled out: a signature that another party already relies on: the permit is checked in the same call that uses it.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 742-785), and approve covers the same act.
- Ruled out: the 17 other addresses running this code are copies with their own state, not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
