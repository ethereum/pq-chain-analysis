---
id: aifrens-a22af618-rotate-signer-before-migrating
format: 2
title: 'AiFRENS: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale is off. If the owner turns it on, a signer with real code breaks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa22af618c601f1d202ce11c8e249a50d0d7934c9'
  name: AiFRENS
  code: verified
  code_url: https://etherscan.io/address/0xa22af618c601f1d202ce11c8e249a50d0d7934c9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd49b576a94cef31d8c54251f112b9579fa29f41c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa22af618c601f1d202ce11c8e249a50d0d7934c9'
  file: contracts/AiFRENS.sol
  line: 134
  has: return hash.toEthSignedMessageHash().recover(signature) == owner();
  says: verifyOwnerSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa22af618c601f1d202ce11c8e249a50d0d7934c9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa22af618c601f1d202ce11c8e249a50d0d7934c9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0xa22af618c601f1d202ce11c8e249a50d0d7934c9'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa22af618c601f1d202ce11c8e249a50d0d7934c9'
  fn: owner()(address)
  is: '0xd49b576a94cef31d8c54251f112b9579fa29f41c'
  says: Its owner is 0xd49b576a94cef31d8c54251f112b9579fa29f41c at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd49b576a94cef31d8c54251f112b9579fa29f41c'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presale-condition
  source: '0xa22af618c601f1d202ce11c8e249a50d0d7934c9'
  file: 'contracts/AiFRENS.sol'
  line: 90
  has: 'require(presaleActive, "Presale is not active");'
  says: presaleMint, the only caller of verifyOwnerSignature, runs only while the presale is active
  for:
  - what
  - justification
  - notes
- id: presale-flag
  call: '0xa22af618c601f1d202ce11c8e249a50d0d7934c9'
  fn: 'presaleActive()(bool)'
  is: false
  says: The presale is off at the block, so signed presale mints revert
  for:
  - what
  - evidence-2
  - notes
- id: presale-setter
  source: '0xa22af618c601f1d202ce11c8e249a50d0d7934c9'
  file: 'contracts/AiFRENS.sol'
  lines:
  - 116
  - 117
  has: 'function setPresaleActive(bool _active) external onlyOwner {'
  says: The owner can turn the presale on
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xa22af618c601f1d202ce11c8e249a50d0d7934c9'
  fn: 'owner()(address)'
  is: '0xd49b576a94cef31d8c54251f112b9579fa29f41c'
  says: The owner is an account without code that can turn it on
  for:
  - what
  - evidence-2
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: AiFRENS.sol:134 checks the recovered signer against owner(), 0xd49b\u2026f41c, which has no code; there is no ERC-1271 selector, and transferOwnership can rotate the signer."
  claims: "53e3e254b29af47f009e90bb31ffc54329100142dc33602d236228b96cf77f67"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyOwnerSignature recovers with ECDSA against the owner; its only caller presaleMint requires presaleActive (line 90), which is false; the owner can turn it on with setPresaleActive (line 116). Every claim is backed."
  claims: "4be9db0e323ab2d22cff035d275bb8901027ee52ba3fbd924874d34b7a77b2cf"
related: []
---

## What happens

AiFRENS checks the owner's ECDSA signature for presale mints, but the presale is off. The owner can turn it on; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifyOwnerSignature](https://etherscan.io/address/0xa22af618c601f1d202ce11c8e249a50d0d7934c9#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and setPresaleActive](https://etherscan.io/address/0xa22af618c601f1d202ce11c8e249a50d0d7934c9#code) change the signer and turn the presale on, which is off; only the owner can call them.
- The signer at the block is [0xd49b…f41c](https://etherscan.io/address/0xd49b576a94cef31d8c54251f112b9579fa29f41c), an account without code.

## Reviewer notes

### Mechanism

verifyOwnerSignature (contracts/AiFRENS.sol, line 133) recovers a signer on line 134 and tests it on line 134 against its owner (owner() returns 0xd49b576a94cef31d8c54251f112b9579fa29f41c). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleActive() is false, so presaleMint, the only caller of verifyOwnerSignature (line 91), reverts at line 90. The owner, an account without code that has sent transactions, can turn it on with setPresaleActive (line 116); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
