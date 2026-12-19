---
id: localcoinswaptetherescrow-9975e90f-own-signature-only-exit
format: 2
title: LocalCoinSwap escrow disputes need the trader's ECDSA signature
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a buyer or seller moves its own account to real code; the owner can still move any
  USDT the escrow holds.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9975e90fc7d9dc861a78b171428495e388468885'
  name: LocalCoinSwapTetherEscrow
  code: verified
  code_url: https://etherscan.io/address/0x9975e90fc7d9dc861a78b171428495e388468885#code
  copies: 2
  family: 1820f693ab9520e58f1dc197a5b98554
  upgradeable: 'no'
  admin: '0x665f3e7a712c470c7c5036ed0f762f936dfe36a7'
value:
  usd: 11
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell sellers to sign cancels and traders disputes before moving to real code; the owner can pay a stuck
  trade out with transferToken.
evidence_level: source
checks:
- id: dispute-arb
  source: '0x9975e90fc7d9dc861a78b171428495e388468885'
  file: LocalCoinSwapTetherEscrow.sol
  line: 223
  has: external onlyArbitrator
  says: only the arbitrator calls resolveDispute
  for:
  - what
- id: dispute-recover
  source: '0x9975e90fc7d9dc861a78b171428495e388468885'
  file: LocalCoinSwapTetherEscrow.sol
  line: 683
  has: return ecrecover(_prefixedHash, _v, _r, _s);
  says: the signer is recovered with plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: dispute-match
  source: '0x9975e90fc7d9dc861a78b171428495e388468885'
  file: LocalCoinSwapTetherEscrow.sol
  line: 228
  has: require(_signature == _buyer || _signature == _seller
  says: the resolve message must be signed by the buyer or the seller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-transfer
  source: '0x9975e90fc7d9dc861a78b171428495e388468885'
  file: LocalCoinSwapTetherEscrow.sol
  lines:
  - 711
  - 716
  has: _tokenContract.transfer(_transferTo, _value);
  says: the owner can send any held token anywhere
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x9975e90fc7d9dc861a78b171428495e388468885'
  fn: owner()(address)
  is: '0x665f3e7a712c470c7c5036ed0f762f936dfe36a7'
  says: the owner is set
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-eoa
  code: '0x665f3e7a712c470c7c5036ed0f762f936dfe36a7'
  is: empty
  says: the owner is a plain account
  for:
  - action
  - what
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9975e90fc7d9dc861a78b171428495e388468885'
  is: '10579589'
  says: the escrow holds 10.579589 USDT
  for:
  - whose
- id: fees-zero
  call: '0x9975e90fc7d9dc861a78b171428495e388468885'
  fn: feesAvailableForWithdraw()(uint256)
  is: '0'
  says: none of the held USDT is the operator's fees
  for:
  - whose
- id: seller-cancel-relay-only
  source: '0x9975e90fc7d9dc861a78b171428495e388468885'
  file: LocalCoinSwapTetherEscrow.sol
  line: 567
  has: return doSellerCancel(_tradeID, _seller, _buyer, _value, _fee, _additionalGas);
  says: a seller's cancel is reached from the signed relay
  for:
  - action
  - evidence-2
  - what
- id: seller-cancel-time
  source: '0x9975e90fc7d9dc861a78b171428495e388468885'
  file: LocalCoinSwapTetherEscrow.sol
  line: 420
  has: _escrow.sellerCanCancelAfter > block.timestamp
  says: the seller cancels only once its cancel time has passed
  for:
  - what
- id: relay-else
  source: '0x9975e90fc7d9dc861a78b171428495e388468885'
  file: LocalCoinSwapTetherEscrow.sol
  line: 573
  has: require(msg.sender == _seller, "Unrecognised party");
  says: an unrecognised signer only returns false
  for:
  - evidence-2
  - what
- id: no-direct-seller-cancel
  bytecode: '0x9975e90fc7d9dc861a78b171428495e388468885'
  has: 35adc0c5
  absent: true
  says: no direct sellerCancel(bytes16,address,address,uint256,uint16)
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x9975e90fc7d9dc861a78b171428495e388468885'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 call
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-9975e90f-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LocalCoinSwap Tether escrow: a seller''s cancel of an expired trade and a dispute''s resolution
    both need the trader''s own ECDSA signature (signed relay), so a trader whose account takes real code loses
    them: a migration notice. The live owner can pay a stuck trade out directly with transferToken: liveness. 10.58
    USDT held; open escrows a question. Re-rated MEDIUM to INFORMATIONAL, PQ-16, consistent with the DAI escrow
    0x8b78bf6c. The first refuter''s objections were applied; a second round agreed.'
related: []
---

## What happens

This USDT escrow lets a seller cancel once its cancel time has passed, and the arbitrator settle a dispute, only on the trader's own ECDSA signature. A trader whose account takes real code can no longer sign either; the owner can still move any USDT held.

## Evidence

- [resolveDispute](https://etherscan.io/address/0x9975e90fc7d9dc861a78b171428495e388468885#code) recovers the resolve message and requires the buyer or the seller.
- [relay](https://etherscan.io/address/0x9975e90fc7d9dc861a78b171428495e388468885#code) is the only route to a seller's cancel; it needs the seller's recovered signature.
- [transferToken](https://etherscan.io/address/0x9975e90fc7d9dc861a78b171428495e388468885#code) lets the owner send any token the escrow holds.

## Reviewer notes

### Mechanism

resolveDispute (lines 213-250), callable only by the arbitrator, recovers the signer of keccak(tradeID, INSTRUCTION_RESOLVE) with plain ecrecover over the eth_sign prefix (recoverAddress, lines 675-684) and requires it to be the buyer or the seller, then splits the escrow by _buyerPercent. There is no ERC-1271 path and no direct call by which a party opens a dispute. The other party acts (release by the seller, buyerCancel, sellerRequestCancel) also exist as direct calls from the party (lines 160-169, 278-306), so only the dispute right needs the signature. Either party's signature is enough, so a dispute stays possible while one of them still holds a plain key. The owner (an EOA, nonce 13) can move any held token with transferToken (lines 711-717). At the block the escrow holds 10.579589 USDT and feesAvailableForWithdraw is 0, so the balance is not fees. A seller's cancel (doSellerCancel, lines 406-430, only after sellerCanCancelAfter has passed) is reached only from relay (line 567) when the recovered signer is the seller; an unrecognised signer only returns false (line 573), and there is no direct sellerCancel.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: recoverAddress calls ecrecover with all gas (line 683).
- Ruled out: funds locked: the owner's transferToken moves any USDT held (lines 711-717), and the owner is a live EOA.
- Ruled out: an ERC-1271 path: the bytecode has no 0x1626ba7e.

### Questions

- Which escrows are still open at block 26,438,999 (Created events without a matching release, cancel or DisputeResolved)? The 10.58 USDT held may be open trades or stray tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
