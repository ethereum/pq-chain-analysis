---
id: fakeusdt-a62e9ce5-signed-shortcut-lost
format: 2
title: Permit signature path beside a direct approve call
status: confirmed
severity: INFORMATIONAL
justification: The signed permit path recovers with ECDSA; the direct approve call is declared beside it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9'
  name: FakeUSDT
  code: verified
  code_url: https://etherscan.io/address/0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9#code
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
- id: contract
  source: '0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9'
  file: USDT1.sol
  has: contract FakeUSDT is ERC20, ERC20Permit {
  says: the contract declaration
  line: 13
  for:
  - name
- id: permit-header
  source: '0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: function permit(
  says: the signed approval function
  line: 42
  for:
  - what
- id: permit-body
  source: '0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: _approve(owner, spender, value);
  says: the whole permit body ends by approving the spender
  lines:
  - 42
  - 65
  for:
  - what
- id: recover
  source: '0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  line: 59
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile
  line: 190
  for:
  - notes
- id: compare
  source: '0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: if (signer != owner) {
  says: the recovered address is compared with owner
  line: 60
  for:
  - evidence-1
  - what
- id: act
  source: '0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: _approve(owner, spender, value);
  says: permit approves the spender
  line: 64
  for:
  - what
- id: deadline
  source: '0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: if (block.timestamp > deadline) {
  says: a deadline guard
  line: 51
  for:
  - notes
- id: nonce
  source: '0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: _useNonce(owner)
  says: the owner's nonce is used
  line: 55
  for:
  - notes
- id: approve-header
  source: '0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: the direct approve call is declared
  line: 120
  for:
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  has: _approve(owner, spender, value);
  says: approve makes the same internal approval
  line: 122
  for:
  - what
- id: no1271
  bytecode: '0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9'
  absent: true
  says: the ERC-1271 selector 1626ba7e is not in the runtime code
  has: 1626ba7e
  for:
  - what
- id: nonce0
  call: '0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9'
  fn: nonces(address)(uint256)
  args:
  - '0x70F0DA1879af43e031A2e0961ec3FdB9d9044f32'
  is: '0'
  says: the test key's nonce reads 0
  for:
  - notes
- id: valid
  call: '0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70F0DA1879af43e031A2e0961ec3FdB9d9044f32'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '27'
  - '0x9ead229af4e4a7ee1153787c255f8930cb8da72ea3872c49c61c495ba0bb9fd7'
  - '0x1a079d51d0be4bf44d7442bc5caf5fd0ae22d5fc250be766e379fbb0dbc24ee8'
  says: permit with a valid test-key signature returns
  is: 0x
  for:
  - what
- id: changed
  call: '0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70F0DA1879af43e031A2e0961ec3FdB9d9044f32'
  - '0x000000000000000000000000000000000000dEaD'
  - '2'
  - '4102444800'
  - '27'
  - '0x9ead229af4e4a7ee1153787c255f8930cb8da72ea3872c49c61c495ba0bb9fd7'
  - '0x1a079d51d0be4bf44d7442bc5caf5fd0ae22d5fc250be766e379fbb0dbc24ee8'
  reverts_with: '0x4b800e460000000000000000000000000eb2eee450510a7166f4b684cf5f83ecf698036500000000000000000000000070f0da1879af43e031a2e0961ec3fdb9d9044f32'
  says: the same call with a changed value reverts
  for:
  - what
- id: plain
  call: '0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000beef'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '27'
  - '0x9ead229af4e4a7ee1153787c255f8930cb8da72ea3872c49c61c495ba0bb9fd7'
  - '0x1a079d51d0be4bf44d7442bc5caf5fd0ae22d5fc250be766e379fbb0dbc24ee8'
  reverts_with: '0x4b800e460000000000000000000000006ce7b3c913b9402fb6ab7e0530781eb0ba331da2000000000000000000000000000000000000000000000000000000000000beef'
  says: 'owner without code: a signature by another key reverts'
  for:
  - notes
- id: stub
  call: '0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000beef'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '27'
  - '0x9ead229af4e4a7ee1153787c255f8930cb8da72ea3872c49c61c495ba0bb9fd7'
  - '0x1a079d51d0be4bf44d7442bc5caf5fd0ae22d5fc250be766e379fbb0dbc24ee8'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e460000000000000000000000006ce7b3c913b9402fb6ab7e0530781eb0ba331da2000000000000000000000000000000000000000000000000000000000000beef'
  says: the same call with an owner whose code returns the ERC-1271 magic value reverts the same way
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
- who: r-0xa62e9ce5, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed permit path recovers with ECDSA; the direct approve call is declared
    beside it.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover (ERC20Permit.sol:59), compares signer to owner (60), approves (64); direct approve (ERC20.sol:120-122) does the same act; valid permit runs at block."
  claims: "d91b9d2c82ddd1f1ecdcb6bcc61277037a0dad4128fc5dfc7eeec637a553b860"
related: []
---

## What happens

permit recovers the signer with ECDSA, compares it with the owner, then approves the spender. The ERC-1271 selector is absent from the runtime code. The direct approve call is declared and makes the same approval. A valid test signature passes permit; the same call with a changed value reverts.

## Evidence

- [permit](https://etherscan.io/address/0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9#code) recovers the signer with ECDSA and compares it with the owner.
- [approve](https://etherscan.io/address/0xa62e9ce568df57f79491f12c8a49e4dccba8e5a9#code) is declared in the same token.

## Reviewer notes

### Mechanism

permit-body shows the deadline guard (deadline), the nonce use (nonce), the recovery (recover, ecrecover), the comparison (compare) and the approval (act). approve-header and approve-act show the direct twin. valid and changed show permit runs; plain and stub differ in the owner's code only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271: selector absent from the runtime code; stub: an owner whose code returns the magic value gives the same revert as plain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
