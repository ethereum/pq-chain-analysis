---
id: erc20fixedsupply-0c2b0f8a-signed-shortcut-lost
format: 2
title: Checkmate holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c2b0f8afbc36958807ee062715de74769e32acd'
  name: ERC20FixedSupply
  code: verified
  code_url: https://etherscan.io/address/0x0c2b0f8afbc36958807ee062715de74769e32acd#code
  copies: 2
  family: 65ec796f6f1dfe5947b49a408def4b34
  upgradeable: 'no'
  admin: '0x772b1d8878702ca9a134736fb147085d3e60fe23'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x0c2b0f8afbc36958807ee062715de74769e32acd'
  fn: name()(string)
  is: Checkmate
  says: the token's name is Checkmate
  for:
  - what
- id: permit-src
  source: '0x0c2b0f8afbc36958807ee062715de74769e32acd'
  file: contracts/token/ERC20/base/ERC20PermitBase.sol
  line: 16
  has: function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s) external {
  says: the token has an external permit function
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0c2b0f8afbc36958807ee062715de74769e32acd'
  file: contracts/token/ERC20/libraries/ERC20PermitStorage.sol
  lines:
  - 47
  - 48
  has: if (signer != owner) revert ERC20PermitInvalidSignature();
  says: permit recovers the signer with ecrecover and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve-src
  source: '0x0c2b0f8afbc36958807ee062715de74769e32acd'
  file: contracts/token/ERC20/base/ERC20Base.sol
  lines:
  - 16
  - 17
  has: ERC20Storage.layout().approve(_msgSender(), spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-store
  source: '0x0c2b0f8afbc36958807ee062715de74769e32acd'
  file: contracts/token/ERC20/libraries/ERC20Storage.sol
  lines:
  - 80
  - 83
  has: s.allowances[owner][spender] = value;
  says: the allowance is over the owner's own tokens
  for:
  - evidence-2
  - whose
- id: no-1271
  bytecode: '0x0c2b0f8afbc36958807ee062715de74769e32acd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x0c2b0f8afbc36958807ee062715de74769e32acd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: guards
  source: '0x0c2b0f8afbc36958807ee062715de74769e32acd'
  file: contracts/token/ERC20/libraries/ERC20PermitStorage.sol
  lines:
  - 42
  - 45
  has: if (block.timestamp > deadline) revert ERC20PermitExpired(deadline);
  says: permit's only guards are a nonzero owner, the signer's own deadline and the owner's nonce
  for:
  - what
- id: no-pause
  selector: '0x0c2b0f8afbc36958807ee062715de74769e32acd'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
- id: nonce
  call: '0x0c2b0f8afbc36958807ee062715de74769e32acd'
  fn: nonces(address)(uint256)
  args:
  - '0x772b1d8878702ca9a134736fb147085d3e60fe23'
  is: '0'
  says: permit nonces are readable at the block; the owner's is 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0c2b0f8a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-66, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept, with one sentence added by its author for the rule change of #1193: permit is live at the block,
    with no pause, guarded only by a nonzero owner, the signer''s own deadline and the owner''s nonce, none of which
    a setter changes. The Checkmate token''s permit accepts only an ecrecover result equal to the holder, with approve
    as the direct path: PQ-19, INFORMATIONAL, as before. The refuter had agreed.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit checks only ecrecover==owner (ERC20PermitStorage.sol:47-48), no 1271 selector; approve (ERC20Base.sol:16-17) remains; guards at 42-45 read, no pause: path live"
  claims: "663b776311522a415d714cea59568164d5d9010fa93d15b023b77e7e14463f47"
related: []
---

## What happens

The Checkmate token lets a holder grant an allowance with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve stays open. Permit is live: no pause; only a deadline and nonce guard it.

## Evidence

- [permit](https://etherscan.io/address/0x0c2b0f8afbc36958807ee062715de74769e32acd#code) recovers the signer with ecrecover and reverts unless it equals the owner.
- [approve](https://etherscan.io/address/0x0c2b0f8afbc36958807ee062715de74769e32acd#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

ERC20PermitBase.permit (line 16) calls ERC20PermitStorage.permit, which hashes the EIP-712 Permit struct, recovers the signer with ecrecover (line 47) and reverts unless it equals owner (line 48), then sets the allowance through ERC20Storage.approve. ERC20Base.approve (line 16) sets the same allowance for _msgSender() with no signature. The contract never asks an owner with code through ERC-1271. The token is immutable (no proxy); its supply is 1e27 base units (18 decimals). Guards on permit at the block: owner nonzero, the signer's deadline, the owner's nonce (lines 42-45); no pause exists, and no setter changes any of them (the owner's functions are transferOwnership, setTokenURI and token recovery).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code, and permit compares only the recovered address (line 48).
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas forwarded (line 47).
- Ruled out: the ERC-2771 forwarder path: _msgSender trusts the ForwarderRegistry or an approved forwarder; any signature check there is in another contract, not here.
- Ruled out: another party relying on a signature checked later: permit is checked and used in the same call.
- Ruled out: the dossier lists no transactions that called this address in the 90 days to the block, and no recoveries; the card states no activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
