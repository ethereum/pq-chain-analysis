---
id: galafilm-e344fb85-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code can no longer sign permits
status: confirmed
severity: INFORMATIONAL
justification: Permit stops only for holders who move their accounts to real code; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe344fb85b4fab79e0ef32ce77c00732ce8566244'
  name: GalaFilm
  code: verified
  code_url: https://etherscan.io/address/0xacc36ebdc4b394f0b03ee2bbd1a6b701c0ab15cd#code
  proxy_of: '0xacc36ebdc4b394f0b03ee2bbd1a6b701c0ab15cd'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permits stop working once their account takes real code, and that approve stays open to
  them.
evidence_level: source
checks:
- id: paused
  call: '0xe344fb85b4fab79e0ef32ce77c00732ce8566244'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the token is not paused, so permit and approve can run
  for:
  - evidence-3
  - what
- id: supply
  call: '0xe344fb85b4fab79e0ef32ce77c00732ce8566244'
  fn: totalSupply()(uint256)
  args: []
  is: '5093485637381423'
  says: the token at this address was set up and has a supply
  for:
  - evidence-3
- id: no-1271
  bytecode: '0xacc36ebdc4b394f0b03ee2bbd1a6b701c0ab15cd'
  has: 1626ba7e
  absent: true
  says: the token code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xacc36ebdc4b394f0b03ee2bbd1a6b701c0ab15cd'
  has: 0b135d3f
  absent: true
  says: nor the selector in the shifted form some compilers emit
  for:
  - evidence-1
  - what
- id: permit-entry
  source: '0xacc36ebdc4b394f0b03ee2bbd1a6b701c0ab15cd'
  file: contracts/GalaFilm.sol
  lines:
  - 196
  - 212
  has: super.permit(_owner, _spender, _value, _deadline, _v, _r, _s);
  says: the token's permit checks the blocklist and the pause, then runs the standard permit
  for:
  - evidence-2
  - what
- id: permit-pause
  source: '0xacc36ebdc4b394f0b03ee2bbd1a6b701c0ab15cd'
  file: contracts/GalaFilm.sol
  line: 209
  has: whenNotPaused
  says: permit runs only while the token is not paused
  for:
  - evidence-2
  - what
- id: permit-recover
  source: '0xacc36ebdc4b394f0b03ee2bbd1a6b701c0ab15cd'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xacc36ebdc4b394f0b03ee2bbd1a6b701c0ab15cd'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: ecdsa-ecrecover
  source: '0xacc36ebdc4b394f0b03ee2bbd1a6b701c0ab15cd'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile
  for:
  - what
- id: approve-gala
  source: '0xacc36ebdc4b394f0b03ee2bbd1a6b701c0ab15cd'
  file: contracts/GalaFilm.sol
  lines:
  - 102
  - 111
  has: return super.approve(_spender, _value);
  says: approve checks the blocklist and the pause, then runs the standard approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-erc20
  source: '0xacc36ebdc4b394f0b03ee2bbd1a6b701c0ab15cd'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the allowance of the caller, the same act permit does
  for:
  - evidence-2
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e344fb85, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GalaFilm token proxy: permit recovers with ECDSA only and requires the holder, approve sets the same
    allowance under the same pause and blocklist checks: PQ-19 INFORMATIONAL. Live: paused() is false at block 26438999
    and supply is outstanding. Correction: the deployer does not hold the admin role, so the card names no pauser.
    Refuter agreed; card check accepted.'
- who: "reader-75"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (ERC20PermitUpgradeable.sol:71-72), approve (GalaFilm.sol:102-111) sets the same allowance under the same guards; paused() false at the block"
  claims: "e73df60970d59cc0cbcb20a2fc0cb250cf7e54e2c381d8c31816b8fcd531d326"
related: []
---

## What happens

This token sets an allowance by approve or by a signed permit, which must recover with ECDSA to the holder. Permit is open: the token is not paused. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xacc36ebdc4b394f0b03ee2bbd1a6b701c0ab15cd#code) recovers the signature with ECDSA and requires the signer to be the holder; it asks no ERC-1271 wallet.
- [approve](https://etherscan.io/address/0xacc36ebdc4b394f0b03ee2bbd1a6b701c0ab15cd#code) sets the same allowance for the caller directly, under the same pause and blocklist checks as permit.
- [The token's proxy](https://etherscan.io/address/0xe344fb85b4fab79e0ef32ce77c00732ce8566244#readProxyContract) runs this code, has tokens in circulation and is not paused at the block.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy; its implementation slot points to the GalaFilm token code. permit (GalaFilm.sol 196-212) checks the blocklist for owner and spender and whenNotPaused, then calls ERC20PermitUpgradeable.permit (lines 56-75): deadline, nonce, EIP-712 hash, ECDSAUpgradeable.recover (ecrecover at line 139), require signer == owner, then _approve. approve (GalaFilm.sol 102-111) runs the same blocklist and pause guards and calls ERC20Upgradeable.approve, which approves for msg.sender (lines 141-143).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the implementation source has no isValidSignature, and its runtime code has neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a global guard other than the pause on permit: the blocklist is per account, and the deadline and nonce are per signature.
- Ruled out: the implementation 0xacc36ebdc4b394f0b03ee2bbd1a6b701c0ab15cd alone: its row was removed as not in use; this proxy is the address in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
