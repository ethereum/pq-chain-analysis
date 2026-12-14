---
id: otoken-0380223e-signed-shortcut-lost
format: 2
title: Opyn option token permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed approval; a direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0380223e65f63ad529ffa5411a454e0c332e75de'
  name: Otoken
  code: verified
  code_url: https://etherscan.io/address/0x35c6f30adfba19b514ef05289f7d4b4b931d6e09#code
  proxy_of: '0x35c6f30adfba19b514ef05289f7d4b4b931d6e09'
  copies: 14
  family: 00ae9d4936206bbb86e5f1c3a5c97f96
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code; permit stops
  working.
evidence_level: source
checks:
- id: clone
  bytecode: '0x0380223e65f63ad529ffa5411a454e0c332e75de'
  has: 35c6f30adfba19b514ef05289f7d4b4b931d6e09
  says: the address is a minimal clone that delegates to the Otoken implementation
  for:
  - notes
- id: inherits
  source: '0x35c6f30adfba19b514ef05289f7d4b4b931d6e09'
  file: src/core/Otoken.sol
  line: 18
  has: contract Otoken is ERC20PermitUpgradeable {
  says: the option token inherits ERC-20 permit
  for:
  - what
- id: permit-recover
  source: '0x35c6f30adfba19b514ef05289f7d4b4b931d6e09'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x35c6f30adfba19b514ef05289f7d4b4b931d6e09'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 69
  has: _approve(owner, spender, value);
  says: permit reverts unless the signer is the owner, then approves the spender for the owner's tokens
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x35c6f30adfba19b514ef05289f7d4b4b931d6e09'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x0380223e65f63ad529ffa5411a454e0c332e75de'
  fn: totalSupply()(uint256)
  is: '0'
  says: no option tokens exist at the block
  for:
  - what
- id: expiry
  call: '0x0380223e65f63ad529ffa5411a454e0c332e75de'
  fn: expiryTimestamp()(uint256)
  is: '1785916800'
  says: the option expires at 2026-08-05 08:00 UTC, before the block
  for:
  - what
- id: minter
  call: '0x0380223e65f63ad529ffa5411a454e0c332e75de'
  fn: controller()(address)
  is: '0x3AaaF10D8e065AEf5adA40314C50834cD41E134B'
  says: the controller that may mint this option
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-0380223e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; Opyn oToken clone permit is ECDSA only, approve direct. Dormant:
    expired 2026-08-05, supply 0. Candidate with an open question: whether the controller can still mint an expired
    option (if not, the path is closed and the row is not affected). Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Otoken clone permit ECDSA only, approve direct; state stated: expired 2026-08-05, supply 0; candidate with open question on minting"
  claims: "ab54b0066cba37eac0f06931e50604583e68157e01fb78f66c54de72dd0a20e0"
related: []
---

## What happens

This option token lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The option expired on 5 August 2026 and no tokens exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0x35c6f30adfba19b514ef05289f7d4b4b931d6e09#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.

## Reviewer notes

### Mechanism

The address is a minimal clone of the Otoken implementation 0x35c6f30a…. Otoken inherits ERC20PermitUpgradeable: permit (lines 47-70) recovers the EIP-712 permit hash with ECDSA.recover (ecrecover) and reverts unless the recovered address equals the owner named in the call, then sets the allowance. approve (ERC20Upgradeable lines 143-147) sets the same allowance for msg.sender with no signature. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts for it while approve stays open. Mint and burn are reserved to the controller and controllerLogic (Otoken line 110). At the block totalSupply is 0 and expiryTimestamp is 1785916800 (2026-08-05), so nobody holds this option.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 60-69), so this is a lost shortcut, not an exposure the contract checks another way.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover that forwards all gas.
- Ruled out: path closed for good: the supply is 0 and the option has expired, but the controller (a proxy) can still call mintOtoken; whether its current logic refuses to mint an expired option is not read here.
- Ruled out: other copies: the study counts 14 addresses running this implementation; this card covers only this address.

### Questions

- Can the controller 0x3aaaf10d8e065aef5ada40314c50834cd41e134b (a proxy, implementation 0xa08455273dc2bba3a3e1c25e58cf8052deb6fdbe) or controllerLogic still mint this expired option? If not, the permit path has no holders for good and the row may be not-affected.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
