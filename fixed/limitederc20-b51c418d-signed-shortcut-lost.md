---
id: limitederc20-b51c418d-signed-shortcut-lost
format: 2
title: LTD holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb51c418d4ea2305faee8026e7641b8588fc79185'
  name: LimitedERC20
  code: verified
  code_url: https://etherscan.io/address/0xb51c418d4ea2305faee8026e7641b8588fc79185#code
  copies: 2
  family: 59b1939cb8fa402a4b0dffde71e07766
  upgradeable: 'no'
value:
  usd: 27
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LTD holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: source
checks:
- id: name
  call: '0xb51c418d4ea2305faee8026e7641b8588fc79185'
  fn: name()(string)
  args: []
  is: LimitedToken
  says: the token's name is LimitedToken
  for:
  - what
- id: symbol
  call: '0xb51c418d4ea2305faee8026e7641b8588fc79185'
  fn: symbol()(string)
  args: []
  is: LTD
  says: the token's symbol is LTD
  for:
  - what
- id: supply
  call: '0xb51c418d4ea2305faee8026e7641b8588fc79185'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000000'
  says: the supply is 1e27 base units, one billion tokens of 18 decimals
  for:
  - what
- id: decimals
  call: '0xb51c418d4ea2305faee8026e7641b8588fc79185'
  fn: decimals()(uint8)
  args: []
  is: '18'
  says: the token has 18 decimals
  for:
  - notes
- id: domain
  call: '0xb51c418d4ea2305faee8026e7641b8588fc79185'
  fn: DOMAIN_SEPARATOR()(bytes32)
  args: []
  is: '0x4403fb7c324adea30a1e72fad5df7c750cd79cd6221189e8c747ca78ae62ff23'
  says: the stored domain separator is the EIP-712 domain over LimitedToken, version 1, chain 1 and this address
  for:
  - notes
- id: inherit
  source: '0xb51c418d4ea2305faee8026e7641b8588fc79185'
  file: LimitedERC20.sol
  line: 3013
  has: contract LimitedERC20 is UniswapV2ERC20 {
  says: LimitedERC20 takes permit and approve from UniswapV2ERC20
  for:
  - notes
- id: recover
  source: '0xb51c418d4ea2305faee8026e7641b8588fc79185'
  file: LimitedERC20.sol
  line: 1150
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: match
  source: '0xb51c418d4ea2305faee8026e7641b8588fc79185'
  file: LimitedERC20.sol
  line: 1151
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNATURE");
  says: permit reverts unless the recovered address equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xb51c418d4ea2305faee8026e7641b8588fc79185'
  file: LimitedERC20.sol
  lines:
  - 1123
  - 1124
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - evidence-2
  - justification
  - what
- id: permit-wrong
  call: '0xb51c418d4ea2305faee8026e7641b8588fc79185'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: INVALID_SIGNATURE
  says: a permit whose signature does not recover to the named owner reverts with INVALID_SIGNATURE
  for:
  - evidence-1
  - what
- id: approve
  call: '0xb51c418d4ea2305faee8026e7641b8588fc79185'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xb51c418d4ea2305faee8026e7641b8588fc79185'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb51c418d4ea2305faee8026e7641b8588fc79185'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: pragma
  source: '0xb51c418d4ea2305faee8026e7641b8588fc79185'
  file: LimitedERC20.sol
  line: 6
  has: pragma solidity =0.5.17;
  says: the code is compiled with Solidity 0.5.17, whose ecrecover forwards the remaining gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b51c418d-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LimitedERC20 (LimitedERC20.sol, line 3013) inherits UniswapV2ERC20 and overrides neither permit
    nor approve. permit (lines 1141-1154) checks the deadline, takes nonces[owner]++, builds the EIP-712 digest
    with the stored DOMAIN_SEPARATOR, recovers with ecrecover (line 1150) and requires a non-zero recovered address
    equal to the owner named in the call (line 1151), then sets that owner''s allowance. approve (lines 1123-1126)
    sets the caller''s own allowance with no signature. INFORMATIONAL PQ-19 (was LOW), as the author found and the
    refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit recovers via plain ecrecover and requires owner match, with no ERC-1271 path, and unguarded approve remains, so PQ-19 INFORMATIONAL migration notice is correct; all checks pass and lengths fit."
  claims: "eaa4685dd6eee2b6d48bb4ca3e7bbe73f60efd1bc9beb9a8478d187c55196a08"
related: []
---

## What happens

LimitedToken (LTD), a token with a supply of one billion, accepts a permit only when an ECDSA signature recovers to the owner named in the call. An owner whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve.

## Evidence

- [permit](https://etherscan.io/address/0xb51c418d4ea2305faee8026e7641b8588fc79185#code) recovers the signer with ecrecover and reverts unless it equals the owner; nothing asks the owner's account.
- [approve](https://etherscan.io/address/0xb51c418d4ea2305faee8026e7641b8588fc79185#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

LimitedERC20 (LimitedERC20.sol, line 3013) inherits UniswapV2ERC20 and overrides neither permit nor approve. permit (lines 1141-1154) checks the deadline, takes nonces[owner]++, builds the EIP-712 digest with the stored DOMAIN_SEPARATOR, recovers with ecrecover (line 1150) and requires a non-zero recovered address equal to the owner named in the call (line 1151), then sets that owner's allowance. approve (lines 1123-1126) sets the caller's own allowance with no signature. Under EIP-8151 an owner whose account has real code recovers nothing, so its permit reverts with INVALID_SIGNATURE; it keeps approve. At the block the token has name LimitedToken, symbol LTD, a supply of 1e27 base units (18 decimals), and a DOMAIN_SEPARATOR that equals the EIP-712 domain over its own name, chain 1 and its own address.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 or code-first route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code, and permit calls ecrecover directly.
- Ruled out: An implementation used only by proxies: the address has its own initialized state (a supply of 1e27, a domain separator over its own address), and the study's tables show no proxy or delegation running it.
- Ruled out: A stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can call approve directly, so this is the signed-shortcut notice.
- Ruled out: A failure with nobody migrating: the recovery is Solidity 0.5.17's ecrecover, a staticcall with the remaining gas, not a fixed amount.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: The family's other address runs the same code with its own state and is not this card's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
