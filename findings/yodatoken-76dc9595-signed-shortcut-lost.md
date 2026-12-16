---
id: yodatoken-76dc9595-signed-shortcut-lost
format: 2
title: Signed permits and vote delegation stop for holders that move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its own account to real code; approve and delegate by direct call stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x76dc9595ed98aa1550710478c1cd481aec291d14'
  name: YodaToken
  code: verified
  code_url: https://etherscan.io/address/0x0b202f1d6b63aeafa269f366ee7a839d2439e761#code
  proxy_of: '0x0b202f1d6b63aeafa269f366ee7a839d2439e761'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve and delegate by direct call, not signed messages, once their accounts take real
  code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x76dc9595ed98aa1550710478c1cd481aec291d14'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0b202f1d6b63aeafa269f366ee7a839d2439e761'
  says: the proxy's EIP-1967 implementation slot points to the YodaToken implementation
  for:
  - evidence-3
  - what
- id: proxy-impl
  source: '0x76dc9595ed98aa1550710478c1cd481aec291d14'
  file: npm/@openzeppelin/contracts@5.5.0/proxy/ERC1967/ERC1967Proxy.sol
  lines:
  - 37
  - 38
  has: return ERC1967Utils.getImplementation();
  says: the proxy runs the code named in its EIP-1967 slot
  for:
  - evidence-3
  - what
- id: init
  storage: '0x76dc9595ed98aa1550710478c1cd481aec291d14'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the proxy's storage was initialized once (version 1, not disabled)
  for:
  - what
- id: supply
  call: '0x76dc9595ed98aa1550710478c1cd481aec291d14'
  fn: totalSupply()(uint256)
  is: '200002000000000000000000000'
  says: 200,002,000 tokens exist through the proxy, so holders can sign permits
  for:
  - what
- id: permit-deadline
  source: '0x0b202f1d6b63aeafa269f366ee7a839d2439e761'
  file: npm/@openzeppelin/contracts-upgradeable@5.5.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 56
  has: if (block.timestamp > deadline) {
  says: permit's first guard is the signature's own deadline
  for:
  - what
- id: permit-nonce
  source: '0x0b202f1d6b63aeafa269f366ee7a839d2439e761'
  file: npm/@openzeppelin/contracts-upgradeable@5.5.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 60
  has: _useNonce(owner)
  says: permit consumes the holder's nonce
  for:
  - what
- id: permit-rec
  source: '0x0b202f1d6b63aeafa269f366ee7a839d2439e761'
  file: npm/@openzeppelin/contracts-upgradeable@5.5.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-eq
  source: '0x0b202f1d6b63aeafa269f366ee7a839d2439e761'
  file: npm/@openzeppelin/contracts-upgradeable@5.5.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 69
  has: if (signer != owner) {
  says: the recovered signer must be the holder, and then the allowance is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x0b202f1d6b63aeafa269f366ee7a839d2439e761'
  file: npm/@openzeppelin/contracts@5.5.0/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve
  source: '0x0b202f1d6b63aeafa269f366ee7a839d2439e761'
  file: npm/@openzeppelin/contracts-upgradeable@5.5.0/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: address owner = _msgSender();
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - justification
  - what
- id: dbs-expiry
  source: '0x0b202f1d6b63aeafa269f366ee7a839d2439e761'
  file: npm/@openzeppelin/contracts-upgradeable@5.5.0/governance/utils/VotesUpgradeable.sol
  line: 174
  has: if (block.timestamp > expiry) {
  says: delegateBySig's first guard is the signature's own expiry
  for:
  - what
- id: dbs-rec
  source: '0x0b202f1d6b63aeafa269f366ee7a839d2439e761'
  file: npm/@openzeppelin/contracts-upgradeable@5.5.0/governance/utils/VotesUpgradeable.sol
  line: 177
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-2
  - what
- id: dbs-nonce
  source: '0x0b202f1d6b63aeafa269f366ee7a839d2439e761'
  file: npm/@openzeppelin/contracts-upgradeable@5.5.0/governance/utils/VotesUpgradeable.sol
  line: 183
  has: _useCheckedNonce(signer, nonce);
  says: delegateBySig checks and uses the signer's nonce
  for:
  - what
- id: dbs-use
  source: '0x0b202f1d6b63aeafa269f366ee7a839d2439e761'
  file: npm/@openzeppelin/contracts-upgradeable@5.5.0/governance/utils/VotesUpgradeable.sol
  line: 184
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - action
  - evidence-2
- id: delegate
  source: '0x0b202f1d6b63aeafa269f366ee7a839d2439e761'
  file: npm/@openzeppelin/contracts-upgradeable@5.5.0/governance/utils/VotesUpgradeable.sol
  lines:
  - 158
  - 160
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-role
  source: '0x0b202f1d6b63aeafa269f366ee7a839d2439e761'
  file: project/contracts/YodaToken.sol
  lines:
  - 98
  - 101
  has: onlyRole(UPGRADER_ROLE) {
  says: an upgrade of the code needs UPGRADER_ROLE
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
- who: r-76dc9595, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: YodaToken proxy, initialized (supply 200,002,000): permit and delegateBySig ECDSA-only beside
    approve and delegate, live. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-116"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA, twins direct; impl slot, initializer 1 and supply read; only deadline and nonce guard them"
  claims: "576190db3e7c9d50e0babf61fb6791ba8d9bddce2cda2b72803e15ac481f6bf6"
related: []
---

## What happens

This token, behind a proxy, lets holders approve a spender or delegate votes with an ECDSA signature. Both signed paths check only a deadline and a nonce and are open. Holders whose accounts take real code lose them; direct approve and delegate still work, as does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0x0b202f1d6b63aeafa269f366ee7a839d2439e761#code) recovers the signer with ECDSA and requires it to be the holder before setting the allowance.
- [delegateBySig](https://etherscan.io/address/0x0b202f1d6b63aeafa269f366ee7a839d2439e761#code) delegates the recovered signer's votes; delegate does the same for the caller.
- The [proxy](https://etherscan.io/address/0x76dc9595ed98aa1550710478c1cd481aec291d14#code) runs this code: its EIP-1967 slot points to it.

## Reviewer notes

### Mechanism

The proxy (ERC1967Proxy, _implementation reads the EIP-1967 slot) delegates to the YodaToken implementation. permit (ERC20PermitUpgradeable.sol 47-70) reverts past the deadline, consumes the holder's nonce, recovers the signer with ECDSA.recover (ecrecover, ECDSA.sol 190) and requires it to equal owner, then calls _approve. delegateBySig (VotesUpgradeable.sol 166-185) checks expiry, recovers the signer, checks and uses its nonce and delegates the signer's votes. Neither path has a pause, role or phase. Direct twins: approve (ERC20Upgradeable.sol 143-146) and delegate (VotesUpgradeable.sol 158-161) act for msg.sender. The code can be replaced by an upgrade gated by UPGRADER_ROLE (YodaToken.sol 98-102).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit and delegateBySig call ECDSA.recover only (lines 64 and 177), and no isValidSignature or 1626ba7e appears in the verified source.
- Ruled out: a lost act with no other way: approve and delegate do the same acts for the caller without a signature.
- Ruled out: a dormant path: the proxy is initialized (version 1) and has tokens out; the signed functions check only deadline or expiry and nonce, with no pause in the inheritance list.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
