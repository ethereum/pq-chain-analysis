---
id: contract-6cc71679-signed-shortcut-lost
format: 2
title: FLY/WETH pool liquidity holders with real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6cc71679da2a58586ea0b71b25c26334f9c50cea'
  code: bytecode
  code_url: https://etherscan.io/address/0x6cc71679da2a58586ea0b71b25c26334f9c50cea#code
  copies: 2
  family: 5a455dac02945360e02470aef4237b13
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity holders that permit stops once their account takes real code; a direct approve call keeps
  working.
evidence_level: bytecode
checks:
- id: name
  call: '0x6cc71679da2a58586ea0b71b25c26334f9c50cea'
  fn: name()(string)
  is: Solidly V2 Memecore - FLY/WETH
  says: the pool's name
  for:
  - what
- id: permit-fn
  selector: '0x6cc71679da2a58586ea0b71b25c26334f9c50cea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: typehash
  call: '0x6cc71679da2a58586ea0b71b25c26334f9c50cea'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: permit uses the EIP-2612 permit typehash
  for:
  - what
- id: compare
  bytecode: '0x6cc71679da2a58586ea0b71b25c26334f9c50cea'
  has: 5afa15801561364b573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906136815750896001600160a01b0316816001600160a01b0316145b6136b25760405162461bcd60e51b8152602060048201526002602482015261495360f0
  says: the ecrecover call forwards all gas, and the recovered address must be nonzero and equal the owner argument,
    else revert IS
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wrong-sig
  call: '0x6cc71679da2a58586ea0b71b25c26334f9c50cea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x238f1c0af2f853ab392355516c3b8a0db5b959e5'
  - '0x6354e7E1AAA3608CB41f218aC9D5f57E91C0BeE5'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x10e2381bea64cdd9a3ee436bcc90d9e3e9937cf9d36c56fb33cbd8bb80588262'
  - '0x57b572b37e463b55bcf476cfc1cada87ea2e688bcd257ca7d6051120b566b5b6'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000024953000000000000000000000000000000000000000000000000000000000000'
  says: a signature that does not recover the holder is refused
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x6cc71679da2a58586ea0b71b25c26334f9c50cea'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6cc71679da2a58586ea0b71b25c26334f9c50cea'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x6cc71679da2a58586ea0b71b25c26334f9c50cea'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x6cc71679da2a58586ea0b71b25c26334f9c50cea'
  fn: approve(address,uint256)(bool)
  args:
  - '0x6354e7E1AAA3608CB41f218aC9D5f57E91C0BeE5'
  - 1
  from: '0x238f1c0af2f853ab392355516c3b8a0db5b959e5'
  is: true
  says: a holder's direct approve succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
- id: nonce-used
  call: '0x6cc71679da2a58586ea0b71b25c26334f9c50cea'
  fn: nonces(address)(uint256)
  args:
  - '0x238f1c0af2f853ab392355516c3b8a0db5b959e5'
  is: 2
  says: one holder has used permit twice
  for:
  - notes
- id: supply
  call: '0x6cc71679da2a58586ea0b71b25c26334f9c50cea'
  fn: totalSupply()(uint256)
  is: 1000
  says: the pool has 1,000 liquidity tokens
  for:
  - what
- id: zero-holds
  call: '0x6cc71679da2a58586ea0b71b25c26334f9c50cea'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: all of them sit at the zero address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6cc71679, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Solidly V2 Memecore FLY/WETH pool (unverified code): permit recovers with ecrecover and requires
    the owner, no ERC-1271 path; approve does the same act by a direct call, so PQ-19, re-rated from the old LOW
    to INFORMATIONAL. No LP holders now (the 1,000 minimum sits at the zero address); permit was used before. The
    refuter agreed. A candidate: unverified code.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode permit (0xd505accf) requires ecrecover == owner, else IS, with no 1271 selector; direct approve succeeds for the holder; supply 1,000 all at zero address, per node checks."
  claims: "d30242aafcafb780b38f5d1572877898cc76babc656c83de4a0e1c0ad0cfc0f5"
related: []
---

## What happens

This Solidly V2 Memecore FLY/WETH pool lets a liquidity holder approve a spender by an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. All 1,000 of its liquidity tokens sit at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x6cc71679da2a58586ea0b71b25c26334f9c50cea#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x6cc71679da2a58586ea0b71b25c26334f9c50cea#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Unverified code. permit (selector 0xd505accf, EIP-2612 typehash) builds the EIP-712 digest with the holder's nonce, calls the ecrecover precompile with all remaining gas (GAS; STATICCALL at 0x363b), then requires the recovered address to be nonzero and equal to the owner argument, else reverts with "IS" (bytes 0x3639-0x36a4). approve(address,uint256) sets the caller's allowance directly. Under EIP-8151 the recovery returns no address for an owner whose account has real code, so permit reverts for it; a delegated account still recovers. The holder 0x238f1c0a... used permit twice (nonce 2).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, no constant.
- Ruled out: another signed function: the code has one call to the ecrecover precompile (the scanner's count, and the only STATICCALL to address 1 in the disassembly).
- Ruled out: a closed path: anyone can add liquidity and receive new tokens, so the state that nobody holds liquidity tokens is not permanent; not checked by a call.
- Ruled out: the other copy of this code family, 0x15d48f4181f0dc86943a9d2db7cb702fe0d6b6f8 (FLOCKA/WETH pool, total supply about 16,585 tokens), is in use and is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
