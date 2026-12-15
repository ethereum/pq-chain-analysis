---
id: usdt-0eae2884-signed-shortcut-lost
format: 2
title: Token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and that holder can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0eae2884276f440c7c86a8d9a99b7351f165ba4b'
  name: USDT
  code: verified
  code_url: https://etherscan.io/address/0x0eae2884276f440c7c86a8d9a99b7351f165ba4b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa651f39a9d566e2a6f82f92f1fd81a9b276f5c9a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0x0eae2884276f440c7c86a8d9a99b7351f165ba4b'
  file: ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the typed request with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x0eae2884276f440c7c86a8d9a99b7351f165ba4b'
  file: ERC20Permit.sol
  line: 62
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x0eae2884276f440c7c86a8d9a99b7351f165ba4b'
  file: ERC20Permit.sol
  line: 66
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x0eae2884276f440c7c86a8d9a99b7351f165ba4b'
  file: ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which EIP-8151 changes for accounts with real code
  for:
  - what
- id: approve-direct
  source: '0x0eae2884276f440c7c86a8d9a99b7351f165ba4b'
  file: ERC20.sol
  line: 132
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is a public function that takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-owner
  source: '0x0eae2884276f440c7c86a8d9a99b7351f165ba4b'
  file: ERC20.sol
  lines:
  - 133
  - 134
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance through the same _approve as permit
  for:
  - action
  - evidence-2
  - what
- id: approve-no-pause
  source: '0x0eae2884276f440c7c86a8d9a99b7351f165ba4b'
  file: ERC20.sol
  lines:
  - 284
  - 291
  has: _allowances[owner][spender] = value;
  says: '_approve checks only non-zero owner and spender before setting the allowance: no pause or other flag'
  for:
  - what
- id: pause-hook
  source: '0x0eae2884276f440c7c86a8d9a99b7351f165ba4b'
  file: Token.sol
  lines:
  - 123
  - 127
  has: whenNotPaused
  says: the pause check sits in the hook that _update runs for transfers, mints and burns
  for:
  - what
- id: pause-setter
  source: '0x0eae2884276f440c7c86a8d9a99b7351f165ba4b'
  file: Token.sol
  lines:
  - 66
  - 72
  has: function pause() public onlyOwner {
  says: only the owner can pause or unpause transfers
  for:
  - what
- id: no-1271
  selector: '0x0eae2884276f440c7c86a8d9a99b7351f165ba4b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: permit-selector
  selector: '0x0eae2884276f440c7c86a8d9a99b7351f165ba4b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: paused
  call: '0x0eae2884276f440c7c86a8d9a99b7351f165ba4b'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - what
- id: owner
  call: '0x0eae2884276f440c7c86a8d9a99b7351f165ba4b'
  fn: owner()(address)
  is: '0xa651f39a9d566e2a6f82f92f1fd81a9b276f5c9a'
  says: the owner, who can pause and unpause, at the block
  for:
  - what
- id: is-contract
  code: '0x0eae2884276f440c7c86a8d9a99b7351f165ba4b'
  is: contract
  says: the address holds the token's code at the block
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
- who: r-0eae2884, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Token named USDT in its code (not Tether''s): permit ECDSA-only, approve the direct twin, live,
    transfers not paused. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must be the holder, approve direct; pause hook only in transfers and paused() read; no 1271 selector"
  claims: "3ae05c69d5db95be22ddf5d8b19a0c38571046e3c59e2234638de002efe8c781"
related: []
---

## What happens

This token sets an allowance by approve or by a permit signed with ECDSA, whose signer must be the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Permit is live; transfers are not paused, and the owner can pause them.

## Evidence

- [permit](https://etherscan.io/address/0x0eae2884276f440c7c86a8d9a99b7351f165ba4b#code) recovers the signer with ECDSA, requires it to be the holder and sets the allowance; it never asks the holder.
- [approve](https://etherscan.io/address/0x0eae2884276f440c7c86a8d9a99b7351f165ba4b#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol 44-67) rejects an expired deadline, hashes the request with the holder's next nonce (_useNonce, Nonces.sol 28-35), recovers the signer with ECDSA.recover (line 61, ecrecover at ECDSA.sol 142) and reverts unless it equals the named holder (62), then calls _approve (66). approve (ERC20.sol 132-136) does the same for msg.sender. _approve (ERC20.sol 284-295) checks only non-zero owner and spender; the pause hook sits in _update (Token.sol 111-128), so a pause stops transfers and transferFrom, not permit. The owner can pause and unpause (Token.sol 66-72).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature, and permit uses ECDSA only (ERC20Permit.sol 61-64).
- Ruled out: a proxy: the contract mints its supply in its own constructor (Token.sol 49-51) and has no upgrade function in source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
