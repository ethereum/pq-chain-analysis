---
id: superraretokenv2-ba5bde66-signed-shortcut-lost
format: 2
title: RARE holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba5bde662c17e2adff1075610382b9b691296350'
  name: SuperRareTokenV2
  code: verified
  code_url: https://etherscan.io/address/0xadb8b99ba0e4ff78061eee2ca6a4a182db844937#code
  proxy_of: '0xadb8b99ba0e4ff78061eee2ca6a4a182db844937'
  copies: 1
  upgradeable: 'yes'
  admin: '0x714c85f8de8632fac4042c06b95329b9e78aedb5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xba5bde662c17e2adff1075610382b9b691296350'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000adb8b99ba0e4ff78061eee2ca6a4a182db844937'
  says: the proxy runs SuperRareTokenV2 at 0xadb8b99b
  for:
  - what
- id: supply
  call: '0xba5bde662c17e2adff1075610382b9b691296350'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0xba5bde662c17e2adff1075610382b9b691296350'
  fn: symbol()(string)
  is: RARE
  says: the token's symbol is RARE
  for:
  - what
- id: recover
  source: '0xadb8b99ba0e4ff78061eee2ca6a4a182db844937'
  file: contracts/erc20/SuperRareToken.sol
  line: 87
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xadb8b99ba0e4ff78061eee2ca6a4a182db844937'
  file: contracts/erc20/SuperRareToken.sol
  line: 89
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xadb8b99ba0e4ff78061eee2ca6a4a182db844937'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 140
  - 141
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xadb8b99ba0e4ff78061eee2ca6a4a182db844937'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xadb8b99ba0e4ff78061eee2ca6a4a182db844937'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ba5bde66, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. This proxy is the live SuperRare (RARE) token, running
    implementation 0xadb8b99b: permit requires the ecrecover result to equal the owner, with no ERC-1271 path, while
    approve sets the caller''s allowance with no signature and is not blocked by pause. Permit works at this proxy
    today (domain separator matches, not paused, supply 1e27). It breaks only if a holder moves its own account
    to code, so the old LOW becomes an INFORMATIONAL migration notice. project and whose stay empty. The row was
    added when the unused implementation was removed. The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit's ecrecover must equal the holder (SuperRareToken.sol:87-89) with no 1271 path, beside direct approve (ERC20Upgradeable.sol:140) \u2014 PQ-19's permit-beside-approve."
  claims: "58c83b779fa5c8a5f7a8c022800fd9a193f73169f090e65c651593e99aaa775a"
related: []
---

## What happens

The RARE token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xadb8b99ba0e4ff78061eee2ca6a4a182db844937#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xadb8b99ba0e4ff78061eee2ca6a4a182db844937#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

This address is a transparent proxy whose EIP-1967 implementation slot points to SuperRareTokenV2 (0xadb8b99b). permit (contracts/erc20/SuperRareToken.sol, line 69) builds the EIP-712 digest, recovers the signer with ecrecover (line 87), requires it to be non-zero and equal to owner (line 89), then sets the allowance (line 92). approve (ERC20Upgradeable.sol, line 140) sets the caller's own allowance with no signature. Neither ERC-1271 selector is in the implementation's code. Under EIP-8151 the recovery returns nothing for an account with real code, so its permits are refused; a 7702-delegated account still recovers. The proxy holds the live state: totalSupply 1e27, symbol RARE, not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and permit's source has no such branch.
- Ruled out: a fixed gas amount on the recovery: permit uses Solidity's ecrecover, which forwards the available gas; nothing breaks with nobody migrating.
- Ruled out: an unused address: the proxy holds a supply of 1e27 and the symbol RARE, and is not paused.
- Ruled out: another signed function: the source recovers a signature only in permit; recoverNewtRare is gated by the admin role, not a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
