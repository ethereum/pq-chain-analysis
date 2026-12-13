---
id: escrowspliteth-v3-9e15295d-signed-shortcut-lost
format: 2
title: Escrow buyers whose accounts take real code lose signed receipt confirmation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed confirmation stops for a buyer with real code; the direct confirm and release calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e15295d669c6bd9e6796139e86a94d66c139da9'
  name: EscrowSplitETH_V3
  code: verified
  code_url: https://etherscan.io/address/0x9e15295d669c6bd9e6796139e86a94d66c139da9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x411938e87681499d6abdead5d841e473f4d05657'
value:
  usd: 14
  whose: users
  basis: held
activity:
  txs_90d: 29
impact: liveness
action: Tell buyers who move their accounts to real code to confirm with confirmReceived or buyerRelease instead
  of a signature.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9e15295d669c6bd9e6796139e86a94d66c139da9'
  file: EscrowSplitETH_V3.sol
  line: 62
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover only
  for:
  - evidence-1
  - justification
  - what
- id: buyer-match
  source: '0x9e15295d669c6bd9e6796139e86a94d66c139da9'
  file: EscrowSplitETH_V3.sol
  lines:
  - 252
  - 255
  has: require(signer == o.buyer, "BAD_SIG");
  says: confirmReceivedWithSig accepts only the order's buyer as signer, then marks the order received
  for:
  - evidence-1
  - justification
  - what
- id: direct-confirm
  source: '0x9e15295d669c6bd9e6796139e86a94d66c139da9'
  file: EscrowSplitETH_V3.sol
  lines:
  - 230
  - 236
  has: require(msg.sender == o.buyer, "ONLY_BUYER");
  says: confirmReceived lets the buyer mark the order received by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: buyer-release
  source: '0x9e15295d669c6bd9e6796139e86a94d66c139da9'
  file: EscrowSplitETH_V3.sol
  lines:
  - 260
  - 268
  has: _release(orderId, o, true, "BUYER");
  says: buyerRelease lets the buyer release the payment to the seller by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: escrow-amount
  source: '0x9e15295d669c6bd9e6796139e86a94d66c139da9'
  file: EscrowSplitETH_V3.sol
  lines:
  - 211
  - 213
  has: o.amount = msg.value;
  says: each order holds the ETH its buyer paid
  for:
  - what
  - whose
- id: deadline
  call: '0x9e15295d669c6bd9e6796139e86a94d66c139da9'
  fn: defaultDeadlineSeconds()(uint64)
  args: []
  is: '1814400'
  says: orders wait 21 days before release, so autopay is off at the block
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9e15295d669c6bd9e6796139e86a94d66c139da9'
  is: '7580000000000000'
  says: the escrow holds about 0.00758 ETH at the block
  for:
  - whose
- id: seller-release
  source: '0x9e15295d669c6bd9e6796139e86a94d66c139da9'
  file: EscrowSplitETH_V3.sol
  lines:
  - 281
  - 288
  has: require(block.timestamp >= o.autoReleaseAt, "NOT_YET");
  says: sellerRelease pays the seller at once if the buyer confirmed, else only after the deadline
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9e15295d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: EscrowSplitETH_V3 holds buyers'' ETH per order and pays the seller after a 21-day deadline (defaultDeadlineSeconds
    1,814,400 at the block) or earlier once the buyer confirms receipt. confirmReceivedWithSig recovers an ECDSA
    signature and requires it to equal the order''s buyer, not the owner, so the old stored-key claim is wrong:
    moved to signed-shortcut-lost (PQ-19), INFORMATIONAL (was LOW), because confirmReceived and buyerRelease let
    the buyer do the same act by direct call and no ERC-1271 path exists. Nothing is locked: releaseExpired pays
    out after the deadline. Fix: buyers moving to real code confirm by direct call. Author and refuter agree; no
    correction by the reader.'
- who: "reader-47"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: confirmReceivedWithSig requires ecrecover signer == o.buyer (EscrowSplitETH_V3.sol:252-253); confirmReceived (230) and buyerRelease (260) do the same act by direct call"
  claims: "b47c25ab73e261e3618ae45f3f8a2d9b13a74001027eb2fa301d4de0f4c8f2bf"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: confirmReceivedWithSig requires ecrecover to equal the order's buyer (EscrowSplitETH_V3.sol:62, 252-255) while confirmReceived and buyerRelease do the same act by direct call; the 21-day deadline and escrow balance re-read ok"
  claims: "b47c25ab73e261e3618ae45f3f8a2d9b13a74001027eb2fa301d4de0f4c8f2bf"
related: []
---

## What happens

This escrow holds a buyer's ETH and pays the seller after 21 days, or sooner once the buyer confirms receipt by a direct call or an ECDSA-signed message. A buyer whose account takes real code can no longer confirm by signature; an EIP-7702 delegation keeps working, and the direct calls stay open.

## Evidence

- [confirmReceivedWithSig](https://etherscan.io/address/0x9e15295d669c6bd9e6796139e86a94d66c139da9#code) recovers the signer with ecrecover and requires it to be the order's buyer.
- [confirmReceived and buyerRelease](https://etherscan.io/address/0x9e15295d669c6bd9e6796139e86a94d66c139da9#code) let the buyer confirm or release by a direct call, with no signature.

## Reviewer notes

### Mechanism

deposit and payEscrowETH (_createOrder, lines 195-226) store the buyer as msg.sender and the amount as msg.value; with defaultDeadlineSeconds at 1,814,400 (21 days) at the block, the order waits instead of auto-paying. confirmReceivedWithSig (lines 239-257) builds an EIP-712 digest, ECDSA.recover calls ecrecover (line 62) and line 253 requires the result to equal o.buyer; it then sets received. confirmReceived (lines 230-237) sets the same flag when msg.sender is the buyer, and buyerRelease (lines 260-269) pays the seller directly. Under EIP-8151 a buyer whose account has real code recovers nothing, so only the signed shortcut stops; the buyer can still call directly. Nothing is locked: sellerRelease and releaseExpired pay out after the deadline, and the owner resolves disputes.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The old claim that the signer is the owner key: the recovered address is compared with o.buyer (line 253), never with owner, so this is not a stored-key notice.
- Ruled out: An ERC-1271 path for buyers with code: the contract has none (ECDSA library, lines 40-65).
- Ruled out: A gas amount fixed in the code: ecrecover is called by the compiler with all gas (line 62), and the dossier lists no replay that fails under EIP-8151 alone.
- Ruled out: A signature another party relies on later: the signature is checked in the same call that sets received, and the buyer can confirm directly anyway.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
