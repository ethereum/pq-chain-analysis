---
id: subscriptionpayments-262073f0-rotate-signer-before-migrating
format: 2
title: Subscription payments stop if the invoice signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the invoice signer moves its account to real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x262073f0f5d14863edc257aa527561301ad5a36d'
  name: SubscriptionPayments
  code: verified
  code_url: https://etherscan.io/address/0x262073f0f5d14863edc257aa527561301ad5a36d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x408444aa9a0a51da8f267937422b60b17b9ef7e8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Replace the invoice signer with updateInvoiceSigner before moving the signer's account to real code.
evidence_level: executed
checks:
- id: ecdsa-collect
  source: '0x262073f0f5d14863edc257aa527561301ad5a36d'
  file: contracts/SubscriptionPayments.sol
  line: 186
  has: ECDSA.recover(digest, signature)
  says: collect recovers the invoice signature with ECDSA and compares it with invoiceSigner (next line)
  for:
  - evidence-1
  - what
- id: ecdsa-eth
  source: '0x262073f0f5d14863edc257aa527561301ad5a36d'
  file: contracts/SubscriptionPayments.sol
  line: 262
  has: '!= invoiceSigner'
  says: collectETH reverts unless the recovered address equals the stored invoiceSigner
  for:
  - evidence-1
  - what
- id: zero
  source: '0x262073f0f5d14863edc257aa527561301ad5a36d'
  file: https://raw.githubusercontent.com/OpenZeppelin/openzeppelin-contracts/v5.4.0/contracts/utils/cryptography/ECDSA.sol
  line: 149
  has: if (signer == address(0)) {
  says: an empty recovery is an invalid signature, on which ECDSA.recover reverts
  for:
  - what
- id: rotate
  source: '0x262073f0f5d14863edc257aa527561301ad5a36d'
  file: contracts/SubscriptionPayments.sol
  line: 311
  has: ) external onlyOwner {
  says: updateInvoiceSigner, which stores a new invoice signer, is callable by the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x262073f0f5d14863edc257aa527561301ad5a36d'
  fn: invoiceSigner()(address)
  args: []
  is: '0x5cd4b1ea51a0904433843ea42c30ae56ade90fee'
  says: the stored invoice signer at the block
  for:
  - justification
  - what
- id: signer-code
  code: '0x5cd4b1ea51a0904433843ea42c30ae56ade90fee'
  is: empty
  says: the invoice signer has no code at the block, so it signs today
  for:
  - justification
- id: owner
  call: '0x262073f0f5d14863edc257aa527561301ad5a36d'
  fn: owner()(address)
  args: []
  is: '0x408444aa9a0a51da8f267937422b60b17b9ef7e8'
  says: the owner that can call updateInvoiceSigner is a non-zero address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx-eth
  tx: '0x3854b4fafb903e024232480926c51a394fcef5642eeba1d9ffadf2c557915ac9'
  to: '0x262073f0f5d14863edc257aa527561301ad5a36d'
  ok: true
  says: the replayed ETH payment is a successful transaction sent straight to this contract
  for:
  - evidence-2
- id: replay-today
  replay: '0x3854b4fafb903e024232480926c51a394fcef5642eeba1d9ffadf2c557915ac9'
  run: today
  ok: true
  says: the ETH payment succeeds as it ran
  for:
  - evidence-2
- id: replay-code
  replay: '0x3854b4fafb903e024232480926c51a394fcef5642eeba1d9ffadf2c557915ac9'
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with real code at the invoice signer the ETH payment reverts
  for:
  - evidence-2
  - what
- id: replay-deleg
  replay: '0x3854b4fafb903e024232480926c51a394fcef5642eeba1d9ffadf2c557915ac9'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer the ETH payment still succeeds
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-262073f0, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SubscriptionPayments: token and ETH payments need an invoice signed by the stored invoice signer,
    an account without code, which the owner replaces with updateInvoiceSigner; a replay with real code at the signer
    reverts. Re-rated from LOW to INFORMATIONAL (PQ-17), a migration notice; confirmed. The refuter agreed; no correction
    by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both payments revert unless the invoice recovers to the stored signer (ecdsa-collect, ecdsa-eth); owner replaces it (rotate, owner); signer has no code (signer-code); replays back it (replay-code)"
  claims: "8a130d552cb5d21035d9d5c6eb0c48b51b76713fa5537fcc8379c19819567da1"
related: []
---

## What happens

This contract takes subscription payments in tokens and in ETH, each only against an invoice signed with ECDSA by one stored invoice signer. If that signer's account moves to real code, both payments revert until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x262073f0f5d14863edc257aa527561301ad5a36d#code) reverts a payment unless its invoice recovers to the stored signer; the owner replaces it.
- [A real ETH payment](https://etherscan.io/tx/0x3854b4fafb903e024232480926c51a394fcef5642eeba1d9ffadf2c557915ac9) reverts when replayed with real code at the signer, and succeeds with a delegation.

## Reviewer notes

### Mechanism

collect (token payments) first requires msg.sender to be invoiceSigner (line 144), then recovers the EIP-712 invoice with OpenZeppelin ECDSA.recover and reverts InvalidSignature unless it equals invoiceSigner (lines 185-190). collectETH requires msg.sender to be the subscriber (line 229) and makes the same recovery against invoiceSigner (lines 260-265). ECDSA.recover reverts when the precompile gives address(0) (ECDSA.sol lines 148-150, 173), so under EIP-8151 a signer with real code makes both functions revert. updateInvoiceSigner (onlyOwner, lines 309-328) stores a new signer and increments signerEpoch, which is part of every invoice hash (line 179), so invoices signed by the old key stop validating after a rotation and must be signed again. renounceOwnership always reverts (line 373), so the owner cannot be cleared that way. Guards on the signed path besides the signature: deadline, a per-subscriber nonce, and for tokens a supported-token flag and an amount equal to the allowance times paymentBps; none is a pause, and the ETH path needs no token flag.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither function has one (lines 185-190 and 260-265).
- Ruled out: an effect on subscribers whose accounts take real code: neither function recovers a subscriber's signature; collect spends the subscriber's allowance and collectETH checks msg.sender (line 229).
- Ruled out: a dormant path: the stored signer has no code at the block and a real ETH payment succeeded at block 26,424,115 in the today run.
- Ruled out: a token payment (transaction 0x82268d56a4b74c4945e2bb0bf8a85bbae3206e2d3629626afd2da01bc1c8dac4) runs out of gas under EIP-8151 as sent; that is the sender-gas-limits issue of this address, a separate card, not folded into this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
