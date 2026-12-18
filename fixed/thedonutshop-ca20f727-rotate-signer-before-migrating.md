---
id: thedonutshop-ca20f727-rotate-signer-before-migrating
format: 2
title: 'TheDonutShop: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale is over. If the owner reopens it, a signer with real code breaks it; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca20f7279f7defd14e7524e609704ea2f436a539'
  name: TheDonutShop
  code: verified
  code_url: https://etherscan.io/address/0xca20f7279f7defd14e7524e609704ea2f436a539#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbcc384830aa0c1a76dda1d0c119f535a48c333be'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 37
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xca20f7279f7defd14e7524e609704ea2f436a539'
  file: contracts/TheDonutShop.sol
  line: 54
  has: .recover(signature) == signer;
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xca20f7279f7defd14e7524e609704ea2f436a539'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xca20f7279f7defd14e7524e609704ea2f436a539'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xca20f7279f7defd14e7524e609704ea2f436a539'
  file: contracts/TheDonutShop.sol
  line: 47
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xbcc384830aa0c1a76dda1d0c119f535a48c333be'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dormant-condition
  source: '0xca20f7279f7defd14e7524e609704ea2f436a539'
  file: 'contracts/TheDonutShop.sol'
  line: 70
  has: 'require(currentState == ContractState.PRESALE, "The whitelist is not active yet. Stay tuned.");'
  says: 'claimDonuts runs only in the presale state'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-enum
  source: '0xca20f7279f7defd14e7524e609704ea2f436a539'
  file: 'contracts/TheDonutShop.sol'
  line: 18
  has: 'enum ContractState { PAUSED, PRESALE, PUBLIC }'
  says: 'State 2 is PUBLIC'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-state
  call: '0xca20f7279f7defd14e7524e609704ea2f436a539'
  fn: 'currentState()(uint8)'
  is: '2'
  says: 'The state is 2 (PUBLIC) at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-supply
  call: '0xca20f7279f7defd14e7524e609704ea2f436a539'
  fn: 'totalSupply()(uint256)'
  is: '5432'
  says: '5432 donuts exist'
  for:
  - what
  - evidence-3
  - notes
- id: dormant-presale-cap
  source: '0xca20f7279f7defd14e7524e609704ea2f436a539'
  file: 'contracts/TheDonutShop.sol'
  line: 61
  has: 'MAX_TOTAL_MINT = 4444;'
  says: 'Switching to presale sets the cap to 4444'
  for:
  - what
  - notes
- id: dormant-setter
  source: '0xca20f7279f7defd14e7524e609704ea2f436a539'
  file: 'contracts/TheDonutShop.sol'
  line: 57
  has: 'function changeContractState(ContractState _state) external onlyOwner {'
  says: 'The owner can switch back to presale'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-setter-cap
  source: '0xca20f7279f7defd14e7524e609704ea2f436a539'
  file: 'contracts/TheDonutShop.sol'
  line: 126
  has: 'function setMaxes(uint256 _maxTotalMint, uint256 _maxPerTransaction, uint256 _pricePerDonut) external onlyOwner {'
  says: 'The owner can raise the cap'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0xca20f7279f7defd14e7524e609704ea2f436a539'
  fn: 'owner()(address)'
  is: '0xbcc384830aa0c1a76dda1d0c119f535a48c333be'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0xbcc384830aa0c1a76dda1d0c119f535a48c333be'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0xbcc384830aa0c1a76dda1d0c119f535a48c333be'
  min: 1
  says: 'The owner has sent transactions by the block'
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: state PUBLIC; owner changeContractState then setMaxes (cap >= supply) reopens claimDonuts; recover vs signer, updateSigner; checks ok"
  claims: "24f8914db35a0b321c8e96898a4007aa8e4eb60a9ef3633dad317408e15357bd"
related: []
---

## What happens

TheDonutShop's presale claim is dormant: the contract is in its public sale state. The owner can switch back to presale and raise its cap; claims then need the stored signer's ECDSA signature and fail if that signer takes real code. The owner can replace the signer first.

## Evidence

- [claimDonuts](https://etherscan.io/address/0xca20f7279f7defd14e7524e609704ea2f436a539#code) runs only in the presale state, then checks an ECDSA signature against the stored signer.
- [changeContractState, setMaxes and updateSigner](https://etherscan.io/address/0xca20f7279f7defd14e7524e609704ea2f436a539#code) reopen the presale, raise its cap and replace the signer; only the owner can call them.
- The state is public with 5,432 donuts; the owner is [0xbcc3…33be](https://etherscan.io/address/0xbcc384830aa0c1a76dda1d0c119f535a48c333be), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/TheDonutShop.sol, line 51) recovers a signer on line 54 and tests it on line 54 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/TheDonutShop.sol, line 47) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: currentState is 2 (PUBLIC), so claimDonuts fails at line 70. The owner, an account without code that has sent transactions, can switch back with changeContractState (line 57), which sets a 4,444 cap below the 5,432 donuts, and raise it with setMaxes (line 126); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the public sale state that holds claimDonuts and the owner's changeContractState and setMaxes that reopen it; migration notice and rating stand.
