---
id: quantartsnft-c89089d7-rotate-signer-before-migrating
format: 2
title: 'QuantArtsNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The whitelist phase has ended at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc89089d7cf259c4c86af9bd3932bc6939bd027d2'
  name: QuantArtsNFT
  code: verified
  code_url: https://etherscan.io/address/0xc89089d7cf259c4c86af9bd3932bc6939bd027d2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x86a323b33e5b718ebea522cf4931f12dce5eea60'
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
  source: '0xc89089d7cf259c4c86af9bd3932bc6939bd027d2'
  file: QuantArtsNFT.sol
  line: 1647
  has: address messageSigner = ethHash.recover(_info.signature);
  says: checkCorrectMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc89089d7cf259c4c86af9bd3932bc6939bd027d2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc89089d7cf259c4c86af9bd3932bc6939bd027d2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc89089d7cf259c4c86af9bd3932bc6939bd027d2'
  file: QuantArtsNFT.sol
  line: 1648
  has: 'require(messageSigner == signer, "QuantArtsNFT: Signer is not valid");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc89089d7cf259c4c86af9bd3932bc6939bd027d2'
  file: QuantArtsNFT.sol
  line: 1487
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc89089d7cf259c4c86af9bd3932bc6939bd027d2'
  fn: signer()(address)
  is: '0x559d59f28e0f9b60802f7590c94a5f678f20c9a4'
  says: The signer it keeps in storage is 0x559d59f28e0f9b60802f7590c94a5f678f20c9a4 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x559d59f28e0f9b60802f7590c94a5f678f20c9a4'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xc89089d7cf259c4c86af9bd3932bc6939bd027d2'
  file: 'QuantArtsNFT.sol'
  line: 1655
  has: 'require(!_info.isWhitelist, "QuantArtsNFT: Method is WL mint");'
  says: 'whitelistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xc89089d7cf259c4c86af9bd3932bc6939bd027d2'
  fn: 'publicStartTimestamp()(uint256)'
  is: 1647093600
  says: 'publicStartTimestamp at the block: whitelistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xc89089d7cf259c4c86af9bd3932bc6939bd027d2'
  file: 'QuantArtsNFT.sol'
  lines: [1516, 1518]
  has: 'function setPublicStartTimestamp(uint256 _newPublicStartTimestamp) public onlyOwner { require(_newPublicStartTimestamp >= whitelistStartTimestamp, "QuantArtsNFT: Public timestamp is before whitelist timestamp"); publicStartTimestamp ='
  says: 'the owner can move the public start with setPublicStartTimestamp'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xc89089d7cf259c4c86af9bd3932bc6939bd027d2'
  fn: 'owner()(address)'
  is: '0x86a323b33e5b718ebea522cf4931f12dce5eea60'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: checkCorrectMint (lines 1647-1648) recovers with ECDSA, accepts only the stored signer (code-less, no 1271 selector); setSigner (line 1487) is owner-only and the owner is a live EOA."
  claims: "460b4f2a865056c45063930222c3c6c077e993091a6cb2e5bd9ea8c7e4158232"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint is shut at the block (QuantArtsNFT.sol:1655); the owner can reopen it with setPublicStartTimestamp (line 1516)."
  claims: "1d2152c15928c24a93264db3b4e6346f9026a66e3a9a5c1fe8c3e726e6d2adb5"
related: []
---

## What happens

QuantArtsNFT's whitelistMint checks the stored signer's ECDSA signature and is shut at the block: the whitelist phase, the only one that checks a signature, ended when the public sale began in March 2022. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [checkCorrectMint](https://etherscan.io/address/0xc89089d7cf259c4c86af9bd3932bc6939bd027d2#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setPublicStartTimestamp](https://etherscan.io/address/0xc89089d7cf259c4c86af9bd3932bc6939bd027d2#code) change the signer and reopen whitelistMint, which is shut at the block.
- The signer at the block is [0x559d…c9a4](https://etherscan.io/address/0x559d59f28e0f9b60802f7590c94a5f678f20c9a4), an account without code.

## Reviewer notes

### Mechanism

checkCorrectMint (QuantArtsNFT.sol, line 1633) recovers a signer on line 1647 and tests it on line 1648 against the signer it keeps in storage (signer() returns 0x559d59f28e0f9b60802f7590c94a5f678f20c9a4). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (QuantArtsNFT.sol, line 1487) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicStartTimestamp() is 1647093600 (March 2022), so checkCorrectMint skips the signed whitelist branch (line 1638) and whitelistMint reverts at line 1655; mint and mintReferred check no signature. The owner, an account without code that has sent transactions, can move the public start with setPublicStartTimestamp (line 1516); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
