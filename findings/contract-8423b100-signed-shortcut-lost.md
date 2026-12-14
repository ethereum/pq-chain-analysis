---
id: contract-8423b100-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's permit, not approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve stays, and the permit path is live.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8423b100f880904c57003ffa8e0d925e16b251b8'
  code: bytecode
  code_url: https://etherscan.io/address/0x8423b100f880904c57003ffa8e0d925e16b251b8#code
  copies: 4
  family: 5653a6b0247684f7a1aa5c958d0b49f2
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to use approve instead of permit before moving their accounts to real code; EIP-7702 delegations
  keep working.
evidence_level: bytecode
checks:
- id: code-self
  code: '0x8423b100f880904c57003ffa8e0d925e16b251b8'
  is: contract
  bytes: 7783
  says: the address holds 7,783 bytes of contract code
  for:
  - what
- id: sel-permit
  selector: '0x8423b100f880904c57003ffa8e0d925e16b251b8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - what
- id: sel-approve
  selector: '0x8423b100f880904c57003ffa8e0d925e16b251b8'
  fn: approve(address,uint256)
  says: the code dispatches approve, the direct call for the same act
  for:
  - action
  - evidence-2
  - justification
  - what
- id: typehash
  bytecode: '0x8423b100f880904c57003ffa8e0d925e16b251b8'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit(owner,spender,value,nonce,deadline) type
  for:
  - evidence-1
  - what
- id: deadline
  bytecode: '0x8423b100f880904c57003ffa8e0d925e16b251b8'
  has: 5b8342111561066557
  says: permit's first step reverts when block.timestamp is past the deadline argument
  for:
  - evidence-1
  - justification
- id: ecrec
  bytecode: '0x8423b100f880904c57003ffa8e0d925e16b251b8'
  has: 600060018787878760405160008152602001604052604051610f769493929190611c53565b6020604051602081039080840390855afa15
  says: the signer is recovered by a STATICCALL to precompile 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x8423b100f880904c57003ffa8e0d925e16b251b8'
  has: 8973ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461074d57
  says: permit continues only when the recovered address equals the owner argument; otherwise it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-tail
  bytecode: '0x8423b100f880904c57003ffa8e0d925e16b251b8'
  has: 5b6107588a8a8a6107f356
  says: after the signature matches, permit calls the same approve routine (0x07f3) that approve uses
  for:
  - action
  - evidence-2
  - justification
- id: no1271
  bytecode: '0x8423b100f880904c57003ffa8e0d925e16b251b8'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - evidence-2
  - justification
  - what
- id: no1271-shifted
  bytecode: '0x8423b100f880904c57003ffa8e0d925e16b251b8'
  has: 0b135d3f
  absent: true
  says: the shifted form of the ERC-1271 selector is not in the code either
  for:
  - evidence-2
  - justification
  - what
- id: no-owner
  selector: '0x8423b100f880904c57003ffa8e0d925e16b251b8'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - notes
- id: no-pause
  selector: '0x8423b100f880904c57003ffa8e0d925e16b251b8'
  fn: pause()
  absent: true
  says: the code has no pause() function
  for:
  - notes
- id: no-paused
  selector: '0x8423b100f880904c57003ffa8e0d925e16b251b8'
  fn: paused()
  absent: true
  says: the code has no paused() getter
  for:
  - notes
- id: no-mint
  selector: '0x8423b100f880904c57003ffa8e0d925e16b251b8'
  fn: mint(address,uint256)
  absent: true
  says: the code has no mint(address,uint256) function
  for:
  - notes
- id: nonce-holder
  call: '0x8423b100f880904c57003ffa8e0d925e16b251b8'
  fn: nonces(address)(uint256)
  args:
  - '0x7fb95a26ef374a704c06fccb73d6288c6007edf1'
  is: '1'
  says: this holder's permit nonce is 1; only permit increments it, so one permit by this holder went through
  for:
  - evidence-3
- id: holder-code
  code: '0x7fb95a26ef374a704c06fccb73d6288c6007edf1'
  is: empty
  says: that holder is a plain key with no code at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8423b100, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): Holders whose accounts take real code lose
    this token''s permit, not approve. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show permit's deadline, ecrecover and owner comparison, then the 0x07f3 approve routine; approve is dispatched, no ERC-1271; no pause or owner, so the path is live"
  claims: "f1e46f28541ed9ea2fc17493b8733d72577217c922ac938c1233503aee671917"
related: []
---

## What happens

This token lets a holder approve a spender by calling approve or by signing a permit, which it checks with ECDSA against the holder's address. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x8423b100f880904c57003ffa8e0d925e16b251b8#code) checks the deadline, recovers the signer with the ecrecover precompile and reverts unless it is the owner.
- [The code](https://etherscan.io/address/0x8423b100f880904c57003ffa8e0d925e16b251b8#code) has approve beside permit, both setting the allowance, and no ERC-1271 selector to ask a holder's own code.
- [nonces](https://etherscan.io/address/0x8423b100f880904c57003ffa8e0d925e16b251b8#code) is 1 for 0x7fb95a26ef374a704c06fccb73d6288c6007edf1: a permit by that holder, a plain key, went through.

## Reviewer notes

### Mechanism

Unverified runtime code (7,783 bytes), read from the bytecode. permit (0xd505accf) jumps to 0x0622: it reverts when block.timestamp is past the deadline (0x0623), hashes the EIP-2612 Permit type with the owner's nonce, which it increments (nonces mapping at slot 5; the increment at 0x0ecd is reached only from permit), builds the EIP-712 digest, and recovers the signer by a STATICCALL to precompile 1 with all remaining gas (0x0f52). The recovered address must equal the owner argument (0x06e0) or it reverts; then it calls the shared approve routine at 0x07f3, which only rejects zero addresses and writes the allowance. approve, increaseAllowance and decreaseAllowance reach the same routine for msg.sender. No stored flag, window or counter other than the per-owner nonce sits on the path, so it is live for any holder at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x0b135d3f is in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 passes GAS, all remaining gas.
- Ruled out: a pause, owner or mint function: the selectors of owner(), pause(), paused() and mint(address,uint256) are absent; the dispatcher lists only ERC-20 and permit functions.
- Ruled out: a proxy implementation used only behind others: it is not a proxy, holds its own token state, and a permit went through at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
