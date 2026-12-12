---
id: predepositvault-c750be51-signed-shortcut-lost
format: 2
title: GAIB vault share permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder whose account takes real code still approves by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc750be51838be51e1c87d81af346875c6196d2ef'
  name: PreDepositVault
  project: gaib
  code: verified
  code_url: https://etherscan.io/address/0xc750be51838be51e1c87d81af346875c6196d2ef#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve spenders by a direct call, not a permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0xc750be51838be51e1c87d81af346875c6196d2ef'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 61
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc750be51838be51e1c87d81af346875c6196d2ef'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 127
  - 131
  has: address owner = _msgSender();
  says: approve sets an allowance for the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xc750be51838be51e1c87d81af346875c6196d2ef'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - what
- id: deposit
  source: '0xc750be51838be51e1c87d81af346875c6196d2ef'
  file: contracts/pre-vaults/gpdUSDS.sol
  lines:
  - 94
  - 97
  has: function deposit(uint256 assets, address receiver) public override returns (uint256)
  says: anyone can deposit the asset for shares, up to the deposit limit
  for:
  - what
- id: name
  call: '0xc750be51838be51e1c87d81af346875c6196d2ef'
  fn: name()(string)
  is: GAIB Pre Deposit USDS
  says: the share token names GAIB
  for:
  - project
  - what
- id: supply
  call: '0xc750be51838be51e1c87d81af346875c6196d2ef'
  fn: totalSupply()(uint256)
  is: '999995194490952092'
  says: about 1 share exists at the block
  for:
  - what
  - whose
- id: usds
  call: '0xdc035d45d973e3ec169d2276ddab16f1e407384f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc750be51838be51e1c87d81af346875c6196d2ef'
  is: '999996155560751029'
  says: the vault holds about 1 USDS
  for:
  - what
- id: withdraw-on
  call: '0xc750be51838be51e1c87d81af346875c6196d2ef'
  fn: withdrawEnabled()(bool)
  is: 'true'
  says: withdrawals are switched on at the block
  for:
  - what
- id: asset
  call: '0xc750be51838be51e1c87d81af346875c6196d2ef'
  fn: asset()(address)
  is: '0xdC035D45d973E3EC169d2276DDab16f1e407384F'
  says: the vault's asset is USDS
  for:
  - what
- id: admin-holds-all
  call: '0xc750be51838be51e1c87d81af346875c6196d2ef'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6716eec26c82a8a025cef05d301e0af8cb8da33d'
  is: '999995194490952092'
  says: the admin holds the whole share supply
  for:
  - whose
- id: admin-role
  call: '0xc750be51838be51e1c87d81af346875c6196d2ef'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x6716EEc26c82a8a025Cef05D301E0aF8cb8dA33D'
  says: that holder is the DEFAULT_ADMIN_ROLE member
  for:
  - whose
- id: admin-count
  call: '0xc750be51838be51e1c87d81af346875c6196d2ef'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: it is the only admin
  for:
  - whose
- id: manager-role
  call: '0xc750be51838be51e1c87d81af346875c6196d2ef'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0'
  is: '0x6716EEc26c82a8a025Cef05D301E0aF8cb8dA33D'
  says: that holder is the MANAGER_ROLE member
  for:
  - whose
- id: manager-count
  call: '0xc750be51838be51e1c87d81af346875c6196d2ef'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  is: '1'
  says: it is the only manager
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
- who: r-c750be51, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: every share is held by the vault''s sole admin and manager 0x6716eec2, so value.whose
    should be operator, not users (the card was edited after this answer)'
- who: reader-52, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-19): the second GAIB pre-deposit vault (verified, added in review) checks share
    permits with ECDSA only; a holder with real code can still approve directly. Unlike 0x280636fe it has shares
    outstanding and withdrawals on. Correction from the refuter''s objection: whose set to operator, because the
    vault''s sole admin and manager holds every share (checks added).'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: the signature check accepts only ECDSA signatures from the expected key or keys with no ERC-1271 path, and the stated alternative (direct approve, or replacing the keys) works. A migration notice at INFORMATIONAL."
  claims: "45755f002a174c717ab3864ce8e383778b3e0398130b5fb0898bba5259c69d42"
related: []
---

## What happens

GAIB's pre-deposit vault issues gpdUSDS shares for USDS and lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps it. About 1 share exists, backed by 1 USDS; withdrawals are on.

## Evidence

- [permit](https://etherscan.io/address/0xc750be51838be51e1c87d81af346875c6196d2ef#code) recovers the signer with ECDSA and requires it to be the share owner; approve takes the caller as owner.

## Reviewer notes

### Mechanism

PreDepositVault (gpdUSDS.sol) is an ERC4626 vault on USDS with OpenZeppelin ERC20Permit. permit (ERC20Permit.sol, lines 44-67) hashes the EIP-712 permit, recovers the signer with ECDSA.recover (line 61), reverts unless it equals owner, then sets the allowance (line 66). approve (ERC20.sol, lines 127-131) sets the same allowance for msg.sender with no signature. The permit is the only signature check in the contract. Under EIP-8151 a holder whose account has real code recovers to nothing, so its permits revert; approve still works. State at block 26,438,999: totalSupply about 0.99999 shares, the vault holds about 0.99999 USDS and a dust amount of sUSDS, withdrawEnabled true, maxDepositLimit 1,000,000 USDS. The single DEFAULT_ADMIN_ROLE and MANAGER_ROLE holder is 0x6716eec26c82a8a025cef05d301e0af8cb8da33d, an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for share owners with code: permit calls ECDSA.recover only (ERC20Permit.sol line 61), and the isValidSignature selector is absent from the runtime code.
- Ruled out: a rated issue: nothing is locked by the change; approve does the same act by a direct call, redeem and withdraw need no signature, and OpenZeppelin ECDSA calls the precompile with all gas, so no gas amount is fixed.
- Ruled out: the other copy of this code, 0x280636fe6a93d9de7b58617aeceab9742f5c9b7c, has its own card and state; this card describes 0xc750be51 alone, which unlike that copy has shares outstanding and withdrawals on.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
