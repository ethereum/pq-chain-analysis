---
id: pendleerc20sy-6afde97a-signed-shortcut-lost
format: 2
title: SY-USR holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6afde97a0c27e57cf0582373f9d7dc2b9f1cc3a3'
  name: PendleERC20SY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x6afde97a0c27e57cf0582373f9d7dc2b9f1cc3a3#code
  copies: 7
  family: bb9f99eb17033a2778daa15ab8b3dbe0
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell SY-USR holders whose accounts will take real code to call approve instead of signing permits; an EIP-7702
  delegation keeps permit.
evidence_level: source
checks:
- id: symbol
  call: '0x6afde97a0c27e57cf0582373f9d7dc2b9f1cc3a3'
  fn: symbol()(string)
  is: SY-USR
  says: the token at this address is SY-USR
  for:
  - what
- id: supply
  call: '0x6afde97a0c27e57cf0582373f9d7dc2b9f1cc3a3'
  fn: totalSupply()(uint256)
  is: '23898331938521593361828'
  says: 23,898.33 SY-USR are in supply
  for:
  - what
  - whose
- id: usr-symbol
  call: '0x66a1e37c9b0eaddca17d3662d6c05f4decf3e110'
  fn: symbol()(string)
  is: USR
  says: 0x66a1e37c is the USR token
  for:
  - whose
- id: usr-held
  call: '0x66a1e37c9b0eaddca17d3662d6c05f4decf3e110'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6afde97a0c27e57cf0582373f9d7dc2b9f1cc3a3'
  is: '23898331938521593361828'
  says: this address holds 23,898.33 USR, the same amount as the SY-USR supply, deposited by its holders
  for:
  - whose
- id: paused
  call: '0x6afde97a0c27e57cf0582373f9d7dc2b9f1cc3a3'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - evidence-3
  - what
- id: permit
  source: '0x6afde97a0c27e57cf0582373f9d7dc2b9f1cc3a3'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer and reverts unless it equals the holder named in the call, then sets that holder's
    allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x6afde97a0c27e57cf0582373f9d7dc2b9f1cc3a3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x6afde97a0c27e57cf0582373f9d7dc2b9f1cc3a3'
  file: contracts/sy/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 131
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0x6afde97a0c27e57cf0582373f9d7dc2b9f1cc3a3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code has permit
  for:
  - what
- id: sel-approve
  selector: '0x6afde97a0c27e57cf0582373f9d7dc2b9f1cc3a3'
  fn: approve(address,uint256)
  says: the running code has approve
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x6afde97a0c27e57cf0582373f9d7dc2b9f1cc3a3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x6afde97a0c27e57cf0582373f9d7dc2b9f1cc3a3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: team
  source: '0x6afde97a0c27e57cf0582373f9d7dc2b9f1cc3a3'
  file: contracts/sy/contracts/core/erc20/PendleERC20.sol
  line: 11
  has: Pendle's ERC20 implementation
  says: 'the verified source names the team: Pendle''s ERC20 implementation'
  for:
  - project
- id: guards
  source: '0x6afde97a0c27e57cf0582373f9d7dc2b9f1cc3a3'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 43
  - 45
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: before the recovery, permit checks only the deadline and consumes the holder's nonce; it has no pause modifier
  for:
  - evidence-3
  - what
- id: pause-scope
  source: '0x6afde97a0c27e57cf0582373f9d7dc2b9f1cc3a3'
  file: contracts/sy/contracts/core/StandardizedYield/SYBase.sol
  line: 170
  has: function _beforeTokenTransfer(address, address, uint256) internal virtual override whenNotPaused {}
  says: the pause acts through the transfer hook, which transfers, mints and burns call
  for:
  - evidence-3
  - what
- id: approve-no-hook
  source: '0x6afde97a0c27e57cf0582373f9d7dc2b9f1cc3a3'
  file: contracts/sy/contracts/core/erc20/PendleERC20.sol
  lines:
  - 257
  - 263
  has: _allowances[owner][spender] = amount;
  says: _approve, used by permit and approve, sets the allowance without the transfer hook, so the pause does not
    stop it
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6afde97a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY-USR (PendleERC20SY, verified, not a proxy): permit checks only deadline, nonce and
    that the ECDSA signer is the holder, no ERC-1271; live (paused() false, and the owner''s pause covers only transfers,
    mints and burns). Direct approve stays open. Holds 23,898.33 USR, equal to the SY supply, so the money is users''.
    PQ-19, INFORMATIONAL (re-rated from LOW), confirmed. Refuter agrees.'
- who: "reader-68"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (PendleERC20Permit.sol:43-51) requires the ECDSA signer to be the holder and has no 1271 path; approve (PendleERC20.sol:129) remains; paused() false and the pause hook skips _approve"
  claims: "38ccfe7e4cf1609e8ed2b1651c9708cf30b1869fafe9547012a057616bb01ef0"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: permit requires the ECDSA signer to be the holder with no ERC-1271 path, approve stays open, and the pause hook does not cover either"
  claims: "38ccfe7e4cf1609e8ed2b1651c9708cf30b1869fafe9547012a057616bb01ef0"
related: []
---

## What happens

SY-USR (23,898 in supply) lets a holder set an allowance by approve or by a signed permit. Permit is live: it checks the deadline, the nonce and that the ECDSA signer is the holder, with no ERC-1271 path. A holder whose account takes real code loses permit, keeps approve; EIP-7702 keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x6afde97a0c27e57cf0582373f9d7dc2b9f1cc3a3#code) recovers the signer with ECDSA and reverts unless it equals the holder named in the call.
- [approve](https://etherscan.io/address/0x6afde97a0c27e57cf0582373f9d7dc2b9f1cc3a3#code) sets the caller's own allowance with no signature.
- [permit](https://etherscan.io/address/0x6afde97a0c27e57cf0582373f9d7dc2b9f1cc3a3#code) is live: the owner's pause, off at the block, stops transfers, mints and burns, not permit or approve.

## Reviewer notes

### Mechanism

PendleERC20SY (not a proxy) inherits SYBase, which inherits PendleERC20Permit. permit (PendleERC20Permit.sol lines 34-53) checks the deadline (line 43), hashes the EIP-712 Permit struct with the holder's nonce (line 45), calls ECDSA.recover (plain ecrecover with no fixed gas amount, ECDSA.sol line 139) and requires the recovered address to equal owner (lines 49-50), then sets the allowance. approve (PendleERC20.sol lines 129-133) sets the same allowance for msg.sender with no signature. Under EIP-8151 the recovery returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. Guards on the signed path: deadline and nonce only; the owner's pause (SYBase line 170) applies to transfers, mints and burns through _beforeTokenTransfer, not to permit or approve, and paused() is false at the block, so the signed path is live at the block (the card says so). At the block: name SY Resolv USD, symbol SY-USR, totalSupply 23,898.33, yieldToken USR 0x66a1e37c, which this address holds in the same amount (exchange rate 1).

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a break with nobody migrating: ECDSA.recover uses plain ecrecover with no fixed gas amount (ECDSA.sol line 139).
- Ruled out: another signed function: permit is the only function in the sources that recovers a signature.
- Ruled out: a closed or dormant path: permit has no pause guard; paused() is false at the block.
- Ruled out: an unused implementation: this address is not a proxy and is itself initialized and in use (totalSupply 23,898 SY-USR, owner 0x2ad631f7).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
