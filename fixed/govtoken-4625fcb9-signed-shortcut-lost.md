---
id: govtoken-4625fcb9-signed-shortcut-lost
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
  address: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  name: GovToken
  code: verified
  code_url: https://etherscan.io/address/0x4625fcb9db21e03288b62e7dd57bb288253682ec#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  file: src/governance/GovToken.sol
  has: contract GovToken is
  says: the contract is declared GovToken
  line: 10
  for:
  - name
- id: permit-head
  source: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  has: function permit(
  says: permit is declared here
  line: 42
  for:
  - what
- id: permit-body
  source: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  has: ECDSA.recover(
  says: the whole permit function recovers the signer with ECDSA.recover
  lines:
  - 42
  - 65
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  has: if (signer != owner) {
  says: permit reverts when the recovered address differs from the owner argument
  line: 60
  for:
  - evidence-1
  - what
- id: act
  source: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  has: _approve(owner, spender, value);
  says: a matching signature sets the owner's allowance
  line: 64
  for:
  - notes
- id: deadline
  source: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  has: if (block.timestamp > deadline) {
  says: permit reverts when the block time is above the deadline
  line: 51
  for:
  - what
- id: nonce-use
  source: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  has: _useNonce(owner)
  says: permit takes the owner's nonce
  line: 55
  for:
  - what
- id: ecrecover
  source: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: the library's recovery calls the ecrecover precompile
  line: 148
  for:
  - what
- id: approve-head
  source: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  has: function approve(
  says: approve is declared here
  line: 120
  for:
  - what
- id: approve-act
  source: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  has: _approve(owner, spender, value);
  says: approve sets the allowance of the caller
  line: 122
  for:
  - evidence-2
  - justification
  - what
- id: approve-owner
  source: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  has: address owner = _msgSender();
  says: approve takes the caller as owner
  line: 121
  for:
  - what
- id: dbs-head
  source: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  has: function delegateBySig(
  says: delegateBySig is declared here
  line: 143
  for:
  - notes
- id: dbs-body
  source: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  has: ECDSA.recover(
  says: the whole delegateBySig function recovers the signer with ECDSA.recover
  lines:
  - 143
  - 162
  for:
  - notes
- id: delegate-head
  source: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  has: function delegate(
  says: delegate is declared here
  line: 135
  for:
  - notes
- id: delegate-act
  source: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  has: _delegate(account, delegatee);
  says: delegate acts for the caller
  line: 137
  for:
  - notes
- id: no-1271
  selector: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - justification
- id: supply
  call: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  fn: totalSupply()(uint256)
  says: total supply reads 0
  is: 0
  for:
  - what
- id: nonce-read
  call: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  fn: nonces(address)(uint256)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  says: the nonce of the signing key reads 0
  is: 0
  for:
  - what
- id: valid
  call: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x82fb692b62c4a5ab761200a42a1637f31a1744a95b3d40c55143285ce8609952'
  - '0x32abb738cc9da7a3aeb9c7660f66dbfb5bc73a1fafeaa3268f9a5c3dcd4b1fd0'
  says: a permit call with a valid signature by the owner key does not revert
  is: 0x
  for:
  - what
- id: wrong-owner
  call: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000c3'
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x82fb692b62c4a5ab761200a42a1637f31a1744a95b3d40c55143285ce8609952'
  - '0x32abb738cc9da7a3aeb9c7660f66dbfb5bc73a1fafeaa3268f9a5c3dcd4b1fd0'
  reverts_with: '0x4b800e46000000000000000000000000cf0780a9ae542ad0c84b9e46df3215991113e2e900000000000000000000000000000000000000000000000000000000000000c3'
  says: the same signature with another owner reverts with the invalid-signer error
  for:
  - notes
- id: stub-owner
  call: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000c3'
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x82fb692b62c4a5ab761200a42a1637f31a1744a95b3d40c55143285ce8609952'
  - '0x32abb738cc9da7a3aeb9c7660f66dbfb5bc73a1fafeaa3268f9a5c3dcd4b1fd0'
  reverts_with: '0x4b800e46000000000000000000000000cf0780a9ae542ad0c84b9e46df3215991113e2e900000000000000000000000000000000000000000000000000000000000000c3'
  override:
    '0x00000000000000000000000000000000000000c3':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call with code at that owner that answers the ERC-1271 magic value reverts the same way
  for:
  - notes
- id: approve-code
  call: '0x4625fcb9db21e03288b62e7dd57bb288253682ec'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  from: '0x00000000000000000000000000000000000000c3'
  override:
    '0x00000000000000000000000000000000000000c3':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an account holding that code calls approve directly and it returns true
  is: true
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
- who: r-0x4625fcb9, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol 42-65) recovers via ECDSA.recover, compares line 60, _approve line 64; direct approve line 122; supply 0 and a valid permit call does not revert, read at the block."
  claims: "79353f91a555a2547d0bc301cfe5a91df7ba20675b19554e86bf730a839f2145"
related: []
---

## What happens

Permit recovers the signer with ECDSA and requires it to equal the owner. A direct approve call sets the caller's allowance. Total supply reads 0; a permit call with a valid signature does not revert.

## Evidence

- [permit](https://etherscan.io/address/0x4625fcb9db21e03288b62e7dd57bb288253682ec#code) recovers the signer with ECDSA and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x4625fcb9db21e03288b62e7dd57bb288253682ec#code) sets the caller's allowance directly.

## Reviewer notes

### Mechanism

permit-body recovers with ECDSA.recover; ecrecover shows the library calls the precompile; compare requires the result to equal the owner; act sets the allowance. no-1271 shows no isValidSignature selector. stub-owner shows code answering the magic value at the owner does not change the revert. approve-act and approve-code show the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: wrong-owner and stub-owner revert identically, so owner code is not consulted by permit.
- Ruled out: dbs-head and dbs-body show delegateBySig recovers with ECDSA.recover; delegate-head and delegate-act show the direct delegate call. This card names permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
