---
id: silo-bb0987c9-signed-shortcut-lost
format: 2
title: Silo bcbBTC-3032 share permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb0987c90032520d25a6e1b671f5411b0617684d'
  name: Silo
  code: verified
  code_url: https://etherscan.io/address/0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe#code
  proxy_of: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  copies: 107
  family: 1af4e4cf3d313c7d4f5903959841de8b
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders whose accounts take real code to call approve directly; a 7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: clone
  bytecode: '0xbb0987c90032520d25a6e1b671f5411b0617684d'
  has: 363d3d373d3d3d363d731f39ed01ac23a1abc4038e87291d4e9ff599b7fe5af4
  says: this address is an EIP-1167 clone of Silo 0x1f39ed01
  for:
  - notes
- id: symbol
  call: '0xbb0987c90032520d25a6e1b671f5411b0617684d'
  fn: symbol()(string)
  is: bcbBTC-3032
  says: the share token's symbol
  for:
  - what
- id: asset
  call: '0xbb0987c90032520d25a6e1b671f5411b0617684d'
  fn: asset()(address)
  is: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  says: the Silo's asset is cbBTC
  for:
  - what
- id: supply
  call: '0xbb0987c90032520d25a6e1b671f5411b0617684d'
  fn: totalSupply()(uint256)
  is: 1186000
  says: 1,186,000 share units are held
  for:
  - whose
- id: cbbtc-held
  call: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbb0987c90032520d25a6e1b671f5411b0617684d'
  is: 1
  says: the Silo holds 1 satoshi of cbBTC
  for:
  - what
- id: silo-is-share
  source: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  file: silo-core/contracts/Silo.sol
  line: 36
  has: contract Silo is ISilo, ShareCollateralToken {
  says: the Silo is itself the collateral share token
  for:
  - what
- id: permit-wrap
  source: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  file: silo-core/contracts/utils/ShareToken.sol
  lines:
  - 170
  - 182
  has: ERC20PermitUpgradeable.permit(owner, spender, value, deadline, v, r, s);
  says: the share token's permit is OpenZeppelin's
  for:
  - what
- id: permit-recover
  source: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  file: gitmodules/openzeppelin-contracts-upgradeable-5/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  file: gitmodules/openzeppelin-contracts-upgradeable-5/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 71
  has: _approve(owner, spender, value);
  says: permit reverts unless the signer is the owner, then sets the owner's allowance
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  file: gitmodules/openzeppelin-contracts-5/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with all gas
  for:
  - what
- id: approve-src
  source: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  file: silo-core/contracts/utils/ShareToken.sol
  lines:
  - 158
  - 167
  has: result = ERC20Upgradeable.approve(spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve-call
  call: '0xbb0987c90032520d25a6e1b671f5411b0617684d'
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
- id: richest-clone
  bytecode: '0xf82c626e99c68e7af81f4e6afc8cd25ca13702db'
  has: 363d3d373d3d3d363d731f39ed01ac23a1abc4038e87291d4e9ff599b7fe5af4
  says: the richest copy is a clone of the same Silo code
  for:
  - notes
- id: richest-name
  call: '0xf82c626e99c68e7af81f4e6afc8cd25ca13702db'
  fn: name()(string)
  is: 'Silo Finance Borrowable USDC Deposit, SiloId: 3003'
  says: the richest copy's name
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
- who: r-bb0987c9, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Silo v2 clone (impl 0x1f39...b7fe; 107 copies), itself the collateral share token bcbBTC-3032.
    OpenZeppelin permit (ECDSA == owner, no ERC-1271) vs approve doing the same act (simulated from a plain address
    and from a contract). In use: 1,186,000 share units held by depositors whose 31,175 sat are lent out, plus 1
    sat held. Re-rated LOW -> INFORMATIONAL PQ-19, liveness. Richest copy 0xf82c...02db left to review.rows copies.
    Refuter agreed with no objection.'
related: []
---

## What happens

This Silo's cbBTC deposit share (bcbBTC-3032) lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. It holds 1 satoshi of cbBTC.

## Evidence

- [permit](https://etherscan.io/address/0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe#code) recovers the signer with ECDSA and requires it to be the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone of Silo 0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe. Silo inherits ShareCollateralToken, which inherits ShareToken, an OpenZeppelin 5 ERC20PermitUpgradeable. ShareToken.permit (lines 170-182) runs the reentrancy check and calls ERC20PermitUpgradeable.permit, which recovers the signer with ECDSA.recover (line 66; ecrecover with all gas, ECDSA.sol line 142), reverts unless it equals owner (lines 67-69) and sets the allowance (line 71). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for it; an EIP-7702 delegation still recovers. ShareToken.approve (lines 158-167) sets the caller's own allowance with no signature, and a call from a plain address returns true at the block, so the same act stays open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 107 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover calls Solidity's ecrecover, which forwards all gas (ECDSA.sol line 142).
- Ruled out: another signed path: the only recovery in the Silo source is the inherited OpenZeppelin permit.
- Ruled out: dropping the row as unused: the share supply is 1,186,000 units held by others, so the address counts as in use although it holds 1 satoshi of cbBTC.
- Ruled out: the filed card bb0987c9-signed-shortcut-lost rated this LOW; a lost permit that approve replaces breaks only if a holder moves its account to code, so it is a migration notice (INFORMATIONAL).
- Ruled out: the richest copy of this code is 0xf82c626e99c68e7af81f4e6afc8cd25ca13702db (Silo Finance Borrowable USDC Deposit, SiloId: 3003), the same EIP-1167 clone; it has no row or card for this issue, and the reader should add it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
