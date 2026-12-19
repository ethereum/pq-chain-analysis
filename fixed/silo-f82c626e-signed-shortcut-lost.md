---
id: silo-f82c626e-signed-shortcut-lost
format: 2
title: Silo bUSDC-3003 share permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf82c626e99c68e7af81f4e6afc8cd25ca13702db'
  name: Silo
  code: verified
  code_url: https://etherscan.io/address/0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe#code
  proxy_of: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  copies: 107
  family: 1af4e4cf3d313c7d4f5903959841de8b
value:
  usd: 103956
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts take real code to call approve directly; a 7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: clone
  bytecode: '0xf82c626e99c68e7af81f4e6afc8cd25ca13702db'
  has: 363d3d373d3d3d363d731f39ed01ac23a1abc4038e87291d4e9ff599b7fe5af4
  says: this address is an EIP-1167 clone of Silo 0x1f39ed01
  for:
  - notes
- id: name
  call: '0xf82c626e99c68e7af81f4e6afc8cd25ca13702db'
  fn: name()(string)
  is: 'Silo Finance Borrowable USDC Deposit, SiloId: 3003'
  says: this deployment's own name
  for:
  - notes
- id: symbol
  call: '0xf82c626e99c68e7af81f4e6afc8cd25ca13702db'
  fn: symbol()(string)
  is: bUSDC-3003
  says: the share token's symbol
  for:
  - what
- id: asset
  call: '0xf82c626e99c68e7af81f4e6afc8cd25ca13702db'
  fn: asset()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the Silo's asset is USDC
  for:
  - what
- id: supply
  call: '0xf82c626e99c68e7af81f4e6afc8cd25ca13702db'
  fn: totalSupply()(uint256)
  is: 101325291865852
  says: share supply at the block
  for:
  - what
- id: supply-before
  call: '0xf82c626e99c68e7af81f4e6afc8cd25ca13702db'
  fn: totalSupply()(uint256)
  at: 25790999
  is: 127272314977976
  says: the share supply was higher about 90 days earlier, so the Silo is in use
  for:
  - what
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf82c626e99c68e7af81f4e6afc8cd25ca13702db'
  is: 103981938592
  says: the Silo holds USDC at the block
  for:
  - notes
- id: silo-is-share
  source: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  file: silo-core/contracts/Silo.sol
  says: the Silo is itself the collateral share token
  line: 36
  has: contract Silo is ISilo, ShareCollateralToken {
  for:
  - notes
- id: permit-wrap
  source: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  file: silo-core/contracts/utils/ShareToken.sol
  says: the share token's permit is OpenZeppelin 5's
  lines:
  - 170
  - 182
  has: ERC20PermitUpgradeable.permit(owner, spender, value, deadline, v, r, s);
  for:
  - notes
- id: permit-recover
  source: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  file: gitmodules/openzeppelin-contracts-upgradeable-5/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: permit recovers the signer with ECDSA
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  file: gitmodules/openzeppelin-contracts-upgradeable-5/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: permit reverts unless the signer is the owner, then sets the owner's allowance
  lines:
  - 67
  - 71
  has: _approve(owner, spender, value);
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  file: gitmodules/openzeppelin-contracts-5/contracts/utils/cryptography/ECDSA.sol
  says: ECDSA.recover calls ecrecover with all gas
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  for:
  - what
- id: approve-src
  source: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  file: silo-core/contracts/utils/ShareToken.sol
  says: approve sets the caller's own allowance with no signature
  lines:
  - 158
  - 167
  has: result = ERC20Upgradeable.approve(spender, value);
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xf82c626e99c68e7af81f4e6afc8cd25ca13702db'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: approve from a plain address succeeds at the block
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the implementation's code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the implementation's code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and needs signer==owner (ERC20PermitUpgradeable.sol:66-71) while approve stays open (ShareToken.sol:158-167); all checks ok, no ERC-1271."
  claims: "2e5640fb2990607fbf9ce569c321253e11c5ad219a693905669861bdad788f68"
related: []
---

## What happens

This Silo's USDC deposit share (bUSDC-3003) lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. Its share supply fell over the last 90 days.

## Evidence

- [permit](https://etherscan.io/address/0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe#code) recovers the signer with ECDSA and requires it to be the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone of Silo 0x1f39ed01. Silo is itself the collateral share token (Silo.sol line 36), an OpenZeppelin 5 ERC20PermitUpgradeable. ShareToken.permit (lines 170-182) calls ERC20PermitUpgradeable.permit, which recovers the signer with ECDSA.recover (line 66; ecrecover with all gas), requires it to equal owner and sets the allowance (line 71). Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for it; an EIP-7702 delegation still recovers. ShareToken.approve (lines 158-167) sets the caller's own allowance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 107 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: permit calls only ECDSA.recover and neither ERC-1271 selector is in the implementation's code.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover forwards all gas (ECDSA.sol line 142).
- Ruled out: not in use: the share supply moved between the two blocks and the Silo holds USDC.
- Ruled out: the parent card's contract 0xbb0987c9 is another deployment (bcbBTC-3032, cbBTC); this one has its own name, asset and supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
