---
id: poolv3-683faf5b-signed-shortcut-lost
format: 2
title: dWBTC-V3-0 holders whose accounts take real code lose permit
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
  address: '0x683faf5bafd88d4c383ccaf3d61c26af2e164409'
  name: PoolV3
  code: verified
  code_url: https://etherscan.io/address/0x683faf5bafd88d4c383ccaf3d61c26af2e164409#code
  copies: 12
  family: 5a51b376fc75c23b5da697811e1e295d
  upgradeable: 'no'
value:
  usd: 50859
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x683faf5bafd88d4c383ccaf3d61c26af2e164409'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x683faf5bafd88d4c383ccaf3d61c26af2e164409'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: permit-fn
  selector: '0x683faf5bafd88d4c383ccaf3d61c26af2e164409'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x683faf5bafd88d4c383ccaf3d61c26af2e164409'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x683faf5bafd88d4c383ccaf3d61c26af2e164409'
  file: lib/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x683faf5bafd88d4c383ccaf3d61c26af2e164409'
  file: lib/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: version
  source: '0x683faf5bafd88d4c383ccaf3d61c26af2e164409'
  file: lib/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 2
  has: v4.9.4
  says: the library is OpenZeppelin 4.9.4
  for:
  - evidence-1
- id: approve-body
  source: '0x683faf5bafd88d4c383ccaf3d61c26af2e164409'
  file: lib/@openzeppelin/contracts/token/ERC20/ERC20.sol
  line: 136
  has: function approve(address spender, uint256 amount)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: name
  call: '0x683faf5bafd88d4c383ccaf3d61c26af2e164409'
  fn: name()(string)
  is: WBTC
  says: the token's name is WBTC
  for:
  - what
- id: symbol
  call: '0x683faf5bafd88d4c383ccaf3d61c26af2e164409'
  fn: symbol()(string)
  is: dWBTC-V3-0
  says: the token's symbol is dWBTC-V3-0
  for:
  - what
- id: supply-a
  call: '0x683faf5bafd88d4c383ccaf3d61c26af2e164409'
  fn: totalSupply()(uint256)
  at: 25500000
  is: 497711898
  says: supply at block 25,500,000
  for:
  - what
- id: supply-b
  call: '0x683faf5bafd88d4c383ccaf3d61c26af2e164409'
  fn: totalSupply()(uint256)
  at: 26000000
  is: 968877596
  says: supply at block 26,000,000, different from the first
  for:
  - what
- id: supply
  call: '0x683faf5bafd88d4c383ccaf3d61c26af2e164409'
  fn: totalSupply()(uint256)
  is: 322149430
  says: supply at the pinned block, different again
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer == owner (ERC20Permit.sol:64-65), no ERC-1271 selector; direct approve remains, matching PQ-19."
  claims: "4df0882f61fd54bfd9dd6e2e3389dbe5f8d8f567b9e558b89331d4be95d84335"
related: []
---

## What happens

This Gearbox WBTC lending pool token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The pool is in use: its supply moved between blocks.

## Evidence

- [permit](https://etherscan.io/address/0x683faf5bafd88d4c383ccaf3d61c26af2e164409#code) recovers the signer with ECDSA (OpenZeppelin 4.9.4) and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x683faf5bafd88d4c383ccaf3d61c26af2e164409#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, OpenZeppelin 4.9.4) builds its digest, recovers the signer with ECDSA.recover on line 64, and requires it to equal the holder on line 65 before setting the allowance. approve (ERC20.sol line 136) sets the caller's own allowance. Neither isValidSignature selector is in the code, so the holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code and permit has no such branch.
- Ruled out: an unused copy: totalSupply differs at three blocks, so shares were minted and burned.
- Ruled out: the parent card's token: this address is a different product (name and symbol differ from the parent's KPKfrxUSD).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
