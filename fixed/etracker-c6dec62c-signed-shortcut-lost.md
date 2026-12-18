---
id: etracker-c6dec62c-signed-shortcut-lost
format: 2
title: oTFYe holders whose accounts take real code lose permit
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
  address: '0xc6dec62c975f20e60635ddd1341f3ea35bc284c5'
  name: ETracker
  code: verified
  code_url: https://etherscan.io/address/0xba3bac0e1fa55c8c2577d0686ce57fe376508c34#code
  proxy_of: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xc6dec62c975f20e60635ddd1341f3ea35bc284c5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  says: the proxy runs the ETracker implementation
  for:
  - what
- id: symbol
  call: '0xc6dec62c975f20e60635ddd1341f3ea35bc284c5'
  fn: symbol()(string)
  is: oTFYe
  says: the token's symbol is oTFYe
  for:
  - what
- id: supply
  call: '0xc6dec62c975f20e60635ddd1341f3ea35bc284c5'
  fn: totalSupply()(uint256)
  is: '1000000000000000000'
  says: 'the token has a supply of 1 token at this address: it is in use here'
  for:
  - what
- id: held
  call: '0xc6dec62c975f20e60635ddd1341f3ea35bc284c5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb'
  is: '1000000000000000000'
  says: the whole supply sits in Morpho Blue, held for whoever deposited it
  for:
  - whose
- id: paused
  call: '0xc6dec62c975f20e60635ddd1341f3ea35bc284c5'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - what
- id: permit-def
  source: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets the allowance on the signing holder's own tokens
  for:
  - what
  - whose
- id: ecrecover
  source: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve
  source: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 147
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-internal
  source: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 297
  - 308
  has: $._allowances[owner][spender] = value;
  says: _approve writes the allowance directly, without the pause-guarded _update
  for:
  - what
- id: pause-gate
  source: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PausableUpgradeable.sol'
  line: 36
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: the pause guard sits on _update, which moves tokens
  for:
  - what
- id: no-1271
  bytecode: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: upgrader
  call: '0xc6dec62c975f20e60635ddd1341f3ea35bc284c5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x1f7dbb3eaf6d247c01f0cd27feb10b3b659e5481'
  is: 'true'
  says: 0x1f7dbb3e holds the upgrader role at the block
  for:
  - notes
- id: upgrade-auth
  source: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  file: contracts/ETracker.sol
  lines:
  - 80
  - 84
  has: onlyRole(UPGRADER_ROLE)
  says: only the upgrader role can replace the implementation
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
- who: r-c6dec62c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: oTFYe (Obligate Trade Finance Yield EUR) proxy running ETracker: permit uses ECDSA only, with no
    ERC-1271 path; the pause guard stops only token moves, and paused() is false; approve still works directly.
    Confirmed INFORMATIONAL PQ-19, live. whose users: the whole supply of 1 token sits in Morpho Blue. Only the
    upgrader role, a live EOA, can replace the code. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and requires signer == owner (ERC20PermitUpgradeable.sol:64-65), no 1271 selector; approve stays direct; paused() false and pause guards only _update"
  claims: "c439d08f2048c8b41dfd6b73f5e415d7859f59e3a8bf71d9a41288d26123cde0"
related: []
---

## What happens

The oTFYe token lets a holder approve a spender by a direct approve call or by an ECDSA-signed permit. Permit is live: the token is not paused, and pausing stops token moves, not approvals. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xba3bac0e1fa55c8c2577d0686ce57fe376508c34#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xba3bac0e1fa55c8c2577d0686ce57fe376508c34#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates every call to its EIP-1967 implementation, ETracker (OpenZeppelin ERC20Permit, upgradeable). permit (ERC20PermitUpgradeable.sol, lines 47-70) checks the deadline, uses the owner's nonce, recovers the signer with ECDSA.recover (line 64, which calls ecrecover at ECDSA.sol line 190) and requires it to equal the owner (line 65) before _approve sets the owner's allowance (line 69). approve (ERC20Upgradeable.sol, lines 143-147) sets the caller's own allowance. _approve (lines 275-308) writes the allowance without calling _update, and the pause modifier sits only on _update (ERC20PausableUpgradeable.sol, line 36), so pausing never stops permit or approve. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers. The upgrader role (held at the block by 0x1f7dbb3e..., an account with no code) can replace the implementation through upgradeToAndCall (ETracker.sol, lines 80-84).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code.
- Ruled out: a closed path: paused() is false at the block, and the pause guard sits only on transfers; the only per-signature guards are the deadline and the owner's nonce.
- Ruled out: a rated issue: no recovery is checked later on someone else's behalf and no fixed gas is given to the precompile; permit uses plain ecrecover.
- Ruled out: not in use: totalSupply() is 1 token, all of it held by Morpho Blue (0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb) at the block; the implementation at its own address is not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
