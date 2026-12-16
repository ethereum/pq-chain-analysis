---
id: lextoken-daa79260-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdaa79260e7dcbee9c581b2a1f18dff64902853ae'
  name: LexToken
  code: verified
  code_url: https://etherscan.io/address/0x7c830859d184b1682e5ab7f309c7835214a1d17e#code
  proxy_of: '0x7c830859d184b1682e5ab7f309c7835214a1d17e'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: clone-code
  code: '0xdaa79260e7dcbee9c581b2a1f18dff64902853ae'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of code, the size of an EIP-1167 clone
  for:
  - what
- id: clone-target
  bytecode: '0xdaa79260e7dcbee9c581b2a1f18dff64902853ae'
  has: 363d3d373d3d3d363d737c830859d184b1682e5ab7f309c7835214a1d17e5af4
  says: the clone delegates every call to the LexToken template 0x7c830859
  for:
  - what
- id: no-1271
  bytecode: '0x7c830859d184b1682e5ab7f309c7835214a1d17e'
  has: 1626ba7e
  absent: true
  says: the template code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7c830859d184b1682e5ab7f309c7835214a1d17e'
  has: 20c13b0b
  absent: true
  says: the template code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x7c830859d184b1682e5ab7f309c7835214a1d17e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the template code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x7c830859d184b1682e5ab7f309c7835214a1d17e'
  fn: approve(address,uint256)
  says: the template code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x7c830859d184b1682e5ab7f309c7835214a1d17e'
  file: LexToken.sol
  line: 164
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7c830859d184b1682e5ab7f309c7835214a1d17e'
  file: LexToken.sol
  line: 165
  has: require(signer != address(0) && signer == owner, "!signer");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x7c830859d184b1682e5ab7f309c7835214a1d17e'
  file: LexToken.sol
  lines:
  - 133
  - 134
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0xdaa79260e7dcbee9c581b2a1f18dff64902853ae'
  fn: totalSupply()(uint256)
  is: 1001
  says: the clone has a supply of 1,001
  for:
  - what
- id: manager
  call: '0xdaa79260e7dcbee9c581b2a1f18dff64902853ae'
  fn: manager()(address)
  is: '0x1c0aa8ccd568d90d61659f060d1bfb1e6f855a20'
  says: the clone was initialized with a manager
  for:
  - notes
- id: transferable
  call: '0xdaa79260e7dcbee9c581b2a1f18dff64902853ae'
  fn: transferable()(bool)
  is: true
  says: transfers are on, so an allowance can be spent
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-daa79260, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: LexToken clone (1,001 tokens, in use) of template 0x7c830859: permit accepts only a signature
    recovering to the holder, no ERC-1271 (LexToken.sol 164-165); approve stays open (133-134). PQ-19 INFORMATIONAL.
    Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the clone delegates to LexToken 0x7c830859, whose permit requires ecrecover == holder (lines 164-165) and approve is direct; supply 1,001"
  claims: "53178ba9199e8520297ba17f58434479923cd4a7b8f952585f4dd0c14e7ce417"
related: []
---

## What happens

This token, a minimal clone of the LexToken code with a supply of 1,001, lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x7c830859d184b1682e5ab7f309c7835214a1d17e#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x7c830859d184b1682e5ab7f309c7835214a1d17e#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone that delegates every call to the LexToken template 0x7c830859, with its own storage. permit (LexToken.sol, lines 151-167) requires block.timestamp <= deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ecrecover (line 164) and requires it to be non-zero and equal to the holder (line 165), then calls _approve, which also requires the old allowance to be zero or the new value zero (line 128). No pause or role guards permit. approve (lines 133-136) sets the caller's own allowance through the same _approve. Neither isValidSignature selector is in the template's code. Under EIP-8151 the recovery returns nothing for an account with real code, so its permits are refused; a delegated account still recovers. At the block transferable() is true, so transferFrom can spend an allowance; the manager and resolver are both 0x1c0aa8cc (an EIP-7702-delegated account) and the clone holds 900 of its own tokens for sale.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the template code, and permit (lines 151-167) has no such branch.
- Ruled out: a closed path: permit has no pause or role guard, only the deadline the signer chooses; transferable() is true at the block, so an allowance can be spent.
- Ruled out: an unused clone: totalSupply() is 1,001 and manager() is set at the block.
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas; nothing fails with nobody migrating.
- Ruled out: another signed function: permit is the only function in the source that recovers a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
