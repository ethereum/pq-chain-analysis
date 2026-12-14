---
id: flashtoken-20398ad6-signed-shortcut-lost
format: 2
title: FlashToken holders whose accounts take real code lose permit and signed transfer
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20398ad62bb2d930646d45a6d4292baa0b860c1f'
  name: FlashToken
  code: verified
  code_url: https://etherscan.io/address/0x20398ad62bb2d930646d45a6d4292baa0b860c1f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 72
impact: liveness
action: Tell holders that permit and transferWithAuthorization stop once their account takes real code; direct approve
  and transfer still work.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x20398ad62bb2d930646d45a6d4292baa0b860c1f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - evidence-1
  - what
- id: twa-fn
  selector: '0x20398ad62bb2d930646d45a6d4292baa0b860c1f'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  says: the code has the signed transfer function
  for:
  - action
  - evidence-2
  - what
- id: approve-fn
  selector: '0x20398ad62bb2d930646d45a6d4292baa0b860c1f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfer-fn
  selector: '0x20398ad62bb2d930646d45a6d4292baa0b860c1f'
  fn: transfer(address,uint256)
  says: the code has a direct transfer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: recover
  source: '0x20398ad62bb2d930646d45a6d4292baa0b860c1f'
  file: FlashToken.sol
  line: 98
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: match
  source: '0x20398ad62bb2d930646d45a6d4292baa0b860c1f'
  file: FlashToken.sol
  line: 100
  has: recoveredAddress == signer
  says: the recovered address must equal the signer named in the call
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x20398ad62bb2d930646d45a6d4292baa0b860c1f'
  file: FlashToken.sol
  line: 196
  has: _validateSignedData(owner, encodeData, v, r, s);
  says: permit checks the signature against the holder named in the call
  for:
  - evidence-1
- id: twa-body
  source: '0x20398ad62bb2d930646d45a6d4292baa0b860c1f'
  file: FlashToken.sol
  line: 217
  has: _validateSignedData(from, encodeData, v, r, s);
  says: transferWithAuthorization checks the signature against the sender
  for:
  - evidence-2
- id: permit-guard
  source: '0x20398ad62bb2d930646d45a6d4292baa0b860c1f'
  file: FlashToken.sol
  line: 192
  has: require(deadline >= block.timestamp
  says: permit's time guard is the deadline the signer supplies
  for:
  - what
- id: twa-guards
  source: '0x20398ad62bb2d930646d45a6d4292baa0b860c1f'
  file: FlashToken.sol
  lines:
  - 212
  - 214
  has: require(!authorizationState[from][nonce]
  says: an authorization is refused outside its window or once its nonce is used
  for:
  - what
- id: no-1271
  bytecode: '0x20398ad62bb2d930646d45a6d4292baa0b860c1f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x20398ad62bb2d930646d45a6d4292baa0b860c1f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: no-pause
  selector: '0x20398ad62bb2d930646d45a6d4292baa0b860c1f'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-paused
  selector: '0x20398ad62bb2d930646d45a6d4292baa0b860c1f'
  fn: paused()
  absent: true
  says: the code has no paused switch
  for:
  - what
- id: no-owner
  selector: '0x20398ad62bb2d930646d45a6d4292baa0b860c1f'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: supply
  call: '0x20398ad62bb2d930646d45a6d4292baa0b860c1f'
  fn: totalSupply()(uint256)
  is: 26196750725411870738576888
  says: the token has a supply at this block
  for:
  - what
- id: permit-used
  logs: '0x20398ad62bb2d930646d45a6d4292baa0b860c1f'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 12338704
  to: 12339703
  has: '0x0000000000000000000000003a1776ad8bd41c688019cb586c6a1261be49f8bf'
  says: the token emitted an Approval for holder 0x3a17 at block 12,338,704
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-20398ad6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FlashToken at 0x20398ad6, verified source read at the block. permit and transferWithAuthorization
    each recover the signer with ECDSA and compare it with the holder or sender named in the call, and the code
    never asks that account; no ERC-1271 selector is present. approve and transfer act for the caller with no signature,
    and both signed paths are live (supply 26,196,750.7 FLASH, no pause, owner, cap or blacklist in the code; the
    only guards are the signer''s deadline, window and nonce). PQ-19 migration notice, INFORMATIONAL rather than
    the study''s LOW. Refuter signed a permit and a transferWithAuthorization over the contract''s own domain separator
    and both executed, so the paths are live; it agreed with no objection. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: permit and transferWithAuthorization recover with ECDSA and compare with the holder or sender, approve and transfer act for the caller, no ERC-1271 path exists, and both signed paths are live (supply, no pause)."
  claims: "17730a8f1d8a5cc294b7618de8409a0e55cbdbd0b954e5de7645a7b50cdce8f6"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: permit and transferWithAuthorization recover with ECDSA against the named holder or sender, no ERC-1271 path exists, and both signed paths are live."
  claims: "17730a8f1d8a5cc294b7618de8409a0e55cbdbd0b954e5de7645a7b50cdce8f6"
related: []
---

## What happens

Flashstake lets a holder approve a spender by signed permit or move tokens by signed authorization instead of calling approve or transfer. Both signed paths are live: the token has a supply and no pause. A holder whose account takes real code loses both; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x20398ad62bb2d930646d45a6d4292baa0b860c1f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [transferWithAuthorization](https://etherscan.io/address/0x20398ad62bb2d930646d45a6d4292baa0b860c1f#code) recovers the sender with ECDSA and moves that sender's tokens; the code never asks the sender's account.
- [approve](https://etherscan.io/address/0x20398ad62bb2d930646d45a6d4292baa0b860c1f#code) and [transfer](https://etherscan.io/address/0x20398ad62bb2d930646d45a6d4292baa0b860c1f#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (FlashToken.sol, line 183) hashes the holder, spender, value, the holder's nonce and the deadline (line 194), then checks the signature against the holder named in the call (line 196). transferWithAuthorization (line 201) checks the signer's window and an unused nonce (lines 212-214), then checks the signature against the sender named in the call (line 217). Both go through _validateSignedData (line 90), which recovers with ecrecover (line 98) and requires the recovered address to equal the named signer (line 100). Nothing asks the signer's account: neither isValidSignature selector is present. approve (line 159) and transfer (line 164) act on msg.sender with no signature. Under EIP-8151 a recovery returns no address for an account with real code, so a holder whose account takes real code cannot use permit or transferWithAuthorization; an EIP-7702 delegation still recovers. The source has no pause, owner, cap, blacklist or upgrade, so neither signed path is closed or dormant.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the runtime code, and both signed functions hand the named signer to the same recovery (lines 196 and 217).
- Ruled out: another signed function left out of this card: the source has one ecrecover call (line 98), reached through _validateSignedData by permit and transferWithAuthorization only.
- Ruled out: a fixed gas amount: the runtime code pushes GAS before the staticcall of the recovery (disassembly at 0xe94-0xe95), so the recovery gets all remaining gas, and the dossier holds no replay of this contract that fails under the change alone.
- Ruled out: the signed paths closed or dormant: no pause, owner, cap, blacklist or upgrade in the code; the only guards are the signer's own deadline or window and the per-owner nonce, so both paths are live at the block.
- Ruled out: an unused address: totalSupply at this address is not zero at the block.
- Ruled out: a duplicate: no filed finding covers this address; the two other FlashToken cards are different addresses running different code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
