---
id: dollisland-c06ee711-rotate-signer-before-migrating
format: 2
title: 'DollIsland: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc06ee7110a95415c262be9ac1ee61a6d722a9697'
  name: DollIsland
  code: verified
  code_url: https://etherscan.io/address/0xc06ee7110a95415c262be9ac1ee61a6d722a9697#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8e70fff3b53e97142e85f7d4e86365df27e63831'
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
  source: '0xc06ee7110a95415c262be9ac1ee61a6d722a9697'
  file: contracts/DollIsland.sol
  line: 111
  has: address recoveredAddress = keccak256(abi.encodePacked(msg.sender, isWhitelist, isHolder)).toEthSignedMessageHa
  says: verifyFreemintSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc06ee7110a95415c262be9ac1ee61a6d722a9697'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc06ee7110a95415c262be9ac1ee61a6d722a9697'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc06ee7110a95415c262be9ac1ee61a6d722a9697'
  file: contracts/DollIsland.sol
  line: 112
  has: return (recoveredAddress != address(0) && recoveredAddress == signer);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc06ee7110a95415c262be9ac1ee61a6d722a9697'
  file: contracts/DollIsland.sol
  line: 140
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc06ee7110a95415c262be9ac1ee61a6d722a9697'
  fn: signer()(address)
  is: '0x27da5156d731dd274366264b657fff189d028aec'
  says: The signer it keeps in storage is 0x27da5156d731dd274366264b657fff189d028aec at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x27da5156d731dd274366264b657fff189d028aec'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xc06ee7110a95415c262be9ac1ee61a6d722a9697'
  file: 'DollIsland.sol'
  line: 58
  has: 'require(presaleIsActive, "presale is not active");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xc06ee7110a95415c262be9ac1ee61a6d722a9697'
  fn: 'presaleIsActive()(bool)'
  is: false
  says: 'presaleIsActive at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xc06ee7110a95415c262be9ac1ee61a6d722a9697'
  file: 'DollIsland.sol'
  lines: [128, 129]
  has: 'function setPresale(bool _presaleIsActive) external onlyOwner { presaleIsActive = _presaleIsActive;'
  says: 'the owner can turn it on with setPresale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xc06ee7110a95415c262be9ac1ee61a6d722a9697'
  fn: 'owner()(address)'
  is: '0x8e70fff3b53e97142e85f7d4e86365df27e63831'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0xc06ee7110a95415c262be9ac1ee61a6d722a9697'
  file: 'DollIsland.sol'
  line: 72
  has: 'require(presaleIsActive, "presale is not active");'
  says: 'freeMint, another signed entry, reverts unless this holds'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Lines 111-112 recover the signature and compare it to the stored signer, with no 1271 selector; setSigner (line 140) is onlyOwner; the signer 0x27da\u20268aec has no code."
  claims: "3cd73171e22c28dc09d53e532ec5be46697470fe95d93788fb6fbf6bf0890c15"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (presaleIsActive() read; DollIsland.sol:58); the owner can reopen it with setPresale (line 128); recovery against the signer, no 1271 selector."
  claims: "e521ddccd8847f9d85da3798021265d4a31fa06f7f895d978146f9013ef23b5f"
related: []
---

## What happens

DollIsland's presaleMint checks the stored signer's ECDSA signature, and at the block presaleMint is shut: the presale is off. The owner can turn it on; then a signer that takes real code breaks presaleMint. The signer can be replaced first. Its other signed function, freeMint, is shut too.

## Evidence

- [verifyFreemintSignature](https://etherscan.io/address/0xc06ee7110a95415c262be9ac1ee61a6d722a9697#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setPresale](https://etherscan.io/address/0xc06ee7110a95415c262be9ac1ee61a6d722a9697#code) change the signer and reopen presaleMint, which is shut at the block.
- The signer at the block is [0x27da…8aec](https://etherscan.io/address/0x27da5156d731dd274366264b657fff189d028aec), an account without code.

## Reviewer notes

### Mechanism

verifyFreemintSignature (contracts/DollIsland.sol, line 105) recovers a signer on line 111 and tests it on line 112 against the signer it keeps in storage (signer() returns 0x27da5156d731dd274366264b657fff189d028aec). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/DollIsland.sol, line 140) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleIsActive() is false, so presaleMint and freeMint revert at lines 58 and 72. The owner, an account without code that has sent transactions, can turn it on with setPresale (line 128); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
