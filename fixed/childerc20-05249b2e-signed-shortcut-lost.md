---
id: childerc20-05249b2e-signed-shortcut-lost
format: 2
title: Hokuto 7 token holders with real code lose relayed transactions
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its own account to real code; its direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05249b2e1f2492a8a64a67863d8ee2d4823b3d51'
  name: ChildERC20
  code: verified
  code_url: https://etherscan.io/address/0x05249b2e1f2492a8a64a67863d8ee2d4823b3d51#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call transfer, approve or withdraw directly, not through relayed calls, once their accounts
  take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x05249b2e1f2492a8a64a67863d8ee2d4823b3d51'
  file: ChildERC20.sol
  lines:
  - 1554
  - 1557
  has: ecrecover(
  says: verify requires a non-zero user equal to the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x05249b2e1f2492a8a64a67863d8ee2d4823b3d51'
  file: ChildERC20.sol
  lines:
  - 1491
  - 1520
  has: address(this).call(
  says: executeMetaTransaction checks the signature, then calls the token with the user's address appended
  for:
  - evidence-1
  - what
- id: msgsender
  source: '0x05249b2e1f2492a8a64a67863d8ee2d4823b3d51'
  file: ChildERC20.sol
  line: 1587
  has: sender = msg.sender;
  says: a call from anyone but the token itself acts for msg.sender
  for:
  - evidence-2
  - what
- id: direct-transfer
  source: '0x05249b2e1f2492a8a64a67863d8ee2d4823b3d51'
  file: ChildERC20.sol
  line: 225
  has: _transfer(_msgSender(), recipient, amount);
  says: transfer moves the caller's own tokens without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0x05249b2e1f2492a8a64a67863d8ee2d4823b3d51'
  file: ChildERC20.sol
  line: 244
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - what
- id: direct-withdraw
  source: '0x05249b2e1f2492a8a64a67863d8ee2d4823b3d51'
  file: ChildERC20.sol
  line: 1657
  has: _burn(_msgSender(), amount);
  says: withdraw burns the caller's own tokens without a signature
  for:
  - action
  - what
- id: mint-role
  source: '0x05249b2e1f2492a8a64a67863d8ee2d4823b3d51'
  file: ChildERC20.sol
  line: 1645
  has: only(DEPOSITOR_ROLE)
  says: deposit, which mints, needs the DEPOSITOR_ROLE
  for:
  - what
- id: grant
  source: '0x05249b2e1f2492a8a64a67863d8ee2d4823b3d51'
  file: ChildERC20.sol
  lines:
  - 1043
  - 1046
  has: _grantRole(role, account);
  says: a holder of a role's admin role can grant that role
  for:
  - what
- id: supply
  call: '0x05249b2e1f2492a8a64a67863d8ee2d4823b3d51'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - what
- id: admin
  call: '0x05249b2e1f2492a8a64a67863d8ee2d4823b3d51'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x694dffb06986efdd71484a903efc99f3f1c9387e'
  says: the first DEFAULT_ADMIN_ROLE holder
  for:
  - what
- id: admin-eoa
  code: '0x694dffb06986efdd71484a903efc99f3f1c9387e'
  is: empty
  says: the admin account has no code
  for:
  - what
- id: admin-live
  nonce: '0x694dffb06986efdd71484a903efc99f3f1c9387e'
  min: 44
  says: the admin account has sent transactions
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
- who: r-05249b2e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ChildERC20 (Hokuto 7): executeMetaTransaction accepts only an ECDSA signature from the named user,
    beside direct transfer, approve and withdraw: PQ-19, INFORMATIONAL. Zero supply at the block, but the admin,
    an account without code, can grant the minting role, so dormant rather than closed. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (ChildERC20.sol:1554-1557) accepts only ecrecover's result; transfer, approve, withdraw (225, 244, 1657) act for _msgSender directly; supply 0 and live EOA admin read"
  claims: "ee05eeb564d061008d5023f45db663934f28e9bd756469ce483ab5575b822b81"
related: []
---

## What happens

The token lets a holder act through a relayed call signed with ECDSA, or by direct transfer, approve or withdraw calls. A holder whose account takes real code loses only the relayed path; an EIP-7702 delegation keeps working. No tokens exist at the block; a live admin can grant the minting role.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x05249b2e1f2492a8a64a67863d8ee2d4823b3d51#code) runs a call for the user named in it only if ecrecover returns that user.
- [transfer and approve](https://etherscan.io/address/0x05249b2e1f2492a8a64a67863d8ee2d4823b3d51#code) act for the direct caller and take no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction builds a MetaTransaction from the stored nonce of userAddress, the given call data and userAddress, and requires verify(): userAddress is not zero and equals ecrecover of the EIP-712 hash. It then calls the token itself with userAddress appended; _msgSender (ContextMixin) reads that appended address when the caller is the token, and msg.sender otherwise. So every token function a holder can reach through a relayed call (transfer, approve, withdraw) is also open to its own direct call. Under EIP-8151 ecrecover returns nothing for a holder with real code, Solidity yields the zero address, and the relayed call reverts. Minting is deposit(), gated by DEPOSITOR_ROLE; the role was set in the constructor and the DEFAULT_ADMIN_ROLE holder, an account without code that has sent transactions, can grant it with grantRole. At the block totalSupply is 0, so no holder has tokens yet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: verify() compares only with ecrecover (lines 1554-1557).
- Ruled out: a fixed gas amount: the recovery is Solidity's built-in ecrecover, which forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: a closed path: totalSupply is 0 at the block, but the admin account is live and can grant the minting role, so the token can be restarted.
- Ruled out: holdings: the card makes no claim about what the address holds; the tool read $0 and no token list was read.
- Ruled out: a proxy: the tool read no proxy slot and no upgrade function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
