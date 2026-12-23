---
id: xwell-a88594d4-signed-shortcut-lost
format: 2
title: Permit and delegateBySig signatures are recovered with ECDSA
status: candidate
severity: INFORMATIONAL
justification: The signed functions recover with ECDSA; the caller's own approve and delegate are declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa88594d404727625a9437c3f886c7643872296ae'
  name: xWELL
  code: verified
  code_url: https://etherscan.io/address/0xb84543e036054e2cd5394a9d99fa701eef666df4#code
  proxy_of: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7f566868659b683a3bb06fb6747053fc06243cee'
value:
  usd: 401
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: permit-head
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: header line of permit
  has: function permit(
  line: 56
  for:
  - what
- id: permit-whole
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: permit recovers the signer with ECDSAUpgradeable.recover over its whole body
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  lines:
  - 56
  - 75
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: permit requires the recovered address to equal owner
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  line: 72
  for:
  - evidence-1
  - what
- id: permit-act
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: permit approves for owner
  has: _approve(owner, spender, value);
  line: 74
  for:
  - notes
- id: permit-deadline
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: permit requires the deadline not to have passed
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  line: 65
  for:
  - notes
- id: votes-head
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  says: header line of delegateBySig
  has: function delegateBySig(
  line: 173
  for:
  - what
- id: votes-whole
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  says: delegateBySig recovers the signer with ECDSAUpgradeable.recover over its whole body
  has: address signer = ECDSAUpgradeable.recover(
  lines:
  - 173
  - 190
  for:
  - evidence-2
  - justification
  - what
- id: votes-act
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  says: delegateBySig delegates for the recovered signer
  has: _delegate(signer, delegatee);
  line: 189
  for:
  - evidence-2
  - what
- id: votes-expiry
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  says: delegateBySig requires the expiry not to have passed
  has: 'require(block.timestamp <= expiry, "ERC20Votes: signature expired");'
  line: 181
  for:
  - notes
- id: votes-nonce
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  says: delegateBySig requires the nonce to match the signer's
  has: 'require(nonce == _useNonce(signer), "ERC20Votes: invalid nonce");'
  line: 188
  for:
  - notes
- id: ecrecover
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  says: the library's recover reaches the ecrecover opcode
  has: address signer = ecrecover(hash, v, r, s);
  line: 139
  for:
  - evidence-1
  - evidence-2
- id: approve-head
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  says: header line of approve
  has: function approve(address spender, uint256 amount)
  line: 141
  for:
  - what
- id: approve-owner
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  says: approve takes the caller as owner
  has: address owner = _msgSender();
  line: 142
  for:
  - justification
  - what
- id: approve-act
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  says: approve approves for the caller
  has: _approve(owner, spender, amount);
  line: 143
  for:
  - justification
  - what
- id: delegate-head
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  says: header line of delegate
  has: function delegate(address delegatee)
  line: 166
  for:
  - what
- id: delegate-act
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  says: delegate delegates for the caller
  has: _delegate(_msgSender(), delegatee);
  line: 167
  for:
  - justification
  - what
- id: paused-head
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: src/xWELL/ConfigurablePause.sol
  says: header line of paused
  has: function paused()
  line: 41
  for:
  - what
- id: name-decl
  source: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  file: src/xWELL/xWELL.sol
  says: the contract declaration line
  has: contract xWELL is
  line: 12
  for:
  - name
- id: no-1271
  bytecode: '0xb84543e036054e2cd5394a9d99fa701eef666df4'
  absent: true
  says: the implementation's runtime code does not contain the ERC-1271 isValidSignature selector
  has: 1626ba7e
  for:
  - notes
- id: impl-slot
  storage: '0xa88594d404727625a9437c3f886c7643872296ae'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b84543e036054e2cd5394a9d99fa701eef666df4'
  says: the EIP-1967 implementation slot holds the implementation
  for:
  - name
- id: paused
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: paused() reads false
  for:
  - what
- id: supply
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: totalSupply()(uint256)
  args: []
  is: '140343284407051886652539376'
  says: total supply read
  for:
  - notes
- id: nonce0
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: nonces(address)(uint256)
  args:
  - '0x7f95aABCE98Be63d828EEF68D03dF2a1B502d913'
  is: '0'
  says: the throwaway owner's permit nonce reads 0
  for:
  - notes
- id: owner-code
  code: '0x7f95aabce98be63d828eef68d03df2a1b502d913'
  is: empty
  says: the throwaway key's account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x7f95aabce98be63d828eef68d03df2a1b502d913'
  is: 0
  says: the throwaway key has sent no transaction
  for:
  - notes
- id: permit-ok
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7f95aABCE98Be63d828EEF68D03dF2a1B502d913'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '2000000000'
  - '28'
  - '0xc51ba5c7fe69624b1a8fed3b14cfefda632c2c89c3c5d5514f92986d9893e8cb'
  - '0x03066ae257861850c42d33706678a9515faf338914738f89bef0450b38163d14'
  is: ''
  says: permit with a valid signature of the throwaway key returns
  for:
  - what
- id: permit-bad
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7f95aABCE98Be63d828EEF68D03dF2a1B502d913'
  - '0x0000000000000000000000000000000000000003'
  - '1'
  - '2000000000'
  - '28'
  - '0xc51ba5c7fe69624b1a8fed3b14cfefda632c2c89c3c5d5514f92986d9893e8cb'
  - '0x03066ae257861850c42d33706678a9515faf338914738f89bef0450b38163d14'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call with a changed spender reverts
  for:
  - what
- id: sig-ok
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000002'
  - '0'
  - '2000000000'
  - '28'
  - '0xb8c73cb0f103431d528931d8c88db608af5f819b393d3a8d33d9826553178255'
  - '0x23856e8662f0bdfa524f73a53e9d9420f4bcf20fbe1f3dedf6e3979b4c032b56'
  is: ''
  says: delegateBySig with a valid signature of the throwaway key returns
  for:
  - what
- id: sig-bad
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '2000000000'
  - '28'
  - '0xb8c73cb0f103431d528931d8c88db608af5f819b393d3a8d33d9826553178255'
  - '0x23856e8662f0bdfa524f73a53e9d9420f4bcf20fbe1f3dedf6e3979b4c032b56'
  reverts_with: 'ERC20Votes: invalid nonce'
  says: the same call with a changed nonce reverts
  for:
  - what
- id: approve-from
  call: '0xa88594d404727625a9437c3f886c7643872296ae'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x7f95aABCE98Be63d828EEF68D03dF2a1B502d913'
  is: 'true'
  says: approve called from the throwaway key returns true
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa88594d4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed functions recover with ECDSA; the caller''s own approve and delegate
    are declared. (candidate); the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-whole/permit-cmp/ecrecover and votes-whole/votes-act back both ECDSA recoveries; approve-owner/approve-act and delegate-act back the direct twins; paused and differentials state the live state."
  claims: "8f28327d7b8310fda7037710d614902a70437e75d221dcbd44fcfeec7e5e245e"
related: []
---

## What happens

permit and delegateBySig recover the signer with ECDSA and act for the recovered address. approve and delegate are declared for the caller. paused() reads false; a valid permit and a valid delegateBySig return.

## Evidence

- [permit](https://etherscan.io/address/0xb84543e036054e2cd5394a9d99fa701eef666df4#code) recovers the signer with ECDSA and requires it to equal owner.
- [delegateBySig](https://etherscan.io/address/0xb84543e036054e2cd5394a9d99fa701eef666df4#code) recovers the signer with ECDSA and delegates for it.

## Reviewer notes

### Mechanism

permit-whole and votes-whole recover the signer; permit-cmp compares it with owner; votes-act delegates for it. approve-act and delegate-act are the caller's own twins. The deadline and expiry guards are permit-deadline and votes-expiry; the nonce guard of delegateBySig is votes-nonce. permit-ok/permit-bad and sig-ok/sig-bad are differentials with a throwaway key (owner-code, owner-nonce, nonce0).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: the implementation's runtime code does not contain the selector (no-1271).
- Ruled out: A pause guard on the signed paths: not read in the function bodies; paused reads false (paused).

### Questions

- Whose money the proxy's balance is (value.usd above 0): no check shows it.
- Whether a guard outside the signed functions' bodies (a hook) can stop them: not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
