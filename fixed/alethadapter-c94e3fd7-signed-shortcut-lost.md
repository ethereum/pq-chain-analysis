---
id: alethadapter-c94e3fd7-signed-shortcut-lost
format: 2
title: 'Dormant alETH vault: its permit refuses holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Dormant vault; permit stops only for holders whose accounts take real code, and approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc94e3fd7270be44da019c8c3db1d2e4d0064063a'
  name: alEthAdapter
  code: verified
  code_url: https://etherscan.io/address/0xc94e3fd7270be44da019c8c3db1d2e4d0064063a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before granting the smart-wallet role to open deposits, know that permit refuses holders whose accounts
  take real code; approve works.
evidence_level: executed
checks:
- id: permit-src
  source: '0xc94e3fd7270be44da019c8c3db1d2e4d0064063a'
  file: contracts/lib/ERC20.sol
  line: 116
  has: function permit(
  says: the share token's permit is the signed shortcut beside approve
  for:
  - what
- id: recov-src
  source: '0xc94e3fd7270be44da019c8c3db1d2e4d0064063a'
  file: contracts/lib/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: owner-eq
  source: '0xc94e3fd7270be44da019c8c3db1d2e4d0064063a'
  file: contracts/lib/ERC20.sol
  line: 154
  has: recoveredAddress != address(0) && recoveredAddress == owner
  says: the recovered address must be non-zero and equal the owner field
  for:
  - evidence-1
  - what
- id: approve-src
  source: '0xc94e3fd7270be44da019c8c3db1d2e4d0064063a'
  file: contracts/lib/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount
  says: approve writes the allowance from the caller directly, with no signature
  for:
  - what
- id: permit-ok
  call: '0xc94e3fd7270be44da019c8c3db1d2e4d0064063a'
  data: '0xd505accf000000000000000000000000745ff427921f0b51be2a3a79798409e37028952900000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bbdaaf917b3780b9e5e4824038c00b3ab9fcc1770d8d5de4e53dd8d19b4200ff83f5e370821d2aa990a6b52dc90e6157bf6d618d327b35ce1eef67fabda273700'
  is: 0x
  says: 'a permit signed by a fresh ECDSA key for its own address succeeds: the signed path is open'
  for:
  - evidence-1
- id: permit-bad
  call: '0xc94e3fd7270be44da019c8c3db1d2e4d0064063a'
  data: '0xd505accf000000000000000000000000222222222222222222222222222222222222222200000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bbdaaf917b3780b9e5e4824038c00b3ab9fcc1770d8d5de4e53dd8d19b4200ff83f5e370821d2aa990a6b52dc90e6157bf6d618d327b35ce1eef67fabda273700'
  reverts_with: INVALID_SIGNER
  says: the same signature over another owner field recovers another address and reverts INVALID_SIGNER
  for:
  - notes
- id: permit-1271
  call: '0xc94e3fd7270be44da019c8c3db1d2e4d0064063a'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000c100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bbdaaf917b3780b9e5e4824038c00b3ab9fcc1770d8d5de4e53dd8d19b4200ff83f5e370821d2aa990a6b52dc90e6157bf6d618d327b35ce1eef67fabda273700'
  override:
    '0x00000000000000000000000000000000000000c1':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: INVALID_SIGNER
  says: 'with code at the owner that answers ERC-1271''s magic value to anything, the call still reverts INVALID_SIGNER:
    permit never asks the account'
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0xc94e3fd7270be44da019c8c3db1d2e4d0064063a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - what
- id: approve-direct
  call: '0xc94e3fd7270be44da019c8c3db1d2e4d0064063a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1000
  from: '0x745ff427921f0b51be2a3a79798409e370289529'
  is: true
  says: approve from the holder's own account succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xc94e3fd7270be44da019c8c3db1d2e4d0064063a'
  fn: totalSupply()(uint256)
  is: 0
  says: no share tokens exist, so the vault is dormant
  for:
  - justification
  - what
- id: total-assets
  call: '0xc94e3fd7270be44da019c8c3db1d2e4d0064063a'
  fn: totalAssets()(uint256)
  is: 0
  says: the vault holds no assets, in itself or in the transmuter it deposits to
  for:
  - notes
- id: gate
  source: '0xc94e3fd7270be44da019c8c3db1d2e4d0064063a'
  file: contracts/adapters/base/PermissionedAdapter.sol
  lines:
  - 27
  - 28
  has: require(hasRole(SMART_WALLET, msg.sender))
  says: vault actions require the smart-wallet role
  for:
  - action
  - evidence-2
- id: gate-applied
  source: '0xc94e3fd7270be44da019c8c3db1d2e4d0064063a'
  file: contracts/adapters/alchemix/alEthAdapter.sol
  line: 95
  has: function deposit(uint256 assets, address receiver) public virtual override onlyResonateWallets
  says: the deposit itself carries the smart-wallet gate
  for:
  - action
- id: grant-src
  source: '0xc94e3fd7270be44da019c8c3db1d2e4d0064063a'
  file: contracts/adapters/base/PermissionedAdapter.sol
  line: 14
  has: _setupRole(SMART_WALLET, address(0))
  says: the constructor granted the smart-wallet role to the zero address
  for:
  - notes
- id: role-zero
  call: '0xc94e3fd7270be44da019c8c3db1d2e4d0064063a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x534d4152545f57414c4c45540000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  is: true
  says: the zero address still holds the smart-wallet role
  for:
  - notes
- id: admin-role
  call: '0xc94e3fd7270be44da019c8c3db1d2e4d0064063a'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x534d4152545f57414c4c45540000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the smart-wallet role is administered by the default admin role (0x00)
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
- who: r-c94e3fd7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-19 INFORMATIONAL migration notice, impact liveness. alEthAdapter (Alchemix alETH share
    token) has plain ECDSA permit beside a working direct approve and no ERC-1271 anywhere: a holder whose account
    takes real code at the fork loses only the signed path; direct approve keeps working, nothing locks. Dormant
    and closed: totalSupply 0, totalAssets 0, deposits gated on the smart-wallet role whose constructor grant to
    the zero address is still in place, so restart needs DEFAULT_ADMIN_ROLE granted by the deployment sender 0xdcde104f
    (an EOA whose role holding the refuter''s call confirmed). Author''s executed checks (fresh-key permit succeeds;
    same sig over another owner reverts INVALID_SIGNER; an ERC-1271 yes-stub owner still rejected; approve from
    the holder''s own key returns true) re-run by the refuter (24 checks, agree), which also read the runtime as
    embedding the source-computed domain separator, so the verified source is the code that runs.'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card is clear, complete and factually correct."
  claims: "90283c707e1a9709d254f3954d96f44ff4cba0df55ddc289db97e2fca4afc8de"
related: []
---

## What happens

This dormant alETH vault's share token offers permit beside approve. permit recovers the signer with ecrecover and requires it to equal the owner; it never asks ERC-1271. A holder whose account takes real code (an EIP-7702 delegation keeps working) loses permit and still has approve.

## Evidence

- [permit](https://etherscan.io/address/0xc94e3fd7270be44da019c8c3db1d2e4d0064063a#code) recovers the signer with ecrecover and requires it to equal the owner; a fresh key's permit succeeds.
- [approve](https://etherscan.io/address/0xc94e3fd7270be44da019c8c3db1d2e4d0064063a#code) from the holder's own account succeeds without a signature; deposits wait on the smart-wallet role.

## Reviewer notes

### Mechanism

alEthAdapter inherits a Solmate ERC-4626 vault (mocks/RariVault.sol, name RariVault, asset alETH) and an OpenZeppelin AccessControl gate (PermissionedAdapter). The share token's permit (contracts/lib/ERC20.sol 116-160) rebuilds the EIP-712 digest from a chainid-pinned DOMAIN_SEPARATOR (line 162; the computed value matches the deployed one) over (owner, spender, value, nonce, deadline), recovers the signer with ecrecover (line 130) and requires it to be non-zero and equal to the owner field (line 154), then writes the allowance (line 156). approve (lines 68-69) writes allowance[msg.sender][spender] with no signature. Executed at the block: a fresh ECDSA key's permit for its own address succeeded; the same signature with another owner field reverted INVALID_SIGNER; with the owner's code replaced by a stub that answers ERC-1271's magic value to anything, the same call still reverted INVALID_SIGNER, so permit never asks the account; approve from the key returned true. deposit, mint, withdraw and redeem (alEthAdapter.sol 95-115) carry onlyResonateWallets (PermissionedAdapter.sol 27-28), which requires the SMART_WALLET role; the constructor granted that role to the zero address (line 14) and the grant is still in place, so no shares exist (totalSupply 0, totalAssets 0) and nothing can move until an admin grants the role. When deposits open, holders get shares; a holder whose account then takes real code loses permit (an EIP-7702 delegation keeps working) and must approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit asks only ecrecover (line 130) and the isValidSignature(bytes32,bytes) selector is absent from the code.
- Ruled out: a fixed-gas recovery beside the permit: the recovery is a plain ecrecover call with no gas amount, so nothing here fails under the change by itself.
- Ruled out: recovery of a wrong address: the same signature over another owner field reverts INVALID_SIGNER, so the check is enforced.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
