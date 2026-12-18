---
id: mesh-01f2acf2-signed-shortcut-lost
format: 2
title: MESH holders whose accounts take real code lose signed proxy calls
status: confirmed
severity: INFORMATIONAL
justification: A holder with real code loses only the signed calls; direct approve stays open and the owner can
  re-enable transfers.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01f2acf2914860331c1cb1a9acecda7475e06af8'
  name: MESH
  code: verified
  code_url: https://etherscan.io/address/0x01f2acf2914860331c1cb1a9acecda7475e06af8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcc10442a475f59e347a09974d39e31592deec6c9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell MESH holders whose accounts take real code to call approve directly, and transfer once enabled; signed
  proxy calls stop for them.
evidence_level: source
checks:
- id: proxy-transfer
  source: '0x01f2acf2914860331c1cb1a9acecda7475e06af8'
  file: MESH.sol
  lines:
  - 206
  - 213
  has: if(_from != ecrecover(h,_v,_r,_s)) revert();
  says: transferProxy pays the caller a fee to move the holder's tokens and reverts unless ecrecover returns _from
  for:
  - action
  - evidence-1
  - justification
  - what
- id: proxy-approve
  source: '0x01f2acf2914860331c1cb1a9acecda7475e06af8'
  file: MESH.sol
  lines:
  - 238
  - 243
  has: if(_from != ecrecover(hash,_v,_r,_s)) revert();
  says: approveProxy reverts unless ecrecover returns the holder whose allowance is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x01f2acf2914860331c1cb1a9acecda7475e06af8'
  file: MESH.sol
  lines:
  - 134
  - 144
  has: function transfer(address _to, uint256 _value) public transferAllowed(msg.sender) returns (bool success)
    {
  says: transfer moves the caller's own tokens with no signature, under the transfer switch
  for:
  - action
  - evidence-2
  - what
- id: approve
  source: '0x01f2acf2914860331c1cb1a9acecda7475e06af8'
  file: MESH.sol
  lines:
  - 161
  - 165
  has: allowed[msg.sender][_spender] = _value;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0x01f2acf2914860331c1cb1a9acecda7475e06af8'
  file: MESH.sol
  lines:
  - 119
  - 125
  has: assert(transferEnabled);
  says: transferAllowed requires transfers to be enabled for an address not in the exempt list
  for:
  - action
  - evidence-2
  - what
- id: proxy-guard
  source: '0x01f2acf2914860331c1cb1a9acecda7475e06af8'
  file: MESH.sol
  lines:
  - 206
  - 207
  has: public transferAllowed(_from) returns (bool){
  says: transferProxy carries the same transfer switch for the holder
  for:
  - what
- id: approve-proxy-open
  source: '0x01f2acf2914860331c1cb1a9acecda7475e06af8'
  file: MESH.sol
  lines:
  - 238
  - 239
  has: uint8 _v,bytes32 _r, bytes32 _s) public returns (bool success) {
  says: approveProxy carries no transfer switch
  for:
  - what
- id: enabled-off
  call: '0x01f2acf2914860331c1cb1a9acecda7475e06af8'
  fn: transferEnabled()(bool)
  is: false
  says: transfers are switched off at the block
  for:
  - action
  - evidence-2
  - what
- id: enable
  source: '0x01f2acf2914860331c1cb1a9acecda7475e06af8'
  file: MESH.sol
  lines:
  - 91
  - 93
  has: function enableTransfer(bool _enable) public onlyOwner{
  says: the owner can switch transfers on
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x01f2acf2914860331c1cb1a9acecda7475e06af8'
  fn: owner()(address)
  is: '0xcc10442a475f59e347a09974d39e31592deec6c9'
  says: the owner is 0xcc10442a475f59e347a09974d39e31592deec6c9
  for:
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xcc10442a475f59e347a09974d39e31592deec6c9'
  is: 12474
  says: the owner key has sent 12,474 transactions
  for:
  - justification
  - what
- id: owner-code
  code: '0xcc10442a475f59e347a09974d39e31592deec6c9'
  is: empty
  says: the owner account has no code at the block
  for:
  - justification
  - what
- id: owner-exempt
  storage: '0x01f2acf2914860331c1cb1a9acecda7475e06af8'
  slot: '0xd94d5f82bf56f393bfbe7693586a86dc8dbc259cfc5e3a6107703399a72ebe6a'
  is: 1
  says: the owner is on the transfer exempt list
  for:
  - notes
- id: no-1271
  selector: '0x01f2acf2914860331c1cb1a9acecda7475e06af8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x01f2acf2914860331c1cb1a9acecda7475e06af8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover for an account with real code; a delegation still recovers
  for:
  - evidence-3
  - what
- id: total-supply
  call: '0x01f2acf2914860331c1cb1a9acecda7475e06af8'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: the token has a supply of 10,000,000,000 MESH at the block
  for:
  - notes
- id: owner-balance
  call: '0x01f2acf2914860331c1cb1a9acecda7475e06af8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcc10442a475f59e347a09974d39e31592deec6c9'
  is: '12451052900000000000000'
  says: the owner holds 12,451.0529 MESH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-01f2acf2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MESH is a token whose transferProxy and approveProxy accept the holder''s ECDSA signature (ecrecover
    == _from, no ERC-1271 path) beside direct transfer and approve; a holder whose account takes real code loses
    the signed calls while approve stays open. Re-rated INFORMATIONAL (PQ-19, migration-notice) from the study''s
    LOW: nothing locks, approveProxy works now, and the owner can call enableTransfer. At block 26,438,999 transferEnabled
    is false for non-exempt holders and the owner is a live EOA (nonce 12,474). Fix: tell holders whose accounts
    take real code to call approve directly and transfer once enabled. Refuter agreed; no corrections.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass; transferProxy/approveProxy recover _from with no ERC-1271 path, approve stays direct, and the owner can enable transfers; no duplicate."
  claims: "1b6dede92000af4853587a9682646e2615f2626a85dfd1ff80cfb856deafe9ae"
related: []
---

## What happens

MESH lets a holder move or approve tokens by ECDSA signature through a relayer, or call transfer and approve directly. Transfers are off for non-exempt holders until the owner enables them; approveProxy works now. A holder with real code loses the signed calls; an EIP-7702 delegation still works.

## Evidence

- [transferProxy and approveProxy](https://etherscan.io/address/0x01f2acf2914860331c1cb1a9acecda7475e06af8#code) revert unless ecrecover returns the holder; they never ask the holder's code.
- [transfer and approve](https://etherscan.io/address/0x01f2acf2914860331c1cb1a9acecda7475e06af8#code) act for the caller with no signature; transfers are off for non-exempt holders until the owner enables them.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) makes ecrecover return nothing for an account with real code; a delegation still recovers.

## Reviewer notes

### Mechanism

transferProxy (MESH.sol, lines 206-226) checks the holder's balance, hashes _from, _to, _value, _feeMesh, nonces[_from] and name, and reverts unless ecrecover returns _from (line 213); it then moves the tokens, pays the fee to msg.sender and increments the nonce. approveProxy (lines 238-248) hashes _from, _spender, _value, nonces[_from] and name, reverts unless ecrecover returns _from (line 243), sets the allowance and increments the nonce. Neither asks the holder's code: the code has no ERC-1271 call. transfer (lines 134-144) and approve (lines 161-165) do the same acts for msg.sender with no signature. transferProxy, transfer and transferFrom carry transferAllowed (lines 119-128), which for an address not in exclude asserts transferEnabled and, while lockFlag is true, that the address is not locked. At the block transferEnabled() is false, so only exempt holders can move tokens; approve and approveProxy have no such guard. The owner 0xcc10442a475f59e347a09974d39e31592deec6c9 (no code, nonce 12,474, on the exempt list) can call enableTransfer (lines 91-93). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so _from != ecrecover(...) reverts for both signed calls; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with code: the code has no isValidSignature selector (checks no-1271, no-1271-legacy).
- Ruled out: a fixed gas amount: both recoveries call Solidity's ecrecover built-in (lines 213 and 243), which forwards the gas it needs.
- Ruled out: a signature another party relies on: each signed call is checked in the call that uses it and increments the holder's nonce (lines 224 and 246), and nothing rechecks it later.
- Ruled out: a path closed for good: transferEnabled is false at the block, but the owner is a live account with no code (nonce 12,474) that can call enableTransfer; approveProxy has no transfer switch and works now.
- Ruled out: recent signed use: the row records no transaction to this address in the 90 days to the block, and its study tables hold no recovery for this address.
- Ruled out: copies: the row records this address alone running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
