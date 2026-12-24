---
id: articletoken-1c6def2a-fixed-signer
format: 2
title: 'ArticleToken: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c6def2af6a7982c08808901049d44e89f8be026'
  name: ArticleToken
  code: verified
  code_url: https://etherscan.io/address/0x1c6def2af6a7982c08808901049d44e89f8be026#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbd56dba641a856a0afa8dc05bfe52368965bb04b'
value:
  usd: 56
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x1c6def2af6a7982c08808901049d44e89f8be026'
  file: ArticleToken.sol
  line: 2357
  has: return ECDSA.recover(ethSignedMessageHash, signature) == signingAddress;
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1c6def2af6a7982c08808901049d44e89f8be026'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1c6def2af6a7982c08808901049d44e89f8be026'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x1c6def2af6a7982c08808901049d44e89f8be026'
  file: ArticleToken.sol
  line: 2291
  has: address public signingAddress = 0x0e2f7b8A6963ad617D53521c1989911CBfe0f9C8;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1c6def2af6a7982c08808901049d44e89f8be026'
  fn: signingAddress()(address)
  is: '0x0e2f7b8a6963ad617d53521c1989911cbfe0f9c8'
  says: A signer fixed at deployment is 0x0e2f7b8a6963ad617d53521c1989911cbfe0f9c8 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x0e2f7b8a6963ad617d53521c1989911cbfe0f9c8'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0x1c6def2af6a7982c08808901049d44e89f8be026"
  file: "ArticleToken.sol"
  line: 2329
  has: "function mintArticleToken(address recipient, string calldata articleUrl, string calldata _tokenURI, bytes calldata signature) external payable nonReentrant {"
  says: "mintArticleToken does not test its sender: any account can send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "money"
  source: "0x1c6def2af6a7982c08808901049d44e89f8be026"
  file: "ArticleToken.sol"
  line: 2348
  has: "pendingWithdrawals[fundsRecipient] += msg.value;"
  says: "every mint payment is credited to the funds recipient set at deployment"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "008e8b7eeaab8a4b3aa4ac0932f0a0fb334c9cb867e8010d8b4a7c29d2e38776"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "f610426e8215239b772b7fc9ff9928faed168e10d401aefcb0138743b625696f"
related: []
---

## What happens

ArticleToken checks an ECDSA signature in verifySignature and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Minters cannot make it vouch; an EIP-7702 delegation keeps working. The verified source has no function that replaces the signer.

## Evidence

- [verifySignature](https://etherscan.io/address/0x1c6def2af6a7982c08808901049d44e89f8be026#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x1c6def2af6a7982c08808901049d44e89f8be026#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x0e2f…f9c8](https://etherscan.io/address/0x0e2f7b8a6963ad617d53521c1989911cbfe0f9c8), an account without code.

## Reviewer notes

### Mechanism

verifySignature (ArticleToken.sol, line 2353) recovers a signer on line 2357 and tests it on line 2357 against a signer fixed at deployment (signingAddress() returns 0x0e2f7b8a6963ad617d53521c1989911cbfe0f9c8). Neither isValidSignature selector is in the code, so that account is never asked. signingAddress is written on line 2291 of ArticleToken.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: minters send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: a closed path: the mint has no pause; each article can be minted up to 10 times.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
