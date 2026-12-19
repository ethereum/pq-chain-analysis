---
id: tokenx-d0717e52-signed-shortcut-lost
format: 2
title: TKX holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0717e5234260b394bbc75406afaf8b8fc0679ea'
  name: TokenX
  code: verified
  code_url: https://etherscan.io/address/0xd0717e5234260b394bbc75406afaf8b8fc0679ea#code
  copies: 1
  upgradeable: 'no'
  admin: '0x45435e93adc676a00fb9cb9be5e6840b0cd43c33'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xd0717e5234260b394bbc75406afaf8b8fc0679ea'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd0717e5234260b394bbc75406afaf8b8fc0679ea'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xd0717e5234260b394bbc75406afaf8b8fc0679ea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xd0717e5234260b394bbc75406afaf8b8fc0679ea'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xd0717e5234260b394bbc75406afaf8b8fc0679ea'
  file: TokenX.sol
  line: 4061
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xd0717e5234260b394bbc75406afaf8b8fc0679ea'
  file: TokenX.sol
  line: 4087
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xd0717e5234260b394bbc75406afaf8b8fc0679ea'
  file: TokenX.sol
  line: 3858
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: approve-sets
  source: '0xd0717e5234260b394bbc75406afaf8b8fc0679ea'
  file: TokenX.sol
  line: 3885
  has: '_allowances[owner][spender] = amount;'
  says: the token's own approve sets the caller's allowance where permit sets it
  for:
  - action
  - evidence-2
  - notes
- id: match
  source: '0xd0717e5234260b394bbc75406afaf8b8fc0679ea'
  file: TokenX.sol
  line: 4088
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xd0717e5234260b394bbc75406afaf8b8fc0679ea'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xd0717e5234260b394bbc75406afaf8b8fc0679ea'
  fn: symbol()(string)
  is: TKX
  says: the token's symbol is TKX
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
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TokenX does not inherit the ERC20 at TokenX.sol:528; its own approve (line 3858) calls _approve, which writes _allowances (line 3885), as permit does (line 4092)"
  claims: "bcb0015efce86f1af7e8c56c7f21becf296252bc81f8001dcdc3c4fdd36be0de"
related: []
---

## What happens

The TKX token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd0717e5234260b394bbc75406afaf8b8fc0679ea#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xd0717e5234260b394bbc75406afaf8b8fc0679ea#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (TokenX.sol, line 4061) builds its digest and recovers the signer on line 4087; the recovered address must equal the holder (line 4088) before the allowance is set. approve (TokenX.sol, line 3858), the token's own approve, sets the caller's allowance on line 3885, the allowance permit sets. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 10,000,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: second reading: approve now cites the function that runs at this address, not another body of it in the source.
