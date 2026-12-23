---
id: exchangev2-f1c525a4-own-signature-only-exit
format: 2
title: Eidoo ExchangeV2 traders lose order matching once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A migrated trader loses order matching; its wallet stays withdrawable by direct call.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf1c525a488a848b58b95d79da48c21ce434290f7'
  name: ExchangeV2
  code: verified
  code_url: https://etherscan.io/address/0xf1c525a488a848b58b95d79da48c21ce434290f7#code
  copies: 1
value:
  usd: 2010
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Trade or withdraw from the Eidoo wallet before moving the account to real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf1c525a488a848b58b95d79da48c21ce434290f7'
  file: ExchangeV2.sol
  lines:
  - 1416
  - 1423
  has: address recoveredAddr = ecrecover(
  says: the order signature is recovered with ECDSA and compared with the named signer, with no ERC-1271 path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-arg
  source: '0xf1c525a488a848b58b95d79da48c21ce434290f7'
  file: ExchangeV2.sol
  lines:
  - 683
  - 702
  has: if (!__signatureIsValid__(
  says: executeOrder checks the maker's and the taker's signatures against the accounts named in the call
  for:
  - evidence-1
  - justification
  - what
- id: book-only
  source: '0xf1c525a488a848b58b95d79da48c21ce434290f7'
  file: ExchangeV2.sol
  line: 1023
  has: if (msg.sender != orderBookAccount_) {
  says: only the order book account can submit a trade
  for:
  - what
- id: withdraw-gate
  source: '0xf1c525a488a848b58b95d79da48c21ce434290f7'
  file: ExchangeV2.sol
  lines:
  - 306
  - 311
  has: if(msg.sender != owner_)
  says: a trader's wallet withdraw needs only a direct call from its owner, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: book-slot
  storage: '0xf1c525a488a848b58b95d79da48c21ce434290f7'
  slot: '0x1'
  is: '0x0000000000000000000000008725e59eef18409273fa50662e7c1b671e368a86'
  says: the order book account is 0x8725e59e…8a86
  for:
  - what
- id: book-nonce-then
  nonce: '0x8725e59eef18409273fa50662e7c1b671e368a86'
  is: 13425
  at: 20000000
  says: the order book account had sent 13,425 transactions by block 20,000,000
  for:
  - what
- id: book-nonce-now
  nonce: '0x8725e59eef18409273fa50662e7c1b671e368a86'
  is: 13425
  says: it has sent none since
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f1c525a4, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Eidoo ExchangeV2 (verified): executeOrder (the order-book account only) recovers the maker''s and
    taker''s own ECDSA signatures and must match the EOAs named in the call, no ERC-1271; trading has no direct
    path. Moved signed-shortcut-lost LOW -> own-signature-only-exit INFORMATIONAL PQ-16 (the recovered address is
    the user named in the call, moving that user''s own balance); not PQ-19, since no direct call trades. Nothing
    locks: each trader''s WalletV2 lets its owner withdraw by a direct call. Dormant: the order-book key (an EOA)
    has sent nothing since block 20,000,000; the owner can replace it. The 1.1139 ETH the exchange holds is credited
    to no deposit; whose is left empty. Refuter agreed; the reader answered the author''s pattern question (PQ-16)
    before submit.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: __signatureIsValid__ requires ecrecover == the maker/taker named in executeOrder (ExchangeV2.sol:683-702,1416-1423), with no ERC-1271 path; withdraw needs only owner_ (306-311)"
  claims: "e7963e28511c3147f5c8bcb203256c533ce2dd1147f2993a089ff709571eacdb"
related: []
---

## What happens

ExchangeV2 fills a trade only when maker and taker signed it with ECDSA, through the order book account. An account that takes real code loses trading here; an EIP-7702 delegation still works, and withdrawals stay open by direct call. The order book account has sent nothing since block 20,000,000.

## Evidence

- [Verified source](https://etherscan.io/address/0xf1c525a488a848b58b95d79da48c21ce434290f7#code): the recovered address must equal the maker or taker named in the order.
- [Verified source](https://etherscan.io/address/0xf1c525a488a848b58b95d79da48c21ce434290f7#code): a trader's wallet lets its owner withdraw by a direct call, with no signature.

## Reviewer notes

### Mechanism

executeOrder (lines 651-817) is callable only by orderBookAccount_ (line 1023). It hashes the maker and taker orders and calls __signatureIsValid__ (lines 1406-1424) for each, which recovers the Ethereum-signed-message hash with ecrecover and requires it to equal the EOA named in the call (maker at index 0, taker at index 2). The trade then debits and credits each user's own WalletV2 (looked up from that EOA). No ERC-1271 path and no direct-call trade exist. WalletV2.withdraw (lines 306-321) checks msg.sender == owner_ (the user's EOA) and needs no signature, so funds are never locked by a migration; only trading stops for that user. The order book account 0x8725e59e…8a86 (slot 1) is an EOA whose nonce is 13,425 at blocks 20,000,000 and 26,438,999, so the exchange is dormant but not retired: that key could still submit trades.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct-call trade: executeOrder and batchExecuteOrder are the only trade paths, both gated on the order book account and both checking the two signatures (lines 1023, 683-702).
- Ruled out: retirement: no act retires the contract; the order book account is an EOA with no code and could still submit.
- Ruled out: whose for the 1.11 ETH the exchange holds: users' deposits sit in their WalletV2 contracts, not here; the exchange's ETH is credited to nobody by any deposit and no function pays it out except trades, so whose is left open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
