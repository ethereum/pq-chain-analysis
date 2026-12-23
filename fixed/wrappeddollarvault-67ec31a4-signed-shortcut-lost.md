---
id: wrappeddollarvault-67ec31a4-signed-shortcut-lost
format: 2
title: usUSDS++ holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67ec31a47a4126a66c7bb2fe017308cf5832a4db'
  name: WrappedDollarVault
  project: usual
  code: verified
  code_url: https://etherscan.io/address/0x5da604f9d346ff06164a4e46dd9ab28d85b6e73a#code
  proxy_of: '0x5da604f9d346ff06164a4e46dd9ab28d85b6e73a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9c658edec55a3d53969621bb089ba55751faf1fb'
value:
  usd: 156
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0x67ec31a47a4126a66c7bb2fe017308cf5832a4db'
  fn: symbol()(string)
  is: usUSDS++
  says: the token at this address is usUSDS++
  for:
  - what
- id: asset
  call: '0x67ec31a47a4126a66c7bb2fe017308cf5832a4db'
  fn: asset()(address)
  is: '0xa3931d71877c0e7a3148cb7eb4463524fec27fbd'
  says: the vault's asset is sUSDS
  for:
  - what
- id: held
  call: '0xa3931d71877c0e7a3148cb7eb4463524fec27fbd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x67ec31a47a4126a66c7bb2fe017308cf5832a4db'
  is: '139109228570885372692'
  says: the vault holds 139.1 sUSDS deposited by its holders
  for:
  - what
  - whose
- id: supply
  call: '0x67ec31a47a4126a66c7bb2fe017308cf5832a4db'
  fn: totalSupply()(uint256)
  is: '144506073100773314557'
  says: the vault has shares outstanding held by its users
  for:
  - whose
- id: paused
  call: '0x67ec31a47a4126a66c7bb2fe017308cf5832a4db'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused at the block
  for:
  - notes
- id: permit-fn
  selector: '0x5da604f9d346ff06164a4e46dd9ab28d85b6e73a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs has permit
  for:
  - what
- id: approve-fn
  selector: '0x5da604f9d346ff06164a4e46dd9ab28d85b6e73a'
  fn: approve(address,uint256)
  says: the code that runs has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x5da604f9d346ff06164a4e46dd9ab28d85b6e73a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5da604f9d346ff06164a4e46dd9ab28d85b6e73a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recover
  source: '0x5da604f9d346ff06164a4e46dd9ab28d85b6e73a'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-eq
  source: '0x5da604f9d346ff06164a4e46dd9ab28d85b6e73a'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 69
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the holder
  for:
  - evidence-1
- id: approve-body
  source: '0x5da604f9d346ff06164a4e46dd9ab28d85b6e73a'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 150
  - 153
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
- id: team
  source: '0x5da604f9d346ff06164a4e46dd9ab28d85b6e73a'
  file: src/WrappedDollarVault.sol
  line: 68
  has: /// @author Usual Labs
  says: the verified source names Usual Labs as its author
  for:
  - project
- id: impl-a-unused
  call: '0x5da604f9d346ff06164a4e46dd9ab28d85b6e73a'
  fn: totalSupply()(uint256)
  is: '0'
  says: the implementation is not used on its own
  for:
  - notes
- id: impl-b-unused
  call: '0x02463e2e544737a76575ce1e3ae4f2d7feb8a9af'
  fn: totalSupply()(uint256)
  is: '0'
  says: the removed implementation is not used on its own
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
- who: r-67ec31a4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: usUSDS++ proxy (verified WrappedDollarVault): permit accepts only an ECDSA signature (no override,
    no ERC-1271), guarded only by deadline and nonce; approve works directly; not paused. Holds 139.1 sUSDS plus
    1 USDS (about 56) for share holders. Project usual from the ''@author Usual Labs'' line (line 68; refuter confirmed
    note 3). Copy in use of the removed implementation 0x02463e2e. PQ-19, INFORMATIONAL. Refuter agreed; no correction
    by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: usUSDS++ proxy (verified WrappedDollarVault): permit accepts only an ECDSA signature (no override, no ERC-1271), guarded only by deadline and nonce; approve works directly; not paused. Holds 139.1 ..."
  claims: "6fd6c2aeb97fca986883767664c124d6fc7b0d8619007eecb1d9eadcec95464e"
related: []
---

## What happens

The usUSDS++ vault token, which holds sUSDS for its holders, lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x5da604f9d346ff06164a4e46dd9ab28d85b6e73a#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x5da604f9d346ff06164a4e46dd9ab28d85b6e73a#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy runs WrappedDollarVault, which inherits OpenZeppelin ERC20PermitUpgradeable and ERC20Upgradeable and overrides neither permit, approve nor _approve, so these are the functions that run. permit (ERC20PermitUpgradeable.sol, lines 49-72) checks the deadline, uses the holder's nonce, recovers the signer with ECDSA.recover (line 66) and reverts unless it equals the holder (lines 67-69), then sets the allowance. approve (ERC20Upgradeable.sol, lines 150-154) sets the caller's own allowance. Neither ERC-1271 selector is in the implementation's code. The vault's pause gates transfers through _update, not _approve, and paused() is false at the block. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. Nothing is locked: deposit, withdraw and redeem go through authorised routers, and a holder can still approve directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the implementation's code, and permit has no such branch (lines 49-72).
- Ruled out: a most-derived override of permit, approve or _approve in WrappedDollarVault: the vault source defines none of them.
- Ruled out: a paused or closed path: paused() is false at block 26,438,999; pause and unpause are gated by roles in the registry access contract.
- Ruled out: an unused address: this proxy has a supply of 144.5 tokens and holds 139.1 sUSDS at the block, and its EIP-1967 implementation is 0x5da604f9.
- Ruled out: other copies: implementation 0x5da604f9d346ff06164a4e46dd9ab28d85b6e73a and the removed implementation 0x02463e2e544737a76575ce1e3ae4f2d7feb8a9af have the same code hash and a totalSupply of 0 at the block (never used alone); no other proxy running this code is known to this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
