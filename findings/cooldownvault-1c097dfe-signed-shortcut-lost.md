---
id: cooldownvault-1c097dfe-signed-shortcut-lost
format: 2
title: Vault share permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost if a holder's account takes real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c097dfe13b0f511d987f7ea6077b7fb637ec83c'
  name: CooldownVault
  code: verified
  code_url: https://etherscan.io/address/0xacf1de0db4a43c414d8b26915be478b9b7b87168#code
  proxy_of: '0xacf1de0db4a43c414d8b26915be478b9b7b87168'
  copies: 8
  family: cb44bd41c6f0d0ae4d4f9d92c6ce75fc
  upgradeable: 'yes'
  admin: '0x5732a7422a8f3631a28ab9439fe9a872bd39418d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 180
impact: liveness
action: Use approve instead of permit for any holder whose account will take real code; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: permit
  source: '0xacf1de0db4a43c414d8b26915be478b9b7b87168'
  file: node_modules/@openzeppelin/contracts-upgradeable-4.9.4/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 74
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA, requires it to be the owner and sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xacf1de0db4a43c414d8b26915be478b9b7b87168'
  file: node_modules/@openzeppelin/contracts-upgradeable-4.9.4/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: holders
  source: '0xacf1de0db4a43c414d8b26915be478b9b7b87168'
  file: src/superearn/core/CooldownVault.sol
  lines:
  - 243
  - 262
  has: if (!_authorizedAddresses.contains(account)) revert UnauthorizedHolder();
  says: every transfer, mint and burn requires its non-zero sides to be authorized holders
  for:
  - evidence-2
  - what
- id: authorize
  source: '0xacf1de0db4a43c414d8b26915be478b9b7b87168'
  file: src/superearn/core/CooldownVault.sol
  line: 1006
  has: function addAuthorizedAddress(address authorizedAddress) external override onlyGovernance {
  says: only governance adds authorized holders
  for:
  - evidence-2
  - what
- id: authlist
  call: '0x1c097dfe13b0f511d987f7ea6077b7fb637ec83c'
  fn: getAuthorizedAddresses()(address[])
  is:
  - '0x7eec57beb20576cb35c500ae5826e16960aa878b'
  - '0xd8acff2e2b8b1cf052aca4ba331743f73c569e68'
  says: two addresses are authorized holders at the block
  for:
  - what
- id: auth1code
  code: '0x7eec57beb20576cb35c500ae5826e16960aa878b'
  is: contract
  says: the first authorized holder has real code
  for:
  - what
- id: auth2code
  code: '0xd8acff2e2b8b1cf052aca4ba331743f73c569e68'
  is: contract
  says: the second authorized holder has real code
  for:
  - what
- id: supply
  call: '0x1c097dfe13b0f511d987f7ea6077b7fb637ec83c'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: gov
  call: '0x1c097dfe13b0f511d987f7ea6077b7fb637ec83c'
  fn: governance()(address)
  is: '0xce6917FF9125fff7Da0e5Da5840989B7F3897f2f'
  says: governance is set
  for:
  - what
- id: govsafe
  call: '0xce6917ff9125fff7da0e5da5840989b7f3897f2f'
  fn: getThreshold()(uint256)
  is: '4'
  says: governance is a Safe with threshold 4
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1c097dfe, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CooldownVault shares: permit recovers the owner by ECDSA only; approve works directly. INFORMATIONAL
    PQ-19 notice, not LOW. No shares at the block and only two authorized holders (both contracts), but governance
    (4-of-n Safe) can authorize more, so the path can reopen. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ permit (lines 71-74) requires recover == owner, approve (141-143) sets it directly; holders list, zero supply and governance-only addAuthorizedAddress all read"
  claims: "64444fd7737b7fec5a817f0a58beb1872672100459f409c51869693f907b3259"
related: []
---

## What happens

This vault's shares let a holder approve a spender by an ECDSA permit signature or by a direct approve call. A holder whose account takes real code loses permit and keeps approve. Today only two contracts may hold shares, none holds any, and governance can authorize more holders.

## Evidence

- [permit](https://etherscan.io/address/0xacf1de0db4a43c414d8b26915be478b9b7b87168#code) recovers the signer with ECDSA and requires it to be the owner; approve sets the same allowance directly.
- [Transfers and mints](https://etherscan.io/address/0xacf1de0db4a43c414d8b26915be478b9b7b87168#code) require both sides to be authorized holders, a list only governance extends.

## Reviewer notes

### Mechanism

The proxy runs CooldownVault, which inherits OpenZeppelin ERC20PermitUpgradeable 4.9.4. permit recovers the signer with ECDSAUpgradeable.recover and requires it to equal owner, then calls _approve (lines 71-74); approve calls the same _approve for the caller (lines 141-143). Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for it while approve keeps working. _beforeTokenTransfer requires both the sender and the receiver of every transfer, mint and burn (other than the zero address) to be in _authorizedAddresses (CooldownVault lines 243-264), and addAuthorizedAddress, callable only by governance, extends that list (line 1006). At the block the list holds two contracts with real code, totalSupply is 0, and governance is a Safe with threshold 4. So no ECDSA key holds shares today; the notice applies to any holder governance authorizes later.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path in permit: there is none (ERC20PermitUpgradeable lines 71-72 compare the recovered address with owner).
- Ruled out: a path closed for good: the two authorized holders already have real code and hold nothing, but governance, a Safe with threshold 4, can authorize an account with a key (addAuthorizedAddress, line 1006), so the path can reopen.
- Ruled out: a fixed gas amount: permit uses the Solidity ecrecover builtin through OpenZeppelin ECDSA, which forwards all gas.
- Ruled out: other copies: the family has 8 addresses; this card covers this proxy only, and review/data/copies_at_block.tsv.gz lists no runner for it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
