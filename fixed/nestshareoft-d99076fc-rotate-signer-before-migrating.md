---
id: nestshareoft-d99076fc-rotate-signer-before-migrating
format: 2
title: 'Nest Perena Vault: a strategist signer, once set, must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: no signer is set. Once the owner sets one, it breaks only if that signer moves to real
  code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd99076fcfd61b3695c5a00740364a84ac8c46cba'
  name: NestShareOFT
  project: plumenetwork
  code: verified
  code_url: https://etherscan.io/address/0x0a1a2b83b3c56df4c76ee573ebdce36c0ec641e6#code
  proxy_of: '0x0a1a2b83b3c56df4c76ee573ebdce36c0ec641e6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x551296b4a0a4f51d4adaa623f5e69e7929a5677c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set only a key that stays a plain account or EIP-7702 delegation; replace it with setStrategistSigner before
  it takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0xd99076fcfd61b3695c5a00740364a84ac8c46cba'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000a1a2b83b3c56df4c76ee573ebdce36c0ec641e6'
  says: the proxy runs the NestShareOFT code at 0x0a1a2b83
  for:
  - what
- id: name
  call: '0xd99076fcfd61b3695c5a00740364a84ac8c46cba'
  fn: name()(string)
  is: Nest Perena Vault
  says: the share token's name is Nest Perena Vault
  for:
  - what
- id: checker
  source: '0x0a1a2b83b3c56df4c76ee573ebdce36c0ec641e6'
  file: contracts/NestShareOFT.sol
  line: 336
  has: if (!$.signatureChecker[msg.sender]) return 0xffffffff;
  says: only whitelisted callers get a positive answer
  for:
  - what
- id: unset-refused
  source: '0x0a1a2b83b3c56df4c76ee573ebdce36c0ec641e6'
  file: contracts/NestShareOFT.sol
  line: 339
  has: if (signer == address(0)) return 0xffffffff;
  says: an unset strategist signer refuses every check
  for:
  - justification
  - what
