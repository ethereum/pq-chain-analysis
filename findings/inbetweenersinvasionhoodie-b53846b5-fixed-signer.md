---
id: inbetweenersinvasionhoodie-b53846b5-fixed-signer
format: 2
title: 'This contract: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb53846b58cf162ab842fd9327ec8939a162bfba2'
  name: InBetweenersInvasionHoodie
  code: verified
  code_url: https://etherscan.io/address/0xb53846b58cf162ab842fd9327ec8939a162bfba2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x51f4805b674163b72cfa66799abc4034c320c118'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xb53846b58cf162ab842fd9327ec8939a162bfba2'
  file: InBetweenersInvasionHoodie.sol
  line: 1197
  has: return (recoverSigner(message, signature) == verifyAddress);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb53846b58cf162ab842fd9327ec8939a162bfba2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb53846b58cf162ab842fd9327ec8939a162bfba2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xb53846b58cf162ab842fd9327ec8939a162bfba2'
  file: InBetweenersInvasionHoodie.sol
  line: 1117
  has: verifyAddress = _verifyAddress;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb53846b58cf162ab842fd9327ec8939a162bfba2'
  fn: verifyAddress()(address)
  is: '0x32d8548f2ea1aa3535bc008ec21c84e6541b0561'
  says: A signer fixed at deployment is 0x32d8548f2ea1aa3535bc008ec21c84e6541b0561 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x32d8548f2ea1aa3535bc008ec21c84e6541b0561'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xb53846b58cf162ab842fd9327ec8939a162bfba2'
  file: 'InBetweenersInvasionHoodie.sol'
  line: 1095
  has: 'require(mintStartAt < block.timestamp && block.timestamp < mintEndAt, "Not a mint window");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xb53846b58cf162ab842fd9327ec8939a162bfba2'
  fn: 'mintEndAt()(uint256)'
  is: 1770106418
  says: 'mintEndAt at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xb53846b58cf162ab842fd9327ec8939a162bfba2'
  file: 'InBetweenersInvasionHoodie.sol'
  lines: [1132, 1134]
  has: 'function setMintDates(uint _mintStartAt, uint _mintEndAt) public onlyOwner { mintStartAt = _mintStartAt; mintEndAt = _mintEndAt;'
  says: 'the owner can set new dates with setMintDates'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xb53846b58cf162ab842fd9327ec8939a162bfba2'
  fn: 'owner()(address)'
  is: '0x51f4805b674163b72cfa66799abc4034c320c118'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: "who-sends"
  source: "0xb53846b58cf162ab842fd9327ec8939a162bfba2"
  file: "InBetweenersInvasionHoodie.sol"
  line: 1166
  has: "_safeMint(msg.sender, lastTokenId);"
  says: "mint acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (mintEndAt() read; InBetweenersInvasionHoodie.sol:1095); the owner can reopen it with setMintDates (line 1132); recovery against the signer, no 1271 selector."
  claims: "1a2e2e4ed3bcc110c087488acfc92d64ddb71df39c92e488fa37c8e0dba55587"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "3fb402a30a7edfee7e59a4d4c0c80431391b8320b86401f077b740ea4cf9c988"
related: []
---

## What happens

InBetweenersInvasionHoodie's mint checks the ECDSA signature of a signer fixed at deployment and is shut at the block: the mint window ended in February 2026. If the owner reopens it, a signer with real code breaks it; Buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0xb53846b58cf162ab842fd9327ec8939a162bfba2#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- At the block the mint window ended in February 2026; the owner can set new dates with [setMintDates](https://etherscan.io/address/0xb53846b58cf162ab842fd9327ec8939a162bfba2#code).
- The signer at the block is [0x32d8…0561](https://etherscan.io/address/0x32d8548f2ea1aa3535bc008ec21c84e6541b0561), an account without code.

## Reviewer notes

### Mechanism

verify (InBetweenersInvasionHoodie.sol, line 1190) recovers a signer on line 1197 and tests it on line 1197 against a signer fixed at deployment (verifyAddress() returns 0x32d8548f2ea1aa3535bc008ec21c84e6541b0561). Neither isValidSignature selector is in the code, so that account is never asked. verifyAddress is written on line 1117 of InBetweenersInvasionHoodie.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: buyers need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintEndAt() is 1770106418 (February 2026), so the withinMintWindow modifier reverts at line 1095. The owner, an account without code that has sent transactions, can set new dates with setMintDates (line 1132); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
