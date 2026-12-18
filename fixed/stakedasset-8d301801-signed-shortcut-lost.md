---
id: stakedasset-8d301801-signed-shortcut-lost
format: 2
title: stGLD holders whose accounts take real code lose permit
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
  address: '0x8d301801d899dc81feabbde69407a53b82bdbf19'
  name: StakedAsset
  code: verified
  code_url: https://etherscan.io/address/0xb16dd124dace1ecb0aa28dbddf0a9322c830b4f1#code
  proxy_of: '0xb16dd124dace1ecb0aa28dbddf0a9322c830b4f1'
  copies: 12
  family: 4f4c4d6e705a8edfab05300a5188041c
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xb16dd124dace1ecb0aa28dbddf0a9322c830b4f1'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb16dd124dace1ecb0aa28dbddf0a9322c830b4f1'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xb16dd124dace1ecb0aa28dbddf0a9322c830b4f1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xb16dd124dace1ecb0aa28dbddf0a9322c830b4f1'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xb16dd124dace1ecb0aa28dbddf0a9322c830b4f1'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xb16dd124dace1ecb0aa28dbddf0a9322c830b4f1'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb16dd124dace1ecb0aa28dbddf0a9322c830b4f1'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0xb16dd124dace1ecb0aa28dbddf0a9322c830b4f1'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  line: 120
  has: function approve(address spender, uint256 value)
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply
  call: '0x8d301801d899dc81feabbde69407a53b82bdbf19'
  fn: totalSupply()(uint256)
  is: '1409767202826428519'
  says: the supply at the pinned block
  for:
  - what
- id: supply-early
  call: '0x8d301801d899dc81feabbde69407a53b82bdbf19'
  fn: totalSupply()(uint256)
  is: '416445760713576277'
  at: 25500000
  says: 'the supply at block 25,500,000 was smaller: the token moved since'
  for:
  - what
- id: symbol
  call: '0x8d301801d899dc81feabbde69407a53b82bdbf19'
  fn: symbol()(string)
  is: stGLD
  says: the token's symbol is stGLD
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer == owner (ERC20PermitUpgradeable.sol:64-65), no ERC-1271; direct approve (ERC20.sol:120) remains, matching PQ-19."
  claims: "5f8c06de041b67b84b008ad56255b10e0e7b1f1cb82f2b882c3777420e45caba"
related: []
---

## What happens

The stGLD token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply grew between two earlier blocks and the pinned one, so it is in use.

## Evidence

- [permit](https://etherscan.io/address/0xb16dd124dace1ecb0aa28dbddf0a9322c830b4f1#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb16dd124dace1ecb0aa28dbddf0a9322c830b4f1#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol, line 47) recovers the signer on line 64; it must equal the holder (line 65) before the allowance is set. approve (ERC20.sol line 120) sets the caller's own allowance. Neither isValidSignature selector is in the implementation. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the implementation's code and permit has no such branch.
- Ruled out: an unused copy: totalSupply() differs between blocks 25,500,000 and 26,438,999.
- Ruled out: same product as the parent card: this address is stGLD ('Staked Tenbin Gold') behind its own implementation, not stMXN.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
