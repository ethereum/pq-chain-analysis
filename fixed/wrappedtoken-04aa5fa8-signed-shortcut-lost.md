---
id: wrappedtoken-04aa5fa8-signed-shortcut-lost
format: 2
title: Holders moving to real code lose this token's permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and it can still approve by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04aa5fa8e4d88fff27c3ae2d39b037c18b0809f1'
  name: WrappedToken
  code: verified
  code_url: https://etherscan.io/address/0x04aa5fa8e4d88fff27c3ae2d39b037c18b0809f1#code
  copies: 22
  family: 15fd09424327b16752e6baa236ee337a
  upgradeable: 'no'
  admin: '0x21dd761cac8461a68344f40d2f12e172a18a297f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops for accounts with real code and that a direct approve keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x04aa5fa8e4d88fff27c3ae2d39b037c18b0809f1'
  file: WrappedToken.sol
  line: 979
  has: address signer = _recover(hash, _v, _r, _s);
  says: permit recovers the signer of the EIP-712 Permit hash
  for:
  - evidence-1
  - justification
- id: ecrec
  source: '0x04aa5fa8e4d88fff27c3ae2d39b037c18b0809f1'
  file: WrappedToken.sol
  line: 1062
  has: address signer = ecrecover(_hash, _v, _r, _s);
  says: _recover uses the ecrecover precompile with all gas forwarded
  for:
  - evidence-1
  - what
- id: match
  source: '0x04aa5fa8e4d88fff27c3ae2d39b037c18b0809f1'
  file: WrappedToken.sol
  line: 981
  has: 'require(signer == _owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x04aa5fa8e4d88fff27c3ae2d39b037c18b0809f1'
  file: WrappedToken.sol
  line: 984
  has: _approve(_owner, _spender, _amount);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: permit-guards
  source: '0x04aa5fa8e4d88fff27c3ae2d39b037c18b0809f1'
  file: WrappedToken.sol
  lines:
  - 917
  - 926
  has: 'require(block.timestamp <= _deadline, "ERC20Permit: expired _deadline");'
  says: permit carries no pause modifier; its only guards are the caller's deadline and the nonce
  for:
  - what
- id: approve-direct
  source: '0x04aa5fa8e4d88fff27c3ae2d39b037c18b0809f1'
  file: WrappedToken.sol
  lines:
  - 612
  - 615
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-transfers
  source: '0x04aa5fa8e4d88fff27c3ae2d39b037c18b0809f1'
  file: WrappedToken.sol
  line: 1132
  has: 'require(!paused(), "WrappedToken: token transfer while paused");'
  says: the pause stops transfers, not permit or approve
  for:
  - what
- id: unpause
  source: '0x04aa5fa8e4d88fff27c3ae2d39b037c18b0809f1'
  file: WrappedToken.sol
  lines:
  - 1120
  - 1127
  has: function unpause() public onlyOwner {
  says: only the owner pauses and unpauses transfers
  for:
  - notes
- id: code
  code: '0x04aa5fa8e4d88fff27c3ae2d39b037c18b0809f1'
  is: contract
  says: the token has code at the block
  for:
  - notes
- id: permit-sel
  selector: '0x04aa5fa8e4d88fff27c3ae2d39b037c18b0809f1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: no1271
  bytecode: '0x04aa5fa8e4d88fff27c3ae2d39b037c18b0809f1'
  has: 1626ba7e
  absent: true
  says: the deployed code never asks a holder through ERC-1271
  for:
  - evidence-1
- id: paused
  call: '0x04aa5fa8e4d88fff27c3ae2d39b037c18b0809f1'
  fn: paused()(bool)
  args: []
  is: false
  says: transfers are not paused at the block
  for:
  - what
- id: ctor
  source: '0x04aa5fa8e4d88fff27c3ae2d39b037c18b0809f1'
  file: WrappedToken.sol
  lines:
  - 1083
  - 1089
  has: super._setupDecimals(decimals);
  says: the token is configured by its own constructor at deployment, not by an initializer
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
- who: r-04aa5fa8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WrappedToken, set up in its own constructor: permit checked by ecrecover against the holder,
    approve as the direct twin; the pause covers only transfers and is off at the block. PQ-19 migration notice,
    INFORMATIONAL (was LOW), impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via _recover (979, 1062) and must equal the owner (981), approve direct (612-615); pause covers transfers only, paused() false"
  claims: "532eec14c30842996a82d5282798c651b7b7afadcbfcbe32540c8d263cbd829e"
related: []
---

## What happens

This token lets a holder set an allowance with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working. Permit has no pause; at the block transfers are not paused.

## Evidence

- [permit](https://etherscan.io/address/0x04aa5fa8e4d88fff27c3ae2d39b037c18b0809f1#code) recovers the signer with ecrecover and requires it to equal the holder; no ERC-1271 check.
- [approve](https://etherscan.io/address/0x04aa5fa8e4d88fff27c3ae2d39b037c18b0809f1#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

permit (WrappedToken.sol 917-985) checks the deadline (926), hashes the EIP-712 Permit struct with the holder's nonce, recovers the signer through _recover (979; ecrecover at 1062, low-s and v 27/28 checks at 1050-1059, zero result rejected at 1063), requires it to equal _owner (981), bumps the nonce (983) and calls _approve (984). approve (612-615) calls _approve for msg.sender with no signature. Guards on the signed path: the caller's deadline and the holder's nonce only; whenNotPaused is not applied to permit. The pause (owner-only pause/unpause, 1120-1127) blocks transfers in _beforeTokenTransfer (1132), so it stops the use of an allowance, not permit. Under EIP-8151 a holder with real code recovers nothing, _recover reverts at 1063, and only the signed path is lost.

### Checks

- Header facts: this address alone, at block 26,438,999; 22 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature and no code check (grep of the whole file); the runtime code lacks 0x1626ba7e.
- Ruled out: PQ-17: the recovered address is compared with the holder named in the call (981), not a stored key.
- Ruled out: PQ-16: the holder can do the same act by approve (612-615) or increaseAllowance (648-651).
- Ruled out: PQ-14: _recover calls ecrecover as a Solidity builtin, which forwards all gas (1062).
- Ruled out: an implementation used only by proxies: the token is set up by its own constructor (1083-1089, 907-909); the address is no proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
