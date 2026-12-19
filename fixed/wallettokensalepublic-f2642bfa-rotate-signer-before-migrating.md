---
id: wallettokensalepublic-f2642bfa-rotate-signer-before-migrating
format: 2
title: Token sale refuses USDT purchases if its service key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the service account moves to real code; the admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2642bfab69d08d2633dbafd16ecd7ab5dbc8f84'
  name: WalletTokensalePublic
  code: verified
  code_url: https://etherscan.io/address/0xf2642bfab69d08d2633dbafd16ecd7ab5dbc8f84#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant SERVICE_ROLE to a new key and revoke the old one before moving the service account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf2642bfab69d08d2633dbafd16ecd7ab5dbc8f84'
  file: contracts/Wallets/WalletTokensalePublic.sol
  line: 175
  has: address service = ECDSA.recover(hashedMessage, _v, _r, _s);
  says: swap recovers the signer of the message with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xf2642bfab69d08d2633dbafd16ecd7ab5dbc8f84'
  file: contracts/Wallets/WalletTokensalePublic.sol
  line: 176
  has: require(hasRole(SERVICE_ROLE, service), "Signed not by a service");
  says: the recovered address must hold the service role
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xf2642bfab69d08d2633dbafd16ecd7ab5dbc8f84'
  file: contracts/Wallets/WalletTokensalePublic.sol
  lines:
  - 205
  - 209
  has: ERC20(USDTAddress).safeTransferFrom(
  says: swap takes the buyer's USDT
  for:
  - evidence-1
  - what
- id: grant
  source: '0xf2642bfab69d08d2633dbafd16ecd7ab5dbc8f84'
  file: openzeppelin-solidity/contracts/access/AccessControl.sol
  lines:
  - 135
  - 136
  has: 'require(hasRole(_roles[role].adminRole, _msgSender()), "AccessControl: sender must be an admin to grant");'
  says: a holder of a role's admin role can grant that role
  for:
  - action
  - evidence-2
  - justification
- id: roleadmin
  call: '0xf2642bfab69d08d2633dbafd16ecd7ab5dbc8f84'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xd8a7a79547af723ee3e12b59a480111268d8969c634e1a34a144d2c8b91d635b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the service role is administered by the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0xf2642bfab69d08d2633dbafd16ecd7ab5dbc8f84'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x5c3214e2aa572f292d42e124b33712fd42ea972f'
  says: the default admin is 0x5c32...972f
  for:
  - action
  - evidence-2
  - justification
- id: admincode
  nonce: '0x5c3214e2aa572f292d42e124b33712fd42ea972f'
  min: 278
  says: the admin is an account that has sent 278 transactions
  for:
  - evidence-2
- id: service
  call: '0xf2642bfab69d08d2633dbafd16ecd7ab5dbc8f84'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xd8a7a79547af723ee3e12b59a480111268d8969c634e1a34a144d2c8b91d635b'
  is: '1'
  says: one account holds the service role
  for:
  - action
  - evidence-2
- id: servicecode
  code: '0x5b75035f220abc882e8de4c4c66005bae6fde281'
  is: empty
  says: the service key 0x5b75...e281 has no code
  for:
  - evidence-2
- id: servicemember
  call: '0xf2642bfab69d08d2633dbafd16ecd7ab5dbc8f84'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xd8a7a79547af723ee3e12b59a480111268d8969c634e1a34a144d2c8b91d635b'
  - 0
  is: '0x5b75035f220abc882e8de4c4c66005bae6fde281'
  says: the service key is 0x5b75...e281
  for:
  - evidence-2
- id: open
  call: '0xf2642bfab69d08d2633dbafd16ecd7ab5dbc8f84'
  fn: swapUnlocked()(bool)
  is: 'true'
  says: the sale round is unlocked
  for:
  - what
- id: sold
  call: '0xf2642bfab69d08d2633dbafd16ecd7ab5dbc8f84'
  fn: totalSold()(uint256)
  is: '363636363636363636363584'
  says: tokens sold so far
  for:
  - what
- id: total
  call: '0xf2642bfab69d08d2633dbafd16ecd7ab5dbc8f84'
  fn: totalAmount()(uint256)
  is: '1363636000000000000000000'
  says: the sale cap, above what is sold
  for:
  - what
- id: adminempty
  code: '0x5c3214e2aa572f292d42e124b33712fd42ea972f'
  is: empty
  says: the admin 0x5c32...972f has no code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f2642bfa, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WalletTokenSalePublic: swap takes USDT only on an ECDSA signature recovered to the one service
    key, no ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if that key''s
    account takes real code, and the default admin (live, 278 transactions) can grant the role to a new key first.
    The sale is open at the block. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: swap gates USDT purchases on ECDSA.recover + SERVICE_ROLE (lines 175-176); one plain service key, plain DEFAULT_ADMIN can grantRole; sale open (unlocked, cap and per-buyer max not reached)"
  claims: "5403aa031e6adcc9b50ff878f3f529eab726630667ad7cafda18a3b3770cf38e"
related: []
---

## What happens

This token sale lets a buyer pay USDT for DAOvc only with a signature from an account holding the service role, recovered with ECDSA. The sale is open at the block. If the service account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [swap](https://etherscan.io/address/0xf2642bfab69d08d2633dbafd16ecd7ab5dbc8f84#code) recovers the signer with ECDSA and requires it to hold the service role before taking the buyer's USDT.
- The [contract](https://etherscan.io/address/0xf2642bfab69d08d2633dbafd16ecd7ab5dbc8f84#code) has one service key, a plain account, and its admin, also a plain account, can grant the role to another key.

## Reviewer notes

### Mechanism

swap (WalletTokensalePublic.sol lines 167-222) recovers hashedMessage with OpenZeppelin ECDSA.recover (line 175, a plain ecrecover with all gas forwarded) and requires hasRole(SERVICE_ROLE, service) (line 176). It then checks the hash binds userId and sequence, marks it used, and pulls 500 USDT from the caller (lines 205-209), crediting DAOvc to claim later. SERVICE_ROLE's admin role is DEFAULT_ADMIN_ROLE (getRoleAdmin returns 0x00), held by one plain account 0x5c32...972f (nonce 278), which can grantRole/revokeRole (AccessControl lines 135-151). The one service key is 0x5b75...e281, a plain account (nonce 190). At the block swapUnlocked is true and totalSold (3.64e23) is below totalAmount (1.36e24), so the path is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a service with code: swap only calls ECDSA.recover and hasRole (lines 175-176).
- Ruled out: a direct path for the same act: swapBackend (lines 228-253) lets the service credit a user directly as msg.sender, but takes no USDT from the buyer, so it is the fiat path, not the same purchase.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all gas, so nothing fails with nobody migrating.
- Ruled out: claim (lines 258-278) checks no signature; buyers claim DAOvc as themselves.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
