---
id: fastpay-03b55f61-rotate-signer-before-migrating
format: 2
title: FastPay withdrawals stop if its signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03b55f6106fd331ad58a777a60edb16019f72692'
  name: FastPay
  code: verified
  code_url: https://etherscan.io/address/0x25cd94a4ac4211f8b91298f5a066d70d27f5c1ef#code
  proxy_of: '0x25cd94a4ac4211f8b91298f5a066d70d27f5c1ef'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9558c0d9c42d045beda9c6547564d4dc8a80afa0'
value:
  usd: 189
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Set a new signer with changeSinger before the current signer key's account moves to real code.
evidence_level: source
checks:
- id: entry
  source: '0x25cd94a4ac4211f8b91298f5a066d70d27f5c1ef'
  file: FastPay.sol
  line: 75
  has: require(msg.sender == withdraw.merchant);
  says: the merchant named in the withdrawal must send it
  for:
  - what
- id: verify
  source: '0x25cd94a4ac4211f8b91298f5a066d70d27f5c1ef'
  file: FastPay.sol
  line: 79
  has: verifyFee(withdraw);
  says: cashSweepAndWithdraw checks the signature before paying
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x25cd94a4ac4211f8b91298f5a066d70d27f5c1ef'
  file: FastPay.sol
  line: 186
  has: address signer = ecrecover(hash, withdraw.v, withdraw.r, withdraw.s);
  says: the withdrawal approval is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x25cd94a4ac4211f8b91298f5a066d70d27f5c1ef'
  file: FastPay.sol
  line: 187
  has: 'require(signer == singerManger, "MyFunction: invalid signature");'
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x25cd94a4ac4211f8b91298f5a066d70d27f5c1ef'
  file: FastPay.sol
  lines:
  - 107
  - 108
  has: TransferHelper.safeTransfer(withdraw.token, withdraw.merchant, withdraw.merchantAmt);
  says: the merchant is paid from its booked balance
  for:
  - what
- id: rotate
  source: '0x25cd94a4ac4211f8b91298f5a066d70d27f5c1ef'
  file: FastPay.sol
  lines:
  - 195
  - 199
  has: singerManger = _newSingerManger;
  says: changeSinger, onlyOwner, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x03b55f6106fd331ad58a777a60edb16019f72692'
  fn: singerManger()(address)
  is: '0xd8bc56701bfcb572ef381d8c4f7d9dfb66f0f2e6'
  says: the stored signer read through the proxy is set
  for:
  - justification
  - what
- id: signercode
  code: '0xd8bc56701bfcb572ef381d8c4f7d9dfb66f0f2e6'
  is: empty
  says: the signer's account has no code at the block, so it signs today
  for:
  - justification
- id: owner
  call: '0x03b55f6106fd331ad58a777a60edb16019f72692'
  fn: owner()(address)
  is: '0x48889d2f1483555dda4aecc00a2c32d9517d6fdf'
  says: the owner that can call changeSinger
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x48889d2f1483555dda4aecc00a2c32d9517d6fdf'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x48889d2f1483555dda4aecc00a2c32d9517d6fdf'
  min: 6
  says: the owner has sent transactions
  for:
  - action
  - evidence-2
- id: signer-slot
  storage: '0x03b55f6106fd331ad58a777a60edb16019f72692'
  slot: '0x66'
  is: '0x000000000000000000000000d8bc56701bfcb572ef381d8c4f7d9dfb66f0f2e6'
  says: 'slot 102 is singerManger, which fixes the layout: totalFeesOf is slot 103'
  for:
  - notes
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x03b55f6106fd331ad58a777a60edb16019f72692'
  is: 133714103
  says: FastPay holds 133.714103 USDT
  for:
  - whose
