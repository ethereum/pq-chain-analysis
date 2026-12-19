---
id: oft-8dcc1e21-signed-shortcut-lost
format: 2
title: Holders of this Omnisea token whose accounts take real code lose permit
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
  address: '0x8dcc1e215da3777c29d9688c386111ade50fb79d'
  name: OFT
  code: verified
  code_url: https://etherscan.io/address/0x3879b5bf49b8bd8be143530df9db88932dc144fe#code
  proxy_of: '0x3879b5bf49b8bd8be143530df9db88932dc144fe'
  copies: 1
  admin: '0xc4556ef6d584592ef0181ebd107e96ee78501a27'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: clone
  code: '0x8dcc1e215da3777c29d9688c386111ade50fb79d'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of contract code, a minimal clone
  for:
  - what
- id: router
  call: '0x8dcc1e215da3777c29d9688c386111ade50fb79d'
  fn: omnisea()(address)
  is: '0xfa356b2fe19854bb0cb450b70de3a9af8589c9e0'
  says: the clone was initialized with its Omnisea router
  for:
  - what
- id: supply
  call: '0x8dcc1e215da3777c29d9688c386111ade50fb79d'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's supply at this address is zero
  for:
  - what
- id: no-1271
  bytecode: '0x3879b5bf49b8bd8be143530df9db88932dc144fe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3879b5bf49b8bd8be143530df9db88932dc144fe'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: omnisea
  source: '0x3879b5bf49b8bd8be143530df9db88932dc144fe'
  file: project/contracts/token/OFT.sol
  line: 13
  has: Mint/burn representation of an Omnisea asset
  says: the code is the per-chain token of an Omnisea asset
  for:
  - what
- id: inherits
  source: '0x3879b5bf49b8bd8be143530df9db88932dc144fe'
  file: project/contracts/token/OFT.sol
  line: 18
  has: contract OFT is OmniseaOFTBase, ERC20PermitUpgradeable {
  says: the token inherits the permit extension
  for:
  - what
- id: permit-body
  source: '0x3879b5bf49b8bd8be143530df9db88932dc144fe'
  file: npm/@openzeppelin/contracts-upgradeable@5.6.1/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3879b5bf49b8bd8be143530df9db88932dc144fe'
  file: npm/@openzeppelin/contracts-upgradeable@5.6.1/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3879b5bf49b8bd8be143530df9db88932dc144fe'
  file: npm/@openzeppelin/contracts-upgradeable@5.6.1/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x3879b5bf49b8bd8be143530df9db88932dc144fe'
  file: npm/@openzeppelin/contracts-upgradeable@5.6.1/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8dcc1e21, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Omnisea OFT clone: permit is ECDSA only, beside approve for the caller; initialized with its
    router, no supply at the block. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The
    refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal the holder (recover, match), no ERC-1271 (no-1271); approve direct (approve-body); clone initialized, supply 0 (router, supply)"
  claims: "756cd33282f461ef2dffb65d2fa0cb2922ba82a25a6fc3fa06208b6f4ad4a583"
related: []
---

## What happens

This Omnisea token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply is zero at the block.

## Evidence

- [permit](https://etherscan.io/address/0x3879b5bf49b8bd8be143530df9db88932dc144fe#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x3879b5bf49b8bd8be143530df9db88932dc144fe#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a 45-byte clone that runs the OFT code at 0x3879b5bf. OFT inherits ERC20PermitUpgradeable (OFT.sol line 18). permit (ERC20PermitUpgradeable.sol, line 47) checks the deadline (line 56), builds the digest with the holder's nonce, recovers the signer with ECDSA on line 64 and requires it to equal the holder on line 65 before setting the allowance. approve (ERC20Upgradeable.sol, line 143) sets the caller's own allowance. OFT overrides only _update (transfers), so neither path has a pause or compliance guard. Nothing in the code calls the holder's account. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch.
- Ruled out: another signed function: no function in the verified source recovers a signature except permit, through the ECDSA library.
- Ruled out: a fixed gas amount: the ECDSA library calls the ecrecover builtin, which forwards all gas (ECDSA.sol line 190).
- Ruled out: a guard on approve or permit from compliance mode: OFT overrides only _update (OFT.sol line 92), which moves balances, not allowances.
- Ruled out: an unused implementation: this row is the clone users call, not the master copy, whose initializers are disabled (OFT.sol line 29).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
