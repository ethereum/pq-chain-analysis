---
id: archtoken-1f3f9d30-signed-shortcut-lost
format: 2
title: ARCH holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f3f9d3068568f8040775be2e8c03c103c61f3af'
  name: ArchToken
  project: archer-dao
  label: 'Archer DAO: ARCH Token'
  code: verified
  code_url: https://etherscan.io/address/0x1f3f9d3068568f8040775be2e8c03c103c61f3af#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 7043
  basis: held
activity:
  txs_90d: 30
impact: liveness
action: Tell holders that permit and signed transfers stop once their account takes real code; approve and transfer
  keep working.
evidence_level: source
checks:
- id: recover
  source: '0x1f3f9d3068568f8040775be2e8c03c103c61f3af'
  file: contracts/ArchToken.sol
  lines:
  - 477
  - 479
  has: require(recoveredAddress != address(0) && recoveredAddress == signer
  says: the signed functions recover the signer with ecrecover and require it to equal the named holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-call
  source: '0x1f3f9d3068568f8040775be2e8c03c103c61f3af'
  file: contracts/ArchToken.sol
  line: 318
  has: _validateSignedData(owner, encodeData, v, r, s);
  says: permit checks the holder's signature
  for:
  - evidence-1
  - what
- id: twa-call
  source: '0x1f3f9d3068568f8040775be2e8c03c103c61f3af'
  file: contracts/ArchToken.sol
  line: 398
  has: _validateSignedData(from, encodeData, v, r, s);
  says: transferWithAuthorization checks the payer's signature
  for:
  - evidence-1
  - what
- id: rwa-call
  source: '0x1f3f9d3068568f8040775be2e8c03c103c61f3af'
  file: contracts/ArchToken.sol
  line: 437
  has: _validateSignedData(from, encodeData, v, r, s);
  says: receiveWithAuthorization checks the payer's signature
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x1f3f9d3068568f8040775be2e8c03c103c61f3af'
  file: contracts/ArchToken.sol
  lines:
  - 271
  - 272
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-body
  source: '0x1f3f9d3068568f8040775be2e8c03c103c61f3af'
  file: contracts/ArchToken.sol
  lines:
  - 338
  - 339
  has: _transferTokens(msg.sender, dst, amount);
  says: transfer moves the caller's own tokens without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x1f3f9d3068568f8040775be2e8c03c103c61f3af'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1f3f9d3068568f8040775be2e8c03c103c61f3af'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x1f3f9d3068568f8040775be2e8c03c103c61f3af'
  fn: symbol()(string)
  is: ARCH
  says: the token's symbol is ARCH
  for:
  - what
- id: supply
  call: '0x1f3f9d3068568f8040775be2e8c03c103c61f3af'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: 'the token has its full supply at this address: it is in use here'
  for:
  - notes
- id: team
  source: '0x1f3f9d3068568f8040775be2e8c03c103c61f3af'
  file: contracts/ArchToken.sol
  line: 24
  has: The governance token for Archer DAO
  says: the verified source names Archer DAO as the token's team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1f3f9d30, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19). The ARCH token''s permit, transferWithAuthorization
    and receiveWithAuthorization check the holder''s signature with ecrecover alone, with no ERC-1271 path, while
    approve and transfer stay open. The contract holds 6,430.58 USDT; whose it is stays open. Project archer-dao
    rests on source line 24. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and the two authorization transfers recover through ecrecover (ArchToken.sol:477-479) with no ERC-1271 selector, while approve and transfer act for the caller directly"
  claims: "09ca1670d62b09bad171980c370100a377344a79f1a878d4dc3077956985e4a0"
related: []
---

## What happens

The ARCH token lets a holder approve a spender or move tokens with an ECDSA signature (permit, transferWithAuthorization, receiveWithAuthorization) or with a direct approve or transfer call. A holder whose account takes real code loses the signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [permit and the signed transfers](https://etherscan.io/address/0x1f3f9d3068568f8040775be2e8c03c103c61f3af#code) recover the signer with ECDSA and require it to equal the holder; the holder's account is never asked.
- [approve and transfer](https://etherscan.io/address/0x1f3f9d3068568f8040775be2e8c03c103c61f3af#code) act for the caller without a signature.

## Reviewer notes

### Mechanism

permit (line 314), transferWithAuthorization (line 380) and receiveWithAuthorization (line 420) each call _validateSignedData, which recovers the signer with ecrecover (line 477) and requires a non-zero address equal to the named holder (line 479). approve (lines 271-273) sets the caller's own allowance and transfer (lines 338-340) moves the caller's own tokens, with no signature. Nothing calls the holder's account: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. The contract is not a proxy and has no upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the code, and _validateSignedData (lines 469-480) has no such branch.
- Ruled out: a rated issue: ecrecover is called through Solidity's built-in with all remaining gas, no fixed gas amount; no other party holds a signature that is checked later.
- Ruled out: an unused address: totalSupply() at this address is 100,000,000 ARCH, and the dossier lists 30 transactions calling it in the 90 days to the block.
- Ruled out: a direct path for receiveWithAuthorization: the payer can call transfer itself, which moves the same tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
