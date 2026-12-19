---
id: yoshi-ed7ec6ce-signed-shortcut-lost
format: 2
title: YOSHI holders whose accounts take real code lose permit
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
  address: '0xed7ec6ce16213d908fb1ae3276cc57aec7f0c06e'
  name: Yoshi
  code: verified
  code_url: https://etherscan.io/address/0xed7ec6ce16213d908fb1ae3276cc57aec7f0c06e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0d7e6911b390d0e83a9ba3b3a1bf2cd66ed21514'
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
  bytecode: '0xed7ec6ce16213d908fb1ae3276cc57aec7f0c06e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xed7ec6ce16213d908fb1ae3276cc57aec7f0c06e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xed7ec6ce16213d908fb1ae3276cc57aec7f0c06e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xed7ec6ce16213d908fb1ae3276cc57aec7f0c06e'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xed7ec6ce16213d908fb1ae3276cc57aec7f0c06e'
  file: contracts/Yoshi.sol
  line: 433
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xed7ec6ce16213d908fb1ae3276cc57aec7f0c06e'
  file: contracts/Yoshi.sol
  line: 462
  has: require(owner_ == ecrecover(digest, v, r, s), "YOSHI/invalid-permit");
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xed7ec6ce16213d908fb1ae3276cc57aec7f0c06e'
  file: contracts/Yoshi.sol
  line: 396
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: approve-sets
  source: '0xed7ec6ce16213d908fb1ae3276cc57aec7f0c06e'
  file: contracts/Yoshi.sol
  line: 401
  has: '_allowedFragments[_msgSender()][spender] = value;'
  says: the token's own approve sets the caller's allowance where permit sets it
  for:
  - action
  - evidence-2
  - notes
- id: supply
  call: '0xed7ec6ce16213d908fb1ae3276cc57aec7f0c06e'
  fn: totalSupply()(uint256)
  is: 3324324324357000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xed7ec6ce16213d908fb1ae3276cc57aec7f0c06e'
  fn: symbol()(string)
  is: YOSHI
  says: the token's symbol is YOSHI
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
  note: "tools/verify_card.py, another model, from --prepare: Yoshi.approve (contracts/Yoshi.sol:396) overrides ERC20.approve and writes _allowedFragments (line 401), which permit writes (line 463)"
  claims: "6429ddee63206448e61b1a1a788d6568e3f600c768d36b94b9ad74431acd3ec7"
related: []
---

## What happens

The YOSHI token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xed7ec6ce16213d908fb1ae3276cc57aec7f0c06e#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xed7ec6ce16213d908fb1ae3276cc57aec7f0c06e#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/Yoshi.sol, line 433) builds its digest and recovers the signer on line 462; the recovered address must equal the holder (line 462) before the allowance is set. approve (contracts/Yoshi.sol, line 396), the token's own approve, sets the caller's allowance on line 401, the allowance permit sets. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 3,324,324,324,357,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: second reading: approve now cites the function that runs at this address, not another body of it in the source.