- id: usdt-fees
  storage: '0x03b55f6106fd331ad58a777a60edb16019f72692'
  slot: '0x78f02eaf59013ba92d163f700cc38b8e4d2f463456aacf7008a6b2f5c37f6fe8'
  is: 128220000
  says: totalFeesOf[USDT] is 128.22 USDT, the owner's fees
  for:
  - whose
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x03b55f6106fd331ad58a777a60edb16019f72692'
  is: 55822575
  says: FastPay holds 55.822575 USDC
  for:
  - whose
- id: usdc-fees
  storage: '0x03b55f6106fd331ad58a777a60edb16019f72692'
  slot: '0xeeee4fdfbaec1259cc83c6819535acaf64929ebea7f503e1f508c2f32015170a'
  is: 47000000
  says: totalFeesOf[USDC] is 47.00 USDC, the owner's fees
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
- who: r-03b55f61, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: not established on the card, but totalFeesOf shows about $175 of the $189 (128.22 USDT,
    47.00 USDC) are owner fees claimable without a signature; the card should say whose = mixed and that only the
    merchants'' about $14 waits on the signer (the card was edited after this answer)'
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Row added in review: the FastPay proxy in use for implementation 0x25cd94a4 (removed in batch
    2 as unused on its own). Merchants withdraw only after verifyFee checks an ECDSA approval against the stored
    singerManger, with no ERC-1271 path; the owner, a live account without code, swaps it with changeSinger. A signer
    that takes real code stops merchant withdrawals until replaced: PQ-17, INFORMATIONAL, liveness. Refuter objection
    resolved by me with its checks: whose was left open; most of what is held is the owner''s booked fees (128.22
    of 133.71 USDT, 47.00 of 55.82 USDC by totalFeesOf), which claimFee takes without a signature, and only merchants''
    balances depend on the signer; set whose to mixed and said so in the mechanism. Refuter''s answer kept as refute-before-edit.json.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: FastPay.sol:186-187 requires the stored singerManger for every merchant withdrawal; changeSinger (195-199) by the live owner rotates it; signer and owner have no code"
  claims: "a9638d6d673ef49b22c24a50a01e39d1525758c1a9537c437a2e5416fa954003"
related: []
---

## What happens

A merchant withdraws its swept token balance from FastPay by sending an approval signed with ECDSA by one stored signer key. If that key's account takes real code, withdrawals are refused until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [verified code](https://etherscan.io/address/0x25cd94a4ac4211f8b91298f5a066d70d27f5c1ef#code) recovers the withdrawal signature with ECDSA and requires the stored signer.
- changeSinger replaces the signer; only the [owner](https://etherscan.io/address/0x48889d2f1483555dda4aecc00a2c32d9517d6fdf), an account without code, can call it.

## Reviewer notes

### Mechanism

The proxy runs FastPay. cashSweepAndWithdraw requires msg.sender to be the merchant named in the request, then calls verifyFee, which builds an EIP-712 hash of merchant, amounts, proxy, fee and deadline, recovers it with ecrecover and requires the result to equal the stored singerManger (lines 160-189). It then pays the merchant, an optional proxy share and books the fee from balanceOf (lines 103-123), sweeping approved deposit addresses first if needed. changeSinger (onlyOwner, lines 195-199) overwrites singerManger. At block 26,438,999 the signer is 0xd8bc56701bfcb572ef381d8c4f7d9dfb66f0f2e6, an account without code, and the owner is 0x48889d2f1483555dda4aecc00a2c32d9517d6fdf, an account without code with nonce 6. Of what it holds at the block, most is the owner's booked fees (totalFeesOf: 128.22 of 133.71 USDT and 47.00 of 55.82 USDC), which the owner claims with claimFee and no signature; only the merchants' remaining balances depend on the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verifyFee has none (lines 160-189).
- Ruled out: a second merchant exit: cashSweep only moves deposits into the contract (lines 62-68, 125-158); claimFee pays only booked fees to the owner (lines 207-214).
- Ruled out: a key that is unset or already a contract: singerManger read through the proxy is a non-zero address with empty code at the block.
- Ruled out: a rechecked signature: the approval is checked in the same call that pays it, so no party relies on it beforehand.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas; no replay of this address is in the study's record.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
