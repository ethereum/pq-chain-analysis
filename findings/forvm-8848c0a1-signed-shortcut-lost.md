---
id: forvm-8848c0a1-signed-shortcut-lost
format: 2
title: forvm token permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8848c0a1041c6cc4cec03074d9c6aab5db6b2787'
  name: forvm
  code: verified
  code_url: https://etherscan.io/address/0x8848c0a1041c6cc4cec03074d9c6aab5db6b2787#code
  copies: 1
  upgradeable: 'no'
  admin: '0x73d52bf205839bb5b090ad68d8691a2462492bf1'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with approve, not permit, from any forvm holder account that moves to real code.
evidence_level: source
checks:
- id: name
  call: '0x8848c0a1041c6cc4cec03074d9c6aab5db6b2787'
  fn: name()(string)
  is: forvm
  says: the token's name is forvm
  for:
  - what
- id: permit-recover
  source: '0x8848c0a1041c6cc4cec03074d9c6aab5db6b2787'
  file: .sol
  lines:
  - 187
  - 190
  has: require(recoveredAddress != address(0) && recoveredAddress == owner_, "Invalid signature");
  says: permit recovers the signer with ecrecover, reverts on a zero recovery or any address other than the named
    holder, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x8848c0a1041c6cc4cec03074d9c6aab5db6b2787'
  file: .sol
  lines:
  - 149
  - 156
  has: allowances[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature, once the current allowance or the new amount is zero
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0x8848c0a1041c6cc4cec03074d9c6aab5db6b2787'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x73d52bf205839bb5b090ad68d8691a2462492bf1'
  is: true
  says: the owner can approve a spender by a direct call
  for:
  - action
  - justification
  - what
- id: no1271
  call: '0x8848c0a1041c6cc4cec03074d9c6aab5db6b2787'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b42eb673958bdf9c8b13d94c48c0c0a3554221e7842797c5b68ace12577079dd71e0c051df801e0097c3d7b36d8a1728a25665ed0fdb791e4a936a416bc4f2ae2'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000011496e76616c6964207369676e6174757265000000000000000000000000000000'
  says: 'a holder whose code answers every call with the ERC-1271 magic value is still refused: permit never asks
    it'
  for:
  - what
- id: no1271-sel
  bytecode: '0x8848c0a1041c6cc4cec03074d9c6aab5db6b2787'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: recover-gas
  bytecode: '0x8848c0a1041c6cc4cec03074d9c6aab5db6b2787'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery calls the precompile at address 1 with all remaining gas (GAS before STATICCALL)
  for:
  - notes
- id: permit-ok
  call: '0x8848c0a1041c6cc4cec03074d9c6aab5db6b2787'
  data: '0xd505accf000000000000000000000000f5a5e415061470a8b9137959180901aea72450a4000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b42eb673958bdf9c8b13d94c48c0c0a3554221e7842797c5b68ace12577079dd71e0c051df801e0097c3d7b36d8a1728a25665ed0fdb791e4a936a416bc4f2ae2'
  is: 0x
  says: 'a permit a fresh key signed for its own address is accepted at the block: the signed path is live'
  for:
  - notes
- id: supply
  call: '0x8848c0a1041c6cc4cec03074d9c6aab5db6b2787'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 forvm exist
  for:
  - what
  - whose
- id: owner
  call: '0x8848c0a1041c6cc4cec03074d9c6aab5db6b2787'
  fn: owner()(address)
  is: '0x73d52bf205839bb5b090ad68d8691a2462492bf1'
  says: the token's owner
  for:
  - what
  - whose
- id: owner-bal
  call: '0x8848c0a1041c6cc4cec03074d9c6aab5db6b2787'
  fn: balanceOf(address)(uint256)
  args:
  - '0x73d52bf205839bb5b090ad68d8691a2462492bf1'
  is: '1000000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - what
  - whose
- id: owner-delegation
  code: '0x73d52bf205839bb5b090ad68d8691a2462492bf1'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: owner-permit-nonce
  call: '0x8848c0a1041c6cc4cec03074d9c6aab5db6b2787'
  fn: nonces(address)(uint256)
  args:
  - '0x73d52bf205839bb5b090ad68d8691a2462492bf1'
  is: '0'
  says: no permit of the owner has ever gone through
  for:
  - what
- id: burned
  call: '0x8848c0a1041c6cc4cec03074d9c6aab5db6b2787'
  fn: burnedSupply()(uint256)
  is: '0'
  says: no tokens have been burned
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
- who: r-8848c0a1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: forvm token 0x8848c0a1 (verified source, standalone, not upgradeable). permit calls ecrecover
    and requires a non-zero recovery equal to the named holder before it sets the allowance. It has no ERC-1271
    branch: a simulated holder whose code returns the ERC-1271 magic value is refused. approve sets the caller''s
    allowance with no signature. The recovery passes all remaining gas to the precompile. The owner 0x73d52bf2 is
    an account with an EIP-7702 delegation. At block 26,438,999 it holds the whole supply of 1e9 forvm, its permit
    nonce is 0 and burnedSupply is 0. A permit signed by a fresh key is accepted at that block, so the signed path
    is live. The owner can only rename the token and transfer or renounce ownership. Rating: INFORMATIONAL notice,
    whose=operator, pattern PQ-19 signed-shortcut-lost. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and successful permit-ok establish a live signed path; approve remains available, matching PQ-19, and no duplicate is filed."
  claims: "e62327bab712499debac7b28226da3b27d99a5da5ba0c5080bb92c7b102f844e"
related: []
---

## What happens

forvm token holders approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The owner holds the whole supply in an account with an EIP-7702 delegation; it never used permit.

## Evidence

- [permit](https://etherscan.io/address/0x8848c0a1041c6cc4cec03074d9c6aab5db6b2787#code) recovers the signer with ECDSA and requires it to be the named holder; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

forvm is a standalone token with no proxy. permit (lines 159-192) checks the deadline, builds the EIP-712 digest with the holder's nonce, calls ecrecover and requires the result to be non-zero and equal to the named holder (line 188) before it sets the allowance. Under EIP-8151 ecrecover returns zero for a holder whose account has real code, so the require fails with 'Invalid signature' and that holder's permits revert. There is no ERC-1271 branch: a holder whose code answers ERC-1271 is refused. approve (lines 149-157) sets the caller's allowance with no signature; it requires the current allowance or the new amount to be zero, so changing a non-zero allowance takes two calls. The recovery calls the precompile with all remaining gas. The owner holds the whole supply, so no other account holds tokens a permit could approve. The owner can rename the token and transfer ownership; no function mints or moves other accounts' tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit refuses a holder whose code answers every call with the ERC-1271 magic value, and the runtime code holds no isValidSignature selector.
- Ruled out: a fixed gas amount on the recovery: the call to address 1 passes all remaining gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a closed signed path: no pause exists, and a permit a fresh key signed for its own address is accepted at the block.
- Ruled out: an implementation behind a proxy: the constructor mints the supply at this address and the owner holds it here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
