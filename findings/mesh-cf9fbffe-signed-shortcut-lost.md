---
id: mesh-cf9fbffe-signed-shortcut-lost
format: 2
title: MESH holders whose accounts take real code lose signed proxy transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses the signed shortcut only by moving to real code; transfer and approve stay open to
  it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf9fbffec9e0e5bbc62e79bf1965f5db76955661'
  name: MESH
  code: verified
  code_url: https://etherscan.io/address/0xcf9fbffec9e0e5bbc62e79bf1965f5db76955661#code
  copies: 2
  family: 019f3ebdf3db9c930e942df768efbaa2
  upgradeable: 'no'
  admin: '0xcc10442a475f59e347a09974d39e31592deec6c9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell MESH holders whose accounts will take real code to call transfer and approve directly; the signed proxy
  calls stop working for them.
evidence_level: source
checks:
- id: proxy-transfer-ecdsa
  source: '0xcf9fbffec9e0e5bbc62e79bf1965f5db76955661'
  file: MESH.sol
  lines:
  - 209
  - 211
  has: if(_from != ecrecover(h,_v,_r,_s)) revert();
  says: transferProxy reverts unless ecrecover returns the holder whose tokens move
  for:
  - action
  - evidence-1
  - justification
  - what
- id: proxy-approve-ecdsa
  source: '0xcf9fbffec9e0e5bbc62e79bf1965f5db76955661'
  file: MESH.sol
  lines:
  - 239
  - 242
  has: if(_from != ecrecover(hash,_v,_r,_s)) revert();
  says: approveProxy reverts unless ecrecover returns the holder, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xcf9fbffec9e0e5bbc62e79bf1965f5db76955661'
  file: MESH.sol
  lines:
  - 131
  - 137
  has: function transfer(address _to, uint256 _value) public transferAllowed(msg.sender) returns (bool success)
    {
  says: transfer moves the caller's own tokens with no signature, under the transfer switch
  for:
  - action
  - evidence-2
  - justification
- id: approve
  source: '0xcf9fbffec9e0e5bbc62e79bf1965f5db76955661'
  file: MESH.sol
  lines:
  - 158
  - 160
  has: allowed[msg.sender][_spender] = _value;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
- id: guard
  source: '0xcf9fbffec9e0e5bbc62e79bf1965f5db76955661'
  file: MESH.sol
  lines:
  - 116
  - 121
  has: assert(transferEnabled);
  says: transferAllowed requires transfers to be enabled for an address not in the exempt list
  for:
  - evidence-2
  - what
- id: proxy-guard
  source: '0xcf9fbffec9e0e5bbc62e79bf1965f5db76955661'
  file: MESH.sol
  lines:
  - 203
  - 204
  has: uint8 _v,bytes32 _r, bytes32 _s) public transferAllowed(_from) returns (bool){
  says: transferProxy carries the same transfer switch for the holder
  for:
  - what
- id: enabled-off
  call: '0xcf9fbffec9e0e5bbc62e79bf1965f5db76955661'
  fn: transferEnabled()(bool)
  is: 'false'
  says: transfers are switched off at the block
  for:
  - what
- id: enable
  source: '0xcf9fbffec9e0e5bbc62e79bf1965f5db76955661'
  file: MESH.sol
  lines:
  - 91
  - 93
  has: function enableTransfer(bool _enable) public onlyOwner{
  says: the owner can switch transfers on
  for:
  - what
- id: owner
  call: '0xcf9fbffec9e0e5bbc62e79bf1965f5db76955661'
  fn: owner()(address)
  is: '0xcc10442a475f59e347A09974D39E31592DEEC6c9'
  says: the owner is 0xcc10442a475f59e347a09974d39e31592deec6c9
  for:
  - what
- id: owner-nonce
  nonce: '0xcc10442a475f59e347a09974d39e31592deec6c9'
  is: 12474
  says: the owner key has sent 12,474 transactions
  for:
  - what
- id: no-1271
  selector: '0xcf9fbffec9e0e5bbc62e79bf1965f5db76955661'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xcf9fbffec9e0e5bbc62e79bf1965f5db76955661'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: approve-proxy-open
  source: '0xcf9fbffec9e0e5bbc62e79bf1965f5db76955661'
  file: MESH.sol
  lines:
  - 236
  - 237
  has: uint8 _v,bytes32 _r, bytes32 _s) public returns (bool success) {
  says: approveProxy carries no transfer switch
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cf9fbffe, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''The path is dormant'' is wrong for approveProxy, which has no transfer switch (MESH.sol
    236-237) and sets allowances today; transferProxy also runs today for exempt holders such as the owner 0xcc10442a475f59e347a09974d39e31592deec6c9.
    Say transferProxy is off for holders not exempted until the owner enables transfers, while approveProxy works
    now. (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: MESH transferProxy and approveProxy are ECDSA-only, direct transfer
    and approve open. Refuter''s one objection (approveProxy works now, not dormant) was fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "2a3c6223e0467fea4875965d1462f63f59c4ed68511029eb3c932956770e7b2f"
related: []
---

## What happens

MESH lets a relayer move or approve tokens with the holder's ECDSA signature. transferProxy is off for non-exempt holders until the owner, a key with 12,474 transactions, enables transfers; approveProxy works now. Holders whose accounts take real code lose both; an EIP-7702 delegation still works.

## Evidence

- [transferProxy and approveProxy](https://etherscan.io/address/0xcf9fbffec9e0e5bbc62e79bf1965f5db76955661#code) revert unless ecrecover returns the holder; they never ask the holder's code.
- [transfer and approve](https://etherscan.io/address/0xcf9fbffec9e0e5bbc62e79bf1965f5db76955661#code) act for the caller with no signature, under the same transfer switch.

## Reviewer notes

### Mechanism

transferProxy (lines 203-224) builds a hash of from, to, value, fee, the holder's nonce and the token address, and reverts unless ecrecover returns _from (line 211); it then moves the value and pays the fee to the caller. approveProxy (lines 236-246) does the same for an allowance (line 241). There is no ERC-1271 branch. Under EIP-8151 a holder whose account has real code recovers nothing, so its signed calls revert. transfer (lines 131-141) and approve (lines 158-162) act for msg.sender with no signature. transferProxy, transfer and transferFrom carry transferAllowed (lines 116-125), which asserts transferEnabled for any address not in exclude. At the block transferEnabled is false, so only exempted holders can move tokens; the owner, an EOA with nonce 12,474, is exempted and can call enableTransfer (lines 91-93). approveProxy has no such guard, but an allowance it sets can be spent only through transferFrom, which carries it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's built-in, which forwards the gas it needs; the scan found no gas constant.
- Ruled out: a rechecked signature: each signed call consumes the signature at once and bumps the holder's nonce.
- Ruled out: the path closed for good: the owner key is an EOA with 12,474 transactions and can call enableTransfer.
- Ruled out: recent signed use: the dossier counts one transaction to this address in the 90 days to the block (block 26,138,941), and the token emitted no log in blocks 26,138,000 to 26,139,999; no signed use is shown.
- Ruled out: copies: the family has 2 addresses; the dossier lists no other copy to compare.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
