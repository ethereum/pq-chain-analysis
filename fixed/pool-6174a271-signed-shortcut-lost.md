---
id: pool-6174a271-signed-shortcut-lost
format: 2
title: MPLohyUSDC1 holders whose accounts take real code lose permit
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
  address: '0x6174a27160f4d7885db4ffed1c0b5fbd66c87f3a'
  name: Pool
  code: verified
  code_url: https://etherscan.io/address/0x6174a27160f4d7885db4ffed1c0b5fbd66c87f3a#code
  copies: 20
  family: 956de3faef86e1921d332291583ec9ad
  upgradeable: 'no'
value:
  usd: 1281
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x6174a27160f4d7885db4ffed1c0b5fbd66c87f3a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6174a27160f4d7885db4ffed1c0b5fbd66c87f3a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x6174a27160f4d7885db4ffed1c0b5fbd66c87f3a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x6174a27160f4d7885db4ffed1c0b5fbd66c87f3a'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x6174a27160f4d7885db4ffed1c0b5fbd66c87f3a'
  file: modules/erc20/contracts/ERC20.sol
  line: 96
  has: address recoveredAddress = ecrecover(digest, v_, r_, s_);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6174a27160f4d7885db4ffed1c0b5fbd66c87f3a'
  file: modules/erc20/contracts/ERC20.sol
  line: 98
  has: require(recoveredAddress == owner_ && owner_ != address(0), "ERC20:P:INVALID_SIGNATURE");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x6174a27160f4d7885db4ffed1c0b5fbd66c87f3a'
  file: modules/erc20/contracts/ERC20.sol
  line: 60
  has: function approve(
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply
  call: '0x6174a27160f4d7885db4ffed1c0b5fbd66c87f3a'
  fn: totalSupply()(uint256)
  is: 1053702792
  says: the token has a supply at the block
  for:
  - what
- id: supply-early
  call: '0x6174a27160f4d7885db4ffed1c0b5fbd66c87f3a'
  fn: totalSupply()(uint256)
  is: 1053702792
  at: 26000000
  says: the same supply at block 26,000,000
  for:
  - what
- id: symbol
  call: '0x6174a27160f4d7885db4ffed1c0b5fbd66c87f3a'
  fn: symbol()(string)
  is: MPLohyUSDC1
  says: the token's symbol is MPLohyUSDC1
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner match (ERC20.sol:96,98) beside direct approve (line 60); no ERC-1271 path in source or bytecode."
  claims: "de8d0d236302855d71310106580093a6ba860e14844b89f70342c396e90d4a97"
related: []
---

## What happens

The MPLohyUSDC1 token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. Its supply has not moved since block 26,000,000. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6174a27160f4d7885db4ffed1c0b5fbd66c87f3a#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x6174a27160f4d7885db4ffed1c0b5fbd66c87f3a#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (modules/erc20/contracts/ERC20.sol, line 75) recovers the signer on line 96; the recovered address must equal the holder (line 98) before the allowance is set. approve (line 60) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code.
- Ruled out: a retired copy: totalSupply() is non-zero at the block and the contract holds a token balance.
- Ruled out: other copies of this code (20 in all) are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
