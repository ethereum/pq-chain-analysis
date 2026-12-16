---
id: speedex-9d09f24c-signed-shortcut-lost
format: 2
title: Permit recovers its signer with ECDSA and compares it with the owner
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers the signer with ECDSA and compares it with the owner; a direct approve call is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d09f24c6e64834a66c7a2d6dd633cafd1cb1f09'
  name: SPEEDEX
  code: verified
  code_url: https://etherscan.io/address/0x9d09f24c6e64834a66c7a2d6dd633cafd1cb1f09#code
  copies: 4
  family: c33e007bc5b7eb99cf45ca82ee76f1cd
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name-line
  source: '0x9d09f24c6e64834a66c7a2d6dd633cafd1cb1f09'
  file: contracts/SmardexToken/SPEEDEX.sol
  says: the contract is declared SPEEDEX
  has: contract SPEEDEX is ERC20Permit {
  line: 10
  for:
  - name
  - what
- id: name-call
  call: '0x9d09f24c6e64834a66c7a2d6dd633cafd1cb1f09'
  fn: name()(string)
  is: SPEEDEX
  says: name() returns SPEEDEX
  for:
  - what
- id: permit-head
  source: '0x9d09f24c6e64834a66c7a2d6dd633cafd1cb1f09'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  says: permit is declared
  has: function permit(
  line: 49
  for:
  - what
- id: permit-body
  source: '0x9d09f24c6e64834a66c7a2d6dd633cafd1cb1f09'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  says: the whole permit function recovers the signer with ECDSA.recover
  has: address signer = ECDSA.recover(hash, v, r, s);
  lines:
  - 49
  - 68
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x9d09f24c6e64834a66c7a2d6dd633cafd1cb1f09'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  says: the library's recover uses ecrecover
  has: address signer = ecrecover(hash, v, r, s);
  line: 139
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x9d09f24c6e64834a66c7a2d6dd633cafd1cb1f09'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  says: the recovered signer must equal owner
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  line: 65
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x9d09f24c6e64834a66c7a2d6dd633cafd1cb1f09'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  says: permit approves
  has: _approve(owner, spender, value);
  line: 67
  for:
  - notes
- id: approve-head
  source: '0x9d09f24c6e64834a66c7a2d6dd633cafd1cb1f09'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  says: approve is declared
  has: function approve(address spender, uint256 amount)
  line: 136
  for:
  - evidence-2
  - what
- id: approve-act
  source: '0x9d09f24c6e64834a66c7a2d6dd633cafd1cb1f09'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  says: approve sets the allowance of the caller
  has: _approve(owner, spender, amount);
  line: 138
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x9d09f24c6e64834a66c7a2d6dd633cafd1cb1f09'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: supply
  call: '0x9d09f24c6e64834a66c7a2d6dd633cafd1cb1f09'
  fn: totalSupply()(uint256)
  is: 100000000000000000000
  says: total supply
  for:
  - what
- id: nonce
  call: '0x9d09f24c6e64834a66c7a2d6dd633cafd1cb1f09'
  fn: nonces(address)(uint256)
  args:
  - '0xe9c524512e3ff3b6807baAFdF7ABD1c8663B123F'
  is: 0
  says: the test key's nonce reads 0
  for:
  - what
- id: valid
  call: '0x9d09f24c6e64834a66c7a2d6dd633cafd1cb1f09'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xe9c524512e3ff3b6807baAFdF7ABD1c8663B123F'
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  - 99999999999
  - 28
  - '0x276462a1950d74cf91f77baa925fb2bc325d1268986dce726e9e11f415911b29'
  - '0x2311c8fe2ec46edd8ef19e1d9e90e1eed8aaa4ad8524eb1de9a8d8dd84a563ff'
  says: permit with the test key's signature returns
  is: []
  for:
  - what
- id: bad
  call: '0x9d09f24c6e64834a66c7a2d6dd633cafd1cb1f09'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xe9c524512e3ff3b6807baAFdF7ABD1c8663B123F'
  - '0x00000000000000000000000000000000000000aa'
  - 1001
  - 99999999999
  - 28
  - '0x276462a1950d74cf91f77baa925fb2bc325d1268986dce726e9e11f415911b29'
  - '0x2311c8fe2ec46edd8ef19e1d9e90e1eed8aaa4ad8524eb1de9a8d8dd84a563ff'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call with a changed value reverts
  for:
  - what
- id: stub-bad
  call: '0x9d09f24c6e64834a66c7a2d6dd633cafd1cb1f09'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xe9c524512e3ff3b6807baAFdF7ABD1c8663B123F'
  - '0x00000000000000000000000000000000000000aa'
  - 1001
  - 99999999999
  - 28
  - '0x276462a1950d74cf91f77baa925fb2bc325d1268986dce726e9e11f415911b29'
  - '0x2311c8fe2ec46edd8ef19e1d9e90e1eed8aaa4ad8524eb1de9a8d8dd84a563ff'
  override:
    '0xe9c524512e3ff3b6807baafdf7abd1c8663b123f':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the changed-value call still reverts when the owner address holds code returning the ERC-1271 magic value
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
- who: r-0x9d09f24c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers the signer with ECDSA and compares it with the owner; a
    direct approve call is declared.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:49-68) recovers via ECDSA.recover/ecrecover (ECDSA.sol:139), requires signer == owner (65), calls _approve (67); approve (ERC20.sol:136-138) is the twin; no 1271 selector."
  claims: "5a4ec4bed2272b983d5e9028a5708080f0d548344c89feb91d57f84c2786b0de"
related: []
---

## What happens

SPEEDEX's permit recovers the signer of an approval with ECDSA and requires it to equal the owner argument. A direct approve call sets the caller's allowance. Total supply reads 100000000000000000000; a permit signed by a test key is accepted, and the same call with a changed value reverts.

## Evidence

- [permit](https://etherscan.io/address/0x9d09f24c6e64834a66c7a2d6dd633cafd1cb1f09#code) recovers the signer with ECDSA and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x9d09f24c6e64834a66c7a2d6dd633cafd1cb1f09#code) sets the caller's allowance.

## Reviewer notes

### Mechanism

permit-body shows the whole permit function; ecrecover shows the recovery in the ECDSA library it calls; compare shows the recovered signer must equal owner; permit then approves (permit-act). approve-head and approve-act show the direct twin. no1271 shows selector 1626ba7e absent from the runtime code; stub-bad shows the changed-value call still reverts when the owner address holds code that returns the magic value.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: An ERC-1271 branch: no1271 reads the selector absent; bad and stub-bad give the same revert with and without a stub at the owner address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
