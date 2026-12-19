---
id: web3in2032-20c8cd78-rotate-signer-before-migrating
format: 2
title: 'WEB3IN2032: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20c8cd78cc669a6aee03881c524925ddea020083'
  name: WEB3IN2032
  code: verified
  code_url: https://etherscan.io/address/0x20c8cd78cc669a6aee03881c524925ddea020083#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc3d7f926e57ff06e465823b100b95408e805dfa2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x20c8cd78cc669a6aee03881c524925ddea020083'
  file: contracts/Web3in2032.sol
  line: 47
  has: return (_recover(hash, token) == _signer);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x20c8cd78cc669a6aee03881c524925ddea020083'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x20c8cd78cc669a6aee03881c524925ddea020083'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x20c8cd78cc669a6aee03881c524925ddea020083'
  file: contracts/Web3in2032.sol
  line: 104
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: status-condition
  source: '0x20c8cd78cc669a6aee03881c524925ddea020083'
  file: Web3in2032.sol
  lines:
  - 64
  - 67
  has: 'status == Status.Started, "WEB3IN2032: Public mint is not active."'
  says: mint runs only once its status is started
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: status-waiting
  call: '0x20c8cd78cc669a6aee03881c524925ddea020083'
  fn: status()(uint8)
  is: 0
  says: The status is the first one, Waiting, at the block
  for:
  - what
  - evidence-3
  - notes
- id: status-setter
  source: '0x20c8cd78cc669a6aee03881c524925ddea020083'
  file: Web3in2032.sol
  lines:
  - 93
  - 94
  has: function setStatus(Status _status) external onlyOwner { status = _status;
  says: The owner can start minting
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x20c8cd78cc669a6aee03881c524925ddea020083'
  fn: owner()(address)
  is: '0xc3d7f926e57ff06e465823b100b95408e805dfa2'
  says: The owner is an account without code
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: shut-condition
  source: '0x20c8cd78cc669a6aee03881c524925ddea020083'
  file: 'Web3in2032.sol'
  lines: [64, 67]
  has: 'require( status == Status.Started, "WEB3IN2032: Public mint is not active." );'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x20c8cd78cc669a6aee03881c524925ddea020083'
  fn: 'status()(uint8)'
  is: 0
  says: 'status at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x20c8cd78cc669a6aee03881c524925ddea020083'
  file: 'Web3in2032.sol'
  lines: [93, 94]
  has: 'function setStatus(Status _status) external onlyOwner { status = _status;'
  says: 'the owner can set the state it needs with setStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x20c8cd78cc669a6aee03881c524925ddea020083'
  fn: 'owner()(address)'
  is: '0xc3d7f926e57ff06e465823b100b95408e805dfa2'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (Web3in2032.sol:47) compares the ECDSA-recovered address with the stored _signer; no 1271 selector is in the code; owner-only setSigner (line 104) replaces it; owner is a live EOA."
  claims: "4e5daab727f84270065e497a262ef045ddb4dedbbacbf24bf085a2c5475d109b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs status Started (Web3in2032.sol:64) and status() is 0 (Waiting); the owner can start it with setStatus (line 93)."
  claims: "523fc454843b60fd6c6f6b2dc2c8b3c933218d8e8a62cbbe49f290cac7ed00c9"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (status() read; Web3in2032.sol:64); the owner can reopen it with setStatus (line 93); recovery against the signer, no 1271 selector."
  claims: "f3918428b79dae8f99e0797a5a0616bea21dad2b796dba9cb7fad7be6760ee01"
related: []
---

## What happens

WEB3IN2032's mint checks the stored signer's ECDSA signature, and at the block mint is shut: status is not in the state mint needs. The owner can set the state it needs; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0x20c8cd78cc669a6aee03881c524925ddea020083#code) runs only once its status is started, then checks the signature in _verify by ECDSA recovery against the stored signer.
- At the block status is not in the state mint needs; the owner can set the state it needs with [setStatus](https://etherscan.io/address/0x20c8cd78cc669a6aee03881c524925ddea020083#code).
- The status is waiting; the owner is [0xc3d7…dfa2](https://etherscan.io/address/0xc3d7f926e57ff06e465823b100b95408e805dfa2), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/Web3in2032.sol, line 42) recovers a signer on line 47 and tests it on line 47 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Web3in2032.sol, line 104) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: status() is 0 (Waiting) and mint requires Started (line 64). The owner, an account without code that has sent transactions, can start it with setStatus (line 93); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

- The signature path is dormant: status() is 0 at the block, so mint reverts (line 64). The owner, an account without code that has sent transactions, can set the state it needs with setStatus (line 93); the path is not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that minting has not started and the owner's way to start it; migration notice and rating stand.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
