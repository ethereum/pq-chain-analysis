---
id: dollisland-edac106f-rotate-signer-before-migrating
format: 2
title: 'DollIsland: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleMint is closed for good; freeMint is off. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xedac106f1ce761014c63990820a51c95024e7ba4'
  name: DollIsland
  code: verified
  code_url: https://etherscan.io/address/0xedac106f1ce761014c63990820a51c95024e7ba4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8e70fff3b53e97142e85f7d4e86365df27e63831'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 34
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xedac106f1ce761014c63990820a51c95024e7ba4'
  file: contracts/DollIsland.sol
  line: 112
  has: address recoveredAddress = keccak256(abi.encodePacked(msg.sender, isWhitelist, isHolder)).toEthSignedMessageHa
  says: verifyFreemintSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xedac106f1ce761014c63990820a51c95024e7ba4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xedac106f1ce761014c63990820a51c95024e7ba4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xedac106f1ce761014c63990820a51c95024e7ba4'
  file: contracts/DollIsland.sol
  line: 113
  has: return (recoveredAddress != address(0) && recoveredAddress == signer);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xedac106f1ce761014c63990820a51c95024e7ba4'
  file: contracts/DollIsland.sol
  line: 172
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xedac106f1ce761014c63990820a51c95024e7ba4'
  fn: signer()(address)
  is: '0x27da5156d731dd274366264b657fff189d028aec'
  says: The signer it keeps in storage is 0x27da5156d731dd274366264b657fff189d028aec at the block
  for:
  - action
  - evidence-3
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
  source: '0xedac106f1ce761014c63990820a51c95024e7ba4'
  file: 'DollIsland.sol'
  line: 73
  has: 'require(presaleIsActive, "presale is not active");'
  says: 'freeMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xedac106f1ce761014c63990820a51c95024e7ba4'
  fn: 'presaleIsActive()(bool)'
  is: false
  says: 'presaleIsActive at the block: freeMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xedac106f1ce761014c63990820a51c95024e7ba4'
  file: 'DollIsland.sol'
  lines: [160, 161]
  has: 'function setPresale(bool _presaleIsActive) external onlyOwner { presaleIsActive = _presaleIsActive;'
  says: 'the owner can turn the presale on with setPresale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xedac106f1ce761014c63990820a51c95024e7ba4'
  fn: 'owner()(address)'
  is: '0x8e70fff3b53e97142e85f7d4e86365df27e63831'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: presale-cap
  source: '0xedac106f1ce761014c63990820a51c95024e7ba4'
  file: 'DollIsland.sol'
  line: 61
  has: 'require(totalSupply() + quantity <= presaleSize, "max supply reached in presale phase");'
  says: 'presaleMint reverts unless the presale cap allows it'
  for: [what, justification, notes]
- id: presale-size
  source: '0xedac106f1ce761014c63990820a51c95024e7ba4'
  file: 'DollIsland.sol'
  line: 40
  has: 'presaleSize = 3000;'
  says: 'the presale cap is fixed at deployment'
  for: [what, notes]
- id: presale-size-read
  call: '0xedac106f1ce761014c63990820a51c95024e7ba4'
  fn: 'presaleSize()(uint256)'
  is: 3000
  says: 'the presale cap is 3000'
  for: [what, notes]
- id: supply-now
  call: '0xedac106f1ce761014c63990820a51c95024e7ba4'
  fn: 'totalSupply()(uint256)'
  is: 3000
  says: 'all 3000 presale tokens are minted: presaleMint is closed for good'
  for: [what, justification, evidence-2, notes]
- id: freemint-signed
  source: '0xedac106f1ce761014c63990820a51c95024e7ba4'
  file: 'DollIsland.sol'
  line: 74
  has: 'require(verifyFreemintSignature(isWhitelist, isHolder, signature), "can only mint with whitelist and holder signature");'
  says: 'freeMint checks the same signature'
  for: [what, evidence-1, notes]
- id: freemint-gate
  source: '0xedac106f1ce761014c63990820a51c95024e7ba4'
  file: 'DollIsland.sol'
  line: 76
  has: 'require(totalSupply() <= presaleSize, "there are no free mints left");'
  says: 'freeMint''s supply gate passes at the block: it is shut only by the presale flag'
  for: [what, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (presaleIsActive() read; DollIsland.sol:59); the owner can reopen it with setPresale (line 160); recovery against the signer, no 1271 selector."
  claims: "84fbed2e4ecc7aef21b2e34b23a70d2c57127571eeae16c1c7e27ef989b00088"
- who: "parithosh:01a25aa1-836b, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is closed for good (supply 3000 of the constructor-only 3000 cap); freeMint's gate passes at 3000\u22643000, so only the off presale flag shuts it, and the codeless owner can setPresale(true)."
  claims: "fbdaff7451a262c072a70f4e776c9eb40a17f818a00defb7f2c7331cb27436a0"
related: []
---

## What happens

DollIsland's presaleMint and freeMint check the stored signer's ECDSA signature. PresaleMint is closed for good: all 3000 presale tokens are minted, cap fixed. FreeMint is shut only by the presale flag, which the owner can turn on; a signer with real code breaks it. EIP-7702 delegations still work.

## Evidence

- [verifyFreemintSignature](https://etherscan.io/address/0xedac106f1ce761014c63990820a51c95024e7ba4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setPresale](https://etherscan.io/address/0xedac106f1ce761014c63990820a51c95024e7ba4#code) change the signer and reopen freeMint, which is shut at the block; presaleMint's 3000 cap is reached and presaleSize is set only at deployment.
- The signer at the block is [0x27da…8aec](https://etherscan.io/address/0x27da5156d731dd274366264b657fff189d028aec), an account without code.

## Reviewer notes

### Mechanism

verifyFreemintSignature (contracts/DollIsland.sol, line 106) recovers a signer on line 112 and tests it on line 113 against the signer it keeps in storage (signer() returns 0x27da5156d731dd274366264b657fff189d028aec). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/DollIsland.sol, line 172) writes it. freeMint (line 68) checks the same signature (line 74) and its supply gate (line 76) passes at the block; presaleMint (line 53) checks it at line 60, but its cap (line 61) is presaleSize, written only in the constructor (line 40), and reached. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleIsActive() is false at the block, so freeMint reverts (line 73); its supply gate passes (line 76: totalSupply() equals presaleSize, 3000, and it closes again once supply passes the presale size). PresaleMint is closed for good: its cap (line 61) is presaleSize, written only in the constructor (line 40), and reached. The owner, an account without code that has sent transactions, can turn it on with setPresale (line 160); the freeMint path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-09: a second reading of the #391 wording finds presaleMint closed for good at its cap and moves the notice to freeMint; migration notice and rating stand.
