---
id: pendleerc20withadaptersy-4f116ee5-signed-shortcut-lost
format: 2
title: SY-apxUSD holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f116ee5bcd227d1a1c4f57918d694a4abe7b3fc'
  name: PendleERC20WithAdapterSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xbd9d4e9ac505ed2cbf62ecfd7a24b7d4a798f6dd#code
  proxy_of: '0xbd9d4e9ac505ed2cbf62ecfd7a24b7d4a798f6dd'
  copies: 1
  upgradeable: config-only
  admin: '0x0000000000000000000000000000000000000001'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell SY-apxUSD holders whose accounts will take real code to call approve instead of signing permits; an
  EIP-7702 delegation keeps permit.
evidence_level: source
checks:
- id: symbol
  call: '0x4f116ee5bcd227d1a1c4f57918d694a4abe7b3fc'
  fn: symbol()(string)
  is: SY-apxUSD
  says: the token at this address is SY-apxUSD and is initialized
  for:
  - what
- id: supply
  call: '0x4f116ee5bcd227d1a1c4f57918d694a4abe7b3fc'
  fn: totalSupply()(uint256)
  is: '10409390235893242014528924'
  says: 10,409,390.24 SY-apxUSD are in supply
  for:
  - what
  - whose
- id: impl
  storage: '0x4f116ee5bcd227d1a1c4f57918d694a4abe7b3fc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bd9d4e9ac505ed2cbf62ecfd7a24b7d4a798f6dd'
  says: the proxy runs PendleERC20WithAdapterSY 0xbd9d4e9a
  for:
  - what
- id: yt-symbol
  call: '0xcdb208749782811525866b22146561e13e20667e'
  fn: symbol()(string)
  is: YT-apxUSD-11FEB2027
  says: 0xcdb20874…667e is the YT-apxUSD-11FEB2027 contract
  for:
  - whose
- id: yt-holds
  call: '0x4f116ee5bcd227d1a1c4f57918d694a4abe7b3fc'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcdb208749782811525866b22146561e13e20667e'
  is: '9306736278136712965499355'
  says: the YT contract holds 9,306,736.28 SY-apxUSD
  for:
  - whose
- id: yt-supply
  call: '0xcdb208749782811525866b22146561e13e20667e'
  fn: totalSupply()(uint256)
  is: '9306736278136712965499355'
  says: 9,306,736.28 YT exist; the SY held by the YT contract backs its PT and YT holders
  for:
  - whose
- id: permit
  source: '0xbd9d4e9ac505ed2cbf62ecfd7a24b7d4a798f6dd'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer and reverts unless it equals the holder named in the call, then sets that holder's
    allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xbd9d4e9ac505ed2cbf62ecfd7a24b7d4a798f6dd'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xbd9d4e9ac505ed2cbf62ecfd7a24b7d4a798f6dd'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 148
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0xbd9d4e9ac505ed2cbf62ecfd7a24b7d4a798f6dd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running implementation has permit
  for:
  - what
- id: sel-approve
  selector: '0xbd9d4e9ac505ed2cbf62ecfd7a24b7d4a798f6dd'
  fn: approve(address,uint256)
  says: the running implementation has approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xbd9d4e9ac505ed2cbf62ecfd7a24b7d4a798f6dd'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xbd9d4e9ac505ed2cbf62ecfd7a24b7d4a798f6dd'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: r-admin-slot
  storage: '0x4f116ee5bcd227d1a1c4f57918d694a4abe7b3fc'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy admin is 0x…0001, the ecrecover precompile, which cannot send a call
  for:
  - upgradeable
- id: r-admin-call
  call: '0x4f116ee5bcd227d1a1c4f57918d694a4abe7b3fc'
  fn: admin()(address)
  from: '0x0000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000001'
  says: the admin functions answer only to 0x…0001
  for:
  - upgradeable
- id: r-no-uups
  selector: '0xbd9d4e9ac505ed2cbf62ecfd7a24b7d4a798f6dd'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo of its own
  for:
  - upgradeable
