---
id: speth-f96d4b1e-signed-shortcut-lost
format: 2
title: spETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf96d4b1e0a0b129e1471e88df6f1281b933bc474'
  name: SPETH
  code: verified
  code_url: https://etherscan.io/address/0x05f3e2b5f90ef4543d3e147ad4ddaa0c7a8c3fcc#code
  proxy_of: '0x05f3e2b5f90ef4543d3e147ad4ddaa0c7a8c3fcc'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa50f2b3d55fb311c81f6fb75998b48a67505c6f4'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x05f3e2b5f90ef4543d3e147ad4ddaa0c7a8c3fcc'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x05f3e2b5f90ef4543d3e147ad4ddaa0c7a8c3fcc'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x05f3e2b5f90ef4543d3e147ad4ddaa0c7a8c3fcc'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 157
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-fn
  selector: '0x05f3e2b5f90ef4543d3e147ad4ddaa0c7a8c3fcc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has permit
  for:
  - what
- id: approve-fn
  selector: '0x05f3e2b5f90ef4543d3e147ad4ddaa0c7a8c3fcc'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x05f3e2b5f90ef4543d3e147ad4ddaa0c7a8c3fcc'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x05f3e2b5f90ef4543d3e147ad4ddaa0c7a8c3fcc'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xf96d4b1e0a0b129e1471e88df6f1281b933bc474'
  fn: totalSupply()(uint256)
  is: '69398956001804660688'
  says: 'the token has a supply through this proxy: it is in use here, and the tokens are holders'''
  for:
  - what
  - whose
- id: symbol
  call: '0xf96d4b1e0a0b129e1471e88df6f1281b933bc474'
  fn: symbol()(string)
  is: spETH
  says: the token's symbol is spETH
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf96d4b1e0a0b129e1471e88df6f1281b933bc474'
  is: '0'
  says: the proxy holds no ETH; the value at stake is the holders' tokens
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f96d4b1e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Spectrum Staked ETH (spETH) proxy: OpenZeppelin ECDSA-only permit, no ERC-1271 path; approve
    works directly and the token is not paused. LOW to INFORMATIONAL: a migration notice for holders. Project left
    empty. The refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the holder, the implementation has no ERC-1271 selector in plain or shifted form, and approve needs no signature. INFORMATIONAL fits a holder-side notice with a direct path open."
  claims: "936351cf51bd5e980999857e7d7a07f9fdbb24b0d1e20a32ed34b24f4bb34ca9"
related: []
---

## What happens

The spETH token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x05f3e2b5f90ef4543d3e147ad4ddaa0c7a8c3fcc#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x05f3e2b5f90ef4543d3e147ad4ddaa0c7a8c3fcc#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation SPETH builds on EcoERC20Upgradeable, which inherits OpenZeppelin ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol, line 49) builds the EIP-712 digest, recovers the signer with ECDSA on line 66 and reverts unless it equals the holder (line 67), then sets the allowance. approve (ERC20Upgradeable.sol, lines 155-158) sets the caller's own allowance. Neither ERC-1271 selector is in the implementation code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for holders with code: neither isValidSignature selector is in the implementation code, and permit has no such branch.
- Ruled out: a pause that closes the path: paused() is false at the block, and no token function in the project source uses whenNotPaused.
- Ruled out: an unused proxy: totalSupply() through this address is 69,398,956,001,804,660,688 base units (about 69.4 spETH).
- Ruled out: another signed function: the only recovery in the source is permit's ECDSA.recover.
- Ruled out: a rated issue beside the notice: permit calls the recovery through OpenZeppelin ECDSA with no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
