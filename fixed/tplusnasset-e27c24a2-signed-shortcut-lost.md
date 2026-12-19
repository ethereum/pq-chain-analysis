---
id: tplusnasset-e27c24a2-signed-shortcut-lost
format: 2
title: SPXE token holders whose accounts take real code lose signed permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder whose account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe27c24a241e49706e9d53117714b5599331677b4'
  name: TPlusNAsset
  project: endaoment
  code: verified
  code_url: https://etherscan.io/address/0xe27c24a241e49706e9d53117714b5599331677b4#code
  copies: 12
  family: 9bd9006bb7baaff05aaaf1f02129ca6e
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders by a direct approve call once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0xe27c24a241e49706e9d53117714b5599331677b4'
  file: solmate/tokens/ERC20.sol
  lines:
  - 141
  - 145
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit recovers the signer with ecrecover, requires it to be the owner and sets the owner's allowance
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0xe27c24a241e49706e9d53117714b5599331677b4'
  file: solmate/tokens/ERC20.sol
  lines:
  - 71
  - 72
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0xe27c24a241e49706e9d53117714b5599331677b4'
  file: src/portfolios/TPlusNAsset.sol
  line: 11
  has: Address of the Endaoment Portfolio / Minter.
  says: the verified source names Endaoment's portfolio as the minter
  for:
  - project
  - what
- id: mint
  source: '0xe27c24a241e49706e9d53117714b5599331677b4'
  file: src/portfolios/TPlusNAsset.sol
  lines:
  - 42
  - 52
  has: if (msg.sender != portfolio) revert OnlyPortfolio();
  says: only the stored portfolio may mint
  for:
  - what
- id: supply
  call: '0xe27c24a241e49706e9d53117714b5599331677b4'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens are outstanding at the block
  for:
  - what
- id: portfolio
  call: '0xe27c24a241e49706e9d53117714b5599331677b4'
  fn: portfolio()(address)
  is: '0x25396a9195feec2927a6c8ff862761e9d3a0fb58'
  says: the portfolio that may mint is set
  for:
  - what
- id: portfolio-code
  code: '0x25396a9195feec2927a6c8ff862761e9d3a0fb58'
  is: contract
  says: the portfolio is a deployed contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-e27c24a2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; Endaoment TPlusNAsset permit is ECDSA only, approve direct. Dormant:
    supply 0, its portfolio can still mint. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TPlusNAsset permit ecrecover vs owner, approve direct; state stated: supply 0, portfolio can mint"
  claims: "7767068a1d1905d95f4ddfd3603cff610bcf426aa68614d73372b040f4c699b4"
related: []
---

## What happens

This Endaoment portfolio token accepts an ECDSA-signed permit that sets a holder's allowance. A holder whose account takes real code can no longer permit; an EIP-7702 delegation keeps working, and approve stays open. No tokens are outstanding at the block; its portfolio can mint more.

## Evidence

- [permit](https://etherscan.io/address/0xe27c24a241e49706e9d53117714b5599331677b4#code) recovers the signer with ecrecover and requires it to equal the owner.
- [approve](https://etherscan.io/address/0xe27c24a241e49706e9d53117714b5599331677b4#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

TPlusNAsset is a solmate ERC20. permit (ERC20.sol lines 119-149) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ecrecover (line 141, all gas forwarded by the compiler) and requires it to be non-zero and equal to owner (line 143), then sets the allowance. Under EIP-8151 an owner whose account has real code recovers nothing, so its permit reverts. approve (lines 71-77) sets the caller's allowance directly, so the holder keeps the same right. At block 26438999 totalSupply is 0; portfolio() is 0x25396a9195feec2927a6c8ff862761e9d3a0fb58, a contract that alone may mint, burn or replace itself (TPlusNAsset.sol lines 41-83).

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 119-149).
- Ruled out: a fixed gas amount: the recovery is a compiler-generated ecrecover call that forwards all gas.
- Ruled out: a path closed for good: permit has only a deadline and the signature as guards; supply is 0 at the block but the portfolio contract can mint.
- Ruled out: a proxy or unused implementation: the address is a plain contract with its own name, symbol and portfolio set at the block; 11 other addresses run this code and are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
