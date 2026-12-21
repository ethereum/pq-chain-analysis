---
id: fanbasetransaction-ae9f4c58-sender-gas-limits
format: 2
title: Payments sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: Two payments left 1,384 and 897 gas spare, under the 3,100 more a cold recovery costs; the sender's
  gas limit fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae9f4c581551177f4eec76c32a72aaa991e570c8'
  name: FanbaseTransaction
  code: verified
  code_url: https://etherscan.io/address/0xae9f4c581551177f4eec76c32a72aaa991e570c8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9170f7262dc7c01d41b82d5e87315a57ea1dcfcb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 89
impact: liveness
action: Re-estimate the gas limit that pay transactions are sent with under EIP-8151, leaving margin for the dearer
  signature check.
evidence_level: executed
checks:
- id: pay-fn
  source: '0xae9f4c581551177f4eec76c32a72aaa991e570c8'
  file: contracts/FanbaseTransaction.sol
  lines:
  - 184
  - 188
  has: function pay( PayRequest calldata req, bytes calldata _signature ) external payable nonReentrant whenNotPaused
    { if (req.sender != msg.sender) revert SenderMismatch();
  says: pay is open while not paused and only the payer itself can send it
  for:
  - what
- id: verify-digest
  source: '0xae9f4c581551177f4eec76c32a72aaa991e570c8'
  file: contracts/FanbaseTransaction.sol
  lines:
  - 348
  - 351
  has: address recovered = ECDSA.recover(digest, _signature); if (recovered != signerAddress) revert SignatureVerificationFailed();
  says: the recovered address must equal the signer kept in storage
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xae9f4c581551177f4eec76c32a72aaa991e570c8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the Solidity builtin ecrecover, given all remaining gas
  for:
  - evidence-1
  - what
- id: gas-forwarded
  bytecode: '0xae9f4c581551177f4eec76c32a72aaa991e570c8'
  has: 60015afa
  says: 'the call to precompile 0x01 takes GAS: no fixed gas amount in code'
  for:
  - action
  - evidence-1
  - what
- id: signer
  call: '0xae9f4c581551177f4eec76c32a72aaa991e570c8'
  fn: getSignerAddress()(address)
  is: '0x161f00f1a2824cf02b54fb6a7ef7649a1874f154'
  says: the signer kept in storage at the block is 0x161f00f1a2824cf02b54fb6a7ef7649a1874f154
  for:
  - notes
- id: signer-code
  code: '0x161f00f1a2824cf02b54fb6a7ef7649a1874f154'
  is: empty
  says: the signer's account has no code, so only the recovery's price changes
  for:
  - what
- id: paused
  call: '0xae9f4c581551177f4eec76c32a72aaa991e570c8'
  fn: paused()(bool)
  is: false
  says: payments are not paused at the block
  for:
  - notes
- id: tx1
  tx: '0x7d999248adc1a3bc7cfd763f156b1a77e7816f3e28fe1a6ce52ead3868529586'
  to: '0xae9f4c581551177f4eec76c32a72aaa991e570c8'
  ok: true
  says: 'a USDC payment to this address succeeded: limit 132,985, receipt 111,701 after a refund'
  for:
  - evidence-2
  - justification
  - what
- id: tx2
  tx: '0x2bb9742ee5d04212bdf494fc1c7a1df8ac83510f317b29d0417c0d13167b6d68'
  to: '0xae9f4c581551177f4eec76c32a72aaa991e570c8'
  ok: true
  says: 'an ETH payment to this address succeeded: limit 80,104, used 79,207'
  for:
  - evidence-3
  - justification
  - what
- id: r1-today
  replay: '0x7d999248adc1a3bc7cfd763f156b1a77e7816f3e28fe1a6ce52ead3868529586'
  run: today
  ok: true
  says: the USDC payment succeeds as sent today
  for:
  - evidence-2
  - what
- id: r1-eip
  replay: '0x7d999248adc1a3bc7cfd763f156b1a77e7816f3e28fe1a6ce52ead3868529586'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r2-today
  replay: '0x2bb9742ee5d04212bdf494fc1c7a1df8ac83510f317b29d0417c0d13167b6d68'
  run: today
  ok: true
  says: the ETH payment succeeds as sent today
  for:
  - evidence-3
  - what
- id: r2-eip
  replay: '0x2bb9742ee5d04212bdf494fc1c7a1df8ac83510f317b29d0417c0d13167b6d68'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its limit
  for:
  - action
  - evidence-3
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a successful cold recovery costs 3,100 gas more under EIP-8151
  for:
  - action
  - justification
  - what
- id: usdc-balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xae9f4c581551177f4eec76c32a72aaa991e570c8'
  at: 26406770
  is: 0
  says: the contract's USDC balance was zero before the USDC payment
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ae9f4c58, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: pay does not recover the payer''s signature: the payers are 0xdcf5... and 0x7c36...,
    while both signatures recover to the stored signer 0x161f...; the bullet should say it recovers the stored signer''s
    signature over the payer''s request. (the card was edited after this answer)'
- who: reader-67, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: FanbaseTransaction''s pay takes the payer''s ETH or token payment only with the stored signer''s
    signature, checked by the builtin ecrecover with all remaining gas (PUSH1 1, GAS, STATICCALL), so no gas amount
    is fixed and the sender''s limit decides. Two real payments succeed today with 1,384 and 897 gas spare against
    the 3,100 a cold recovery adds, and the study''s eip8151 replays fail both; the fix is the gas limit the pay
    transactions are sent with. Kept LOW PQ-18; candidate because no eip8151_more_gas run is recorded. The refuter
    objected that evidence-1 said the payer signs; the payers are the callers, the recovered address is the stored
    signer, so the reader rewrote the bullet and re-submitted (ACCEPTED) and the check accepted the new text. The
    signer''s migration notice is the separate rotate-signer card on this address.'
- who: "reader-67"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two real payments succeed today with 1,384 and 897 gas spare against the 3,100 a cold recovery adds, fail in the recorded eip8151 replays, and the code fixes no gas amount so the sender's limit is the fix."
  claims: "6f04c6588b8f89c9e39c53051966714910d26d3063c32be315788bb4807ebe54"
related: []
---

## What happens

FanbaseTransaction takes a payer's ETH or token payment only with the stored signer's signature, which the builtin ecrecover checks with all remaining gas. The payer sets the gas limit; two payments left 1,384 and 897 gas to spare, under the 3,100 more a cold recovery costs, and both run out.

## Evidence

- [pay](https://etherscan.io/address/0xae9f4c581551177f4eec76c32a72aaa991e570c8#code) recovers the stored signer's signature over the payer's request with ECDSA.recover, accepts only that signer, and fixes no gas amount.
- [USDC payment 2026-11-13](https://etherscan.io/tx/0x7d999248adc1a3bc7cfd763f156b1a77e7816f3e28fe1a6ce52ead3868529586) set a 132,985 limit; it needs 131,601 one block before, so EIP-8151 runs it out.
- [ETH payment 2026-11-14](https://etherscan.io/tx/0x2bb9742ee5d04212bdf494fc1c7a1df8ac83510f317b29d0417c0d13167b6d68) used 79,207 of its 80,104 gas; replayed under EIP-8151 it runs out.

## Reviewer notes

### Mechanism

pay (lines 184-220) requires req.sender == msg.sender, collects the payer's ETH or ERC-20 (line 194), hashes the EIP-712 request, marks the digest used and calls _verifyDigest (line 214). _verifyDigest (lines 348-351) recovers with OpenZeppelin ECDSA.recover, whose ecrecover builtin (ECDSA.sol line 190) is given GAS in the runtime code (PUSH1 1, GAS, STATICCALL at 0x27b8), so no gas amount is fixed, and requires the recovered address to equal signerAddress: 0x161f00f1a2824cf02b54fb6a7ef7649a1874f154 at the block, an account with no code, so EIP-8151 adds the cold 3,100 and nothing else. The payer sets the limit. The USDC payment 0x7d999248 (block 26,406,771) had a 132,985 limit and the same call at block 26,406,770 needs 131,601 (131,600 fails out of gas), so 1,384 was spare; its receipt's 111,701 is net of the 19,900 refund the contract's USDC balance slot earns when it goes 0 -> 1,000 -> 0. The ETH payment 0x2bb9742e (block 26,410,917) used 79,207 of 80,104, equal to the least that passes at block 26,410,916: 897 spare. Both margins are under 3,100, and the study's replays show both succeeding today and running out of gas under EIP-8151. paused() is false and 89 transactions called the contract in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the runtime code's STATICCALL to 0x01 is preceded by GAS and ecrecover is the Solidity builtin, so the sender's limit decides; the scan found no gas constant.
- Ruled out: a signer with real code: the stored signer has no code at the block, so the recovery still returns it and only its price changes; a signer that takes code is the separate rotate-signer card for this address, fanbasetransaction-ae9f4c58-rotate-signer-before-migrating.
- Ruled out: a closed or dormant path: paused() is false at the block, and 89 transactions called the contract in the 90 days before it, the last at block 26,410,917.
- Ruled out: other signed steps in the two payments: each calls this address directly with pay, and the one recovery in each is this contract's; the USDC transfer and the ETH send check no signature.
- Ruled out: the loose-looking receipt of the USDC payment: 111,701 of 132,985 is after a 19,900 refund, and the call needs 131,601 at the parent block, so the margin is 1,384, not 21,284.
- Ruled out: a copy: this address is the only one running this code (copies 1).

### Questions

- The dossier lists no eip8151_more_gas run of either payment, so that a higher limit lets them pass rests on the code giving the recovery all remaining gas, and the card gives no gas figure.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
