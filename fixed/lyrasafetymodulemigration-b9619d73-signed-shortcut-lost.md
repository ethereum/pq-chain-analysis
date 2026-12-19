---
id: lyrasafetymodulemigration-b9619d73-signed-shortcut-lost
format: 2
title: stkLYRA permit and signed delegation stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves to real code loses them, and approve and delegate stay open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9619d73c08076bc5d4f0470593e98b9eb19a219'
  name: LyraSafetyModuleMigration
  project: lyra
  label: 'Lyra Finance: stkLYRA Token'
  code: verified
  code_url: https://etherscan.io/address/0xc6ece72693fb7e08ee3f8924b33826bd1baae87b#code
  proxy_of: '0xc6ece72693fb7e08ee3f8924b33826bd1baae87b'
  copies: 7
  family: d0c6e5928a926285a0ceec53851bdb83
  upgradeable: 'yes'
  admin: '0x246d38588b16dd877c558b245e6d5a711c649fcf'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell stkLYRA holders whose accounts will take real code to call approve and delegate directly; permit and
  signed delegation stop.
evidence_level: source
checks:
- id: impl
  storage: '0xb9619d73c08076bc5d4f0470593e98b9eb19a219'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c6ece72693fb7e08ee3f8924b33826bd1baae87b'
  says: the proxy runs the LyraSafetyModuleMigration code at 0xc6ece726
  for:
  - what
- id: name
  call: '0xb9619d73c08076bc5d4f0470593e98b9eb19a219'
  fn: name()(string)
  is: Staked Lyra
  says: the token's name is Staked Lyra
  for:
  - what
- id: staked
  call: '0xb9619d73c08076bc5d4f0470593e98b9eb19a219'
  fn: STAKED_TOKEN()(address)
  is: '0x01ba67aac7f75f647d94220cc98fb30fcc5105bf'
  says: the staked token is the LYRA token at 0x01ba67aa
  for:
  - evidence-3
  - what
- id: lyra
  call: '0x01ba67aac7f75f647d94220cc98fb30fcc5105bf'
  fn: symbol()(string)
  is: LYRA
  says: the staked token's symbol is LYRA
  for:
  - notes
- id: held
  call: '0x01ba67aac7f75f647d94220cc98fb30fcc5105bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb9619d73c08076bc5d4f0470593e98b9eb19a219'
  is: '360278507711430771603968'
  says: the proxy holds 360,278.5 LYRA
  for:
  - evidence-3
  - what
  - whose
- id: supply
  call: '0xb9619d73c08076bc5d4f0470593e98b9eb19a219'
  fn: totalSupply()(uint256)
  is: '360278507711430771603968'
  says: 360,278.5 stkLYRA are in supply, the same amount as the LYRA held
  for:
  - evidence-3
  - whose
- id: redeem
  source: '0xc6ece72693fb7e08ee3f8924b33826bd1baae87b'
  file: contracts/safety-module/LyraSafetyModuleMigration.sol
  lines:
  - 52
  - 68
  has: IERC20(STAKED_TOKEN).safeTransfer(to, amountToRedeem);
  says: redeem burns the caller's stkLYRA and pays out the same amount of LYRA
  for:
  - what
  - whose
- id: permit
  source: '0xc6ece72693fb7e08ee3f8924b33826bd1baae87b'
  file: contracts/safety-module/VirtualAAVEStakedToken.sol
  line: 357
  has: require(owner == ecrecover(digest, v, r, s), "INVALID_SIGNATURE");
  says: permit requires the ECDSA-recovered address to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc6ece72693fb7e08ee3f8924b33826bd1baae87b'
  file: '@aave/aave-token/contracts/open-zeppelin/ERC20.sol'
  lines:
  - 136
  - 138
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-sig
  source: '0xc6ece72693fb7e08ee3f8924b33826bd1baae87b'
  file: contracts/safety-module/VirtualAAVEStakedToken.sol
  lines:
  - 473
  - 478
  has: _delegateByType(signatory, delegatee, DelegationType.VOTING_POWER);
  says: delegateBySig delegates for the ECDSA-recovered signatory, which must be non-zero
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-type-sig
  source: '0xc6ece72693fb7e08ee3f8924b33826bd1baae87b'
  file: contracts/safety-module/VirtualAAVEStakedToken.sol
  lines:
  - 447
  - 451
  has: _delegateByType(signatory, delegatee, delegationType);
  says: delegateByTypeBySig delegates for the ECDSA-recovered signatory, which must be non-zero
  for:
  - evidence-2
  - what
