---
id: mintabletoken-3ebe3540-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit recovers the signer with ecrecover and compares it with the owner; approve is declared as
  a direct twin.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ebe3540f1d3d5f1c791558f28e19943bdf4d08d'
  name: MintableToken
  code: verified
  code_url: https://etherscan.io/address/0xf4d73326c13a4fc5fd7a064217e12780e9bd62c3#code
  proxy_of: '0xf4d73326c13a4fc5fd7a064217e12780e9bd62c3'
  copies: 6
  family: 66d3358963a364ec16f90d07d2407f70
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name-line
  source: '0xf4d73326c13a4fc5fd7a064217e12780e9bd62c3'
  file: contracts/Tokens/MintableToken.sol
  line: 21
  has: contract MintableToken is
  says: the implementation's contract line names MintableToken
  for:
  - name
- id: permit-head
  source: '0xf4d73326c13a4fc5fd7a064217e12780e9bd62c3'
  file: contracts/Tokens/ERC20.sol
  line: 159
  has: function permit(
  says: the declaration line of permit
  for:
  - notes
- id: permit-body
  source: '0xf4d73326c13a4fc5fd7a064217e12780e9bd62c3'
  file: contracts/Tokens/ERC20.sol
  lines:
  - 159
  - 182
  has: ecrecover(digest, v, r, s)
  says: the whole permit function recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0xf4d73326c13a4fc5fd7a064217e12780e9bd62c3'
  file: contracts/Tokens/ERC20.sol
  line: 179
  has: require(recoveredAddress == owner_
  says: permit requires the recovered address to equal owner_
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0xf4d73326c13a4fc5fd7a064217e12780e9bd62c3'
  file: contracts/Tokens/ERC20.sol
  line: 180
  has: _approve(owner_, spender, value);
  says: permit approves the spender for owner_
  for:
  - what
- id: permit-deadline
  source: '0xf4d73326c13a4fc5fd7a064217e12780e9bd62c3'
  file: contracts/Tokens/ERC20.sol
  line: 169
  has: require(block.timestamp < deadline
  says: permit requires the block time to be below the deadline argument
  for:
  - notes
- id: approve-head
  source: '0xf4d73326c13a4fc5fd7a064217e12780e9bd62c3'
  file: contracts/Tokens/ERC20.sol
  line: 144
  has: function approve(
  says: the declaration line of approve
  for:
  - justification
  - what
- id: approve-act
  source: '0xf4d73326c13a4fc5fd7a064217e12780e9bd62c3'
  file: contracts/Tokens/ERC20.sol
  line: 145
  has: _approve(_msgSender(), spender, amount);
  says: approve approves the spender for the caller
  for:
  - justification
  - what
- id: no-1271
  selector: '0xf4d73326c13a4fc5fd7a064217e12780e9bd62c3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's runtime code has no isValidSignature(bytes32,bytes) selector
  for:
  - notes
- id: supply
  call: '0x3ebe3540f1d3d5f1c791558f28e19943bdf4d08d'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000000'
  says: totalSupply() reads 1000000000000000000000000000
  for:
  - what
- id: paused
  call: '0x3ebe3540f1d3d5f1c791558f28e19943bdf4d08d'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: paused() reads false
  for:
  - what
- id: nonce0
  call: '0x3ebe3540f1d3d5f1c791558f28e19943bdf4d08d'
  fn: nonces(address)(uint256)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: '0'
  says: nonces() of a throwaway test key's address reads 0
  for:
  - notes
- id: permit-changed
  call: '0x3ebe3540f1d3d5f1c791558f28e19943bdf4d08d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x3333333333333333333333333333333333333333'
  - '1000'
  - '1099511627776'
  - '28'
  - '0xfde1da5e8c1f0d3377dec732bccfde8c6d21303d25e2f9c07eb7b62d3f722d3a'
  - '0x31da51f7c1044c2a03308dac53468584876f9c1c896f138b8e96d382b7d1ff43'
  reverts_with: 'ERC20: Invalid Signature'
  says: 'the same call with another spender reverts with ERC20: Invalid Signature'
  for:
  - what
- id: permit-ok
  call: '0x3ebe3540f1d3d5f1c791558f28e19943bdf4d08d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '1099511627776'
  - '28'
  - '0xfde1da5e8c1f0d3377dec732bccfde8c6d21303d25e2f9c07eb7b62d3f722d3a'
  - '0x31da51f7c1044c2a03308dac53468584876f9c1c896f138b8e96d382b7d1ff43'
  is: ''
  says: permit with a valid signature of a throwaway test key for its own address returns without reverting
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
- who: r-0x3ebe3540, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers the signer with ecrecover and compares it with the owner;
    approve is declared as a direct twin.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover == owner_ (ERC20.sol:159-182) and approve(_msgSender()) is the unoverridden direct twin (144-145); permit-ok passes live, paused false."
  claims: "120b7302705fd78ab2b7871e403e0cb666c3dddb8494a39a97ad35a02fe4f4b6"
related: []
---

## What happens

permit recovers the signer with ecrecover and requires it to equal the owner, then approves the spender. approve is declared as a direct twin. totalSupply() reads 1000000000000000000000000000, paused() reads false, and a valid test signature passes.

## Evidence

- [permit](https://etherscan.io/address/0xf4d73326c13a4fc5fd7a064217e12780e9bd62c3#code) recovers with ecrecover and requires the recovered address to equal owner_.

## Reviewer notes

### Mechanism

permit-body shows the recovery; permit-compare the comparison with owner_; permit-act the approval; approve-act the direct approval; no-1271 shows the selector isValidSignature is absent from the implementation. permit-deadline shows the deadline is a caller argument; permit-ok passes with deadline 1099511627776 and permit-changed reverts with another spender.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: no-1271: the implementation's runtime code has no isValidSignature(bytes32,bytes) selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
