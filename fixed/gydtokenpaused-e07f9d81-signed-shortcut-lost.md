---
id: gydtokenpaused-e07f9d81-signed-shortcut-lost
format: 2
title: Token permit signatures fail for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code can no longer sign a permit; approve is still open to that
  holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe07f9d810a48ab5c3c914ba3ca53af14e4491e8a'
  name: GydTokenPaused
  code: verified
  code_url: https://etherscan.io/address/0x511cc903377ef0fffc10434a8eaa06e63e563471#code
  proxy_of: '0x511cc903377ef0fffc10434a8eaa06e63e563471'
  copies: 1
  upgradeable: 'yes'
  admin: '0x581ae43498196e3dc274f3f23ff7718d287bc2c6'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve instead of permit before moving their account to real code.
evidence_level: source
checks:
- id: permit
  source: '0x511cc903377ef0fffc10434a8eaa06e63e563471'
  file: GydTokenPaused.sol
  lines:
  - 2391
  - 2392
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer from the signature and then requires it to equal the owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: recover
  source: '0x511cc903377ef0fffc10434a8eaa06e63e563471'
  file: GydTokenPaused.sol
  line: 1700
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers the signer with the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x511cc903377ef0fffc10434a8eaa06e63e563471'
  file: GydTokenPaused.sol
  lines:
  - 2045
  - 2047
  has: _approve(owner, spender, amount);
  says: approve sets the allowance from the caller with no signature
  for:
  - action
  - justification
- id: paused-src
  source: '0x511cc903377ef0fffc10434a8eaa06e63e563471'
  file: GydTokenPaused.sol
  lines:
  - 2488
  - 2494
  has: token is temporarily paused
  says: the transfer hook reverts with the paused message
  for:
  - evidence-2
  - what
- id: paused-call
  call: '0xe07f9d810a48ab5c3c914ba3ca53af14e4491e8a'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 0
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: token is temporarily paused
  says: a transfer through the proxy reverts as paused at the block
  for:
  - evidence-2
  - what
- id: impl-slot
  storage: '0xe07f9d810a48ab5c3c914ba3ca53af14e4491e8a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000511cc903377ef0fffc10434a8eaa06e63e563471'
  says: the EIP-1967 implementation slot names the token code that was read
  for:
  - evidence-1
  - proxy_of
  - what
- id: admin-slot
  storage: '0xe07f9d810a48ab5c3c914ba3ca53af14e4491e8a'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000581ae43498196e3dc274f3f23ff7718d287bc2c6'
  says: the EIP-1967 admin slot holds a nonzero admin
  for:
  - admin
  - upgradeable
- id: upgrade-fn
  source: '0xe07f9d810a48ab5c3c914ba3ca53af14e4491e8a'
  file: TransparentUpgradeableProxy.sol
  line: 95
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the admin can switch the implementation
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e07f9d81, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: permit recovers the signer with ECDSA only, no ERC-1271 branch;
    approve stays a direct call.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSAUpgradeable.recover(...)==owner (GydTokenPaused.sol:2391-2392, ecrecover line 1700) with no ERC-1271; approve (2045) is the direct path; paused hook reverts, node confirms."
  claims: "e9e2a68862d2053838d85862813de370cd7c04bda98a6bfadd63ac1586fa3c8f"
related: []
---

## What happens

This proxy runs token code that accepts a permit when an ECDSA signature recovers to the owner's address. A holder whose account takes real code stops being recovered; an EIP-7702 delegation keeps working. At this block every transfer reverts: the token is paused.

## Evidence

- [permit](https://etherscan.io/address/0x511cc903377ef0fffc10434a8eaa06e63e563471#code) recovers the signer with ECDSA and requires it to equal the owner.
- [The paused hook](https://etherscan.io/address/0x511cc903377ef0fffc10434a8eaa06e63e563471#code) reverts every transfer with "token is temporarily paused".

## Reviewer notes

### Mechanism

permit (GydTokenPaused.sol lines 2376-2394) builds the EIP-712 hash, recovers the signer with ECDSAUpgradeable.recover, which calls ecrecover (line 1700), and requires it to equal owner before setting the allowance. The function never asks the owner account through ERC-1271. The holder's direct approve (line 2045) sets the same allowance with no signature. The paused hook at lines 2488-2494 reverts every transfer, mint and burn; the proxy points at this implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 2376-2394).
- Ruled out: a signature-free route: approve at line 2045 sets the allowance from the caller, so the holder keeps that path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
