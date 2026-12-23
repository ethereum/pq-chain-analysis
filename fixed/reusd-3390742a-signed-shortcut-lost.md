---
id: reusd-3390742a-signed-shortcut-lost
format: 2
title: REUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for a holder whose account takes real code; the holder's direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3390742ac0dce14ea6fcbd5ae02e2303c5d62ad9'
  name: REUSD
  code: verified
  code_url: https://etherscan.io/address/0x08bd40dfd32fe3d935ea5a7f4cf4817f16c4eaf5#code
  proxy_of: '0x08bd40dfd32fe3d935ea5a7f4cf4817f16c4eaf5'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly; permit stops working for them.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x3390742ac0dce14ea6fcbd5ae02e2303c5d62ad9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000008bd40dfd32fe3d935ea5a7f4cf4817f16c4eaf5'
  says: the proxy's EIP-1967 implementation slot names the REUSD implementation
  for:
  - notes
- id: permit-fn
  selector: '0x08bd40dfd32fe3d935ea5a7f4cf4817f16c4eaf5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation runtime code has the permit selector
  for:
  - what
- id: approve-fn
  selector: '0x08bd40dfd32fe3d935ea5a7f4cf4817f16c4eaf5'
  fn: approve(address,uint256)
  says: the implementation runtime code has the approve selector
  for:
  - evidence-2
  - what
- id: permit-body
  source: '0x08bd40dfd32fe3d935ea5a7f4cf4817f16c4eaf5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 49
  - 72
  has: function permit(
  says: lines 49-72 are the permit function, which ends by calling _approve for the owner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x08bd40dfd32fe3d935ea5a7f4cf4817f16c4eaf5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x08bd40dfd32fe3d935ea5a7f4cf4817f16c4eaf5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x08bd40dfd32fe3d935ea5a7f4cf4817f16c4eaf5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x08bd40dfd32fe3d935ea5a7f4cf4817f16c4eaf5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 150
  - 154
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is a public function taking a spender and a value
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  source: '0x08bd40dfd32fe3d935ea5a7f4cf4817f16c4eaf5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 152
  has: _approve(owner, spender, value);
  says: approve sets the allowance for the caller (owner = _msgSender on line 151)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x08bd40dfd32fe3d935ea5a7f4cf4817f16c4eaf5'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x08bd40dfd32fe3d935ea5a7f4cf4817f16c4eaf5'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x3390742ac0dce14ea6fcbd5ae02e2303c5d62ad9'
  fn: totalSupply()(uint256)
  is: 83904340000000000000000
  says: total supply at this address is 83,904.34 REUSD
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x3390742ac0dce14ea6fcbd5ae02e2303c5d62ad9'
  fn: symbol()(string)
  is: REUSD
  says: the token's symbol is REUSD
  for:
  - what
- id: paused
  call: '0x3390742ac0dce14ea6fcbd5ae02e2303c5d62ad9'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-3390742a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-133, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: REUSD proxy (EIP-1967 slot names implementation 0x08bd40df) permit
    uses ECDSA.recover against owner with no ERC-1271, approve is direct; supply 83,904.34 REUSD (18 decimals) and
    not paused; corrected supply wording after verify_card rejected the decimals'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; REUSD proxy slot names implementation 0x08bd40df, permit uses ECDSA.recover against owner with no ERC-1271 selectors, approve is direct; supply 83,904.34 REUSD and not paused."
  claims: "a2a4cd904e8c2cbeeb23bf46f3d6b9e8adc56714ee616984e2159ae5de9daea2"
related: []
---

## What happens

The REUSD token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is in use here: its total supply is 83,904.34 REUSD and it is not paused.

## Evidence

- [permit](https://etherscan.io/address/0x08bd40dfd32fe3d935ea5a7f4cf4817f16c4eaf5#code) recovers the signer with ECDSA and reverts unless it equals the owner; it never asks the owner's account.
- [approve](https://etherscan.io/address/0x08bd40dfd32fe3d935ea5a7f4cf4817f16c4eaf5#code) sets the caller's own allowance without a signature.
- [totalSupply](https://etherscan.io/address/0x3390742ac0dce14ea6fcbd5ae02e2303c5d62ad9) reads 83,904.34 REUSD and paused() is false, so the token is in use at this address.

## Reviewer notes

### Mechanism

This address is an ERC-1967 proxy whose EIP-1967 implementation slot names 0x08bd40dfd32fe3d935ea5a7f4cf4817f16c4eaf5 (REUSD); the proxy holds the token's state. The implementation's permit (@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol, lines 49-72) hashes the permit fields with the owner's nonce, calls ECDSA.recover (line 66), which calls the ecrecover precompile (ECDSA.sol, line 148), reverts unless the recovered address equals the owner argument (line 67), then calls _approve(owner, spender, value) (line 71). It never calls the owner's account: neither ERC-1271 selector is in the runtime code. approve (ERC20Upgradeable.sol, lines 150-154) calls _approve for msg.sender with no signature. Under EIP-8151, ecrecover returns empty output when the recovered account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. No other function in the verified source recovers a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for an owner with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the implementation runtime code, and permit (lines 49-72) has no branch that calls the owner.
- Ruled out: another signed function left out of this card: no other function in the verified source recovers a signature; Reusdv2.sol's own functions (initialize, mint, burn, pause, unpause, upgrade) check roles on msg.sender.
- Ruled out: an unused or dormant contract: totalSupply() at this proxy is 83,904.34 REUSD and paused() is false at block 26,438,999.
- Ruled out: the implementation 0x08bd40dfd32fe3d935ea5a7f4cf4817f16c4eaf5 as the card's address: it is never used alone; this proxy holds the state and its EIP-1967 implementation slot names it.
- Ruled out: a break with nobody migrating: the dossier's scan has no replays for this row, and the code calls the ecrecover precompile through plain Solidity with no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
