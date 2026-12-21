---
id: brc20factory-700dc666-rotate-signer-before-migrating
format: 2
title: Mint signer must be rotated before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: The mint check compares each recovered address with the stored signer list, which the owner can change.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x700dc666f3f5e39a37165fedb38dbf015c26103f'
  name: BRC20Factory
  code: verified
  code_url: https://etherscan.io/address/0x59f261d882d792ce5106ee23df5a973c6ed6a8fb#code
  proxy_of: '0x59f261d882d792ce5106ee23df5a973c6ed6a8fb'
  copies: 1
  upgradeable: 'yes'
  admin: '0x531fd1948a5315795f68d6bf5b7b4f3426bb0b95'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signer with addSigner and removeSigner before its account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x59f261d882d792ce5106ee23df5a973c6ed6a8fb'
  file: src/BRC20Factory.sol
  line: 10
  has: contract BRC20Factory is Initializable, UUPSUpgradeable {
  says: the contract declaration
  for:
  - name
- id: impl-slot
  storage: '0x700dc666f3f5e39a37165fedb38dbf015c26103f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000059f261d882d792ce5106ee23df5a973c6ed6a8fb'
  says: the EIP-1967 implementation slot holds the implementation address
  for:
  - proxy_of
- id: upg
  source: '0x59f261d882d792ce5106ee23df5a973c6ed6a8fb'
  file: src/BRC20Factory.sol
  lines:
  - 108
  - 110
  has: internal override onlyOwner {}
  says: _authorizeUpgrade is owner-only
  for:
  - upgradeable
- id: mint-len
  source: '0x59f261d882d792ce5106ee23df5a973c6ed6a8fb'
  file: src/BRC20Factory.sol
  line: 154
  has: require(v.length == signers.length, "invalid signatures");
  says: mint needs one signature per stored signer
  for:
  - justification
  - what
- id: ecrecover
  source: '0x59f261d882d792ce5106ee23df5a973c6ed6a8fb'
  file: src/BRC20Factory.sol
  line: 163
  has: address signer = ecrecover(digest, v[i], r[i], s[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x59f261d882d792ce5106ee23df5a973c6ed6a8fb'
  file: src/BRC20Factory.sol
  line: 164
  has: require(indexes[signer] > 0, "invalid signer");
  says: the recovered address must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: add-line
  source: '0x59f261d882d792ce5106ee23df5a973c6ed6a8fb'
  file: src/BRC20Factory.sol
  line: 203
  has: function addSigner(address account) external onlyOwner {
  says: addSigner is owner-only
  for:
  - action
  - evidence-2
- id: remove-line
  source: '0x59f261d882d792ce5106ee23df5a973c6ed6a8fb'
  file: src/BRC20Factory.sol
  line: 213
  has: function removeSigner(address account) external onlyOwner {
  says: removeSigner is owner-only
  for:
  - action
  - evidence-2
- id: owner
  call: '0x700dc666f3f5e39a37165fedb38dbf015c26103f'
  fn: owner()(address)
  is: '0x531fd1948a5315795f68d6bf5b7b4f3426bb0b95'
  says: the owner at the block
  for:
  - admin
  - evidence-2
  - upgradeable
- id: owner-code
  code: '0x531fd1948a5315795f68d6bf5b7b4f3426bb0b95'
  is: empty
  says: the owner account holds no code
  for:
  - admin
  - evidence-2
- id: signer0
  call: '0x700dc666f3f5e39a37165fedb38dbf015c26103f'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x1e1a34c93511c352fb859ee5d7c1659d65f02d2e'
  says: the first signer in the list
  for:
  - what
- id: signer1
  call: '0x700dc666f3f5e39a37165fedb38dbf015c26103f'
  fn: signers(uint256)(address)
  args:
  - 1
  reverts: true
  says: the list has no second entry
  for:
  - what
- id: signer-code
  code: '0x1e1a34c93511c352fb859ee5d7c1659d65f02d2e'
  is: empty
  says: the signer account holds no code
  for:
  - what
- id: signer-nonce
  nonce: '0x1e1a34c93511c352fb859ee5d7c1659d65f02d2e'
  min: 1
  says: the signer account has sent a transaction
  for:
  - what
- id: add-guard
  call: '0x700dc666f3f5e39a37165fedb38dbf015c26103f'
  fn: addSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: UNAUTHORIZED
  says: a non-owner is refused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-ok
  call: '0x700dc666f3f5e39a37165fedb38dbf015c26103f'
  from: '0x531fd1948a5315795f68d6bf5b7b4f3426bb0b95'
  reverts: false
  says: the same call from the owner passes
  data: '0xeb12d61e0000000000000000000000000000000000000000000000000000000000000002'
  for:
  - action
  - justification
  - what
- id: remove-ok
  call: '0x700dc666f3f5e39a37165fedb38dbf015c26103f'
  from: '0x531fd1948a5315795f68d6bf5b7b4f3426bb0b95'
  reverts: false
  says: the owner can remove the stored signer
  data: '0x0e316ab70000000000000000000000001e1a34c93511c352fb859ee5d7c1659d65f02d2e'
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x700dc666, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The mint check compares each recovered address with the stored signer list,
    which the owner can change. (candidate); the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (BRC20Factory.sol:154,163,164) needs one ecrecover signature per stored signer; the single signer is codeless with nonce>=1; addSigner/removeSigner are onlyOwner (203,213), owner codeless."
  claims: "b8b5d35e78029d45f4eaffaacadf3f64044fe31955b6e6b429a9c78283808e95"
related: []
---

## What happens

mint takes one ECDSA signature per stored signer and requires each recovered address to be a stored signer. The list reads one signer, an account with no code that has sent a transaction. Its owner can replace it.

## Evidence

- [mint](https://etherscan.io/address/0x59f261d882d792ce5106ee23df5a973c6ed6a8fb#code) recovers each signature with ecrecover and requires the recovered address to be in the signer list.
- [addSigner and removeSigner](https://etherscan.io/address/0x59f261d882d792ce5106ee23df5a973c6ed6a8fb#code) are owner-only; the owner is an account with no code.

## Reviewer notes

### Mechanism

name, impl-slot: this address runs the code at the implementation. mint-len, ecrecover, compare: mint needs one signature per stored signer and each recovered address must be indexed. signer0, signer1, signer-code, signer-nonce: the list reads one entry. add-line, remove-line, add-guard, add-ok, remove-ok: owner-only list changes the owner can make.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Whether any token was created (the guard on mint) is not read here: it needs event logs.
- Ruled out: ERC-1271 for a signer with code: no branch is shown by the checks beyond the mint lines cited.

### Questions

- Has any token been created through this factory (the created mapping is keyed by token, so only logs list them)? Without one, mint cannot run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
