---
id: stusr-6c8984bc-signed-shortcut-lost
format: 2
title: Staked USR permit stops for holders whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for a holder whose account takes real code; a direct approve sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c8984bc7dbbedaf4f6b2fd766f16ebb7d10aab4'
  name: StUSR
  code: verified
  code_url: https://etherscan.io/address/0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7#code
  proxy_of: '0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7'
  copies: 1
  upgradeable: 'yes'
  admin: '0xeb88058615eaf3e4833af053484012c4d6cbfa37'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to set allowances with a direct approve before their account takes real code.
evidence_level: source
checks:
- id: name
  call: '0x6c8984bc7dbbedaf4f6b2fd766f16ebb7d10aab4'
  fn: name()(string)
  is: Staked USR
  says: the proxy answers the token's name at the block
  for:
  - what
- id: impl-slot
  storage: '0x6c8984bc7dbbedaf4f6b2fd766f16ebb7d10aab4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7'
  says: the proxy's EIP-1967 slot names the implementation whose source this card reads
  for:
  - notes
- id: supply
  call: '0x6c8984bc7dbbedaf4f6b2fd766f16ebb7d10aab4'
  fn: totalSupply()(uint256)
  is: 2052824488000665981616207
  says: the token has supply outstanding at the block
  for:
  - what
  - whose
- id: held-usr
  call: '0x66a1e37c9b0eaddca17d3662d6c05f4decf3e110'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6c8984bc7dbbedaf4f6b2fd766f16ebb7d10aab4'
  is: 2052824488000665981616207
  says: the contract holds the same amount of USR as the stUSR supply
  for:
  - whose
- id: deposit
  source: '0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7'
  file: contracts/StUSR.sol
  lines:
  - 34
  - 36
  has: IERC20Metadata usr = super.underlyingToken(); super._mint(_receiver, shares); usr.safeTransferFrom(msg.sender,
    address(this), _usrAmount);
  says: a deposit mints stUSR and takes the caller's USR into the contract
  for:
  - whose
- id: withdraw
  source: '0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7'
  file: contracts/StUSR.sol
  lines:
  - 80
  - 83
  has: super._burn(msg.sender, shares); IERC20Metadata usr = super.underlyingToken(); usr.safeTransfer(_receiver,
    _usrAmount);
  says: a withdrawal burns stUSR and pays USR out to the receiver
  for:
  - whose
- id: rebasing
  source: '0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7'
  file: contracts/ERC20RebasingUpgradeable.sol
  lines:
  - 12
  - 15
  has: This contract is an ERC20-like token that uses a rebasing mechanism.
  says: the token is an ERC-20-like token with a rebasing mechanism
  for:
  - what
- id: permit-ecdsa
  source: '0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7'
  file: contracts/ERC20RebasingPermitUpgradeable.sol
  line: 68
  has: address signer = ECDSA.recover(hash, _v, _r, _s);
  says: permit recovers the signer from the signature with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7'
  file: contracts/ERC20RebasingPermitUpgradeable.sol
  lines:
  - 69
  - 71
  has: if (signer != _owner) { revert ERC2612InvalidSigner(signer, _owner); }
  says: the recovered address must be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7'
  file: contracts/ERC20RebasingPermitUpgradeable.sol
  line: 73
  has: _approve(_owner, _spender, _value);
  says: permit then sets that owner's allowance for the spender
  for:
  - what
- id: permit-deadline
  source: '0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7'
  file: contracts/ERC20RebasingPermitUpgradeable.sol
  lines:
  - 60
  - 62
  has: if (block.timestamp > _deadline) { revert ERC2612ExpiredSignature(_deadline); }
  says: permit's only guard before the signature check is the deadline
  for:
  - notes
- id: permit-inherits
  source: '0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7'
  file: contracts/ERC20RebasingPermitUpgradeable.sol
  line: 21
  has: abstract contract ERC20RebasingPermitUpgradeable is Initializable, ERC20RebasingUpgradeable, IERC20Permit,
    EIP712Upgradeable, NoncesUpgradeable {
  says: the permit base adds EIP-712 and nonces, with no pause or owner base
  for:
  - notes
- id: token-inherits
  source: '0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7'
  file: contracts/StUSR.sol
  line: 11
  has: contract StUSR is ERC20RebasingPermitUpgradeable, IStUSR {
  says: the token inherits only the rebasing permit base
  for:
  - notes
- id: ecdsa-zero
  source: '0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 145
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0)); }
  says: when ecrecover returns nothing the library treats the signature as invalid
  for:
  - what
- id: ecdsa-throw
  source: '0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 166
  - 167
  has: else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();
  says: recover reverts instead of returning an address
  for:
  - what
