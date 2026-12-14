---
id: stakedushpremainnet-2492c9d6-signed-shortcut-lost
format: 2
title: 'Test Staked XYH shares: permits stop for holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Only permits of share holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2492c9d6b73a3753b6bc485270fba369c8af0061'
  name: StakedUSHPremainnet
  code: verified
  code_url: https://etherscan.io/address/0x2492c9d6b73a3753b6bc485270fba369c8af0061#code
  copies: 2
  family: 23919091a6a3599723b7e1194089a4cd
  upgradeable: 'no'
  admin: '0x71f054055f48f524d85dbe11605aa1fe736b2d83'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: test-name
  source: '0x2492c9d6b73a3753b6bc485270fba369c8af0061'
  file: contracts/sush/premainnet/StakedUSHBasePremainnet.sol
  lines:
  - 90
  - 92
  has: ERC20Permit("Test Staked XYH")
  says: the pre-mainnet vault names its shares Test Staked XYH and builds them on OpenZeppelin's ERC20Permit
  for:
  - what
- id: name
  call: '0x2492c9d6b73a3753b6bc485270fba369c8af0061'
  fn: name()(string)
  is: Test Staked XYH
  says: the share token's name is Test Staked XYH
  for:
  - what
- id: permit-recover
  source: '0x2492c9d6b73a3753b6bc485270fba369c8af0061'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to be the owner named in the call, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-recovery
  source: '0x2492c9d6b73a3753b6bc485270fba369c8af0061'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: ecrecover is called with all gas and a zero recovery is reported as InvalidSignature
  for:
  - justification
  - what
- id: zero-revert
  source: '0x2492c9d6b73a3753b6bc485270fba369c8af0061'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on that error
  for:
  - justification
  - what
- id: approve
  source: '0x2492c9d6b73a3753b6bc485270fba369c8af0061'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 122
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x2492c9d6b73a3753b6bc485270fba369c8af0061'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder's account through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x2492c9d6b73a3753b6bc485270fba369c8af0061'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder's account through the legacy ERC-1271 interface
  for:
  - what
- id: no-pause
  selector: '0x2492c9d6b73a3753b6bc485270fba369c8af0061'
  fn: paused()
  absent: true
  says: the code has no pause switch
  for:
  - notes
- id: supply
  call: '0x2492c9d6b73a3753b6bc485270fba369c8af0061'
  fn: totalSupply()(uint256)
  is: '500000000000000000000'
  says: 500 shares exist at the block
  for:
  - what
- id: asset
  call: '0x2492c9d6b73a3753b6bc485270fba369c8af0061'
  fn: asset()(address)
  is: '0xcd6F5a7abb4101635F5F5D2B70Af2cd54EAdABf6'
  says: the vault's asset is 0xcd6f5a7a
  for:
  - what
- id: asset-name
  call: '0xcd6f5a7abb4101635f5f5d2b70af2cd54eadabf6'
  fn: name()(string)
  is: Test XYH Token
  says: the asset is named Test XYH Token
  for:
  - what
- id: asset-bal
  call: '0xcd6f5a7abb4101635f5f5d2b70af2cd54eadabf6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2492c9d6b73a3753b6bc485270fba369c8af0061'
  is: '500000000000000000000'
  says: the vault holds 500 Test XYH Token
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2492c9d6b73a3753b6bc485270fba369c8af0061'
  is: '0'
  says: the vault holds no ETH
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
- who: r-2492c9d6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StakedUSHPremainnet (0x2492c9d6), the pre-mainnet ERC4626 staking vault Test Staked XYH (tsXYH).
    It is not a proxy. Its shares use OpenZeppelin 5.x ERC20Permit: permit recovers the signer with ECDSA only and
    requires it to equal the owner. A zero recovery makes it revert with ECDSAInvalidSignature. Neither isValidSignature
    selector is in the code. approve sets the same allowance by a direct call, so a holder whose account takes real
    code loses only permit; an EIP-7702 delegation still recovers. The code has no pause, so permit is open. At
    block 26,438,999: 500 shares exist, the vault holds 500 Test XYH Token and no ETH, and the admin 0x71f05405
    holds no shares. Rated INFORMATIONAL, a migration notice (signed shortcut lost). The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and surviving approve establish PQ-19; source confirms the signed path is open, pinned reads support balances and names, and no duplicate is filed."
  claims: "09bdf2b6ec3141d2776f136d7537ce5191533bca858e0a6d363f2c7031cfffb9"
related: []
---

## What happens

Test Staked XYH, a pre-mainnet staking vault, lets share holders approve spenders by ECDSA permit or by approve. Holders whose accounts take real code lose permit and keep approve; an EIP-7702 delegation keeps working. At the block 500 shares exist; the vault holds 500 Test XYH Token and no ETH.

## Evidence

- [permit](https://etherscan.io/address/0x2492c9d6b73a3753b6bc485270fba369c8af0061#code) sets an allowance only when ECDSA recovers the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

StakedUSHPremainnet inherits StakedUSHBasePremainnet, an ERC4626 vault built on OpenZeppelin 5.x ERC20Permit. permit (ERC20Permit.sol, lines 51-64) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover and requires it to equal owner before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; tryRecover reports InvalidSignature (ECDSA.sol, lines 148-150) and recover reverts with ECDSAInvalidSignature (lines 172-173), so permit reverts. approve (ERC20.sol, lines 120-122) sets the same allowance for the caller with no signature, so the act stays open by a direct call. An EIP-7702 delegation still recovers. The code has no pause switch, so the signed path is open. The vault's name and symbol are Test Staked XYH and tsXYH, its asset is Test XYH Token, and 500 shares exist at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and permit recovers with ECDSA only (ERC20Permit.sol, lines 59-62).
- Ruled out: a rated issue: ecrecover is called through Solidity with all gas forwarded (ECDSA.sol, line 148), and no party holds a signature the vault checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: permit has no guard beyond its deadline, and the code has no paused() function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
