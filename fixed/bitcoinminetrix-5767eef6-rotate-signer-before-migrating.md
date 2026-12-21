---
id: bitcoinminetrix-5767eef6-rotate-signer-before-migrating
format: 2
title: Bitcoin Minetrix staking stops if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the super admin can grant the role to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5767eef6018b010de98a2022356dcb456f026e64'
  name: BitcoinMinetrix
  code: verified
  code_url: https://etherscan.io/address/0x01b57fccc899edd2ab7466f71aab56994f0ffece#code
  proxy_of: '0x01b57fccc899edd2ab7466f71aab56994f0ffece'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe20bf7b242abc5f8c8743a7b89cedb1f606d56f0'
value:
  usd: 19
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Grant SIGNER_ROLE to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0x01b57fccc899edd2ab7466f71aab56994f0ffece'
  file: contracts/BitcoinMinetrix.sol
  lines:
  - 415
  - 417
  has: return hasRole(SIGNER_ROLE, recoveredAddress);
  says: verifySignature recovers the signer and accepts it only if it holds SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x01b57fccc899edd2ab7466f71aab56994f0ffece'
  file: contracts/lib/ECDSALib.sol
  line: 33
  has: return ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover
  for:
  - evidence-1
  - what
- id: stakesig
  source: '0x01b57fccc899edd2ab7466f71aab56994f0ffece'
  file: contracts/BitcoinMinetrix.sol
  line: 190
  has: if (!verifySignature(encodedStakeData, signature)) revert InvalidSignature();
  says: stake reverts without a valid signer signature
  for:
  - what
- id: unstakesig
  source: '0x01b57fccc899edd2ab7466f71aab56994f0ffece'
  file: contracts/BitcoinMinetrix.sol
  line: 217
  has: if (!verifySignature(encodedUnstakeData, signature)) revert InvalidSignature();
  says: unstake reverts without a valid signer signature
  for:
  - what
- id: signer
  call: '0x5767eef6018b010de98a2022356dcb456f026e64'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x43e3afbf56435f20431dec56c8af0cebbe9470b4'
  is: true
  says: 0x43e3…70b4 holds SIGNER_ROLE
  for:
  - what
- id: signercode
  code: '0x43e3afbf56435f20431dec56c8af0cebbe9470b4'
  is: empty
  says: the signer's account has no code
  for:
  - what
- id: grant
  source: '0x01b57fccc899edd2ab7466f71aab56994f0ffece'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the admin of a role can grant it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: roleadmin
  call: '0x5767eef6018b010de98a2022356dcb456f026e64'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin of SIGNER_ROLE is DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: superadmin
  call: '0x5767eef6018b010de98a2022356dcb456f026e64'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x29a70a2bfe7a4e8fb490bda38fe54dbff923e852'
  is: true
  says: 0x29a7…e852 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x5767eef6018b010de98a2022356dcb456f026e64'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: pause
  source: '0x01b57fccc899edd2ab7466f71aab56994f0ffece'
  file: contracts/BitcoinMinetrix.sol
  line: 390
  has: function pause() external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: only DEFAULT_ADMIN_ROLE can pause
  for:
  - what
- id: btcmtx
  call: '0xb11db272ebfabedf611a07684e82165db60dc70e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5767eef6018b010de98a2022356dcb456f026e64'
  is: '98980999999999993446400'
  says: the contract holds 98,981 BTCMTX
  for:
  - whose
- id: credits
  call: '0x5767eef6018b010de98a2022356dcb456f026e64'
  fn: btcmtxFromCreditPurchases()(uint256)
  is: '0'
  says: no BTCMTX is withdrawable by the super admin through withdrawBTCMTX
  for:
  - whose
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5767eef6018b010de98a2022356dcb456f026e64'
  is: '30000'
  says: the contract holds 30,000 WBTC satoshis
  for:
  - whose
- id: withdrawwbtc
  source: '0x01b57fccc899edd2ab7466f71aab56994f0ffece'
  file: contracts/BitcoinMinetrix.sol
  line: 380
  has: function withdrawWBTC(uint256 amount) external nonReentrant onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the super admin can withdraw the WBTC
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r46-5767eef6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BitcoinMinetrix proxy (copy in use of 0x01b57fcc): stake and unstake need a SIGNER_ROLE holder''s
    ECDSA signature, no ERC-1271; the super admin can grant the role to a new key. PQ-17 migration notice, INFORMATIONAL.
    Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stake/unstake require a SIGNER_ROLE ECDSA recovery, no 1271; DEFAULT_ADMIN_ROLE holder can grant it and pause"
  claims: "b0284f53c2e3ec609649abf4ea39e6de896c444792261a9367b55543a164da97"
related: []
---

## What happens

Stake and unstake on this staking contract need an ECDSA signature from an address holding SIGNER_ROLE. It is not paused; the super admin can pause it. If the signer's account takes real code, both stop until the super admin grants the role to a new key; an EIP-7702 delegation keeps working.

## Evidence

- [verifySignature](https://etherscan.io/address/0x01b57fccc899edd2ab7466f71aab56994f0ffece#code) recovers the signer with ecrecover and accepts it only if it holds SIGNER_ROLE.
- The [super admin](https://etherscan.io/address/0x29a70a2bfe7a4e8fb490bda38fe54dbff923e852) holds the role that grants and revokes SIGNER_ROLE.

## Reviewer notes

### Mechanism

stake (lines 182-203) and unstake (lines 211-231) call verifySignature (lines 412-418), which hashes the encoded data as an Ethereum signed message, recovers it with ECDSALib.recover (plain ecrecover, line 33 of ECDSALib.sol) and returns hasRole(SIGNER_ROLE, recovered). At block 26,438,999 SIGNER_ROLE is held by 0x43e3afbf56435f20431dec56c8af0cebbe9470b4, an account with no code and nonce 5, granted at initialization (block 21,214,187), which also holds ADMIN_ROLE. The admin of SIGNER_ROLE is DEFAULT_ADMIN_ROLE, held by 0x29a70a2bfe7a4e8fb490bda38fe54dbff923e852 (no code, nonce 0, presumed live), which can call grantRole and revokeRole (AccessControlUpgradeable lines 143 and 158). The same address owns the ProxyAdmin that can upgrade the proxy. The contract holds 98,981 BTCMTX while btcmtxFromCreditPurchases is 0, so none of that BTCMTX is withdrawable by the super admin through withdrawBTCMTX; it leaves through unstake or an upgrade. It also holds 30,000 WBTC satoshis that the super admin can withdraw.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verifySignature has none (lines 412-418).
- Ruled out: a direct path for stake or unstake without a signature: both call verifySignature (lines 190 and 217); withdrawBTCMTX is capped by btcmtxFromCreditPurchases, which is 0.
- Ruled out: a protocol-only break: the recovery forwards all gas (a plain ecrecover in Solidity), so nothing fails under EIP-8151 unless the signer's account takes real code.
- Ruled out: the implementation 0x01b57fcc at its own address: never initialized and removed as not in use; this proxy is the copy in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
