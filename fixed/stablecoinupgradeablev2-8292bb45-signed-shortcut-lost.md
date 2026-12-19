---
id: stablecoinupgradeablev2-8292bb45-signed-shortcut-lost
format: 2
title: RLUSD holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  name: StablecoinUpgradeableV2
  project: ripple
  code: verified
  code_url: https://etherscan.io/address/0x9747a0d261c2d56eb93f542068e5d1e23170fa9e#code
  proxy_of: '0x9747a0d261c2d56eb93f542068e5d1e23170fa9e'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 51731
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell RLUSD holders that permit stops once their account takes real code; a direct approve from the account
  keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: symbol()(string)
  is: RLUSD
  says: the token's symbol is RLUSD
  for:
  - what
- id: supply
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: totalSupply()(uint256)
  is: '2050840452292889529286669761'
  says: '2,050,840,452 RLUSD (18 decimals) are outstanding: the token is in use'
  for:
  - what
  - whose
- id: own-balance
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  is: '51733610679473282483685'
  says: the token address itself holds 51,733 RLUSD
  for:
  - notes
- id: paused
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - evidence-2
- id: impl
  storage: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009747a0d261c2d56eb93f542068e5d1e23170fa9e'
  says: the proxy runs StablecoinUpgradeableV2 at 0x9747...fa9e
  for:
  - what
- id: permit-sel
  selector: '0x9747a0d261c2d56eb93f542068e5d1e23170fa9e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code has permit
  for:
  - what
- id: permit-gates
  source: '0x9747a0d261c2d56eb93f542068e5d1e23170fa9e'
  file: src/main/contracts/eth/StablecoinUpgradeableV2.sol
  lines:
  - 127
  - 130
  has: whenNotPaused
  says: permit checks frozen accounts and the token pause first
  for:
  - evidence-2
- id: permit-recover
  source: '0x9747a0d261c2d56eb93f542068e5d1e23170fa9e'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x9747a0d261c2d56eb93f542068e5d1e23170fa9e'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x9747a0d261c2d56eb93f542068e5d1e23170fa9e'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - evidence-1
  - whose
- id: zero-reverts
  source: '0x9747a0d261c2d56eb93f542068e5d1e23170fa9e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a zero recovery is an error, which ECDSA.recover turns into a revert
  for:
  - what
- id: approve-v2
  source: '0x9747a0d261c2d56eb93f542068e5d1e23170fa9e'
  file: src/main/contracts/eth/StablecoinUpgradeableV2.sol
  line: 98
  has: return StablecoinUpgradeable.approve(spender, value);
  says: the V2 approve runs the base token's approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-gates
  source: '0x9747a0d261c2d56eb93f542068e5d1e23170fa9e'
  file: src/main/contracts/eth/StablecoinUpgradeable.sol
  lines:
  - 187
  - 193
  has: whenNotPaused
  says: approve has the same frozen-account and pause gates as permit
  for:
  - evidence-2
- id: approve-own
  source: '0x9747a0d261c2d56eb93f542068e5d1e23170fa9e'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 149
  - 152
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x9747a0d261c2d56eb93f542068e5d1e23170fa9e'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9747a0d261c2d56eb93f542068e5d1e23170fa9e'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: team
  source: '0x9747a0d261c2d56eb93f542068e5d1e23170fa9e'
  file: StablecoinUpgradeableV2.sol
  line: 14
  has: '@custom:security-contact bugs@ripple.com'
  says: 'the verified source names the team: @custom:security-contact bugs@ripple.com'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8292bb45, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: RLUSD proxy (StablecoinUpgradeableV2; Ripple). OpenZeppelin permit is ECDSA-only
    against the named owner, no ERC-1271; approve sets the same allowance with gates that permit also applies (simulated).
    2,050,840,452 RLUSD outstanding, not paused; the token address''s own 51,733.61 RLUSD came from outside senders
    (users). INFORMATIONAL PQ-19, liveness. Refuter agreed with no objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team ripple rests on `team`: src/main/contracts/eth/StablecoinUpgradeableV2.sol lines 14-14: * @custom:security-contact bugs@ripple.com"
  claims: "d6b7d870f8050a411b0af96e4b454cea5e02671e5a14ece78d73d092855c1302"
related: []
---

## What happens

The RLUSD token, with 2,050,840,452 RLUSD outstanding, lets a holder approve a spender by ECDSA signature (permit) or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve from the account itself is unchanged.

## Evidence

- [permit](https://etherscan.io/address/0x9747a0d261c2d56eb93f542068e5d1e23170fa9e#code) recovers the signer with ECDSA and requires it to equal the owner named; the code never asks the owner's account.
- [approve](https://etherscan.io/address/0x9747a0d261c2d56eb93f542068e5d1e23170fa9e#code) sets the caller's own allowance with no signature, behind the same pause checks as permit.

## Reviewer notes

### Mechanism

The proxy delegates to StablecoinUpgradeableV2 (EIP-1967 slot at the block). Its permit (StablecoinUpgradeableV2.sol 118-133) checks that the owner, spender and caller are not frozen and the token is not paused, then calls OpenZeppelin's ERC20PermitUpgradeable.permit (lines 49-72): it builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (line 66), reverts unless it equals the owner named in the call (67-68) and sets that owner's allowance (71). ECDSA.recover reverts on a zero recovery (ECDSA.sol 148-150 with _throwError). approve (V2 94-99, base 187-194) has the same spender, caller and pause gates and sets the caller's own allowance (ERC20Upgradeable 149-153). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for it; an EIP-7702 delegation still recovers. Nothing in the code calls the owner's account: neither isValidSignature selector is in the implementation's runtime code. The upgrader role can install new code through UUPS (_authorizeUpgrade, base line 161).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for owners with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code, and the only recovery in the verified sources is the permit's ECDSA.recover.
- Ruled out: another signed function: the verified sources recover a signature only in ERC20PermitUpgradeable.permit (line 66).
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover uses Solidity's plain ecrecover, which forwards all gas.
- Ruled out: a pause that already closes the path: paused() is false at the block.
- Ruled out: the held value as the exposure: the tool's $51,731 is RLUSD held by the token address itself (51,733 RLUSD); the holders' own balances make up the 2,050,840,452 RLUSD supply, and nothing of theirs is locked since approve stays open.
- Ruled out: the implementation 0x9747a0d261c2d56eb93f542068e5d1e23170fa9e as its own row: it is code only, removed in this review; this proxy is the row, and no other card or row covers this issue here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
