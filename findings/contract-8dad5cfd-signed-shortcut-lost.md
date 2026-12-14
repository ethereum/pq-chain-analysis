---
id: contract-8dad5cfd-signed-shortcut-lost
format: 2
title: test (TEST) token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed permit, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  code: bytecode
  code_url: https://etherscan.io/address/0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4b11688c5c8337deabfddd37328962b97b8bd04e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly before moving, since their permit signatures
  stop working.
evidence_level: bytecode
checks:
- id: name
  call: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  fn: name()(string)
  is: test
  says: the token calls itself test
  for:
  - what
- id: symbol
  call: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  fn: symbol()(string)
  is: TEST
  says: the token's symbol is TEST
  for:
  - notes
- id: permit-sel
  selector: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - action
  - justification
  - what
- id: approve-sel
  selector: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - evidence-3
- id: no-1271
  selector: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - action
  - justification
  - what
- id: no-1271-legacy
  selector: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: ec-call
  bytecode: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  has: 60208060808960015afa
  says: permit calls the ecrecover precompile at 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: owner-eq
  bytecode: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  has: 90853d5103610fc957
  says: the recovered address is compared with the owner argument and a mismatch jumps to the revert
  for:
  - evidence-1
  - justification
  - what
- id: err-sel
  bytecode: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  has: 63ddafbaef
  says: the code carries the InvalidPermit error selector
  for:
  - evidence-1
- id: deadline
  bytecode: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  has: 804211610fd657
  says: permit compares the deadline with the block time and jumps to the PermitExpired revert
  for:
  - notes
- id: typehash
  bytecode: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit signs the EIP-2612 Permit typehash
  for:
  - evidence-2
- id: domain
  call: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x293031d0b8ad2c0e2f683e0aa612afcb03526d94e3182916a83e40acc7b0684b'
  says: the domain separator the accepted signature was built over
  for:
  - evidence-2
- id: nonce
  call: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  fn: nonces(address)(uint256)
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0'
  says: the owner's nonce is 0, the one the accepted permit used
  for:
  - evidence-2
- id: permit-ok
  call: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000006b49d200000000000000000000000000000000000000000000000000000000000000001c1e0b42229e0840c3740504249c3abfe0786788b2499245d7ea360677ae97185f6fbd6d9af83668a87fcf46b988dac688d5cbb391444b95611dced18bf23ad02e'
  is: ''
  says: a permit signed by the named owner is accepted at the block
  for:
  - evidence-2
  - what
- id: permit-wrong-owner
  call: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  data: '0xd505accf000000000000000000000000222222222222222222222222222222222222222200000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000006b49d200000000000000000000000000000000000000000000000000000000000000001c1e0b42229e0840c3740504249c3abfe0786788b2499245d7ea360677ae97185f6fbd6d9af83668a87fcf46b988dac688d5cbb391444b95611dced18bf23ad02e'
  reverts_with: '0xddafbaef'
  says: the same signature under another owner reverts with InvalidPermit
  for:
  - evidence-2
- id: approve-direct
  call: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '12345'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: a holder approves the same spender by a direct call, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: code
  code: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  is: contract
  bytes: 23854
  says: the address runs 23,854 bytes of its own code
  for:
  - notes
- id: impl-slot
  storage: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: owner
  call: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  fn: owner()(address)
  is: '0x4b11688c5c8337deabfddd37328962b97b8bd04e'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0x4b11688c5c8337deabfddd37328962b97b8bd04e'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: owner-bal
  call: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4b11688c5c8337deabfddd37328962b97b8bd04e'
  is: '1812313637387625475135'
  says: the owner holds 1,812.313637387625475135 TEST
  for:
  - notes
- id: self-bal
  call: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  is: '213'
  says: the token holds 213 wei of itself
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  is: '198999999999999'
  says: the token holds 0.000198999999999999 ETH
  for:
  - notes
- id: delegation
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f999cabf3d720fcdb0a7214ca070b458d113e423/studies/eip-8151-impact/README.md#L26-L28
  says: the change still recovers an account that holds an EIP-7702 delegation
  for:
  - what
- id: permit2
  bytecode: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  has: 6e22d473030f116ddee9f6b43ac78ba3
  says: the code compares a spender with the Permit2 address
  for:
  - notes
- id: permit2-max
  call: '0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040'
  fn: allowance(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x000000000022D473030F116dDEE9F6B43aC78BA3'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: Permit2 holds an unlimited allowance from any owner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8dad5cfd, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Solady-style test token (TEST): permit accepts only ECDSA, no ERC-1271; a holder whose
    account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; live. Refuter agreed;
    after verification a check of Permit2''s unlimited allowance was added.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok accepts a valid ECDSA permit at the block, no-1271 shows no ERC-1271 path, and approve-direct returns true: a live signed shortcut beside a direct approve"
  claims: "6f39f1ecaed5045ec34eaf7bc4a756160d8db9a5a40c77b74758afb3e5748cba"
related: []
---

## What happens

test (TEST) is an unverified ERC-20 whose permit sets an allowance for the owner an ECDSA signature recovers, with no ERC-1271 path. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation still signs. It is live: a valid permit is accepted at the block.

## Evidence

- [The code](https://etherscan.io/address/0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040#code) is unverified; permit recovers the signer with the ecrecover precompile and requires it to be the owner named in the call.
- [The code](https://etherscan.io/address/0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040#code) accepts a valid permit at the block and reverts with InvalidPermit when another owner is named.
- [The code](https://etherscan.io/address/0x8dad5cfdc2df2f5311e21e4dbb988dbbd5154040#code) lets a holder approve a spender by a direct call, with no signature.

## Reviewer notes

### Mechanism

The code is unverified (23,854 bytes). Selector 0xd505accf enters permit. It reverts unless the deadline is later than the block time (PermitExpired), reads the owner's nonce, builds the EIP-712 digest over the Permit typehash 0x6e71edae... and the domain separator, and calls the precompile at 0x01 with all remaining gas (PUSH1 1, GAS, STATICCALL at byte 3,969). It reverts with InvalidPermit (0xddafbaef) unless the returned address equals the owner argument, then stores the nonce plus one and the allowance and emits Approval. A spender equal to the Permit2 address is held to an unlimited value.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a holder with real code: neither isValidSignature selector is in the runtime code, and permit compares only the recovered address with the owner argument.
- Ruled out: A fixed gas amount: the precompile gets all remaining gas (GAS then STATICCALL), so nothing fails on activation with nobody migrating.
- Ruled out: A closed or dormant path: a permit signed for an owner is accepted at the block, and the deadline check is the only time guard.
- Ruled out: A missing direct path: approve from a holder's address returns true at the block.
- Ruled out: A proxy: the address runs 23,854 bytes of its own code and the EIP-1967 implementation slot is empty.
- Ruled out: Who relies on it: the owner, an account without code, holds 1,812.313637387625475135 TEST at the block.
- Ruled out: Holdings: it holds 0.000198999999999999 ETH and 213 wei of its own token at the block; value.usd is 0, so whose stays empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