- id: approve-direct
  source: '0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7'
  file: contracts/ERC20RebasingUpgradeable.sol
  lines:
  - 190
  - 193
  has: address owner = _msgSender(); _approve(owner, _spender, _underlyingTokenAmount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's runtime code has the permit function
  for:
  - notes
- id: approve-sel
  selector: '0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7'
  fn: approve(address,uint256)
  says: the implementation's runtime code has a direct approve
  for:
  - notes
- id: no-1271
  bytecode: '0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - evidence-3
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector is absent too
  for:
  - evidence-3
- id: permit-live
  call: '0x6c8984bc7dbbedaf4f6b2fd766f16ebb7d10aab4'
  data: '0xd505accf000000000000000000000000c4ced3669875e9a5107e82720f495619d74272e800000000000000000000000066a1e37c9b0eaddca17d3662d6c05f4decf3e1100000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000006b49d200000000000000000000000000000000000000000000000000000000000000001b37e762f4361528a171a6230a07b86a93dcfc8e4fd06dd12cf2df89635b9c7f466811e4dcc668f494a3cc2f1aadc8db2f8ca97bdcff5f66e4b59ee9ccb402c8aa'
  is: 0x
  says: a permit signed by an account with no code is accepted at the proxy
  for:
  - notes
- id: signer-no-code
  code: '0xc4ced3669875e9a5107e82720f495619d74272e8'
  is: empty
  says: the account that signed the permit has no code at the block
  for:
  - notes
- id: approve-works
  call: '0x6c8984bc7dbbedaf4f6b2fd766f16ebb7d10aab4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000003'
  is: true
  says: a direct approve from an ordinary account succeeds at the proxy
  for:
  - evidence-2
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns nothing for a recovered account with real code and keeps a delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6c8984bc, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The live Staked USR proxy (EIP-1967 implementation 0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7, a
    10,724-byte build of the same source as 0x6c2a686e): permit recovers the signer with ECDSA and requires the
    owner, neither ERC-1271 selector is present, and a direct approve sets the same allowance, so a holder whose
    account takes real code loses only the signed approval. The card stands on this proxy''s own state (name Staked
    USR, 2.052e24 supply) and carries no claim from the TEST_V2 copy 0x55f0c483. The contract line reads StUSR from
    the verified source while the chain answers Staked USR. The /bin/bash value counts only ETH and priced tokens;
    the contract holds 2.05e24 USR backing the supply, so no funds depend on permit because approve stays open,
    not because nothing is held. The EIP-8151 premise is the study''s spec ref, not a replay, and the dossier holds
    none. The refuter agreed. INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the owner, neither ERC-1271 selector is present, and a direct approve at the block returns true, so only the signed approval is lost."
  claims: "bd03302cc8fbf1eeaa29495477ba0588956778b83217cf469bf754ca7f19a7a2"
related: []
---

## What happens

Staked USR is a live rebasing ERC-20 whose permit sets an allowance from an ECDSA signature. The signer must recover to the owner, so a holder whose account takes real code loses permit; an EIP-7702 delegation still signs. A direct approve sets the same allowance, so no funds depend on permit.

## Evidence

- [permit](https://etherscan.io/address/0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call.
- [approve](https://etherscan.io/address/0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7#code) sets the caller's own allowance without a signature; a call at the block returns true.
- [The code](https://etherscan.io/address/0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7#code) holds neither ERC-1271 selector, so a holder with real code has no account-based alternative.

## Reviewer notes

### Mechanism

permit (contracts/ERC20RebasingPermitUpgradeable.sol, lines 51-74) hashes the EIP-712 struct of owner, spender, value, nonce and deadline (line 64), recovers the signer with ECDSA.recover (line 68) and reverts ERC2612InvalidSigner unless the recovered address is the _owner argument (lines 69-71), then writes the allowance through _approve (line 73). ECDSA.recover reverts ECDSAInvalidSignature when ecrecover returns the zero address (ECDSA.sol lines 142-144 and 163-167). Nothing asks the owner's account: neither isValidSignature selector is in the implementation's 10,724-byte runtime code, and permit has no code branch. approve (contracts/ERC20RebasingUpgradeable.sol, lines 190-194) writes the caller's own allowance with no signature. The proxy delegates through the EIP-1967 slot to 0xba1600735a039e2b3bf1d1d2f1a7f80f45973da7, whose verified source this is.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with real code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the implementation's runtime code, and permit has no code branch.
- Ruled out: a pause or owner gate on permit: the token inherits only the rebasing permit base, which adds EIP-712 and nonces (no Pausable or Ownable), and permit's own guard is the deadline (lines 60-62).
- Ruled out: a second signed path in this contract: the implementation's source recovers a signature only in permit; depositWithPermit passes the caller's permit for the underlying USR token to that token inside a try/catch, so the check that can fail there is USR's, not this address's.
- Ruled out: an unused implementation or a test deployment: this address is the proxy in use, its name reads Staked USR, its supply is 2.05e24, and it holds the same amount of USR.
- Ruled out: a fixed gas amount that breaks on activation day: neither permit nor the library's ecrecover call carries a gas limit, so nothing here fails with nobody migrating.
- Ruled out: a signature checked again after another party relied on it: permit checks the signature in the same call that sets the allowance, so nothing is re-checked later.
- Ruled out: a replay: the dossier lists none for this code, so the finding rests on the verified source and the calls read at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