- id: recover
  source: '0x0a1a2b83b3c56df4c76ee573ebdce36c0ec641e6'
  file: contracts/NestShareOFT.sol
  line: 345
  has: ECDSA.tryRecover(wrapped, _signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0a1a2b83b3c56df4c76ee573ebdce36c0ec641e6'
  file: contracts/NestShareOFT.sol
  line: 346
  has: if (err == ECDSA.RecoverError.NoError && recovered == signer) {
  says: the recovered address must equal the stored strategist signer; there is no ERC-1271 fallback
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x0a1a2b83b3c56df4c76ee573ebdce36c0ec641e6'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: setter
  source: '0x0a1a2b83b3c56df4c76ee573ebdce36c0ec641e6'
  file: contracts/NestShareOFT.sol
  lines:
  - 298
  - 299
  has: _getNestShareOFTStorage().strategistSigner = _signer;
  says: setStrategistSigner (requiresAuth) replaces the strategist signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-auth
  source: '0x0a1a2b83b3c56df4c76ee573ebdce36c0ec641e6'
  file: contracts/upgradeable/auth/AuthUpgradeable.sol
  line: 123
  has: '|| user == owner();'
  says: requiresAuth lets the owner call protected functions
  for:
  - action
  - evidence-2
  - what
- id: signer-unset
  call: '0xd99076fcfd61b3695c5a00740364a84ac8c46cba'
  fn: strategistSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no strategist signer is set at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-unset-earlier
  call: '0xd99076fcfd61b3695c5a00740364a84ac8c46cba'
  fn: strategistSigner()(address)
  at: 26400000
  is: '0x0000000000000000000000000000000000000000'
  says: no strategist signer was set at block 26,400,000 either
  for:
  - what
- id: supply
  call: '0xd99076fcfd61b3695c5a00740364a84ac8c46cba'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares are in supply at the block
  for:
  - what
- id: owner
  call: '0xd99076fcfd61b3695c5a00740364a84ac8c46cba'
  fn: owner()(address)
  is: '0x8faacdc65de5d78975df4f9dc4b6548979ceb23a'
  says: the owner that can set the signer
  for:
  - action
  - evidence-2
  - what
- id: owner-timelock
  call: '0x8faacdc65de5d78975df4f9dc4b6548979ceb23a'
  fn: getMinDelay()(uint256)
  is: '172800'
  says: the owner is a timelock with a two-day delay
  for:
  - action
  - evidence-2
- id: proposer
  call: '0x8faacdc65de5d78975df4f9dc4b6548979ceb23a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xa08a0dc480bd60d1d56c8eec6c722125eafea982'
  is: 'true'
  says: the Safe 0xa08a0dc4 holds the timelock's proposer role
  for:
  - action
  - evidence-2
- id: executor-open
  call: '0x8faacdc65de5d78975df4f9dc4b6548979ceb23a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0x0000000000000000000000000000000000000000'
  is: 'true'
  says: anyone can execute a scheduled operation once its delay passes
  for:
  - action
- id: safe-threshold
  call: '0xa08a0dc480bd60d1d56c8eec6c722125eafea982'
  fn: getThreshold()(uint256)
  is: '3'
  says: the proposer Safe needs 3 owner signatures
  for:
  - action
  - evidence-2
- id: safe-active
  call: '0xa08a0dc480bd60d1d56c8eec6c722125eafea982'
  fn: nonce()(uint256)
  is: '335'
  says: the proposer Safe has executed 335 transactions by the block
  for:
  - action
- id: safe-active-earlier
  call: '0xa08a0dc480bd60d1d56c8eec6c722125eafea982'
  fn: nonce()(uint256)
  at: 26300000
  is: '294'
  says: the Safe's nonce was 294 at block 26,300,000, so it acted recently
  for:
  - action
- id: team
  source: '0x0a1a2b83b3c56df4c76ee573ebdce36c0ec641e6'
  file: contracts/NestShareOFT.sol
  line: 30
  has: '@author plumenetwork'
  says: 'the verified source names the team: @author plumenetwork'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d99076fc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NestShareOFT proxy: isValidSignature takes only an ECDSA recovery matching the stored strategist
    signer, no ERC-1271. Idle: no signer set, no shares, no ETH; only the owner (two-day timelock proposed by a
    live 3-of-6 Safe) can set one. The row''s note that it has its own signer was wrong. INFORMATIONAL PQ-17 notice;
    refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (NestShareOFT.sol:332-350) accepts only ECDSA recovery equal to strategistSigner, unset at the block; owner timelock (3-of-6 Safe, re-read) can set it via setStrategistSigner"
  claims: "2c7abad21c7081afcbb5fea43e088ebe20792a2d43f684fc15314f2e725c7208"
related: []
---

## What happens

The Nest Perena Vault share token answers signature checks from allowed callers only when ECDSA recovers its stored strategist signer. It is idle: no shares, no signer set, so every check fails; the owner can set one. A signer with real code would stop counting; an EIP-7702 delegation still works.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x0a1a2b83b3c56df4c76ee573ebdce36c0ec641e6#code) recovers with ECDSA and accepts only the stored strategist signer; it never asks the signer through ERC-1271.
- No signer is set. The [owner](https://etherscan.io/address/0x8faacdc65de5d78975df4f9dc4b6548979ceb23a), a two-day timelock that a 3-of-6 Safe proposes to, can set one with setStrategistSigner.

## Reviewer notes

### Mechanism

The proxy 0xd99076fc (EIP-1967 slot -> NestShareOFT 0x0a1a2b83) runs isValidSignature (NestShareOFT.sol, lines 332-350): it returns 0xffffffff to a caller not whitelisted with setSignatureChecker (line 336) and when strategistSigner is zero (line 339); otherwise it wraps the hash in the contract's EIP-712 domain, recovers it with ECDSA.tryRecover (line 345, the ecrecover precompile with all gas, ECDSA.sol line 148) and returns the ERC-1271 magic value only if the recovered address equals strategistSigner (line 346). It never asks the signer through ERC-1271, so a signer whose account takes real code stops matching; an EIP-7702 delegation still recovers. setStrategistSigner (line 298, requiresAuth) replaces the signer; requiresAuth passes for the owner or for whom the authority 0xbe5e9c2f allows (AuthUpgradeable line 123). At block 26,438,999 the signer is zero (also at 26,400,000) and totalSupply is 0, so the path is dormant. The owner is TimelockController 0x8faacdc6 (min delay 172,800 s); Safe 1.3.0 0xa08a0dc4 (threshold 3) holds PROPOSER_ROLE and the executor role is open (granted to the zero address). The Safe's nonce rose from 294 at block 26,300,000 to 335 at the block, so it is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: line 346 only compares the recovered address with the stored signer.
- Ruled out: a closed path: the signer is unset, but the live owner timelock (proposer a live 3-of-6 Safe, open executor) can set one with setStrategistSigner, so the path is dormant, not closed.
- Ruled out: an unused implementation: this address is a proxy with its own state (name Nest Perena Vault, its own owner); the implementation 0x0a1a2b83 has an empty name() at the block and is not used on its own.
- Ruled out: a fixed gas amount to the precompile: ECDSA.tryRecover calls ecrecover with all gas (ECDSA.sol line 148).
- Ruled out: the ERC-2612 permit of share holders (ERC20PermitUpgradeable line 64, ECDSA only, approve beside it) is a separate signed-shortcut issue, not this card; totalSupply is 0 at the block.
- Ruled out: holders of setStrategistSigner rights granted by the authority 0xbe5e9c2f beyond the owner were not enumerated (needs logs); the card names only the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
