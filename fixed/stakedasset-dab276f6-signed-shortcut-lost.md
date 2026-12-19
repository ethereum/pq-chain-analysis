---
id: stakedasset-dab276f6-signed-shortcut-lost
format: 2
title: stBRL holders whose accounts take real code lose permit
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
  address: '0xdab276f6e19ccc54ca5aaa2645a94087ca776a3f'
  name: StakedAsset
  code: verified
  code_url: https://etherscan.io/address/0xdfa7138da1941402f467d6f9129a5f1e2fdbefea#code
  proxy_of: '0xdfa7138da1941402f467d6f9129a5f1e2fdbefea'
  copies: 12
  family: 4f4c4d6e705a8edfab05300a5188041c
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0xdab276f6e19ccc54ca5aaa2645a94087ca776a3f'
  fn: symbol()(string)
  is: stBRL
  says: the token's symbol is stBRL
  for:
  - what
- id: supply
  call: '0xdab276f6e19ccc54ca5aaa2645a94087ca776a3f'
  fn: totalSupply()(uint256)
  is: '1544538174805453430044693'
  says: the token has a supply at this address
  for:
  - what
- id: supply-before
  call: '0xdab276f6e19ccc54ca5aaa2645a94087ca776a3f'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '6234140634046360290320875'
  says: 'the supply was different at block 26,000,000: the token moved since, so it is in use'
  for:
  - what
- id: no-1271
  bytecode: '0xdfa7138da1941402f467d6f9129a5f1e2fdbefea'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdfa7138da1941402f467d6f9129a5f1e2fdbefea'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xdfa7138da1941402f467d6f9129a5f1e2fdbefea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xdfa7138da1941402f467d6f9129a5f1e2fdbefea'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xdfa7138da1941402f467d6f9129a5f1e2fdbefea'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xdfa7138da1941402f467d6f9129a5f1e2fdbefea'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0xdfa7138da1941402f467d6f9129a5f1e2fdbefea'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  line: 120
  has: function approve(address spender, uint256 value)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover (ERC20PermitUpgradeable.sol:64), requires signer == owner (line 65), has no 1271 path; direct approve remains, matching PQ-19."
  claims: "dfb985df265d6e05acc47aceeff0179b4261daea985ff5d8abd7ef0e67ce91e6"
related: []
---

## What happens

The stBRL token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xdfa7138da1941402f467d6f9129a5f1e2fdbefea#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xdfa7138da1941402f467d6f9129a5f1e2fdbefea#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, line 47) builds its digest and recovers the signer on line 64; the recovered address must equal the holder (line 65) before the allowance is set. approve (ERC20.sol, line 120) sets the caller's own allowance. Neither isValidSignature selector is in the implementation code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers. This address is a proxy to a different implementation than the parent card's, with the same permit source.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code and permit has no such branch.
- Ruled out: an unused copy: the supply is nonzero here and fell between blocks 26,000,000 and 26,438,999.
- Ruled out: an owner shortcut: owner() does not answer here; the proxy is upgradeable through its EIP-1967 slot, admin not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
