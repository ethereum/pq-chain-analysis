---
id: usdte-6c306fcd-signed-shortcut-lost
format: 2
title: USDte permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c306fcdc56e172f8d7f6d0ce6c8d14fface23ea'
  name: USDte
  code: verified
  code_url: https://etherscan.io/address/0x65e95be0cbccd495d94daabc5edb5ca0ef3e14e6#code
  proxy_of: '0x65e95be0cbccd495d94daabc5edb5ca0ef3e14e6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0336dc35b588436514275f5398472c5465ffdf96'
value:
  usd: 141793
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: proxy-impl
  storage: '0x6c306fcdc56e172f8d7f6d0ce6c8d14fface23ea'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000065e95be0cbccd495d94daabc5edb5ca0ef3e14e6'
  says: the proxy runs the USDte implementation 0x65e95be0cbccd495d94daabc5edb5ca0ef3e14e6
  for:
  - what
- id: symbol
  call: '0x6c306fcdc56e172f8d7f6d0ce6c8d14fface23ea'
  fn: symbol()(string)
  is: USDte
  says: the token's symbol is USDte
  for:
  - what
- id: supply
  call: '0x6c306fcdc56e172f8d7f6d0ce6c8d14fface23ea'
  fn: totalSupply()(uint256)
  is: '1059587221048'
  says: 1,059,587.22 USDte are outstanding (6 decimals)
  for:
  - notes
- id: permit-recover
  source: '0x65e95be0cbccd495d94daabc5edb5ca0ef3e14e6'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x65e95be0cbccd495d94daabc5edb5ca0ef3e14e6'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x65e95be0cbccd495d94daabc5edb5ca0ef3e14e6'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result reverts
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0x65e95be0cbccd495d94daabc5edb5ca0ef3e14e6'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-src
  source: '0x65e95be0cbccd495d94daabc5edb5ca0ef3e14e6'
  file: src/USDte.sol
  lines:
  - 193
  - 196
  has: _mint(msg.sender, usdteMinted);
  says: mint takes the caller's collateral and mints USDte to the caller
  for:
  - what
  - whose
- id: redeem-src
  source: '0x65e95be0cbccd495d94daabc5edb5ca0ef3e14e6'
  file: src/USDte.sol
  lines:
  - 227
  - 228
  has: token.safeTransfer(msg.sender, collateralOut);
  says: redeem burns the caller's USDte and pays collateral from the reserves
  for:
  - whose
- id: withdraw-src
  source: '0x65e95be0cbccd495d94daabc5edb5ca0ef3e14e6'
  file: src/USDte.sol
  line: 405
  has: function withdrawReserve(address token, uint256 amount, address to) external onlyOwner nonReentrant {
  says: the owner can withdraw reserves
  for:
  - whose
- id: owner
  call: '0x6c306fcdc56e172f8d7f6d0ce6c8d14fface23ea'
  fn: owner()(address)
  is: '0x5f272e2619e286384582512451a349d83dbd4ce4'
  says: the token's owner at the block
  for:
  - whose
- id: admin-owner
  call: '0x0336dc35b588436514275f5398472c5465ffdf96'
  fn: owner()(address)
  is: '0x5f272e2619e286384582512451a349d83dbd4ce4'
  says: the proxy admin is owned by the same account
  for:
  - notes
- id: owner-threshold
  call: '0x5f272e2619e286384582512451a349d83dbd4ce4'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a contract with threshold 3
  for:
  - notes
- id: not-paused
  call: '0x6c306fcdc56e172f8d7f6d0ce6c8d14fface23ea'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: usdt-reserve
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6c306fcdc56e172f8d7f6d0ce6c8d14fface23ea'
  is: '141749341349'
  says: the proxy holds 141,749.34 USDT of reserves
  for:
  - notes
- id: no-1271
  bytecode: '0x65e95be0cbccd495d94daabc5edb5ca0ef3e14e6'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x65e95be0cbccd495d94daabc5edb5ca0ef3e14e6'
  has: 20c13b0b
  absent: true
  says: the implementation's runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: permit-sel
  selector: '0x65e95be0cbccd495d94daabc5edb5ca0ef3e14e6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed implementation
  for:
  - notes
- id: approve-sel
  selector: '0x65e95be0cbccd495d94daabc5edb5ca0ef3e14e6'
  fn: approve(address,uint256)
  says: approve is in the deployed implementation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6c306fcd, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: USDte proxy (impl 0x65e9...14e6; owner and ProxyAdmin owner a threshold-3
    Safe 0x5f27...4ce4). The only signed path is OpenZeppelin permit (ECDSA == owner, no ERC-1271); approve does
    the same act (simulated); the pause does not cover approve. INFORMATIONAL PQ-19, liveness. 1,059,587.22 USDte
    outstanding against 141,749.34 USDT and other reserves; redeem is open and the owner can withdraw reserves:
    whose mixed. In use (mint at 26,437,619). Refuter agreed with no objection.'
related: []
---

## What happens

USDte is a stablecoin minted against listed stablecoins; a holder can approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x65e95be0cbccd495d94daabc5edb5ca0ef3e14e6#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

0x6c306fcdc56e172f8d7f6d0ce6c8d14fface23ea is a TransparentUpgradeableProxy running USDte 0x65e95be0cbccd495d94daabc5edb5ca0ef3e14e6. permit (ERC20PermitUpgradeable.sol lines 47-70) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 148; a zero result reverts) and requires it to equal the owner named in the call (lines 64-67), then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (ERC20Upgradeable.sol lines 143-147) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. mint (USDte.sol lines 188-199) takes a listed collateral from the caller and mints USDte to it; redeem (lines 207-235) burns the caller's USDte and pays collateral from the reserves; the owner can withdraw reserves (withdrawReserve, line 405) and mint without collateral (protocolMint, line 372). 1,059,587.22 USDte are outstanding; the reserves are USDT, USDC, frxUSD, USAT and AUSD held by the proxy. The pause gates mint, redeem and protocolMint, not approve or permit; paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: another signed path: mint, redeem and mintPrivileged act for the caller, the setters and reserve functions in USDte.sol are onlyOwner, and the code recovers a signature only in permit.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: the unused sibling implementation 0x5fa75912fc3e1e4a7c3f99101adfff61c2acd1eb was removed earlier in this review; this proxy is the copy in use.
- Ruled out: a conflict with the format-1 USDte cards (0x0df1cc57a1dbb4a01defec80c52ffac53e53fab2, 0x99fa1d1b2b9ce04b8c81190a18f7d7576557eb83): they are other addresses with the same permit notice; none covers this address.
- Ruled out: the owner and the proxy admin's owner are both 0x5f272e2619e286384582512451a349d83dbd4ce4, a contract with threshold 3; its own signatures are not this contract's check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
