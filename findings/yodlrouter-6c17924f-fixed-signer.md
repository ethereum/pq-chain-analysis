---
id: yodlrouter-6c17924f-fixed-signer
format: 2
title: 'YodlRouter: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, payers lose a payment at an outside rate and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c17924f2364d8a86d2d10ed6744200ba7c70694'
  name: YodlRouter
  code: verified
  code_url: https://etherscan.io/address/0x6c17924f2364d8a86d2d10ed6744200ba7c70694#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x6c17924f2364d8a86d2d10ed6744200ba7c70694'
  file: src/AbstractYodlRouter.sol
  line: 244
  has: return recoverSigner(ethSignedMessageHash, priceFeed.signature) == RATE_VERIFIER;
  says: verifyRateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6c17924f2364d8a86d2d10ed6744200ba7c70694'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6c17924f2364d8a86d2d10ed6744200ba7c70694'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x6c17924f2364d8a86d2d10ed6744200ba7c70694'
  file: src/AbstractYodlRouter.sol
  line: 17
  has: address public constant RATE_VERIFIER = 0xc71f6e1e4665d319610afA526BE529202cA13bB7;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6c17924f2364d8a86d2d10ed6744200ba7c70694'
  fn: RATE_VERIFIER()(address)
  is: '0xc71f6e1e4665d319610afa526be529202ca13bb7'
  says: A signer fixed at deployment is 0xc71f6e1e4665d319610afa526be529202ca13bb7 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc71f6e1e4665d319610afa526be529202ca13bb7'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0x6c17924f2364d8a86d2d10ed6744200ba7c70694"
  file: "src/routers/YodlTransferRouter.sol"
  line: 93
  has: "require(IERC20(params.token).allowance(msg.sender, address(this)) >= finalAmount, \"insufficient allowance\");"
  says: "yodlWithToken acts for its sender: payers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: rate-lines
  source: '0x6c17924f2364d8a86d2d10ed6744200ba7c70694'
  file: src/AbstractYodlRouter.sol
  lines: [241, 245]
  has: 'if (priceFeed.deadline < block.timestamp) {'
  says: 'before the signature, only the deadline in the signed rate is tested; no window, cap or pause'
  for: [notes]
- id: rate-open
  call: '0x6c17924f2364d8a86d2d10ed6744200ba7c70694'
  data: '0x345486f0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000007e57000000000000000000000000000000000abc000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000355534400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'Invalid signature for external price feed'
  says: 'a payment rate with a wrong signature gets as far as the signature test'
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "skylenet:T-01a2caef-535e-74f2-9bd3-064745bed36a, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim matches the source and the node at block 26,438,999: verifyRateSignature accepts only the fixed signer, the code has no ERC-1271 path, and the signed-rate payment path is open."
  claims: "9e3a17f42385cba596775d4be4ec74f4223cebf862640c0172b337d2a12bd3c6"
related: []
---

## What happens

YodlRouter checks an ECDSA signature in verifyRateSignature and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Payers cannot make it vouch; an EIP-7702 delegation keeps working. The verified source has no function that replaces the signer.

## Evidence

- [verifyRateSignature](https://etherscan.io/address/0x6c17924f2364d8a86d2d10ed6744200ba7c70694#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x6c17924f2364d8a86d2d10ed6744200ba7c70694#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0xc71f…3bb7](https://etherscan.io/address/0xc71f6e1e4665d319610afa526be529202ca13bb7), an account without code.

## Reviewer notes

### Mechanism

verifyRateSignature (src/AbstractYodlRouter.sol, line 237) recovers a signer on line 244 and tests it on line 244 against a signer fixed at deployment (RATE_VERIFIER() returns 0xc71f6e1e4665d319610afa526be529202ca13bb7). Neither isValidSignature selector is in the code, so that account is never asked. RATE_VERIFIER is written on line 17 of src/AbstractYodlRouter.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: payers need the key's signature and lose a payment at an outside rate when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: verifyRateSignature asks only that the rate has not expired and that the signer is right; it has no window, cap or pause (checks `rate-open`, `rate-lines`). No signature recovery by this address is on record; 0 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read whether the signed function can still run (#6034).
- 2027-01-01: #6089: confirmed by a second reader (not the finder): every fact and check re-read at the block; INFORMATIONAL stands.
