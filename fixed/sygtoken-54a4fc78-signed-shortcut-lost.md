---
id: sygtoken-54a4fc78-signed-shortcut-lost
format: 2
title: Fund token holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code; approve still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54a4fc78431f9201824643e99bec891bb7462a1d'
  name: SygToken
  project: sygnum
  code: verified
  code_url: https://etherscan.io/address/0x7030fe438be6ed196b8886616bbf5a245c267339#code
  proxy_of: '0x7030fe438be6ed196b8886616bbf5a245c267339'
  copies: 3
  family: 735a31d76c6e00e4393c8297911d8aa4
  upgradeable: 'yes'
value:
  usd: 34
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Tell whitelisted holders to call approve directly instead of signing a permit once their accounts take real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7030fe438be6ed196b8886616bbf5a245c267339'
  file: libs/ERC20/ERC20Core.sol
  line: 267
  has: address _recoveredAddress = ecrecover(
  says: _permit recovers the signer of the permit digest with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: compare
  source: '0x7030fe438be6ed196b8886616bbf5a245c267339'
  file: libs/ERC20/ERC20Core.sol
  lines:
  - 291
  - 293
  has: if (_recoveredAddress == address(0) || _recoveredAddress != _owner) revert InvalidSigner();
  says: the permit reverts unless the recovered address is the owner, then sets the owner's allowance
  for:
  - evidence-1
  - justification
  - what
- id: permit-gate
  source: '0x7030fe438be6ed196b8886616bbf5a245c267339'
  file: apps/tokenization/SygToken/contracts/ERC20SygToken.sol
  line: 101
  has: ) public override requiresAuth onlyTokenUser(_owner) whenNotPaused {
  says: permit needs an authorised caller, a whitelisted owner and an unpaused token
  for:
  - what
- id: approve
  source: '0x7030fe438be6ed196b8886616bbf5a245c267339'
  file: apps/tokenization/SygToken/contracts/ERC20SygToken.sol
  lines:
  - 73
  - 78
  has: return _approve(msg.sender, _spender, _amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x7030fe438be6ed196b8886616bbf5a245c267339'
  has: 631626ba7e
  absent: true
  says: the implementation never pushes the ERC-1271 selector, so it never asks an owner's account
  for:
  - evidence-1
  - what
- id: paused
  call: '0x54a4fc78431f9201824643e99bec891bb7462a1d'
  fn: isPaused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: permit-open
  call: '0x7427f3e0e32eb1ee19516aa5c6abc99267a3ec89'
  fn: canCall(address,bytes4)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0xd505accf'
  from: '0x54a4fc78431f9201824643e99bec891bb7462a1d'
  is: true
  says: the permission manager lets an arbitrary caller submit a permit to this token
  for:
  - what
- id: manager
  storage: '0x54a4fc78431f9201824643e99bec891bb7462a1d'
  slot: '0x1fa5656f3245be71aa51744436d19e5d46b909e499930c5c32c93901cab52900'
  is: '0x7427f3e0e32eb1ee19516aa5c6abc99267a3ec89'
  says: the token's permission manager is 0x7427f3e0e32eb1ee19516aa5c6abc99267a3ec89
  for:
  - what
- id: holder-user
  call: '0x54a4fc78431f9201824643e99bec891bb7462a1d'
  fn: isTokenUser(address)(bool)
  args:
  - '0x2477e621daa06d866003f5b112fd030721b27f0b'
  is: true
  says: 0x2477e621daa06d866003f5b112fd030721b27f0b is a whitelisted token user
  for:
  - evidence-2
- id: holder-approve
  call: '0x7427f3e0e32eb1ee19516aa5c6abc99267a3ec89'
  fn: canCall(address,bytes4)(bool)
  args:
  - '0x2477e621daa06d866003f5b112fd030721b27f0b'
  - '0x095ea7b3'
  from: '0x54a4fc78431f9201824643e99bec891bb7462a1d'
  is: true
  says: the permission manager lets that whitelisted holder call approve on this token
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0x7030fe438be6ed196b8886616bbf5a245c267339'
  file: apps/tokenization/SygToken/contracts/SygToken.sol
  line: 15
  has: '@author SYGNUM AG - Blockchain team 3301'
  says: the verified source names Sygnum as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-54a4fc78, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Sygnum FILQ-A token proxy: permit ecrecover only, approve stays for whitelisted holders; PQ-19
    INFORMATIONAL, candidate. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The SygToken proxy's permit uses ecrecover == owner with no ERC-1271, and approve is open to whitelisted holders. The project is backed by a source check. PQ-19 INFORMATIONAL; the whose question keeps it a candidate."
  claims: "a227279ca62398f94f22f8c8eafabfc8d3ef356e1662485a5bb2e7a0d8c3d2f5"
related: []
---

## What happens

This fund token lets a whitelisted holder approve a spender with an ECDSA-signed permit, which any caller may submit, or by calling approve itself. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x7030fe438be6ed196b8886616bbf5a245c267339#code) recovers the signer with ecrecover and reverts unless it is the owner; it never asks the owner's account.
- [approve](https://etherscan.io/address/0x7030fe438be6ed196b8886616bbf5a245c267339#code) sets the caller's own allowance without a signature; a whitelisted holder may call it.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for SygToken (name at the block: Fidelity USD Digital Liquidity Fund-Acc, FILQ-A). permit (ERC20SygToken.sol lines 93-103) requires requiresAuth on the caller, onlyTokenUser(owner) and not paused, then _permit (ERC20Core.sol lines 247-297) checks the deadline, uses and bumps the owner's nonce, recovers the EIP-712 Permit digest with a plain ecrecover (no library) and reverts unless the result is non-zero and equals the owner, then sets the allowance. There is no ERC-1271 or code-first branch. approve (ERC20SygToken.sol lines 73-78) sets msg.sender's allowance with requiresAuth and whenNotPaused only. Guards at the block: isPaused is false; the permission manager (SygFactory proxy 0x7427f3e0...) answers canCall true for permit from an arbitrary caller, so any relayer may submit; a whitelisted holder (0x2477e621..., a token user with a balance) gets canCall true for approve. The signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: _permit compares the ecrecover result with the owner only (ERC20Core.sol lines 267-291) and the implementation's code holds no PUSH4 of 0x1626ba7e.
- Ruled out: a signature library tried before ERC-1271 (OpenZeppelin, Solady): none is used; the recovery is the raw precompile.
- Ruled out: a dormant or closed path: the token is not paused and permit is callable by any caller at the block.
- Ruled out: a rated issue: the signature is checked in the same call that uses it, so it is not a signature another party already relies on; no gas amount is fixed for the recovery in the source.
- Ruled out: a direct path that a holder cannot use: a whitelisted holder at the block gets canCall true for approve; a non-whitelisted address does not, but permit also requires the owner to be a token user.

### Questions

- Whose are the 34 USDC this token address holds (tokens sent to it by mistake by users, or the operator's)? Only recoverFunds, behind the permission manager, moves them; who sent them needs the USDC transfer logs to this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
