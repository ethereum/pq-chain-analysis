---
id: contract-b7c0f937-fixed-signer
format: 2
title: Fee-quote forwarder stops if its fixed quote signer takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, callers lose the transfer and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7c0f937edd57c416a082a7a737dbce1681c1cca'
  code: bytecode
  code_url: https://etherscan.io/address/0xb7c0f937edd57c416a082a7a737dbce1681c1cca#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
unfixed: third-party
action: Deploy a new forwarder with a new signer before the quote-signer account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: bytecode
checks:
- id: sel
  says: the signed forward function is in the dispatcher
  bytecode: '0xb7c0f937edd57c416a082a7a737dbce1681c1cca'
  has: 63a771788d
  for:
  - what
- id: verify-call
  bytecode: '0xb7c0f937edd57c416a082a7a737dbce1681c1cca'
  has: 6107b133888a89898989898961093f
  says: the forward calls the quote check 0x093f with the caller
  for:
  - what
- id: signer-imm
  bytecode: '0xb7c0f937edd57c416a082a7a737dbce1681c1cca'
  has: 7f0000000000000000000000008907efa2c46ab095552ed9a6fced9db1138917f5
  says: the quote signer is an immutable in the code
  for:
  - justification
  - what
- id: signer-view
  call: '0xb7c0f937edd57c416a082a7a737dbce1681c1cca'
  data: '0x5b2c3a7a'
  is: '0x0000000000000000000000008907efa2c46ab095552ed9a6fced9db1138917f5'
  says: AUTHORIZED_QUOTE_SIGNER is 0x8907…17f5
  for:
  - action
  - evidence-1
  - justification
- id: treasury
  call: '0xb7c0f937edd57c416a082a7a737dbce1681c1cca'
  data: '0x2d2c5565'
  is: '0x000000000000000000000000ae171ef149bd9cbd68425f311d29f73de4de96c1'
  says: TREASURY receives the fee
  for:
  - what
- id: signer-eoa
  code: '0x8907efa2c46ab095552ed9a6fced9db1138917f5'
  is: empty
  says: the quote signer has no code today
  for:
  - action
  - what
- id: tx
  tx: '0xf9f37edcba2d298ef8e0e4b9b4620b947e75a97abf49bb938cc4f5d3d60889ee'
  to: '0xb7c0f937edd57c416a082a7a737dbce1681c1cca'
  ok: true
  says: a forward succeeded at block 26,438,523
  for:
  - evidence-1
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb7c0f937edd57c416a082a7a737dbce1681c1cca'
  is: '0'
  says: it holds no ETH
  for:
  - what
- id: "who-sends"
  tx: "0xf9f37edcba2d298ef8e0e4b9b4620b947e75a97abf49bb938cc4f5d3d60889ee"
  to: "0xb7c0f937edd57c416a082a7a737dbce1681c1cca"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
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
  rating: HIGH
reviews:
- who: RefuterB57b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified forwarder: the token forward and the payable 0x15725313 both need a quote signed by
    the immutable 0x8907...17f5, with no ERC-1271 route or setter; holds no ETH: a migration notice. Re-rated MEDIUM
    to INFORMATIONAL, PQ-17 (candidate). Refuter agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: callers hold the key's signature and lose the transfer; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "6ce225a27cd135fd25a8b3d5db96cc17a1527146ead245a36d2f52805ed81a0c"
related: []
---

## What happens

The forwarder moves a caller's tokens to a recipient, with a fee to a treasury, only on a fee quote signed by a fixed key. If that key's account takes real code, every forward fails and callers cannot make it vouch; a 7702 delegation still works. It was used at block 26,438,523 and holds nothing.

## Evidence

- A [forward](https://etherscan.io/tx/0xf9f37edcba2d298ef8e0e4b9b4620b947e75a97abf49bb938cc4f5d3d60889ee) with a quote recovered to the signer AUTHORIZED_QUOTE_SIGNER.

## Reviewer notes

### Mechanism

Unverified code. Selector 0xa771788d (entry 0x01e2, nonpayable) goes to 0x068a, a guard at 0x091d, then at 0x07a5 calls the quote check 0x093f with CALLER and the quote fields. 0x093f requires the deadline not past (TIMESTAMP at 0x0941), builds an EIP-712 hash (FEE_QUOTE_TYPEHASH), recovers with STATICCALL to precompile 1 (0x12ed) and compares with the immutable 0x8907efa2…17f5 (PUSH32 at 0x0598), then marks the nonce in usedNonces. It then transferFroms the caller's tokens to the recipient and treasury. Selector 0x15725313 (payable path at 0x0212/0x032d) also calls 0x093f with CALLER. Amended text: callers send the key's signature and lose the transfer when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer: it is a PUSH32 immutable; the only view selectors are AUTHORIZED_QUOTE_SIGNER, TREASURY, FEE_QUOTE_TYPEHASH, usedNonces and eip712Domain.
- Ruled out: an ERC-1271 path: the code has no isValidSignature selector (0x1626ba7e).
- Ruled out: locked funds: the contract holds no ETH; tokens pass through in the same call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
