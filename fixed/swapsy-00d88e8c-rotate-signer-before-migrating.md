---
id: swapsy-00d88e8c-rotate-signer-before-migrating
format: 2
title: Swapsy refuses new swaps if its signer moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00d88e8ca213490694a866a3e4bebd5f20522471'
  name: Swapsy
  project: swapsy
  code: verified
  code_url: https://etherscan.io/address/0x00d88e8ca213490694a866a3e4bebd5f20522471#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4c29de712891e0226006c7a19d0764537d850ca4'
value:
  usd: 18
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new whitelist signer with setWhitelistSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x00d88e8ca213490694a866a3e4bebd5f20522471'
  file: Swapsy/SwapsyV1.sol
  line: 568
  has: return ECDSA.recover(hash, _signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x00d88e8ca213490694a866a3e4bebd5f20522471'
  file: Swapsy/SwapsyV1.sol
  line: 552
  has: 'require(getSigner(hash, _signature) == whitelistSigner, "Whitelist: Invalid signature");'
  says: the recovered address must equal the stored whitelistSigner
  for:
  - evidence-1
  - justification
  - what
- id: sell
  source: '0x00d88e8ca213490694a866a3e4bebd5f20522471'
  file: Swapsy/SwapsyV1.sol
  line: 1411
  has: isSenderWhitelisted(amountIn, amountOut, tokenIn, tokenOut, totalAmountInEth, totalAmountOutEth, swapId,
    timeout, msg.sender, _signature)
  says: sellETH runs the signature check
  for:
  - what
- id: refund
  source: '0x00d88e8ca213490694a866a3e4bebd5f20522471'
  file: Swapsy/SwapsyV1.sol
  lines:
  - 1678
  - 1680
  has: 'require(_swaps.seller == msg.sender, "Swapsy: not the seller");'
  says: a refund checks only that the caller is the seller
  for:
  - what
- id: setter
  source: '0x00d88e8ca213490694a866a3e4bebd5f20522471'
  file: Swapsy/SwapsyV1.sol
  lines:
  - 560
  - 561
  has: function setWhitelistSigner(address _address) external onlyOwner {
  says: the owner can replace the whitelist signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x00d88e8ca213490694a866a3e4bebd5f20522471'
  fn: owner()(address)
  is: '0x4c29de712891e0226006c7a19d0764537d850ca4'
  says: the owner who can set the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0x4c29de712891e0226006c7a19d0764537d850ca4'
  is: 1
  says: the owner is an account that has sent a transaction
  for:
  - justification
- id: signer
  call: '0x00d88e8ca213490694a866a3e4bebd5f20522471'
  fn: whitelistSigner()(address)
  is: '0x7ae6b11945f0ea6e280282c1663b77fc61493b38'
  says: the stored signer at the block
  for:
  - notes
- id: signer-code
  code: '0x7ae6b11945f0ea6e280282c1663b77fc61493b38'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: swaps
  call: '0x00d88e8ca213490694a866a3e4bebd5f20522471'
  fn: totalSwaps()(uint32)
  is: 1
  says: one swap was ever opened
  for:
  - what
  - whose
- id: sold
  tx: '0xbdaa0540a28e603b26c0104a5c1c17776f66b03e0bcb9d1550785860c36079dc'
  to: '0x00d88e8ca213490694a866a3e4bebd5f20522471'
  ok: true
  says: the only swap was opened at block 17,099,153 (April 2023)
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x00d88e8ca213490694a866a3e4bebd5f20522471'
  is: 10050000000000000
  says: the contract holds 0.01005 ETH, the open swap's amount and seller fee
  for:
  - whose
- id: revenue
  call: '0x00d88e8ca213490694a866a3e4bebd5f20522471'
  fn: getRevenue()(uint256)
  from: '0x4c29de712891e0226006c7a19d0764537d850ca4'
  is: 0
  says: none of the balance is the operator's fee revenue
  for:
  - whose
- id: team
  source: '0x00d88e8ca213490694a866a3e4bebd5f20522471'
  file: Swapsy/SwapsyV1.sol
  line: 1396
  has: As Swapsy, we are not constrained by market prices
  says: the team writes in the source as Swapsy
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-00d88e8c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Swapsy: opening a swap needs an ECDSA signature from the stored whitelistSigner; the live owner
    can replace it; buy, cancel and refund need none. PQ-17 migration notice, INFORMATIONAL from LOW; project swapsy
    from the source''s first-person line and EIP-712 name. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: swap opening compares ecrecover with whitelistSigner; setWhitelistSigner owner-only; buy, cancel, refund take no signature; one swap open"
  claims: "02d05fa5f361ea40e558dded9d7158eb559a1faefc19e72f3e1b34a493d16a3c"
related: []
---

## What happens

Opening a swap needs an ECDSA signature from the stored whitelist signer; buying, cancelling and refunds need none. If that signer's account takes real code, new swaps fail until the owner sets another signer; an EIP-7702 delegation keeps working. Only one swap was ever opened, in 2023.

## Evidence

- The [verified source](https://etherscan.io/address/0x00d88e8ca213490694a866a3e4bebd5f20522471#code) recovers the signature with ECDSA and requires it to match whitelistSigner.
- The [owner](https://etherscan.io/address/0x4c29de712891e0226006c7a19d0764537d850ca4) can replace the signer with setWhitelistSigner.

## Reviewer notes

### Mechanism

sellETH and sellToken carry the isSenderWhitelisted modifier (Whitelist, lines 534-554): it builds an EIP-712 hash of the swap terms and the sender, marks it used, and requires ECDSA.recover(hash, signature) (line 568) to equal the stored whitelistSigner (line 552). setWhitelistSigner (lines 560-562, onlyOwner) replaces it. buyWithETH, buyWithToken, cancel and refund take no signature; cancel and refund check only that the caller is the seller. At block 26,438,999 whitelistSigner is 0x7ae6...3b38, an account with no code and nonce 0; the owner 0x4c29...0ca4 has no code and nonce 1. totalSwaps is 1: the only swap, opened in tx 0xbdaa...79dc at block 17,099,153, is still OPEN with an April 2023 deadline, so its seller can refund the 0.01005 ETH the contract holds; revenue is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the modifier only compares ECDSA.recover with whitelistSigner (line 552).
- Ruled out: a direct call by the signer that opens a swap without a signature: sellETH and sellToken always run the modifier, whatever the caller (lines 1411, 1450).
- Ruled out: a rated issue: ECDSA.recover forwards all gas, no fixed gas amount; no signature another party holds is checked later.
- Ruled out: an owner that cannot act: owner() is an account without code that has sent a transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
