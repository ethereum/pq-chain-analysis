---
id: yfone-5f2de159-signed-shortcut-lost
format: 2
title: YET holders whose accounts take real code lose permit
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
  address: '0x5f2de1593e7e297c56dfb10d60e356a937dc4939'
  name: YFONE
  code: verified
  code_url: https://etherscan.io/address/0x5f2de1593e7e297c56dfb10d60e356a937dc4939#code
  copies: 4
  family: 80d87ffa09ee8135c0566a5ef0a1cbdb
  upgradeable: 'no'
  admin: '0x3eea736fc9a10663a090e3dee22105af095e62a1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x5f2de1593e7e297c56dfb10d60e356a937dc4939'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5f2de1593e7e297c56dfb10d60e356a937dc4939'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x5f2de1593e7e297c56dfb10d60e356a937dc4939'
  fn: permit(address,address,uint256,uint256,bool,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x5f2de1593e7e297c56dfb10d60e356a937dc4939'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x5f2de1593e7e297c56dfb10d60e356a937dc4939'
  file: YFONE.sol
  line: 112
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x5f2de1593e7e297c56dfb10d60e356a937dc4939'
  file: YFONE.sol
  line: 128
  has: require(holder == ecrecover(digest, v, r, s), "invalid-permit");
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x5f2de1593e7e297c56dfb10d60e356a937dc4939'
  file: YFONE.sol
  line: 97
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply
  call: '0x5f2de1593e7e297c56dfb10d60e356a937dc4939'
  fn: totalSupply()(uint256)
  is: 800080000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x5f2de1593e7e297c56dfb10d60e356a937dc4939'
  fn: symbol()(string)
  is: YET
  says: the token's symbol is YET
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: permit (YFONE.sol:128) requires holder == ecrecover with no ERC-1271 path, and approve (line 97) sets the caller's allowance directly, so this is PQ-19."
  claims: "dbad8c7211c60d6d73ad4c489ef15f132bf59085901359cb58f77054d027572b"
related: []
---

## What happens

The YET token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x5f2de1593e7e297c56dfb10d60e356a937dc4939#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x5f2de1593e7e297c56dfb10d60e356a937dc4939#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (YFONE.sol, line 112) builds its digest and recovers the signer on line 128; the recovered address must equal the holder (line 128) before the allowance is set. approve (YFONE.sol, line 97) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 800,080,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
