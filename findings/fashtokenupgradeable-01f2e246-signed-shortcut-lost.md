---
id: fashtokenupgradeable-01f2e246-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit and delegateBySig
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed path; approve and delegate stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01f2e2467e953e6922d41ead75c12ba109bca8d4'
  name: FashTokenUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x122ed200391872446355f0d5d6a5ffc6468b73e7#code
  proxy_of: '0x122ed200391872446355f0d5d6a5ffc6468b73e7'
  copies: 8
  family: 7c259982c4acf1b3c474d27ccdb2e0bd
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve and delegate directly instead of signing permit
  or delegateBySig.
evidence_level: source
checks:
- id: permit-recover
  source: '0x122ed200391872446355f0d5d6a5ffc6468b73e7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - evidence-1
  - justification
  - what
- id: delegatebysig-recover
  source: '0x122ed200391872446355f0d5d6a5ffc6468b73e7'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 177
  - 184
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x122ed200391872446355f0d5d6a5ffc6468b73e7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve-direct
  source: '0x122ed200391872446355f0d5d6a5ffc6468b73e7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 149
  - 153
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  source: '0x122ed200391872446355f0d5d6a5ffc6468b73e7'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 158
  - 161
  has: address account = _msgSender();
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0x122ed200391872446355f0d5d6a5ffc6468b73e7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's compiled code has permit
  for:
  - what
- id: sel-delegatebysig
  selector: '0x122ed200391872446355f0d5d6a5ffc6468b73e7'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's compiled code has delegateBySig
  for:
  - what
- id: supply
  call: '0x01f2e2467e953e6922d41ead75c12ba109bca8d4'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: cap
  call: '0x01f2e2467e953e6922d41ead75c12ba109bca8d4'
  fn: cap()(uint256)
  args: []
  is: '1000000000000000000000000000'
  says: 'the proxy was initialized: the cap is set only in initialize'
  for:
  - notes
- id: not-paused
  call: '0x01f2e2467e953e6922d41ead75c12ba109bca8d4'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-01f2e246, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FashTokenUpgradeable proxy: permit and delegateBySig accept only ECDSA, beside direct approve and
    delegate that the pause does not block: PQ-19, INFORMATIONAL. Initialized, not paused, zero supply at the block;
    who holds the minter role needs logs (open question). Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable:66-69) and delegateBySig (VotesUpgradeable:177-184) recover via ecrecover with no ERC-1271; approve and delegate act for msg.sender; supply 0, unpaused on node"
  claims: "bceaa78dcf1cfb42929699fecd3409ed6ae5a76e1e9a2cd7afa8464ba139534b"
related: []
---

## What happens

This token lets a holder approve a spender or delegate votes by an ECDSA signature (permit, delegateBySig) or by a direct call. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. No tokens exist at the block: the total supply is zero.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x122ed200391872446355f0d5d6a5ffc6468b73e7#code) recover the signer with ECDSA and require it to be the holder; no ERC-1271 path.
- [approve and delegate](https://etherscan.io/address/0x122ed200391872446355f0d5d6a5ffc6468b73e7#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy running FashTokenUpgradeable, an OpenZeppelin ERC-20 with permit, votes, cap, pause, roles and UUPS upgrades. permit (ERC20PermitUpgradeable, lines 49-72) recovers the EIP-712 signature with ECDSA.recover, which calls ecrecover, reverts unless the recovered address equals owner, then sets the allowance. delegateBySig (VotesUpgradeable, lines 166-185) recovers the signer the same way and delegates that signer's votes. Under EIP-8151 ecrecover returns nothing for an account with real code, so such a holder can no longer use either signed function. approve (ERC20Upgradeable, lines 149-153) and delegate (VotesUpgradeable, lines 158-161) do the same acts for msg.sender with no signature, so nothing is locked. At the block the proxy is initialized (cap is 1e27), not paused, and its total supply is zero.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: no isValidSignature anywhere in the verified source of the implementation.
- Ruled out: an uninitialized implementation-only address: the proxy answers cap() = 1e27, set only in initialize, so this proxy was initialized and runs with its own state.
- Ruled out: a pause that closes the path: paused() is false at the block.
- Ruled out: a rated issue that breaks by itself: the recovery goes through ECDSA.recover with all gas, no fixed gas amount in the source.

### Questions

- Does any account hold the MINTER or ADMIN role of this proxy at the block (its RoleGranted and RoleRevoked logs)? With none, no token can ever be minted and the signed paths have no holder to serve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
