---
id: sosovaluetoken-76a0e276-signed-shortcut-lost
format: 2
title: SOSO holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x76a0e27618462bdac7a29104bdcfff4e6bfcea2d'
  name: SoSoValueToken
  code: verified
  code_url: https://etherscan.io/address/0x151496e9b0da7c2af27b60010abd4dd91c122f2e#code
  proxy_of: '0x151496e9b0da7c2af27b60010abd4dd91c122f2e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3d0edded1e298a332b2f5ee02d6a1d4ef5a911df'
value:
  usd: 4
  basis: held
activity: {}
impact: liveness
action: Tell SOSO holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: name
  call: '0x76a0e27618462bdac7a29104bdcfff4e6bfcea2d'
  fn: name()(string)
  is: SoSoValue
  says: the token's name is SoSoValue
  for:
  - what
- id: symbol
  call: '0x76a0e27618462bdac7a29104bdcfff4e6bfcea2d'
  fn: symbol()(string)
  is: SOSO
  says: the token's symbol is SOSO
  for:
  - what
- id: supply
  call: '0x76a0e27618462bdac7a29104bdcfff4e6bfcea2d'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 SOSO are in supply (18 decimals)
  for:
  - what
- id: paused
  call: '0x76a0e27618462bdac7a29104bdcfff4e6bfcea2d'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: impl
  storage: '0x76a0e27618462bdac7a29104bdcfff4e6bfcea2d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000151496e9b0da7c2af27b60010abd4dd91c122f2e'
  says: the proxy runs SoSoValueToken 0x1514...2f2e
  for:
  - evidence-1
  - what
- id: inherit
  source: '0x151496e9b0da7c2af27b60010abd4dd91c122f2e'
  file: src/SoSoValueToken.sol
  line: 16
  has: ERC20PermitUpgradeable,
  says: the token inherits OpenZeppelin's ERC20 permit
  for:
  - what
- id: permit
  source: '0x151496e9b0da7c2af27b60010abd4dd91c122f2e'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 71
  has: if (signer != owner) {
  says: permit recovers the signer, reverts unless it equals owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x151496e9b0da7c2af27b60010abd4dd91c122f2e'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x151496e9b0da7c2af27b60010abd4dd91c122f2e'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 150
  - 153
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0x151496e9b0da7c2af27b60010abd4dd91c122f2e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed implementation
  for:
  - what
- id: sel-approve
  selector: '0x151496e9b0da7c2af27b60010abd4dd91c122f2e'
  fn: approve(address,uint256)
  says: approve is in the deployed implementation
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x151496e9b0da7c2af27b60010abd4dd91c122f2e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x151496e9b0da7c2af27b60010abd4dd91c122f2e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: hold-1
  call: '0x76a0e27618462bdac7a29104bdcfff4e6bfcea2d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa31231e727ca53ff95f0d00a06c645110c4ab647'
  is: '776044466948766527994188'
  says: 0xa312...b647 holds 776,044.47 SOSO
  for:
  - evidence-3
- id: code-1
  code: '0xa31231e727ca53ff95f0d00a06c645110c4ab647'
  is: empty
  says: 'that holder has no code: a key holder that can still sign'
  for:
  - evidence-3
- id: hold-2
  call: '0x76a0e27618462bdac7a29104bdcfff4e6bfcea2d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xab782bc7d4a2b306825de5a7730034f8f63ee1bc'
  is: '599705493860160000000000'
  says: 0xab78...e1bc holds 599,705.49 SOSO
  for:
  - evidence-3
- id: code-2
  code: '0xab782bc7d4a2b306825de5a7730034f8f63ee1bc'
  is: empty
  says: 'that holder has no code: a key holder that can still sign'
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-76a0e276, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy row added in this review (SoSoValue SOSO, implementation 0x151496e9 removed): OZ permit
    ECDSA only beside approve; 1B SOSO, in use; no permit sender with a tight limit. INFORMATIONAL PQ-19, liveness,
    whose not established. Refuter agreed.'
related: []
---

## What happens

The SoSoValue token lets holders grant an allowance by an ECDSA-signed permit or by calling approve (1,000,000,000 SOSO in supply, not paused). A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x151496e9b0da7c2af27b60010abd4dd91c122f2e#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0x151496e9b0da7c2af27b60010abd4dd91c122f2e#code) sets the caller's own allowance with no signature.
- Holders such as [0xa312...b647](https://etherscan.io/address/0xa31231e727ca53ff95f0d00a06c645110c4ab647) (776,044 SOSO) have no code today: they can still sign.

## Reviewer notes

### Mechanism

The ERC-1967 proxy runs SoSoValueToken 0x1514...2f2e (UUPS, owner 0x3d0e...11df, a Safe proxy), which inherits OpenZeppelin ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol lines 49-72) checks the deadline, builds the EIP-712 Permit hash with the owner's nonce, recovers the signer with ECDSA.recover (plain ecrecover, ECDSA.sol line 148, no fixed gas amount) and reverts unless it equals owner (lines 66-69), then sets the allowance. approve (ERC20Upgradeable.sol lines 150-154) sets the caller's own allowance with no signature. The token overrides only _update and _approve, adding whenNotPaused; it is not paused at the block. Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. The implementation holds no isValidSignature selector, so there is no ERC-1271 route.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with no fixed gas amount.
- Ruled out: another signed path: permit is the only function that recovers a signature; pause, unpause and upgrades check the caller against the owner, with no signature.
- Ruled out: a locked balance: a holder with real code keeps transfer, approve and burn.
- Ruled out: the held value as the exposure: the $4 the tool counts is held by the token address itself; holders' money is the SOSO supply.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: the implementation 0x151496e9 as its own row: it was removed in this review; this card is the proxy alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