- id: r-no-uups2
  selector: '0xbd9d4e9ac505ed2cbf62ecfd7a24b7d4a798f6dd'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgradeToAndCall of its own
  for:
  - upgradeable
- id: team
  source: '0xbd9d4e9ac505ed2cbf62ecfd7a24b7d4a798f6dd'
  file: PendleERC20Upg.sol
  line: 12
  has: Pendle's ERC20 implementation
  says: 'the verified source names the team: Pendle''s ERC20 implementation'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4f116ee5, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts (Upgradeable): the card shows ''Upgradeable: yes'', but the proxy admin (EIP-1967 admin
    slot) is 0x0000…0001, the ecrecover precompile, which can never call upgradeTo, and the implementation has no
    upgrade function of its own. Set upgradeable to config-only (shown as no), admin none or the owner 0x2aD631F72fB16d91c4953A7f4260A97C2fE2f31e
    who can only pause and setAdapter, backed by the admin-slot check with for ''facts''. The rest of the card holds.
    (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (SY apxUSD proxy of the removed PendleERC20WithAdapterSY 0xbd9d...f6dd):
    Pendle''s permit, ECDSA only, no ERC-1271, beside approve; 10.4M SY, mostly held by the YT contract backing
    PT and YT holders (users); the proxy admin is the ecrecover precompile, so not upgradeable (config-only via
    owner pause/setAdapter). INFORMATIONAL PQ-19, liveness. Refuter objected to ''Upgradeable: yes''; the reader
    set config-only with its checks and fixed a check''s wording, resubmitted ACCEPTED.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team pendle rests on `team`: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol lines 12-12: * @dev Pendle's ERC20 implementation, modified from @openzeppelin ..."
  claims: "932b5049da1a6fe8e1776697dda1d6e39b56ad6d3ed0f2ad6236623f4f5b4768"
related: []
---

## What happens

SY-apxUSD (10.4M in supply) lets a holder approve a spender by calling approve or by signing a permit. A permit counts only if the ECDSA signer is the holder; there is no ERC-1271 path. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xbd9d4e9ac505ed2cbf62ecfd7a24b7d4a798f6dd#code) recovers the signer with ECDSA and reverts unless it equals the holder named in the call.
- [approve](https://etherscan.io/address/0xbd9d4e9ac505ed2cbf62ecfd7a24b7d4a798f6dd#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The transparent proxy delegates to PendleERC20WithAdapterSY 0xbd9d4e9a (SYBaseUpg, which inherits PendleERC20PermitUpg). permit (PendleERC20PermitUpg.sol lines 36-55) checks the deadline, hashes the EIP-712 Permit struct with the holder's nonce, calls ECDSA.recover (plain ecrecover with no fixed gas amount, ECDSA.sol line 139) and requires the recovered address to equal owner, then sets the allowance. approve (PendleERC20Upg.sol lines 144-148) sets the same allowance for msg.sender with no signature. Under EIP-8151 the recovery returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. Neither isValidSignature selector is in the implementation's code. At the block: name SY apxUSD, symbol SY-apxUSD, totalSupply 10,409,390.24, not paused, implementation slot 0xbd9d4e9a (unchanged at block 26,538,999). The YT-apxUSD-11FEB2027 contract 0xcdb20874 holds 9,306,736.28 SY-apxUSD against the same amount of YT held by its users; the market expires 1802304000 (2027-02-11).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's runtime code.
- Ruled out: a break with nobody migrating: ECDSA.recover uses plain ecrecover with no fixed gas amount.
- Ruled out: another signed function: permit is the only function in the sources that recovers a signature.
- Ruled out: a locked balance: a holder with real code keeps transfer and approve, which take no signature.
- Ruled out: the implementation 0xbd9d4e9a as its own row: it is used only behind this proxy (removed in review #148).
- Ruled out: the held value as the exposure: the proxy holds nothing priced; holders' money is the SY-apxUSD supply, most of it held by the YT contract for its users.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
