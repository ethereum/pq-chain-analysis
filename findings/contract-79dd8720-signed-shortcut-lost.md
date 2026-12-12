---
id: contract-79dd8720-signed-shortcut-lost
format: 2
title: Nemeta token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Permit stops working for a holder whose account takes real code; approve from the account still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79dd87200a79a6eec9cc2c8a1841e82cda887691'
  code: bytecode
  code_url: https://etherscan.io/address/0x79dd87200a79a6eec9cc2c8a1841e82cda887691#code
  copies: 3
  family: 8b6be6450c56e3712e546b966609d4e3
  upgradeable: 'no'
  admin: '0x7a9c0ecd47ef6be9f8e521f4eaed69effb30917d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve from their own account, not permit, once it takes real code; an EIP-7702 delegation
  keeps permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x79dd87200a79a6eec9cc2c8a1841e82cda887691'
  fn: name()(string)
  is: Nemeta
  says: the token is named Nemeta
  for:
  - what
- id: typehash
  bytecode: '0x79dd87200a79a6eec9cc2c8a1841e82cda887691'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0x79dd87200a79a6eec9cc2c8a1841e82cda887691'
  has: 494e56414c49445f5349474e4552
  says: the code holds the INVALID_SIGNER revert reason
  for:
  - evidence-1
- id: no1271
  selector: '0x79dd87200a79a6eec9cc2c8a1841e82cda887691'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - justification
  - what
- id: permit-ok
  call: '0x79dd87200a79a6eec9cc2c8a1841e82cda887691'
  data: '0xd505accf00000000000000000000000056f52624f2c197918d8b5a9c5f882d5cf4b8df46000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cc814a3320b8de643db5089288502bc04aea9d289844907c3052354a6aed8226d78346ba3e17ee80a47e26412842dd3c5b09a1e9a61a2f43b7eb92d0d49dab6a2'
  is: ''
  says: a permit signed with ECDSA by a fresh key without code succeeds
  for:
  - action
  - justification
  - what
- id: permit-bad
  call: '0x79dd87200a79a6eec9cc2c8a1841e82cda887691'
  data: '0xd505accf0000000000000000000000007a9c0ecd47ef6be9f8e521f4eaed69effb30917d000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cc814a3320b8de643db5089288502bc04aea9d289844907c3052354a6aed8226d78346ba3e17ee80a47e26412842dd3c5b09a1e9a61a2f43b7eb92d0d49dab6a2'
  reverts_with: INVALID_SIGNER
  says: 'the same signature for another owner reverts INVALID_SIGNER: the recovered address must be the owner'
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x79dd87200a79a6eec9cc2c8a1841e82cda887691'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x7a9c0ecd47ef6be9f8e521f4eaed69effb30917d'
  is: true
  says: a holder's direct approve call sets an allowance without a signature
  for:
  - action
  - justification
  - what
- id: pair
  call: '0x79dd87200a79a6eec9cc2c8a1841e82cda887691'
  fn: pair()(address)
  is: '0xCD6EE3341839a62CF4d68C755188961d966DD7AE'
  says: the token's Uniswap pair
  for:
  - what
- id: pool-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcd6ee3341839a62cf4d68c755188961d966dd7ae'
  is: 70128
  says: the pair holds 70,128 wei of WETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-79dd8720, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL candidate on bytecode: Nemeta NMT permit is ECDSA only, approve remains
    (shown from a contract caller); refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Nemeta token holders whose accounts take real code lose permit: all 9 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers this issu"
  claims: "019f854c472cb3c655f2318ce1723b6b82ce04cb0cc036c5550e6df1dc1a311b"
related: []
---

## What happens

The Nemeta (NMT) token accepts a holder's ECDSA-signed permit to set an allowance, and has no ERC-1271 check. A holder whose account takes real code can no longer use permit; approve from that account still works. Its Uniswap pair holds 70,128 wei of WETH.

## Evidence

- [The code](https://etherscan.io/address/0x79dd87200a79a6eec9cc2c8a1841e82cda887691#code) hashes the EIP-2612 Permit type and reverts with INVALID_SIGNER unless the recovered address is the owner.
- [The code](https://etherscan.io/address/0x79dd87200a79a6eec9cc2c8a1841e82cda887691#code) has no ERC-1271 isValidSignature selector, so a holder with real code cannot sign another way.

## Reviewer notes

### Mechanism

Unverified code; judged from the bytecode and from calls. permit (0xd505accf) checks the deadline (PERMIT_DEADLINE_EXPIRED), builds the EIP-712 digest from the EIP-2612 Permit typehash, the owner's nonce and the domain separator, calls the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x17b5), and requires the result to be non-zero and equal to the owner argument, else INVALID_SIGNER. It then writes allowance[owner][spender]. A permit signed by a fresh key with no code succeeds in eth_call at the block; the same signature with another owner reverts INVALID_SIGNER. Under EIP-8151 ecrecover returns nothing for an owner with real code, so its permit reverts. approve (0x095ea7b3) from the owner itself sets the same allowance with no signature; an eth_call from the deployer returns true. No pause, trading flag or blacklist was found on the permit path itself; the path is live.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS then STATICCALL), so nothing fails with nobody migrating; the family has no replays.
- Ruled out: a closed path: a valid permit succeeds in eth_call at the block, so the path is live and needs no reopening.
- Ruled out: the two other addresses running this code are not examined here; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
