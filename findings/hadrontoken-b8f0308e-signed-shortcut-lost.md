---
id: hadrontoken-b8f0308e-signed-shortcut-lost
format: 2
title: JUSD holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Permit fails only after a holder moves to real code; approve by direct call still sets the allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8f0308e30013166b4f0886ada91f3c04f594126'
  name: HadronToken
  code: verified
  code_url: https://etherscan.io/address/0x8b98bcd9b1f8ae112fb2b58b45c3bc9a75cc4d0e#code
  proxy_of: '0x8b98bcd9b1f8ae112fb2b58b45c3bc9a75cc4d0e'
  copies: 23
  family: 1aa16d3524ba199f8a8fdd3ddcf113f8
  upgradeable: 'no'
  admin: '0x4866b62a6e7cd6f66370d0cbef79ab0fc4572068'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use a direct approve call once their accounts take real code, as permit no longer works
  for them.
evidence_level: source
checks:
- id: recover
  source: '0x8b98bcd9b1f8ae112fb2b58b45c3bc9a75cc4d0e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x8b98bcd9b1f8ae112fb2b58b45c3bc9a75cc4d0e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x8b98bcd9b1f8ae112fb2b58b45c3bc9a75cc4d0e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - evidence-1
  - what
  - whose
- id: approve
  source: '0x8b98bcd9b1f8ae112fb2b58b45c3bc9a75cc4d0e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: sym
  call: '0xb8f0308e30013166b4f0886ada91f3c04f594126'
  fn: symbol()(string)
  is: JUSD
  says: the token at this address is JUSD
  for:
  - what
- id: supply
  call: '0xb8f0308e30013166b4f0886ada91f3c04f594126'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at this address at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b8f0308e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. This initialized HadronToken clone, named JUSD on
    chain, accepts permit only when ECDSA recovers the holder (lines 71-72), with no ERC-1271 path, while approve
    sets the caller''s allowance with no signature; it breaks only if a holder moves its own account to code, so
    the old LOW becomes an INFORMATIONAL migration notice. It is dormant (supply 0) but not closed, since its multisig
    owner can mint. The explorer label does not match the on-chain name and was left out; project is empty because
    the source names the code''s author, not this deployment''s operator. The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit recovers via ECDSA and requires signer==holder (ERC20PermitUpgradeable.sol:71-72) while approve sets the same allowance directly (ERC20Upgradeable.sol:141-145); node confirms JUSD, supply 0"
  claims: "2d65c6125f0aeabc29baf8ea828b1235cb256878135b06b558c9d99ad8f078f0"
related: []
---

## What happens

This JUSD token lets a holder grant an allowance by an ECDSA-signed permit or by a direct approve call. Permit requires the recovered signer to equal the holder, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working. No JUSD exists at this address at the block.

## Evidence

- [permit](https://etherscan.io/address/0x8b98bcd9b1f8ae112fb2b58b45c3bc9a75cc4d0e#code) recovers the signer with ECDSA and requires it to equal the holder before setting the allowance.
- [approve](https://etherscan.io/address/0x8b98bcd9b1f8ae112fb2b58b45c3bc9a75cc4d0e#code) sets the caller's allowance by a direct call, with no signature.

## Reviewer notes

### Mechanism

The address is a minimal clone of HadronToken (0x8b98...4d0e) with its own state, initialized as John Stablecoin (JUSD), owner a multisig wallet contract. permit (ERC20PermitUpgradeable lines 56-75) hashes the EIP-712 permit, recovers the signer with ECDSAUpgradeable.recover (ecrecover, line 139) and requires signer == owner, then calls _approve. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so permit reverts for that holder. approve (ERC20Upgradeable lines 141-145) and increaseAllowance set the same allowance for msg.sender without a signature, so nothing is locked. Total supply is 0 at the block, so no holder has a balance yet; the owner can mint.

### Checks

- Header facts: this address alone, at block 26,438,999; 23 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none, it compares only the recovered address (lines 71-72).
- Ruled out: unused implementation: this is a clone initialized with its own name, symbol and owner, not the implementation (name and owner read here; the implementation reads empty and zero).
- Ruled out: a replay failing under EIP-8151 alone: the family's one replay succeeds in both runs, so nothing breaks with nobody migrating.
- Ruled out: the explorer label 'Tether: USAT Token' is not used: the chain names this token John Stablecoin (JUSD).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
