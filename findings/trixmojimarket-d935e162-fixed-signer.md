---
id: trixmojimarket-d935e162-fixed-signer
format: 2
title: 'TrixmojiMarket: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, traders lose the listing or purchase and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd935e162b6070c4feaf600c67f7f729f318515a2'
  name: TrixmojiMarket
  code: verified
  code_url: https://etherscan.io/address/0xd935e162b6070c4feaf600c67f7f729f318515a2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xd935e162b6070c4feaf600c67f7f729f318515a2'
  file: trixmoji/contracts/TrixmojiMarket.sol
  line: 67
  has: require(digest.recover(signature) == verifier, "invalid verifier");
  says: _approve recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd935e162b6070c4feaf600c67f7f729f318515a2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd935e162b6070c4feaf600c67f7f729f318515a2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xd935e162b6070c4feaf600c67f7f729f318515a2'
  file: trixmoji/contracts/TrixmojiMarket.sol
  line: 45
  has: verifier = verifier_; creator = creator_;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd935e162b6070c4feaf600c67f7f729f318515a2'
  fn: verifier()(address)
  is: '0x5f5d219c6b3f732ebdce4bfd9c4655957ff472c4'
  says: A signer fixed at deployment is 0x5f5d219c6b3f732ebdce4bfd9c4655957ff472c4 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5f5d219c6b3f732ebdce4bfd9c4655957ff472c4'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'the signer''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0xd935e162b6070c4feaf600c67f7f729f318515a2"
  file: "trixmoji/contracts/TrixmojiMarket.sol"
  line: 83
  has: "function buy(Approval calldata a, bytes calldata signature) external payable nonReentrant {"
  says: "buy serves its sender: the buyer brings the verifier's approval"
  for:
  - what
  - justification
  - notes
- id: approval-deadline
  source: '0xd935e162b6070c4feaf600c67f7f729f318515a2'
  file: trixmoji/contracts/TrixmojiMarket.sol
  line: 63
  has: require(a.deadline >= block.timestamp && a.deadline <= block.timestamp + 5 minutes, "approval expired");
  says: an approval must be signed for a deadline within five minutes; no pause, cap or end time
  for:
  - what
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _approve requires digest.recover == verifier written at deployment (lines 45, 67), no 1271 or writer; no pause/cap/end (line 63), signer has 7702 delegation; traders lose, unfixed third-party"
  claims: "37fa329a18687da9b808d713cc1a59649fbc0422a73223a3944753c4d194c98e"
related: []
---

## What happens

TrixmojiMarket sells and auctions only with an approval signed by one verifier fixed at deployment. If that account takes real code, purchases and new auctions stop for good and traders can't make it vouch. Sellers still take their items back, and bids settle, without a signature.

## Evidence

- [_approve](https://etherscan.io/address/0xd935e162b6070c4feaf600c67f7f729f318515a2#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xd935e162b6070c4feaf600c67f7f729f318515a2#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x5f5d…72c4](https://etherscan.io/address/0x5f5d219c6b3f732ebdce4bfd9c4655957ff472c4), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

_approve (trixmoji/contracts/TrixmojiMarket.sol, line 62) recovers a signer on line 67 and tests it on line 67 against a signer fixed at deployment (verifier() returns 0x5f5d219c6b3f732ebdce4bfd9c4655957ff472c4). Neither isValidSignature selector is in the code, so that account is never asked. verifier is written on line 45 of trixmoji/contracts/TrixmojiMarket.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. The signer's account holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: traders need the key's signature and lose the listing or purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed path is live: buy and startAuction check the listing or deposit state and a five-minute approval deadline (approval-deadline); the source has no pause, cap or end time; 10 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
