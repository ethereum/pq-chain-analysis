---
id: morphotokenethereum-009d5151-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve and delegate still work by direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x009d515115a162f3852406fa22700e9a8188a17f'
  name: MorphoTokenEthereum
  code: verified
  code_url: https://etherscan.io/address/0x4f9f265d27a126aa49b101a5d4706e92395ac0df#code
  proxy_of: '0x4f9f265d27a126aa49b101a5d4706e92395ac0df'
  copies: 2
  family: 19f5afaf27d1f15ea2632cbed24e6b1c
  upgradeable: 'yes'
  admin: '0xcba28b38103307ec8da98377fff9816c164f9afa'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve and delegate directly once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x4f9f265d27a126aa49b101a5d4706e92395ac0df'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x4f9f265d27a126aa49b101a5d4706e92395ac0df'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered signer must be the token owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0x4f9f265d27a126aa49b101a5d4706e92395ac0df'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 58
  has: if (block.timestamp > deadline) {
  says: permit's only guards before the recovery are the signer's own deadline and nonce
  for:
  - what
- id: approve-direct
  source: '0x4f9f265d27a126aa49b101a5d4706e92395ac0df'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 150
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: a holder can approve by direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-sig
  source: '0x4f9f265d27a126aa49b101a5d4706e92395ac0df'
  file: src/DelegationToken.sol
  line: 111
  has: address delegator = ECDSA.recover(
  says: delegateWithSig takes the delegator from an ECDSA recovery
  for:
  - evidence-2
  - what
- id: delegate-expiry
  source: '0x4f9f265d27a126aa49b101a5d4706e92395ac0df'
  file: src/DelegationToken.sol
  line: 110
  has: require(block.timestamp <= expiry, DelegatesExpiredSignature(expiry));
  says: delegateWithSig's guards are the signer's own expiry and delegation nonce
  for:
  - what
- id: delegate-direct
  source: '0x4f9f265d27a126aa49b101a5d4706e92395ac0df'
  file: src/DelegationToken.sol
  line: 99
  has: function delegate(address newDelegatee) external {
  says: a holder can delegate by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: authorize
  source: '0x4f9f265d27a126aa49b101a5d4706e92395ac0df'
  file: src/DelegationToken.sol
  line: 167
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: only the owner can upgrade
  for:
  - evidence-3
- id: upgrade
  source: '0x4f9f265d27a126aa49b101a5d4706e92395ac0df'
  file: lib/openzeppelin-contracts-upgradeable/contracts/proxy/utils/UUPSUpgradeable.sol
  lines:
  - 92
  - 93
  has: _authorizeUpgrade(newImplementation);
  says: upgradeToAndCall asks _authorizeUpgrade first
  for:
  - evidence-3
- id: impl
  storage: '0x009d515115a162f3852406fa22700e9a8188a17f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004f9f265d27a126aa49b101a5d4706e92395ac0df'
  says: the proxy runs the MorphoTokenEthereum implementation at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x009d515115a162f3852406fa22700e9a8188a17f'
  fn: owner()(address)
  args: []
  is: '0xcba28b38103307ec8da98377fff9816c164f9afa'
  says: the owner who can upgrade the token
  for:
  - evidence-3
- id: owner-code
  code: '0xcba28b38103307ec8da98377fff9816c164f9afa'
  is: contract
  says: the owner is a contract account (a 171-byte proxy), not an empty address
  for:
  - evidence-3
- id: no-1271
  bytecode: '0x4f9f265d27a126aa49b101a5d4706e92395ac0df'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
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
- who: r-009d5151, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy running MorphoTokenEthereum, set up at its own address (owner set): permit and delegateWithSig
    recover with ECDSA only, approve and delegate are the twins, both live; the owner, a contract, can upgrade.
    PQ-19 migration notice, INFORMATIONAL (was LOW), impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateWithSig recover with ECDSA (66-67, 111), approve and delegate are twins; implementation slot and owner read; upgrade owner-only"
  claims: "b05dbad99656346a77b1c2c9623d1b5930984f85c1dc45dff700da318defd5a4"
related: []
---

## What happens

This upgradeable token lets a holder approve a spender or delegate votes by ECDSA signature (permit, delegateWithSig) or by direct call (approve, delegate). A holder whose account takes real code loses the signed way only; an EIP-7702 delegation still signs. Both signed paths are open at the block.

## Evidence

- [permit](https://repo.sourcify.dev/1/0x4f9f265d27a126Aa49b101A5D4706E92395aC0dF) recovers the signer with ECDSA and requires it to be the token owner; approve does the same by direct call.
- [delegateWithSig](https://repo.sourcify.dev/1/0x4f9f265d27a126Aa49b101A5D4706E92395aC0dF) takes the delegator from an ECDSA recovery; delegate lets the holder do it by direct call.
- The [proxy](https://etherscan.io/address/0x009d515115a162f3852406fa22700e9a8188a17f#code) runs that code and its owner can upgrade it.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy; the implementation slot points at MorphoTokenEthereum. permit (ERC20PermitUpgradeable.sol 49-72) checks the deadline, builds the EIP-712 hash with the owner's nonce, recovers with ECDSA.recover (line 66) and requires the signer to equal owner (67) before _approve. delegateWithSig (DelegationToken.sol 107-119) checks expiry, recovers the delegator (111) and requires its delegation nonce (116). approve (ERC20Upgradeable.sol 150) and delegate (DelegationToken.sol 99) do the same acts from the caller. ECDSA.recover calls ecrecover with all gas (ECDSA.sol 148). No pause or other state guard is on either path. Upgrades go through UUPS upgradeToAndCall, gated by onlyOwner in _authorizeUpgrade (DelegationToken.sol 167); Ownable2Step owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: no isValidSignature in the source, and the selector is absent from the implementation's code.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 148).
- Ruled out: PQ-17/PQ-16: the recovered address is the token owner or delegator named by the signature, and both acts have a direct twin, so it is PQ-19.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
