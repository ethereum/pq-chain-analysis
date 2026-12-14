---
id: token-04a3d0fe-signed-shortcut-lost
format: 2
title: xALGO holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their account to real code lose permit; they can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04a3d0fef909cf841d37bbfe60c15cac080cdadf'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x04a3d0fef909cf841d37bbfe60c15cac080cdadf#code
  copies: 2
  family: abd8477dc97da28d5267559f83dfe925
  upgradeable: 'no'
  admin: '0x84bcefd5306f1729aed590410df4f8e7ee0c6890'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holders: before moving an account to real code, approve spenders with a direct approve call instead of
  permit.'
evidence_level: source
checks:
- id: decl
  source: '0x04a3d0fef909cf841d37bbfe60c15cac080cdadf'
  file: src/evm/Token.sol
  line: 13
  has: contract Token is INttToken, ERC20, ERC20Permit, ERC20Capped, ERC20Burnable, AccessControlDefaultAdminRules
    {
  says: the verified contract is named Token
  for:
  - name
- id: name
  call: '0x04a3d0fef909cf841d37bbfe60c15cac080cdadf'
  fn: symbol()(string)
  is: xALGO
  says: the token's symbol is xALGO
  for:
  - what
- id: permit-recover
  source: '0x04a3d0fef909cf841d37bbfe60c15cac080cdadf'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-src
  source: '0x04a3d0fef909cf841d37bbfe60c15cac080cdadf'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: signer-cmp
  source: '0x04a3d0fef909cf841d37bbfe60c15cac080cdadf'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 60
  - 62
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered address is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x04a3d0fef909cf841d37bbfe60c15cac080cdadf'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: _approve(owner, spender, value);
  says: permit sets an allowance on the holder's own tokens
  for:
  - what
  - whose
- id: no-1271
  selector: '0x04a3d0fef909cf841d37bbfe60c15cac080cdadf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: approve
  source: '0x04a3d0fef909cf841d37bbfe60c15cac080cdadf'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 123
  has: _approve(owner, spender, value);
  says: a holder can set an allowance by a direct approve call
  for:
  - action
  - justification
  - what
- id: mint
  source: '0x04a3d0fef909cf841d37bbfe60c15cac080cdadf'
  file: src/evm/Token.sol
  lines:
  - 31
  - 34
  has: _mint(account, amount);
  says: mint creates tokens for an account with the minter role
  for:
  - what
- id: supply
  call: '0x04a3d0fef909cf841d37bbfe60c15cac080cdadf'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - evidence-2
  - what
- id: deployed
  code: '0x04a3d0fef909cf841d37bbfe60c15cac080cdadf'
  at: 24747888
  is: empty
  says: the token has no code before block 24,747,889, so its logs start there
  for:
  - what
- id: minter-none
  logs: '0x04a3d0fef909cf841d37bbfe60c15cac080cdadf'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xf0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc9'
  from: 24747889
  count: 0
  says: 'no RoleGranted log for the minter role from deployment to the block: nobody was ever made minter'
  for:
  - what
- id: grants-all
  logs: '0x04a3d0fef909cf841d37bbfe60c15cac080cdadf'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 24747889
  count: 1
  has: 84bcefd5306f1729aed590410df4f8e7ee0c6890
  says: the only role ever granted is one, to the admin Safe
  for:
  - what
- id: minter-safe
  call: '0x04a3d0fef909cf841d37bbfe60c15cac080cdadf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc9'
  - '0x84bcefd5306f1729aed590410df4f8e7ee0c6890'
  is: false
  says: the admin Safe does not hold the minter role
  for:
  - what
- id: admin-safe
  call: '0x04a3d0fef909cf841d37bbfe60c15cac080cdadf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x84bcefd5306f1729aed590410df4f8e7ee0c6890'
  is: true
  says: the Safe holds the default admin role
  for:
  - what
- id: minter-admin
  call: '0x04a3d0fef909cf841d37bbfe60c15cac080cdadf'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xf0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the minter role
  for:
  - what
- id: safe-threshold
  call: '0x84bcefd5306f1729aed590410df4f8e7ee0c6890'
  fn: getThreshold()(uint256)
  is: 4
  says: the admin Safe needs 4 owner signatures
  for:
  - what
- id: cap
  call: '0x04a3d0fef909cf841d37bbfe60c15cac080cdadf'
  fn: cap()(uint256)
  is: 10000000000000000
  says: the supply cap is 10,000,000,000 tokens of 6 decimals
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-04a3d0fe, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: no account holds MINTER_ROLE (only the admin role was ever granted, to a 4-of-6 Safe);
    the card should say nobody can mint until that admin Safe grants the minter role, and then mint can create tokens
    up to the cap (the card was edited after this answer)'
- who: reader-93, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: xALGO (Token, now verified): permit accepts only ECDSA (OpenZeppelin v5), no ERC-1271; approve
    stays open. Dormant: no supply, and nobody can mint until the 4-of-6 admin Safe grants the minter role. Migration
    notice: INFORMATIONAL (PQ-19), from LOW. Refuter''s objection resolved: the card now says nobody holds MINTER_ROLE,
    backed by hasRole and RoleGranted log checks.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "b9a66b446dba7ad484794488066cd906f864c240fc2387537818ed29e5b801d5"
related: []
---

## What happens

xALGO's permit sets an allowance when an ECDSA signature recovers to the holder. It never asks a holder with real code, so that holder loses permit; EIP-7702 delegations and approve keep working. Dormant: no tokens exist, and none can be minted until the admin Safe grants the minter role.

## Evidence

- [permit](https://etherscan.io/address/0x04a3d0fef909cf841d37bbfe60c15cac080cdadf#code) recovers the signer with ECDSA and reverts unless it equals the holder; the code has no ERC-1271 call.
- The [token](https://etherscan.io/token/0x04a3d0fef909cf841d37bbfe60c15cac080cdadf) has a total supply of zero, under a cap of 10,000,000,000 xALGO.

## Reviewer notes

### Mechanism

Verified source: contract Token (src/evm/Token.sol, line 13) extends OpenZeppelin ERC20, ERC20Permit, ERC20Capped, ERC20Burnable and AccessControlDefaultAdminRules. permit (ERC20Permit.sol, lines 42-65) checks the deadline, builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 59), which calls ecrecover (ECDSA.sol, line 190), reverts ERC2612InvalidSigner when the signer differs from the owner (lines 60-62) and else approves the owner's tokens (line 64). No isValidSignature call exists, so under EIP-8151 a holder whose account has real code recovers nothing and permit reverts. approve (ERC20.sol, lines 120-123) lets the same holder set the allowance by a direct call. mint (Token.sol, lines 31-34) needs MINTER_ROLE (keccak256("MINTER")), whose admin role is the default admin. From deployment (block 24,747,889) to the block, the only RoleGranted log grants the default admin role to Safe 0x84bc…6890 (1.4.1, threshold 4); no RoleGranted log names MINTER_ROLE, and the Safe does not hold it, so nobody can mint until the Safe grants it (setMinter or grantRole). The compiled code forwards all gas to the precompile (PUSH1 01 GAS STATICCALL).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, no constant (bytecode 60015afa).
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code and permit has none (ERC20Permit.sol, lines 42-65).
- Ruled out: a proxy or upgrade: the tool reads no proxy and the code has no upgrade function, so the code cannot change.
- Ruled out: a rechecked signature: permit uses the signature once, at once, for the holder's own allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
