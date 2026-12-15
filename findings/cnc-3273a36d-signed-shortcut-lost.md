---
id: cnc-3273a36d-signed-shortcut-lost
format: 2
title: CN Coin holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve and transfer
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3273a36d715679937a72466ed68f5b4bc6d38598'
  name: CNC
  code: verified
  code_url: https://etherscan.io/address/0x3273a36d715679937a72466ed68f5b4bc6d38598#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf42a0f6ee45af3f3ee9a62fba833ecc691225fe0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and batchPermit stop once their account takes real code; direct approve and transfer
  keep working.
evidence_level: source
checks:
- id: permit
  source: '0x3273a36d715679937a72466ed68f5b4bc6d38598'
  file: ERC20Permit.sol
  lines:
  - 53
  - 65
  has: _recoverSigner(owner, spender, value, deadline, v, r, s);
  says: permit checks the holder's signature and then sets the allowance
  for:
  - what
- id: batch
  source: '0x3273a36d715679937a72466ed68f5b4bc6d38598'
  file: ERC20Permit.sol
  lines:
  - 90
  - 100
  has: _transfer(params[i].owner, params[i].spender, params[i].value);
  says: batchPermit checks each holder's signature and moves the signed amount to the spender
  for:
  - what
- id: match
  source: '0x3273a36d715679937a72466ed68f5b4bc6d38598'
  file: ERC20Permit.sol
  lines:
  - 84
  - 87
  has: if (signer != owner) {
  says: the recovered signer must equal the holder, else the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x3273a36d715679937a72466ed68f5b4bc6d38598'
  file: ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover precompile
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x3273a36d715679937a72466ed68f5b4bc6d38598'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x3273a36d715679937a72466ed68f5b4bc6d38598'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: approve
  source: '0x3273a36d715679937a72466ed68f5b4bc6d38598'
  file: ERC20.sol
  line: 127
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: a holder can set an allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: transfer
  source: '0x3273a36d715679937a72466ed68f5b4bc6d38598'
  file: ERC20.sol
  line: 104
  has: function transfer(address to, uint256 value) public virtual returns (bool) {
  says: a holder can send tokens by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0x3273a36d715679937a72466ed68f5b4bc6d38598'
  fn: totalSupply()(uint256)
  is: '10000000000000000000'
  says: the token's supply at the block
  for:
  - what
- id: self-bal
  call: '0x3273a36d715679937a72466ed68f5b4bc6d38598'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3273a36d715679937a72466ed68f5b4bc6d38598'
  is: '8000000000000000000'
  says: the token's own address holds four fifths of the supply
  for:
  - what
- id: owner-bal
  call: '0x3273a36d715679937a72466ed68f5b4bc6d38598'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf42a0f6ee45af3f3ee9a62fba833ecc691225fe0'
  is: '2000000000000000000'
  says: the owner holds the remaining fifth, so no other account holds any
  for:
  - what
- id: owner
  call: '0x3273a36d715679937a72466ed68f5b4bc6d38598'
  fn: owner()(address)
  is: '0xF42A0f6EE45af3F3ee9a62FBa833ecc691225Fe0'
  says: the token's owner
  for:
  - what
- id: owner-code
  code: '0xf42a0f6ee45af3f3ee9a62fba833ecc691225fe0'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xf42a0f6ee45af3f3ee9a62fba833ecc691225fe0'
  is: 6
  says: the owner has sent 6 transactions
  for:
  - notes
- id: withdraw-permit
  source: '0x3273a36d715679937a72466ed68f5b4bc6d38598'
  file: TokenWithdraw.sol
  line: 66
  has: ecny.permit(msg.sender, address(this), totalAmount, deadline, v, r, s);
  says: TokenWithdraw's deposit always uses permit for the caller
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3273a36d715679937a72466ed68f5b4bc6d38598'
  is: '0'
  says: the token holds no ETH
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
- who: r-3273a36d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-118, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice, INFORMATIONAL (was LOW); CNC token, permit and batchPermit recover the holder with
    ECDSA only, approve and transfer stay; supply held by the token and its owner; refuter agrees'
- who: "reader-118"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit/batchPermit revert unless ECDSA.recover equals owner (ERC20Permit.sol:84-87); approve (ERC20.sol:127) and transfer (:104) twin them; no 1271, proxy or pause; supply split checks sum."
  claims: "301e966742f19de0cb871e00a8bc5f7f45882bf7a7ce3888d4d20a47ccc15bcd"
related: []
---

## What happens

The CN Coin token lets a holder approve a spender, or send tokens, with an ECDSA-signed permit; it never asks the holder's account. A holder whose account takes real code loses that signed way; an EIP-7702 delegation keeps working. Only the token itself and its owner hold any.

## Evidence

- [_recoverSigner](https://etherscan.io/address/0x3273a36d715679937a72466ed68f5b4bc6d38598#code) recovers the signer with ECDSA and reverts unless it equals the holder.
- [approve and transfer](https://etherscan.io/address/0x3273a36d715679937a72466ed68f5b4bc6d38598#code) let a holder do the same by a direct call, without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol lines 53-65) and batchPermit (lines 90-100) both call _recoverSigner (lines 67-88), which checks the deadline, builds the EIP-712 Permit hash with the owner's nonce, recovers the signer with ECDSA.recover (line 84; ecrecover at ECDSA.sol line 148, all remaining gas) and reverts unless it equals the owner argument (line 85). permit then sets the allowance; batchPermit moves the signed amount from the owner to the spender. Under EIP-8151 an owner whose account has real code recovers nothing, so both revert for it. The holder can still call approve (ERC20.sol line 127) and transfer (line 104) itself. At the block the supply is 10,000,000,000,000 CNC (6 decimals): 8,000,000,000,000 at the token's own address and 2,000,000,000,000 at the owner, an account with no code that has sent 6 transactions, so no other account holds any.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with code: neither 1626ba7e nor 20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which passes all remaining gas.
- Ruled out: a proxy or unused implementation: the address is the token itself, not a proxy, with a supply at the block.
- Ruled out: the TokenWithdraw contract the token deployed (0xff80af6daffc477fb60196646a6657c37b600684): its depositAndDistributeECNY always calls permit for the caller (TokenWithdraw.sol line 66), with no unsigned variant, so a depositor with real code cannot use it; that is a separate address and would be its own row, not this card.
- Ruled out: holdings: the token holds no ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
