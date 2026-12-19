---
id: wrappedpcetoken-c0b41def-signed-shortcut-lost
format: 2
title: Holders moving to real code lose this token's permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move to real code lose the signed shortcuts; approve and delegate stay open to them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0b41def303cb0c0aa2063e4ab74745fcb8296f9'
  name: WrappedPCEToken
  code: verified
  code_url: https://etherscan.io/address/0x6a73a610707c113f34d8b82498b6868e5f7faa74#code
  proxy_of: '0x6a73a610707c113f34d8b82498b6868e5f7faa74'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb3ff2e1abbb6194ff2d47047642981f12d37610a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve and delegate directly once their accounts take real code; signed permits stop
  working.
evidence_level: source
checks:
- id: impl
  storage: '0xc0b41def303cb0c0aa2063e4ab74745fcb8296f9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006a73a610707c113f34d8b82498b6868e5f7faa74'
  says: the proxy runs the WrappedPCEToken implementation
  for:
  - what
- id: init
  storage: '0xc0b41def303cb0c0aa2063e4ab74745fcb8296f9'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized (version 1, not initializing)
  for:
  - what
- id: permit-recover
  source: '0x6a73a610707c113f34d8b82498b6868e5f7faa74'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x6a73a610707c113f34d8b82498b6868e5f7faa74'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered signer must equal the owner named in the call
  for:
  - evidence-1
  - what
- id: permit-guards
  source: '0x6a73a610707c113f34d8b82498b6868e5f7faa74'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 58
  - 62
  has: if (block.timestamp > deadline) {
  says: permit checks the deadline and uses the owner's nonce before recovering
  for:
  - notes
- id: sig-recover
  source: '0x6a73a610707c113f34d8b82498b6868e5f7faa74'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 176
  - 183
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the ECDSA-recovered signer
  for:
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x6a73a610707c113f34d8b82498b6868e5f7faa74'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile and nothing else
  for:
  - what
- id: approve-twin
  source: '0x6a73a610707c113f34d8b82498b6868e5f7faa74'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 157
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-twin
  source: '0x6a73a610707c113f34d8b82498b6868e5f7faa74'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 157
  - 159
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c0b41def, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this proxy runs WrappedPCEToken 0x6a73a610707c113f34d8b82498b6868e5f7faa74,
    whose permit and delegateBySig check ECDSA only; approve and delegate stay open. Live. The refuter agreed; the
    card check accepted.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable:58-71) and delegateBySig (VotesUpgradeable:165-184) use ECDSA.recover only; approve (:155-157) and delegate (:157-159) remain; impl and init slots read ok"
  claims: "5a38c8aa2e4fa1de872d737fc250580fe644a8ff2e5ec4e179dc9f18176df98a"
related: []
---

## What happens

This wrapped token lets a holder approve a spender with a signed permit and delegate votes with a signed message, both checked with ECDSA only. A holder whose account takes real code loses both and keeps approve and delegate; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6a73a610707c113f34d8b82498b6868e5f7faa74#code) recovers the signer with ECDSA and requires it to equal the owner; approve is the direct call for the same act.
- [delegateBySig](https://etherscan.io/address/0x6a73a610707c113f34d8b82498b6868e5f7faa74#code) delegates the votes of whoever ECDSA recovers; delegate does the same for the caller.

## Reviewer notes

### Mechanism

The proxy delegates every call to the implementation named in its EIP-1967 slot. permit (ERC20PermitUpgradeable, lines 49-72) checks the deadline, uses the owner's nonce, recovers the signer with ECDSA.recover and requires it to equal owner, then approves. delegateBySig (VotesUpgradeable, lines 165-184) checks the expiry, recovers the signer, checks its nonce and delegates the signer's votes. ECDSA.recover (line 142) calls ecrecover and reverts on an empty result, so under EIP-8151 a signer with real code is refused. approve (ERC20Upgradeable, lines 155-158) and delegate (VotesUpgradeable, lines 157-160) do the same acts for the caller. Neither signed path has a pause or other flag: the deadline, the nonce and the signature are its only conditions, so the paths are live while the proxy points here and is initialized.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit and delegateBySig call ECDSA.recover only (ERC20PermitUpgradeable line 66, VotesUpgradeable line 176).
- Ruled out: depositWithPermit (WrappedPCEToken line 123): its signature is checked by the underlying token, not by this contract; it belongs to that token's own row.
- Ruled out: a lock: withdrawTo burns the caller's wrapped tokens and returns the underlying with no signature (ERC20WrapperUpgradeable lines 91-98).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