- id: delegate
  source: '0xc6ece72693fb7e08ee3f8924b33826bd1baae87b'
  file: '@aave/aave-token/contracts/token/base/GovernancePowerDelegationERC20.sol'
  lines:
  - 44
  - 46
  has: _delegateByType(msg.sender, delegatee, DelegationType.VOTING_POWER);
  says: delegate delegates both powers for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-type
  source: '0xc6ece72693fb7e08ee3f8924b33826bd1baae87b'
  file: '@aave/aave-token/contracts/token/base/GovernancePowerDelegationERC20.sol'
  lines:
  - 36
  - 37
  has: _delegateByType(msg.sender, delegatee, delegationType);
  says: delegateByType delegates one power for the caller without a signature
  for:
  - evidence-2
- id: no1271
  selector: '0xc6ece72693fb7e08ee3f8924b33826bd1baae87b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature function
  for:
  - what
- id: team
  source: '0xc6ece72693fb7e08ee3f8924b33826bd1baae87b'
  file: contracts/safety-module/LyraSafetyModuleMigration.sol
  line: 13
  has: '@author Lyra'
  says: the verified source names Lyra as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b9619d73, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: stkLYRA (LyraSafetyModuleMigration proxy): permit, delegateBySig and delegateByTypeBySig are
    ECDSA-only, while approve, delegate and delegateByType do the same acts directly. PQ-19, INFORMATIONAL from
    LOW. Holds 360,278.5 LYRA, matching its supply (users''); LYRA is unpriced, so value shows $0. Team lyra from
    the verified source''s @author line, with a source check. Refuter agrees.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and both BySig functions use ECDSA only; approve, delegate and delegateByType are direct; @author Lyra on line 13"
  claims: "97eaa68400130ecc23e3c6ebe5c0f01b37fda6114232b75425d7b350aa820cdb"
related: []
---

## What happens

Lyra's staked LYRA token holds 360,278 LYRA for its holders and lets them approve spenders and delegate votes by ECDSA signature. A holder whose account takes real code loses permit and signed delegation; approve and delegate by direct call keep working, as does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0xc6ece72693fb7e08ee3f8924b33826bd1baae87b#code) requires the ECDSA-recovered address to be the owner; approve sets the caller's allowance directly.
- [delegateBySig](https://etherscan.io/address/0xc6ece72693fb7e08ee3f8924b33826bd1baae87b#code) and delegateByTypeBySig act for the recovered signer; delegate and delegateByType act for the caller.
- [The token](https://etherscan.io/address/0xb9619d73c08076bc5d4f0470593e98b9eb19a219#code) holds 360,278 LYRA, equal to its stkLYRA supply.

## Reviewer notes

### Mechanism

The proxy runs LyraSafetyModuleMigration (VirtualAAVEStakedToken, an Aave StakedToken copy). permit (VirtualAAVEStakedToken.sol 336-360) requires owner == ecrecover(digest) and then sets the allowance; under EIP-8151 an owner whose account has real code recovers nothing and the call reverts. delegateBySig (463-479) and delegateByTypeBySig (434-452) delegate for the recovered signatory and require it to be non-zero, so they revert for such a signer too. The same acts stay open by direct call: approve (aave-token ERC20.sol 136-139) for msg.sender, delegate and delegateByType (GovernancePowerDelegationERC20.sol 36-47) for msg.sender. Redeem in the migration contract (52-71) burns the caller's own stkLYRA and returns LYRA, so the LYRA held belongs to the stakers.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the implementation has no isValidSignature selector 0x1626ba7e and permit compares only the ecrecover result (line 357).
- Ruled out: a fixed gas amount on the recovery: the Solidity ecrecover builtin forwards all gas, and the dossier lists no replays for this code.
- Ruled out: a pause or closed path: the contract has no pause flag; 2 transactions called it in the 90 days to the block and the supply is non-zero.
- Ruled out: copies: the dossier's family counts 7 addresses with this code; this card covers only this proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
