---
id: kycambix-6dd9a2c5-rotate-signer-before-migrating
format: 2
title: A stored signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signed path trusts stored signers; addSigner lets a signer add another before an account changes.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  name: KycAmbix
  code: verified
  code_url: https://etherscan.io/address/0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigner before a signer's account moves to real code, then have the old signer call
  renounceSigner.
evidence_level: source
checks:
- id: name
  source: '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  file: KycAmbix.sol
  line: 832
  has: contract KycAmbix is AbstractAmbix, SignatureBouncer {
  says: the contract is named KycAmbix
  for:
  - name
- id: run
  source: '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  file: KycAmbix.sol
  lines:
  - 838
  - 839
  has: function run(uint256 _ix, bytes calldata _signature) external onlyValidSignature(_signature)
  says: run takes a signature and carries the signature modifier
  for:
  - evidence-1
  - what
- id: valid
  source: '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  file: KycAmbix.sol
  lines:
  - 266
  - 270
  has: return signer != address(0) && isSigner(signer);
  says: the whole hash check recovers an address from the signature and returns whether isSigner holds for it
  for:
  - evidence-1
  - justification
  - what
- id: issigner
  source: '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  file: KycAmbix.sol
  lines:
  - 66
  - 68
  has: function isSigner(address account) public view returns (bool) {
  says: isSigner reads the role mapping
  for:
  - evidence-1
  - what
- id: addsigner
  source: '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  file: KycAmbix.sol
  lines:
  - 70
  - 72
  has: function addSigner(address account) public onlySigner {
  says: addSigner adds an account to the role
  for:
  - action
  - justification
  - what
- id: guard
  source: '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  file: KycAmbix.sol
  lines:
  - 61
  - 64
  has: require(isSigner(msg.sender));
  says: the onlySigner guard requires the caller to be a signer
  for:
  - action
  - justification
  - what
- id: renounce
  source: '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  file: KycAmbix.sol
  lines:
  - 74
  - 76
  has: function renounceSigner() public {
  says: renounceSigner removes the caller from the role
  for:
  - action
- id: runbody
  source: '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  file: KycAmbix.sol
  lines:
  - 780
  - 823
  has: function _run(uint256 _ix) internal {
  says: the whole _run body reads the recipe arrays and the caller's allowance before moving the sink token
  for:
  - what
- id: decl
  source: '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  file: KycAmbix.sol
  lines:
  - 730
  - 733
  has: address[] public B;
  says: the recipe arrays A, N, B and M are public storage
  for:
  - what
- id: a00
  call: '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  fn: A(uint256,uint256)(address)
  args:
  - '0'
  - '0'
  is: '0xa2f4fcb0fde2dd59f7a1873e121bc5623e3164eb'
  says: recipe 0 has one source token address at position 0
  for:
  - what
- id: a10
  call: '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  fn: A(uint256,uint256)(address)
  args:
  - '1'
  - '0'
  reverts: true
  says: reading recipe 1 reverts
  for:
  - what
- id: a01
  call: '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  fn: A(uint256,uint256)(address)
  args:
  - '0'
  - '1'
  reverts: true
  says: reading recipe 0's second source token reverts
  for:
  - what
- id: n00
  call: '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  fn: N(uint256,uint256)(uint256)
  args:
  - '0'
  - '0'
  is: 1
  says: the source count of recipe 0 at position 0 reads 1
  for:
  - what
- id: b0
  call: '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  fn: B(uint256)(address)
  args:
  - '0'
  is: '0x2a3a07d241eda9d573a6b666e9fc359666cf7b39'
  says: the sink token address at position 0
  for:
  - what
- id: b1
  call: '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  fn: B(uint256)(address)
  args:
  - '1'
  reverts: true
  says: reading the second sink token reverts
  for:
  - what
- id: m0
  call: '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  fn: M(uint256)(uint256)
  args:
  - '0'
  is: 1
  says: the sink count at position 0 reads 1
  for:
  - what
- id: sinkbal
  call: '0x2a3a07d241eda9d573a6b666e9fc359666cf7b39'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  is: 100985
  says: the contract's balance of the sink token
  for:
  - what
- id: held
  logs: '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  topic: '0x47d1c22a25bb3a5d4e481b9b1e6944c2eade3181a0a20b495ed61d35b5323f24'
  topics:
  - '0x00000000000000000000000064462e28429bda7c0f6b5b7d1d36026f93d6c4aa'
  from: 7797024
  to: 7797024
  count: 1
  says: in block 7797024 the contract added this account as a signer
  for:
  - what
- id: hasrole
  call: '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  fn: isSigner(address)(bool)
  args:
  - '0x64462e28429bda7c0f6b5b7d1d36026f93d6c4aa'
  is: true
  says: the account reads as a signer at the block
  for:
  - what
- id: nocode
  code: '0x64462e28429bda7c0f6b5b7d1d36026f93d6c4aa'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: nonce
  nonce: '0x64462e28429bda7c0f6b5b7d1d36026f93d6c4aa'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: owner
  call: '0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: owner reads the zero address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x6dd9a2c5, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed path trusts stored signers; addSigner lets a signer add another
    before an account changes. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: run/valid/issigner for the signature gate, held/hasrole/nocode/nonce for the stored signer's dormant state (still a signer, no code, no transactions sent), addsigner/guard/renounce for the action, recipe and sinkbal checks for the token detail; owner reads zero so no owner path adds a signer. No pause/cap/expiry guard found on run in source, so the signed path is live; rule 6 satisfied by stating the signer's no-code/no-tx state. whose empty with usd 0 is correct per the lead's ruling."
  claims: "518bd9a073815d3cdb7c717d4b58b25c623efa2d9ab7f7f4e3b7aff0ffcb6073"
related: []
---

## What happens

run needs a signature whose recovered address passes isSigner. This account holds the signer role, has no code and has sent no transaction. Recipe 0's source and sink arrays each hold one entry; the contract's balance of the sink token reads 100985. addSigner adds a signer when a signer calls it.

## Evidence

- [run](https://etherscan.io/address/0x6dd9a2c5b304135c47a9dbcfa7728bfd403f9dd6#code) requires a signature whose recovered address passes isSigner.

## Reviewer notes

### Mechanism

run (check run) is gated by the signature modifier; the hash check (valid) recovers an address and calls isSigner on it (issigner). _run (runbody) then reads the recipe arrays (decl) and the caller's allowance. addsigner and guard show who can add a signer; renounce shows a signer can remove itself. held, hasrole, nocode and nonce read this account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: owner: a call reads the zero address (check owner), so no owner function adds a signer.

### Questions

- What allowance a caller has given the contract on the source token is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
