---
id: levolutionupgradableuupstoken-eb5ab094-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers with ECDSA and the code has no ERC-1271 selector; approve is a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb5ab094dde5b42439a62c98a536cd61a29ccce1'
  name: LevolutionUpgradableUUPSToken
  code: verified
  code_url: https://etherscan.io/address/0x3ae3ce8a99312e9665e0e7acb3327cb34e8624d1#code
  proxy_of: '0x3ae3ce8a99312e9665e0e7acb3327cb34e8624d1'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x3ae3ce8a99312e9665e0e7acb3327cb34e8624d1'
  file: contracts/io.levolution/contracts/LevolutionUpgradableUUPSToken.sol
  has: contract LevolutionUpgradableUUPSToken is
  says: the implementation's contract is declared with this name
  line: 9
  for:
  - name
- id: impl-slot
  storage: '0xeb5ab094dde5b42439a62c98a536cd61a29ccce1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003ae3ce8a99312e9665e0e7acb3327cb34e8624d1'
  says: the EIP-1967 implementation slot holds the implementation address
  for:
  - proxy_of
- id: permit-head
  source: '0x3ae3ce8a99312e9665e0e7acb3327cb34e8624d1'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  has: function permit(
  says: permit is declared here
  line: 49
  for:
  - what
- id: permit-body
  source: '0x3ae3ce8a99312e9665e0e7acb3327cb34e8624d1'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  has: ECDSA.recover(
  says: the whole permit function recovers the signer with ECDSA.recover
  lines:
  - 49
  - 72
  for:
  - evidence-1
  - justification
  - what
- id: recover-head
  source: '0x3ae3ce8a99312e9665e0e7acb3327cb34e8624d1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: function recover(bytes32 hash, uint8 v, bytes32 r, bytes32 s)
  says: ECDSA.recover with v, r, s is declared here
  line: 154
  for:
  - notes
- id: ecrecover
  source: '0x3ae3ce8a99312e9665e0e7acb3327cb34e8624d1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover, which recover calls, calls ecrecover
  line: 142
  for:
  - notes
- id: deadline
  source: '0x3ae3ce8a99312e9665e0e7acb3327cb34e8624d1'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  has: if (block.timestamp > deadline) {
  says: permit reverts when the block time is past the deadline
  line: 58
  for:
  - notes
- id: nonce
  source: '0x3ae3ce8a99312e9665e0e7acb3327cb34e8624d1'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  has: _useNonce(owner)
  says: permit consumes the owner's nonce
  line: 62
  for:
  - notes
- id: compare
  source: '0x3ae3ce8a99312e9665e0e7acb3327cb34e8624d1'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  has: if (signer != owner) {
  says: permit reverts when the recovered address differs from the owner
  line: 67
  for:
  - evidence-1
  - what
- id: act
  source: '0x3ae3ce8a99312e9665e0e7acb3327cb34e8624d1'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  has: _approve(owner, spender, value);
  says: a matching signature approves the spender for the owner
  line: 71
  for:
  - notes
- id: approve-head
  source: '0x3ae3ce8a99312e9665e0e7acb3327cb34e8624d1'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  has: function approve(
  says: approve is declared here
  line: 155
  for:
  - what
- id: approve-owner
  source: '0x3ae3ce8a99312e9665e0e7acb3327cb34e8624d1'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  has: address owner = _msgSender();
  says: approve takes the caller as owner
  line: 156
  for:
  - what
- id: approve-act
  source: '0x3ae3ce8a99312e9665e0e7acb3327cb34e8624d1'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance
  line: 157
  for:
  - evidence-2
  - justification
  - what
- id: paused-head
  source: '0x3ae3ce8a99312e9665e0e7acb3327cb34e8624d1'
  file: '@openzeppelin/contracts-upgradeable/utils/PausableUpgradeable.sol'
  has: function paused()
  says: paused is declared here
  line: 92
  for:
  - what
- id: no-1271
  selector: '0x3ae3ce8a99312e9665e0e7acb3327cb34e8624d1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation code has no ERC-1271 isValidSignature selector
  for:
  - justification
- id: supply
  call: '0xeb5ab094dde5b42439a62c98a536cd61a29ccce1'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: total supply reads this value
  for:
  - what
- id: paused
  call: '0xeb5ab094dde5b42439a62c98a536cd61a29ccce1'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: valid
  call: '0xeb5ab094dde5b42439a62c98a536cd61a29ccce1'
  data: '0xd505accf0000000000000000000000003612b586b78e4a718e0f495f63c259f0071248e400000000000000000000000000000000000000000000000000000000000000b20000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b1ca1cdeff76d506e8d6eb0cf77c4ebc8c7a771f77908dc602c382c64bedc8dfb4520e1065446e48dbee4506fec0cc0b3a498c505b5c969e9e4c85af9d53499f6'
  is: 0x
  says: a permit call with a signature by the owner key does not revert
  for:
  - what
- id: wrong-owner
  call: '0xeb5ab094dde5b42439a62c98a536cd61a29ccce1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000c3'
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x1ca1cdeff76d506e8d6eb0cf77c4ebc8c7a771f77908dc602c382c64bedc8dfb'
  - '0x4520e1065446e48dbee4506fec0cc0b3a498c505b5c969e9e4c85af9d53499f6'
  says: the same signature with another owner reverts with ERC2612InvalidSigner
  reverts_with: '0x4b800e46'
  for:
  - notes
- id: stub-owner
  call: '0xeb5ab094dde5b42439a62c98a536cd61a29ccce1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000c3'
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x1ca1cdeff76d506e8d6eb0cf77c4ebc8c7a771f77908dc602c382c64bedc8dfb'
  - '0x4520e1065446e48dbee4506fec0cc0b3a498c505b5c969e9e4c85af9d53499f6'
  says: the same call with code at that owner that answers the ERC-1271 magic value still reverts with ERC2612InvalidSigner
  reverts_with: '0x4b800e46'
  override:
    '0x00000000000000000000000000000000000000c3':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - notes
- id: approve-call
  call: '0xeb5ab094dde5b42439a62c98a536cd61a29ccce1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  from: '0x00000000000000000000000000000000000000c3'
  override:
    '0x00000000000000000000000000000000000000c3':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: an account holding that code calls approve directly and it returns true
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xeb5ab094, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers with ECDSA and the code has no ERC-1271 selector; approve
    is a direct call.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:49-72) recovers via ECDSA.recover and reverts unless signer equals owner; approve (ERC20Upgradeable.sol:155-157) is the direct twin; paused false and a valid permit does not revert."
  claims: "9fe4e0ea478722e0c635696c9d1a8bad0a727957f95d5198a2f76da4d7c991af"
related: []
---

## What happens

Permit recovers the signature with ECDSA.recover and reverts unless the signer equals the owner. A direct approve call sets the caller's allowance. Total supply reads 1000000000000000000000000000, paused() reads false, and a permit call with a valid signature does not revert.

## Evidence

- [permit](https://etherscan.io/address/0x3ae3ce8a99312e9665e0e7acb3327cb34e8624d1#code) recovers the signer with ECDSA.recover and reverts unless it equals the owner.
- [approve](https://etherscan.io/address/0x3ae3ce8a99312e9665e0e7acb3327cb34e8624d1#code) sets the caller's allowance directly.

## Reviewer notes

### Mechanism

permit-body recovers with ECDSA.recover; recover-head and ecrecover show it ends in ecrecover; compare requires the result to equal the owner; act approves. deadline and nonce are its other guards. no-1271 shows no isValidSignature selector; stub-owner shows code answering the magic value at the owner does not change the revert. approve-act is the direct call. impl-slot ties the proxy to the source.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: wrong-owner and stub-owner revert identically, so owner code is not consulted by permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
