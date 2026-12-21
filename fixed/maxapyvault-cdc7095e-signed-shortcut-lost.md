---
id: maxapyvault-cdc7095e-signed-shortcut-lost
format: 2
title: MaxApy WETH vault share holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for holders who move to real code, and they can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcdc7095e0c7282292f384d3af7b9fe9b44d33e22'
  name: MaxApyVault
  code: verified
  code_url: https://etherscan.io/address/0xcdc7095e0c7282292f384d3af7b9fe9b44d33e22#code
  copies: 4
  family: f6c2a819f519893cce4fab15e68ebb72
  upgradeable: 'no'
  admin: '0x35e98e576a9cb0ddc4c8958e7cd6edd558f01594'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve spenders by a direct call, not a signed permit, once their accounts take real
  code.
evidence_level: source
checks:
- id: permit-fn
  source: '0xcdc7095e0c7282292f384d3af7b9fe9b44d33e22'
  file: dependencies/solady-0.0.201/src/tokens/ERC20.sol
  line: 303
  has: function permit(
  says: the share token has an EIP-2612 permit
  for:
  - what
- id: permit-ecrecover
  source: '0xcdc7095e0c7282292f384d3af7b9fe9b44d33e22'
  file: dependencies/solady-0.0.201/src/tokens/ERC20.sol
  line: 351
  has: let t := staticcall(gas(), 1, 0, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-eq
  source: '0xcdc7095e0c7282292f384d3af7b9fe9b44d33e22'
  file: dependencies/solady-0.0.201/src/tokens/ERC20.sol
  line: 357
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sel
  selector: '0xcdc7095e0c7282292f384d3af7b9fe9b44d33e22'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code exposes permit
  for:
  - what
- id: approve
  source: '0xcdc7095e0c7282292f384d3af7b9fe9b44d33e22'
  file: dependencies/solady-0.0.201/src/tokens/ERC20.sol
  line: 172
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve is a direct call for the same allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-store
  source: '0xcdc7095e0c7282292f384d3af7b9fe9b44d33e22'
  file: dependencies/solady-0.0.201/src/tokens/ERC20.sol
  lines:
  - 178
  - 179
  has: mstore(0x00, caller())
  says: approve writes the allowance of the caller, with no signature
  for:
  - evidence-2
- id: approve-sel
  selector: '0xcdc7095e0c7282292f384d3af7b9fe9b44d33e22'
  fn: approve(address,uint256)
  says: the deployed code exposes approve
  for:
  - what
- id: mint
  source: '0xcdc7095e0c7282292f384d3af7b9fe9b44d33e22'
  file: src/MaxApyVault.sol
  line: 1137
  has: _mint(to, shares);
  says: deposits mint shares to the depositor's receiver, so shares are users' claims on the vault
  for:
  - whose
- id: supply
  call: '0xcdc7095e0c7282292f384d3af7b9fe9b44d33e22'
  fn: totalSupply()(uint256)
  is: '0'
  says: no vault shares exist at the block
  for:
  - what
- id: assets
  call: '0xcdc7095e0c7282292f384d3af7b9fe9b44d33e22'
  fn: totalAssets()(uint256)
  is: '0'
  says: the vault manages no assets at the block
  for:
  - notes
- id: weth
  call: '0xcdc7095e0c7282292f384d3af7b9fe9b44d33e22'
  fn: asset()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the vault's asset is WETH
  for:
  - notes
- id: shutdown
  call: '0xcdc7095e0c7282292f384d3af7b9fe9b44d33e22'
  fn: emergencyShutdown()(bool)
  is: 'false'
  says: the vault is not in emergency shutdown
  for:
  - notes
- id: maxdep
  call: '0xcdc7095e0c7282292f384d3af7b9fe9b44d33e22'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x35e98e576a9cb0ddc4c8958e7cd6edd558f01594'
  is: '10000000000000000000000000'
  says: deposits up to 1e25 are open
  for:
  - notes
- id: setshut
  source: '0xcdc7095e0c7282292f384d3af7b9fe9b44d33e22'
  file: src/MaxApyVault.sol
  line: 2160
  has: function setEmergencyShutdown(bool _emergencyShutdown) external checkRoles(EMERGENCY_ADMIN_ROLE) {
  says: only EMERGENCY_ADMIN_ROLE flips the shutdown flag
  for:
  - notes
- id: roles
  call: '0xcdc7095e0c7282292f384d3af7b9fe9b44d33e22'
  fn: rolesOf(address)(uint256)
  args:
  - '0x35e98e576a9cb0ddc4c8958e7cd6edd558f01594'
  is: '3'
  says: the owner holds ADMIN_ROLE and EMERGENCY_ADMIN_ROLE
  for:
  - notes
- id: ownernonce
  nonce: '0x35e98e576a9cb0ddc4c8958e7cd6edd558f01594'
  is: 96
  says: the owner is a live EOA that has sent 96 transactions
  for:
  - notes
- id: ownercode
  code: '0x35e98e576a9cb0ddc4c8958e7cd6edd558f01594'
  is: empty
  says: the owner has no code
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
- who: r-cdc7095e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MaxApy WETH vault share token: Solady permit is ECDSA-only, so a holder whose account takes real
    code loses it while approve does the same act directly. PQ-19, INFORMATIONAL from LOW. No shares exist; deposits
    open; only EMERGENCY_ADMIN_ROLE, held by the live owner, flips the shutdown flag. The explorer label said maxUSDC;
    the chain says WETH. Refuter agrees.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solady permit is ECDSA-only; approve is direct; no shares; EMERGENCY_ADMIN_ROLE held by the live owner"
  claims: "cf9669df2c6f47f048d79ba3888373ac63c613b20fb625a1979eb719a0afff8e"
related: []
---

## What happens

The vault's share token accepts a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps permit working. No vault shares exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0xcdc7095e0c7282292f384d3af7b9fe9b44d33e22#code) recovers the signer with ecrecover and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0xcdc7095e0c7282292f384d3af7b9fe9b44d33e22#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

MaxApyVault is an ERC-4626 vault over WETH whose shares are Solady's ERC20. Solady's permit (ERC20.sol, lines 303-370) builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 351) and reverts with InvalidPermit unless the recovered address equals the owner argument (line 357); there is no ERC-1271 branch. MaxApyVault does not override permit. approve (lines 172-185) writes the allowance of msg.sender directly. Under EIP-8151 an owner whose account has real code recovers nothing, so permit reverts for it; approve, transfer, redeem and withdraw by direct call stay open. At block 26,438,999 totalSupply and totalAssets are 0, emergencyShutdown is false and maxDeposit is 1e25, so deposits are open; setEmergencyShutdown needs EMERGENCY_ADMIN_ROLE, which the owner 0x35e98e57... (an EOA, nonce 96) holds (rolesOf = 3).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: Solady permit has none (lines 303-370), and MaxApyVault defines no permit of its own.
- Ruled out: a fixed gas amount: the recovery call forwards gas() (line 351), so nothing fails with nobody migrating.
- Ruled out: unused implementation: the address is not a proxy implementation; it is a standalone vault with its own owner and open deposits.
- Ruled out: the explorer label reads maxUSDC, but name() and asset() at the block show a WETH vault (maxWETH).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
