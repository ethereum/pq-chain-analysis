---
id: reserveledger-f6d8ad07-signed-shortcut-lost
format: 2
title: Staging Reserve Ledger holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf6d8ad074f86b05e816967d93809f20060a28b37'
  name: ReserveLedger
  code: verified
  code_url: https://etherscan.io/address/0xc736557ad0a34a9ed3dc9153c2e63c8469ebcb32#code
  proxy_of: '0xc736557ad0a34a9ed3dc9153c2e63c8469ebcb32'
  copies: 1
  upgradeable: 'yes'
  admin: '0x70bf872940afd3b3f6d40cf3628369c81190be65'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xc736557ad0a34a9ed3dc9153c2e63c8469ebcb32'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.3.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc736557ad0a34a9ed3dc9153c2e63c8469ebcb32'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.3.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 71
  has: _approve(owner, spender, value);
  says: permit reverts unless the signer is the holder, then approves the spender for the holder's tokens
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve-body
  source: '0xc736557ad0a34a9ed3dc9153c2e63c8469ebcb32'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.3.0/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 149
  - 152
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xc736557ad0a34a9ed3dc9153c2e63c8469ebcb32'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc736557ad0a34a9ed3dc9153c2e63c8469ebcb32'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0xf6d8ad074f86b05e816967d93809f20060a28b37'
  fn: symbol()(string)
  is: SRD
  says: the token's symbol is SRD
  for:
  - what
- id: supply
  call: '0xf6d8ad074f86b05e816967d93809f20060a28b37'
  fn: totalSupply()(uint256)
  is: '8000000'
  says: the token has a supply of 8,000,000 base units at this address
  for:
  - what
- id: decimals
  call: '0xf6d8ad074f86b05e816967d93809f20060a28b37'
  fn: decimals()(uint8)
  is: '6'
  says: the token has 6 decimals, so the supply is 8 SRD
  for:
  - what
- id: paused
  call: '0xf6d8ad074f86b05e816967d93809f20060a28b37'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r76-f6d8ad07, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; Staging Reserve Ledger proxy permit (OZ 5.3) is ECDSA only, approve
    direct; live, not paused, 8 SRD. Added by reader-76 step 5. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ 5.3 permit ECDSA only, approve direct; state stated: 8 SRD supply, not paused"
  claims: "6f0e5b1e0cf5c020f1792ac1525cc0b16d87f341d33280903bed94fcdfe101ab"
related: []
---

## What happens

The Staging Reserve Ledger token (SRD, 8 tokens in supply) lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc736557ad0a34a9ed3dc9153c2e63c8469ebcb32#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc736557ad0a34a9ed3dc9153c2e63c8469ebcb32#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 UUPS proxy running ReserveLedger 0xc736557a. ReserveLedger inherits StablecoinTemplateV3Base, which inherits ERC20PermitUpgradeable. permit recovers the EIP-712 digest with ECDSA.recover (line 66) and reverts unless the recovered address equals the holder (line 67), then sets the allowance. approve (ERC20Upgradeable line 149) sets the caller's own allowance with no signature. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts for it while approve stays open. At the block the token is not paused and has a supply of 8,000,000 base units (6 decimals); upgrades and roles belong to DEFAULT_ADMIN_ROLE, whose single member is the owner 0x70bf8729.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no such branch.
- Ruled out: another signed function: no function in the source recovers a signature except permit.
- Ruled out: an unused implementation: this address is the proxy, it is initialized (name Staging Reserve Ledger) and has a supply of 8,000,000 base units.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover that forwards all gas.
- Ruled out: a paused token: paused() is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
