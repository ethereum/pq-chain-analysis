---
id: tranche-e28a0b12-signed-shortcut-lost
format: 2
title: Strata srUSDe+ holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder still approves by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe28a0b125978d9168075face5fcd7b43ca70c128'
  name: Tranche
  code: verified
  code_url: https://etherscan.io/address/0xc8efd5909026c22508912ffdc1948c0cdf73f627#code
  proxy_of: '0xc8efd5909026c22508912ffdc1948c0cdf73f627'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5985405a9f75cc7171824f7947af12fa170977df'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops working once their accounts take real code, and that a direct approve call
  still works.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xe28a0b125978d9168075face5fcd7b43ca70c128'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c8efd5909026c22508912ffdc1948c0cdf73f627'
  says: the proxy runs Tranche at 0xc8ef...f627
  for:
  - notes
- id: name
  call: '0xe28a0b125978d9168075face5fcd7b43ca70c128'
  fn: name()(string)
  is: Strata Senior USDe+
  says: the token's name at the block
  for:
  - what
- id: supply
  call: '0xe28a0b125978d9168075face5fcd7b43ca70c128'
  fn: totalSupply()(uint256)
  is: '203306450873375291543754'
  says: about 203,306 tranche shares are outstanding
  for:
  - whose
- id: mint
  source: '0xc8efd5909026c22508912ffdc1948c0cdf73f627'
  file: contracts/tranches/Tranche.sol
  lines:
  - 293
  - 294
  has: _mint(receiver, shares);
  says: shares are minted to depositors for the assets they pay in
  for:
  - whose
- id: inherit
  source: '0xc8efd5909026c22508912ffdc1948c0cdf73f627'
  file: contracts/tranches/Tranche.sol
  line: 17
  has: contract Tranche is ITranche, CDOComponent, ERC4626Upgradeable, ERC20PermitUpgradeable {
  says: Tranche takes permit from OpenZeppelin's ERC20PermitUpgradeable
  for:
  - notes
- id: permit-guards
  source: '0xc8efd5909026c22508912ffdc1948c0cdf73f627'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 58
  - 62
  has: _useNonce(owner), deadline
  says: permit's only guards before recovery are the signed deadline and the owner's nonce
  for:
  - evidence-2
- id: permit-recover
  source: '0xc8efd5909026c22508912ffdc1948c0cdf73f627'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 71
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to be the owner and then approves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xc8efd5909026c22508912ffdc1948c0cdf73f627'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile only
  for:
  - notes
- id: approve
  source: '0xc8efd5909026c22508912ffdc1948c0cdf73f627'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 149
  - 153
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-live
  call: '0xe28a0b125978d9168075face5fcd7b43ca70c128'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46000000000000000000000000e9743c593433d91e640c9612c5a113b8bade3cc40000000000000000000000000000000000000000000000000000000000000001'
  says: a permit with a future deadline runs through the proxy at the block and stops only at the signer check (ERC2612InvalidSigner)
  for:
  - evidence-2
  - what
- id: admin-slot
  storage: '0xe28a0b125978d9168075face5fcd7b43ca70c128'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000005985405a9f75cc7171824f7947af12fa170977df'
  says: the proxy's admin is the ProxyAdmin 0x5985...77df
  for:
  - notes
- id: pa-upgrade
  source: '0xe28a0b125978d9168075face5fcd7b43ca70c128'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  lines:
  - 38
  - 42
  has: onlyOwner
  says: only the ProxyAdmin's owner can upgrade the proxy
  for:
  - notes
- id: pa-owner
  call: '0x5985405a9f75cc7171824f7947af12fa170977df'
  fn: owner()(address)
  is: '0xb2a3cf69c97afd4de7882e5fee120e4efc77b706'
  says: the ProxyAdmin's owner is 0xb2a3...b706
  for:
  - notes
- id: timelock
  call: '0xb2a3cf69c97afd4de7882e5fee120e4efc77b706'
  fn: getMinDelay()(uint256)
  is: '172800'
  says: that owner is a timelock with a 48-hour minimum delay
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e28a0b12, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: Strata srUSDe+ proxy''s permit uses plain ecrecover, no ERC-1271 path; approve
    stays open. Live at the block: deadline and nonce only, no pause, window or cap; upgrades go through a 48-hour
    timelock. LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-recover and approve; step 6: live, permit-live shows permit reaches the signer check at the block, no pause or cap"
  claims: "6a34c80183b5e29a2f71b910c2b466cae2dd9c7a38a816cc9ff85467b5d1f2d1"
related: []
---

## What happens

This tranche token, Strata Senior USDe+, lets a holder approve a spender by a direct call or by a permit signed with ECDSA; permit is open at the block. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc8efd5909026c22508912ffdc1948c0cdf73f627#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.
- A test permit sent to the [token](https://etherscan.io/address/0xe28a0b125978d9168075face5fcd7b43ca70c128#code) reaches the signer comparison: no pause or other switch closes permit.

## Reviewer notes

### Mechanism

The address is a transparent proxy to Tranche 0xc8ef...f627 (EIP-1967 slot). Tranche inherits ERC20PermitUpgradeable and overrides neither permit, approve nor _approve. permit (lines 49-72) checks the deadline the signer chose, hashes the struct with the owner's nonce (_useNonce, incremented on each use), recovers with ECDSA.recover (ecrecover only, no ERC-1271) and requires signer == owner, then _approve. Guards read at the block: there is no pause flag, window, cap or other contract's check on permit or approve; the per-owner nonce is a counter (nonces(0x..01) = 0), and a test call with a future deadline reverts with ERC2612InvalidSigner, i.e. it reached the comparison. No setter in the code changes permit; only an upgrade can: ProxyAdmin 0x5985...77df (admin slot) upgradeAndCall is onlyOwner, and its owner 0xb2a3...b706 is a TimelockController with a 172,800-second minimum delay. approve (ERC20Upgradeable lines 149-153) sets the caller's own allowance with no signature. The tranche holds no priced tokens itself (deposits go to the CDO 0x970d...15e9); 203,306 srUSDe+ shares are held by depositors.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: ECDSA.recover calls ecrecover (ECDSA.sol line 148) and permit has no other branch.
- Ruled out: an override of permit, approve or _approve in Tranche.sol or CDOComponent.sol: none; the OpenZeppelin functions are the most derived.
- Ruled out: a closed path: permit has no pause, window or cap; a test permit at the block reaches the signer comparison.
- Ruled out: copies: the dossier lists none; this address is initialized and in use (name, supply 203,306 shares).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
