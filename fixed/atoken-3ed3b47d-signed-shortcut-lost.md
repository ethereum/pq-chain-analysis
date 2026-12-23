---
id: atoken-3ed3b47d-signed-shortcut-lost
format: 2
title: aUSDT holders whose accounts take real code lose permit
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
  address: '0x3ed3b47dd13ec9a98b44e6204a523e766b225811'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x9651f64bd77550691eb2aeeb58188cb67f005902#code
  proxy_of: '0x9651f64bd77550691eb2aeeb58188cb67f005902'
  copies: 4
  family: 6bb3c66db38148e3b3cc414472a7da01
value:
  usd: 7734187
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x9651f64bd77550691eb2aeeb58188cb67f005902'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9651f64bd77550691eb2aeeb58188cb67f005902'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x9651f64bd77550691eb2aeeb58188cb67f005902'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x9651f64bd77550691eb2aeeb58188cb67f005902'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x9651f64bd77550691eb2aeeb58188cb67f005902'
  file: src/contracts/v2EthAToken/AToken/@aave/protocol-v2/contracts/protocol/tokenization/AToken.sol
  line: 316
  has: require(owner == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x9651f64bd77550691eb2aeeb58188cb67f005902'
  file: src/contracts/v2EthAToken/AToken/@aave/protocol-v2/contracts/protocol/tokenization/IncentivizedERC20.sol
  line: 108
  has: function approve(address spender, uint256 amount)
  says: approve is a direct call of the holder
  for:
  - evidence-2
- id: symbol
  call: '0x3ed3b47dd13ec9a98b44e6204a523e766b225811'
  fn: symbol()(string)
  is: aUSDT
  says: the token's symbol is aUSDT
  for:
  - what
- id: supply
  call: '0x3ed3b47dd13ec9a98b44e6204a523e766b225811'
  fn: totalSupply()(uint256)
  is: '8917977708683'
  says: the token has a supply at the block
  for:
  - what
- id: supply-early
  call: '0x3ed3b47dd13ec9a98b44e6204a523e766b225811'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '10027961967562'
  says: the token had a supply earlier too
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover at AToken.sol:316 with no ERC-1271 selector; direct approve (IncentivizedERC20.sol:108) remains, matching PQ-19; token has supply."
  claims: "0bad12b3f590965a778b6417164db6433ac112f534b7543e3e728125c47e7642"
related: []
---

## What happens

The aUSDT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is in use: it has a supply.

## Evidence

- [permit](https://etherscan.io/address/0x9651f64bd77550691eb2aeeb58188cb67f005902#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x9651f64bd77550691eb2aeeb58188cb67f005902#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (AToken.sol line 295) builds its digest and recovers the signer on line 316; the recovered address must equal the holder before the allowance is set. approve (IncentivizedERC20.sol line 108) sets the caller's own allowance. Neither isValidSignature selector is in the implementation's code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers. This address is a proxy whose implementation 0x9651f64bd77550691eb2aeeb58188cb67f005902 differs from the parent card's implementation; the checks here read that implementation's source and code.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the implementation's code.
- Ruled out: an unused copy: totalSupply() is nonzero at this address at block 26,438,999 and at block 26,000,000.
- Ruled out: whose money it is and who can upgrade the proxy: not read, left out.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
