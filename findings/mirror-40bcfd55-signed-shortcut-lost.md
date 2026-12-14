---
id: mirror-40bcfd55-signed-shortcut-lost
format: 2
title: Mirror holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40bcfd55e5ddb30c60f18af39bf68279793a63ff'
  name: Mirror
  code: bytecode
  code_url: https://etherscan.io/address/0x40bcfd55e5ddb30c60f18af39bf68279793a63ff#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: code
  code: '0x40bcfd55e5ddb30c60f18af39bf68279793a63ff'
  is: contract
  bytes: 3020
  says: the address holds its own runtime code, so this code is what runs here
  for:
  - notes
- id: name
  call: '0x40bcfd55e5ddb30c60f18af39bf68279793a63ff'
  fn: name()(string)
  is: Mirror
  says: the token calls itself Mirror
  for:
  - name
  - what
- id: supply
  call: '0x40bcfd55e5ddb30c60f18af39bf68279793a63ff'
  fn: totalSupply()(uint256)
  is: '5000000000000000000000000'
  says: the supply at the block is 5,000,000 tokens
  for:
  - what
- id: holder-bal
  call: '0x40bcfd55e5ddb30c60f18af39bf68279793a63ff'
  fn: balanceOf(address)(uint256)
  args:
  - '0xecd1fd8e23b1cb9de083f5c1f4b1b343ab8f4bc0'
  is: '4999999999999999999999999'
  says: the deployer holds all of the supply but one unit
  for:
  - what
- id: nonce
  call: '0x40bcfd55e5ddb30c60f18af39bf68279793a63ff'
  fn: nonces(address)(uint256)
  args:
  - '0xecd1fd8e23b1cb9de083f5c1f4b1b343ab8f4bc0'
  is: '0'
  says: 'the deployer''s permit nonce is 0: it has never used permit'
  for:
  - what
- id: permit-fn
  selector: '0x40bcfd55e5ddb30c60f18af39bf68279793a63ff'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit entry
  for:
  - what
- id: approve-fn
  selector: '0x40bcfd55e5ddb30c60f18af39bf68279793a63ff'
  fn: approve(address,uint256)
  says: the code has a direct approve entry
  for:
  - what
- id: no-1271
  selector: '0x40bcfd55e5ddb30c60f18af39bf68279793a63ff'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - action
  - what
- id: no-1271-legacy
  selector: '0x40bcfd55e5ddb30c60f18af39bf68279793a63ff'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: permit-typehash
  bytecode: '0x40bcfd55e5ddb30c60f18af39bf68279793a63ff'
  has: 65bd72b646f277d97638eaf7964f718f6facdad913e297c544cc848647acaf9e
  says: the code carries the permit typehash its signatures are built over
  for:
  - evidence-1
  - what
- id: ecrecover-gas
  bytecode: '0x40bcfd55e5ddb30c60f18af39bf68279793a63ff'
  has: 60015afa
  says: the ecrecover call is given all remaining gas, not a fixed amount
  for:
  - what
- id: permit-ok
  call: '0x40bcfd55e5ddb30c60f18af39bf68279793a63ff'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 2000000000
  - 28
  - '0xf2ad56699ccc22d8a74114abd236fed8a9f2a1fc2a46b45e867c0c41349bd70e'
  - '0x001ce3de06eb686e539234d26e3eaaaca394ef3df69e93f5dbccf0a08194eede'
  is: 0x
  says: a valid permit signature for its owner is accepted at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x40bcfd55e5ddb30c60f18af39bf68279793a63ff'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000003'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 2000000000
  - 28
  - '0xf2ad56699ccc22d8a74114abd236fed8a9f2a1fc2a46b45e867c0c41349bd70e'
  - '0x001ce3de06eb686e539234d26e3eaaaca394ef3df69e93f5dbccf0a08194eede'
  reverts_with: '0xb41e6a67'
  says: 'the same signature under another owner reverts: the recovered address must be the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0x40bcfd55e5ddb30c60f18af39bf68279793a63ff'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: an account sets its own allowance by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-tx
  tx: '0xd4a2415553342c9fe43395f36200fd6ab31dc15e8fcbe7702c0559d2470ea69b'
  to: '0x40bcfd55e5ddb30c60f18af39bf68279793a63ff'
  ok: true
  says: the deployer's direct approve transaction to the token succeeded
  for:
  - evidence-2
- id: approve-log
  logs: '0x40bcfd55e5ddb30c60f18af39bf68279793a63ff'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 26229645
  to: 26229645
  topics:
  - '0x000000000000000000000000ecd1fd8e23b1cb9de083f5c1f4b1b343ab8f4bc0'
  count: 1
  says: that block holds one Approval by the deployer
  for:
  - evidence-2
- id: self-bal
  call: '0x40bcfd55e5ddb30c60f18af39bf68279793a63ff'
  fn: balanceOf(address)(uint256)
  args:
  - '0x40bcfd55e5ddb30c60f18af39bf68279793a63ff'
  is: '0'
  says: the token address holds none of its own token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-40bcfd55, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Mirror permit is ECDSA-only, direct approve open; the refuter agrees
    with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "27e7ae494085641a72437fc7e214d5869ff8b3f1cb6c692378dba06d63cf96d9"
related: []
---

## What happens

The Mirror token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. Permit is open at the block; its deployer, who holds almost all the supply, has never used it. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x40bcfd55e5ddb30c60f18af39bf68279793a63ff#code) accepts a signature from the holder named in the call; the same signature under another owner reverts.
- The deployer set an allowance with [a direct approve call](https://etherscan.io/tx/0xd4a2415553342c9fe43395f36200fd6ab31dc15e8fcbe7702c0559d2470ea69b), no signature needed.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) reads owner, spender, value, deadline, v, r, s and reverts with 0xb41e6a67 when the deadline is past. It reads nonces[owner] (slot 2) and increments it, hashes the typehash constant 0x65bd72b6... with owner, spender, value, nonce and deadline, prefixes 0x1901 and the domain separator (name Mirror, chain id, this address), and calls the 0x01 precompile with all remaining gas. The recovered address must be nonzero and equal the owner, else the same 0xb41e6a67 revert; on a match it writes allowance[owner][spender] and emits Approval. approve (0x095ea7b3) writes the caller's own allowance with no signature and no other check. Neither isValidSignature selector is in the code, so a holder whose account takes real code is never asked another way. The code's other two STATICCALLs go to a fixed external contract (0x3d73a41fa4907556c53fadec267e238514c44d7a, selector 0x45275821) from transfer and transferFrom only, which must return true or the transfer reverts with 'MIRROR: held'; permit and approve do not call it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder whose account takes real code: neither isValidSignature selector is in the code, and the one recovery is the ecrecover precompile.
- Ruled out: a direct call for the same act: approve(address,uint256) is present, a call from an account returns true at the block, and the deployer used it in a real transaction.
- Ruled out: the signed path closed: a permit signed by an account with no code, on nonce 0, is accepted at the block; only the deadline is checked besides the signature.
- Ruled out: a fixed gas amount: the ecrecover call is given all remaining gas (PUSH1 1, GAS, STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a proxy or an address not in use: the address holds 3,020 bytes of its own code with no delegatecall; it was created at block 26,229,298 and the deployer approved, added liquidity and swapped within 700 blocks; the deployer's permit nonce is 0.
- Ruled out: holdings: the token address holds none of its own token at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
