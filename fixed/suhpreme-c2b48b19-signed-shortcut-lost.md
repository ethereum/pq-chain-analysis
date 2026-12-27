---
id: suhpreme-c2b48b19-signed-shortcut-lost
format: 2
title: SUHPREME holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed paths by moving its account to real code; approve and delegate stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2b48b192251583d4105805f1e17826dac6148d4'
  name: SUHPREME
  code: verified
  code_url: https://etherscan.io/address/0xc2b48b192251583d4105805f1e17826dac6148d4#code
  copies: 5
  family: c89ec5c214d8a0aed9881cfc12bee238
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to use approve and delegate directly; permit and delegateBySig
  stop working for them.
evidence_level: source
checks:
- id: recover
  source: '0xc2b48b192251583d4105805f1e17826dac6148d4'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
- id: permit
  source: '0xc2b48b192251583d4105805f1e17826dac6148d4'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 64
  - 67
  has: 'require(signer == owner, "ERC20Permit: invalid signature"); _approve(owner, spender, value);'
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-sig
  source: '0xc2b48b192251583d4105805f1e17826dac6148d4'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 176
  - 183
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc2b48b192251583d4105805f1e17826dac6148d4'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 138
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0xc2b48b192251583d4105805f1e17826dac6148d4'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 160
  - 161
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xc2b48b192251583d4105805f1e17826dac6148d4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0xc2b48b192251583d4105805f1e17826dac6148d4'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0xc2b48b192251583d4105805f1e17826dac6148d4'
  fn: totalSupply()(uint256)
  is: '100000000000000000'
  says: 100,000,000 tokens (9 decimals) exist at the block
  for:
  - evidence-3
  - what
  - whose
- id: holder-all
  call: '0xc2b48b192251583d4105805f1e17826dac6148d4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x81b8e4f0ed11f94b74571bc9e48ef40663d530cd'
  is: '100000000000000000'
  says: one account holds the whole supply
  for:
  - evidence-3
  - what
  - whose
- id: mint
  logs: '0xc2b48b192251583d4105805f1e17826dac6148d4'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00000000000000000000000081b8e4f0ed11f94b74571bc9e48ef40663d530cd'
  from: 23305279
  to: 23305279
  count: 1
  says: the constructor minted the supply to that account at deployment
  for:
  - evidence-3
  - whose
- id: holder-code
  code: '0x81b8e4f0ed11f94b74571bc9e48ef40663d530cd'
  is: empty
  says: the holder's account has no code
  for:
  - notes
- id: holder-nonce
  call: '0xc2b48b192251583d4105805f1e17826dac6148d4'
  fn: nonces(address)(uint256)
  args:
  - '0x81b8e4f0ed11f94b74571bc9e48ef40663d530cd'
  is: '0'
  says: the holder has never used permit or delegateBySig
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c2b48b19, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SUHPREME: permit and delegateBySig are ECDSA-only, approve and delegate stay open. PQ-19, INFORMATIONAL.
    The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig are ECDSA-only; approve and delegate act for the caller; one account holds the whole supply, read at the block."
  claims: "ee79b2b8dacc2c9d72c2d85d9c2a86601bdd747fd8252ab31da62e738f4225ca"
related: []
---

## What happens

The SUHPREME token sets an allowance by approve or by an ECDSA permit, and delegates votes by delegate or by delegateBySig. A holder whose account takes real code loses both signed paths and keeps the direct calls; an EIP-7702 delegation keeps working. One account holds all 100,000,000 tokens.

## Evidence

- [permit](https://etherscan.io/address/0xc2b48b192251583d4105805f1e17826dac6148d4#code) sets the allowance only when ECDSA recovers the holder named in the call; delegateBySig delegates for whoever ECDSA recovers.
- [approve and delegate](https://etherscan.io/address/0xc2b48b192251583d4105805f1e17826dac6148d4#code) act for the caller directly, with no signature.
- [The token](https://etherscan.io/address/0xc2b48b192251583d4105805f1e17826dac6148d4#readContract) has 100,000,000 tokens, all held by the account they were minted to.

## Reviewer notes

### Mechanism

SUHPREME inherits OpenZeppelin ERC20, ERC20Burnable, ERC20Permit and ERC20Votes (v4.9 style) and overrides neither permit, delegateBySig, approve nor delegate. permit (ERC20Permit.sol, lines 49-68) hashes the EIP-712 permit with the holder's nonce, recovers the signer with ECDSA.recover (ecrecover with all remaining gas, ECDSA.sol line 139) and requires it to equal the owner argument, then sets that owner's allowance. delegateBySig (ERC20Votes.sol, lines 167-186) recovers the signer the same way and delegates that signer's votes. approve (ERC20.sol, lines 136-140) and delegate (ERC20Votes.sol, lines 160-162) act for msg.sender with no signature. There is no ERC-1271 branch. The constructor minted 100,000,000 tokens (9 decimals) to 0x81b8...30cd in block 23,305,279; at block 26,438,999 that account, which has no code, still holds the whole supply, has never used permit (nonce 0) and has delegated to nobody. The token has no owner or admin.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit and delegateBySig have none, and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas, no fixed gas amount.
- Ruled out: unused implementation code: the address is not a proxy and its constructor minted the supply here.
- Ruled out: an owner or admin that could change the code or settings: the contract has no owner, admin or upgrade function (the tool read no proxy slots and no owner()).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
