---
id: tensettoken-1ae369a6-signed-shortcut-lost
format: 2
title: 10SET holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve and transfer do the same acts by
  direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ae369a6ab222aff166325b7b87eb9af06c86e57'
  name: TenSetToken
  code: verified
  code_url: https://etherscan.io/address/0x1ae369a6ab222aff166325b7b87eb9af06c86e57#code
  copies: 1
  upgradeable: 'no'
  admin: '0x666be7eeffe31c7566071c9b99eb8ba4286ad784'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Point holders whose accounts will take real code to approve and transfer; permit and transferWithPermit
  stop working for them.
evidence_level: source
checks:
- id: permit
  source: '0x1ae369a6ab222aff166325b7b87eb9af06c86e57'
  file: contracts/ERC20.sol
  lines:
  - 181
  - 184
  has: 'require(signer == _owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless ECDSA recovers the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-permit
  source: '0x1ae369a6ab222aff166325b7b87eb9af06c86e57'
  file: contracts/ERC20.sol
  lines:
  - 202
  - 205
  has: _transfer(_owner, to, value);
  says: transferWithPermit moves the holder's tokens only when ECDSA recovers that holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1ae369a6ab222aff166325b7b87eb9af06c86e57'
  file: contracts/external/openzeppelin/ECDSA.sol
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover with all remaining gas
  for:
  - evidence-1
  - what
- id: approve
  source: '0x1ae369a6ab222aff166325b7b87eb9af06c86e57'
  file: contracts/ERC20.sol
  lines:
  - 70
  - 73
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x1ae369a6ab222aff166325b7b87eb9af06c86e57'
  file: contracts/ERC20.sol
  lines:
  - 61
  - 64
  has: _transfer(msg.sender, recipient, amount);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x1ae369a6ab222aff166325b7b87eb9af06c86e57'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x1ae369a6ab222aff166325b7b87eb9af06c86e57'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0x1ae369a6ab222aff166325b7b87eb9af06c86e57'
  fn: totalSupply()(uint256)
  is: 0
  says: no 10SET tokens exist at the block
  for:
  - evidence-3
  - what
- id: maintenance
  call: '0x1ae369a6ab222aff166325b7b87eb9af06c86e57'
  fn: isMaintenanceMode()(bool)
  is: true
  says: maintenance mode is on at the block, so transfers are in maintenance
  for:
  - evidence-3
  - what
- id: maint-guard
  source: '0x1ae369a6ab222aff166325b7b87eb9af06c86e57'
  file: contracts/helpers/MaintenanceMode.sol
  lines:
  - 18
  - 23
  has: 'require (maintainers.contains(msg.sender), "Maintenance mode: Only maintainers can transact");'
  says: while maintenance mode is on, only a maintainer can be the sender of a transfer
  for:
  - evidence-3
  - what
- id: maint-transfer
  source: '0x1ae369a6ab222aff166325b7b87eb9af06c86e57'
  file: contracts/ERC20Fee.sol
  line: 48
  has: transactionThrottler(sender, recipient, amount) maintenanceMode {
  says: every transfer, direct or signed, passes the maintenance-mode guard
  for:
  - evidence-3
  - what
- id: maint-setter
  source: '0x1ae369a6ab222aff166325b7b87eb9af06c86e57'
  file: contracts/helpers/MaintenanceMode.sol
  line: 41
  has: function setMaintenanceMode(bool _isMaintenanceMode) external onlyOwner {
  says: only the owner role can switch maintenance mode on or off
  for:
  - what
- id: owner
  call: '0x1ae369a6ab222aff166325b7b87eb9af06c86e57'
  fn: owner()(address)
  is: '0x666be7eeffe31c7566071c9b99eb8ba4286ad784'
  says: the owner role, which alone can switch maintenance mode off, is held by this account at the block
  for:
  - what
- id: owner-code
  code: '0x666be7eeffe31c7566071c9b99eb8ba4286ad784'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1ae369a6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TenSetToken: permit and transferWithPermit are ECDSA only, beside approve and transfer for the
    caller; no supply at the block and transfers are in maintenance, which its owner, an account without code, can
    turn off. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed; no
    correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit paths are ECDSA only (permit, transfer-permit, recover, no-1271); approve and transfer direct (approve, transfer); maintenance on, owner can end it (maintenance, maint-setter, owner)"
  claims: "112b326753f96efc9999c3ec46ede3e30bc903b170faa27bc2cb101971d91487"
related: []
---

## What happens

10SET sets allowances by approve or signed permit, and moves tokens by transfer or signed transferWithPermit. A holder whose account takes real code loses both signed paths; EIP-7702 delegations still work. At the block no tokens exist and transfers are in maintenance, which the owner can turn off.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x1ae369a6ab222aff166325b7b87eb9af06c86e57#code) act only when ECDSA recovers the holder named in the call.
- [approve and transfer](https://etherscan.io/address/0x1ae369a6ab222aff166325b7b87eb9af06c86e57#code) act for the caller directly, with no signature.
- [The token](https://etherscan.io/address/0x1ae369a6ab222aff166325b7b87eb9af06c86e57#readContract) has no tokens in supply, and its transfers are in maintenance mode, open to maintainers alone.

## Reviewer notes

### Mechanism

TenSetToken inherits ERC20AnySwap, ERC20Fee and ERC20. permit (ERC20.sol lines 166-185) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, requires it to equal the owner argument and sets that owner's allowance. transferWithPermit (lines 187-207) does the same with a transfer typehash and then moves the holder's tokens. ECDSA.tryRecover calls ecrecover with all remaining gas (ECDSA.sol line 173). Neither has an ERC-1271 branch. approve (lines 70-73) and transfer (lines 61-64) act for msg.sender with no signature. Every transfer, direct or signed, runs _transfer, which carries the maintenance-mode guard (ERC20Fee.sol line 48; MaintenanceMode.sol lines 18-23): while it is on, only maintainers can be msg.sender. approve and permit are not behind that guard. setMaintenanceMode is owner-only (MaintenanceMode.sol line 41); the owner at the block is 0x666be7eeffe31c7566071c9b99eb8ba4286ad784, an account with no code. At block 26,438,999 isMaintenanceMode is true and totalSupply is 0: the token is dormant, and minters (mint) and the owner (setMaintenanceMode) can restart it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit and transferWithPermit have none (ERC20.sol lines 166-207) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas (ECDSA.sol line 173), no fixed gas amount.
- Ruled out: a second signed path: the source has no other recovery than permit and transferWithPermit; mint, burn by minters, the vault, fees, antibot and maintenance settings are role-gated calls with no signature.
- Ruled out: implementation code unused on its own: the address is not a proxy and runs its own token code; a zero supply and maintenance mode at the block are a dormancy that mint and setMaintenanceMode can end, not a closed path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
