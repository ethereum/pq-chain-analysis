---
id: nero-9c5ca925-signed-shortcut-lost
format: 2
title: Permit recovers the owner's signature with ECDSA
status: confirmed
severity: INFORMATIONAL
justification: Permit compares an ECDSA-recovered address with the owner; the direct approve call is declared in
  the token.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d'
  name: NERO
  code: verified
  code_url: https://etherscan.io/address/0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d#code
  copies: 3
  family: af8caa2437e434a825a14d3385a8f911
  upgradeable: 'no'
  admin: '0xa86e8486dac0c475c85060135c5374cb11614352'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d'
  file: contracts/NERO.sol
  line: 13
  has: contract NERO is
  says: the contract declaration
  for:
  - name
- id: permit-hdr
  source: '0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 44
  has: function permit(
  says: the permit function header
  for:
  - what
- id: permit-body
  source: '0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 44
  - 67
  has: ECDSA.recover(
  says: the whole permit body recovers the signer with ECDSA
  for:
  - what
- id: recover
  source: '0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the signer is recovered from the signature
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 62
  has: if (signer != owner) {
  says: permit reverts when the recovered address is not the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: act
  source: '0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 66
  has: _approve(owner, spender, value);
  says: permit approves the spender for the owner
  for:
  - what
- id: deadline
  source: '0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 53
  has: if (block.timestamp > deadline) {
  says: permit checks the deadline against the block time
  for:
  - notes
- id: nonce
  source: '0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 57
  has: _useNonce(owner)
  says: permit uses the owner's nonce
  for:
  - notes
- id: approve-hdr
  source: '0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 126
  has: function approve(address spender, uint256 value)
  says: the direct approve header
  for:
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 128
  has: _approve(owner, spender, value);
  says: approve approves the spender
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d'
  has: 1626ba7e
  absent: true
  says: the runtime holds no 1626ba7e bytes (the ERC-1271 selector)
  for:
  - what
- id: supply
  call: '0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: paused
  call: '0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: paused reads false
  for:
  - what
- id: nonce0
  call: '0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d'
  fn: nonces(address)(uint256)
  args:
  - '0x58dc325ef090e0f0fc3173f579c02344c7028cc0'
  is: '0'
  says: a throwaway key's nonce reads 0
  for:
  - notes
- id: valid
  call: '0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d'
  data: '0xd505accf00000000000000000000000058dc325ef090e0f0fc3173f579c02344c7028cc0000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bc16a6d3721902ee0d42770a49880aa8ccf8605443b27969675355a0f6b9d62dd536cb0842b99387e56590442f43d233caae67a4769ba2208e47ea5099b2761f7'
  is: 0x
  says: permit with a valid signature from the throwaway key returns
  for:
  - what
- id: changed
  call: '0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d'
  data: '0xd505accf00000000000000000000000058dc325ef090e0f0fc3173f579c02344c7028cc0000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bc16a6d3721902ee0d42770a49880aa8ccf8605443b27969675355a0f6b9d62dd536cb0842b99387e56590442f43d233caae67a4769ba2208e47ea5099b2761f7'
  reverts_with: '0x4b800e460000000000000000000000002d492090720456b1cb041b2f446067e986a62cc400000000000000000000000058dc325ef090e0f0fc3173f579c02344c7028cc0'
  says: the same call with a changed value reverts with the invalid-signer error
  for:
  - what
- id: stub-bad
  call: '0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d'
  data: '0xd505accf00000000000000000000000058dc325ef090e0f0fc3173f579c02344c7028cc0000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bc16a6d3721902ee0d42770a49880aa8ccf8605443b27969675355a0f6b9d62dd536cb0842b99387e56590442f43d233caae67a4769ba2208e47ea5099b2761f7'
  override:
    '0x58dc325ef090e0f0fc3173f579c02344c7028cc0':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e460000000000000000000000002d492090720456b1cb041b2f446067e986a62cc400000000000000000000000058dc325ef090e0f0fc3173f579c02344c7028cc0'
  says: with the owner holding code that returns the ERC-1271 magic value, the same bad call reverts the same way
  for:
  - what
- id: approve-code
  call: '0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x58dc325ef090e0f0fc3173f579c02344c7028cc0'
  override:
    '0x58dc325ef090e0f0fc3173f579c02344c7028cc0':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: approve called from an address holding code returns true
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
- who: r-0x9c5ca925, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit compares an ECDSA-recovered address with the owner; the direct approve
    call is declared in the token.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit lines 44-67 call ECDSA.recover (61), compare signer != owner (62), _approve (66); approve (ERC20.sol 126-128) is the direct twin; no1271 absent; valid permit returns, changed value reverts."
  claims: "34c432a5934a92ca51fc4702d82a938476f1b5ccbe44f633d2274e2993c29c68"
related: []
---

## What happens

Permit recovers the signer with ECDSA and reverts unless it equals the owner argument; then it approves the spender. The token declares approve; called from an address holding code it returns true. Total supply reads 0, paused reads false; a valid permit returns, a changed value reverts.

## Evidence

- [permit](https://etherscan.io/address/0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d#code) recovers the signer with ECDSA (line 61) and compares it with the owner (line 62).
- [approve](https://etherscan.io/address/0x9c5ca92580e7c1616c5c780ae8cacf0ed8031a4d#code) is declared at line 126 and approves the spender at line 128.

## Reviewer notes

### Mechanism

permit-hdr, permit-body, recover, compare and act show the signed path; deadline and nonce show its guards; valid and changed show it runs for a valid signature; stub-bad shows an owner address holding code that returns the magic value is not asked; approve-hdr, approve-act and approve-code show the direct twin.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 branch: no1271 reads no 1626ba7e bytes and stub-bad reverts the same with a code-holding owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
