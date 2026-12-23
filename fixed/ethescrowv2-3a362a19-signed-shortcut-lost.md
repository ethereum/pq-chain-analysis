---
id: ethescrowv2-3a362a19-signed-shortcut-lost
format: 2
title: ETHEscrowV2 parties whose accounts take real code lose relayed settlement
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a party moves its own account to real code, and that party keeps release or buyerCancel
  by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  name: ETHEscrowV2
  code: verified
  code_url: https://etherscan.io/address/0x3a362a1966ff5aab35298e1565bda2c9fb124e41#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8e466cdd9508103c12731e9243e2926a829033c9'
value:
  usd: 46205
  whose: mixed
  basis: held
activity:
  txs_90d: 25230
impact: liveness
action: Tell buyers and sellers whose accounts take real code to call release or buyerCancel themselves instead
  of signing a relay.
evidence_level: source
checks:
- id: recover
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  has: address recovered = ECDSA.recover(digest, v, r, s);
  says: every signature here is recovered with ECDSA only, with no ERC-1271 path
  line: 475
  for:
  - evidence-1
  - what
- id: release-direct
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  has: if (msg.sender != seller) revert NotSeller();
  says: the seller releases a trade by calling release itself
  lines:
  - 188
  - 198
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel-direct
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  has: if (msg.sender != buyer) revert NotBuyer();
  says: the buyer cancels a trade by calling buyerCancel itself
  lines:
  - 200
  - 210
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pay-buyer
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  has: Address.sendValue(buyer, escrowed - feeAmt);
  says: a release pays the buyer with all remaining gas, not a 2,300-gas transfer
  line: 499
  for:
  - what
- id: pay-seller
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  has: Address.sendValue(seller, escrowed);
  says: a cancel pays the seller with all remaining gas
  line: 518
  for:
  - what
- id: noeoa
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  has: if (a.seller.code.length != 0 || a.buyer.code.length != 0) revert NotEOA();
  says: a trade opens only while both parties' accounts have no code at all
  line: 171
  for:
  - notes
- id: reserved
  call: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  fn: reserved()(uint256)
  is: '12933625820000000000'
  says: 12.93 ETH sits in open trades (the parties' money)
  for:
  - whose
- id: fees
  call: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  fn: feesAvailableForWithdraw()(uint256)
  is: '12671170460000000000'
  says: 12.67 ETH is accrued fees (the operator's money)
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  is: '25604796280000000000'
  says: the escrow holds 25.60 ETH, open trades plus fees
  for:
  - whose
- id: paused
  call: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  fn: pauseSettlement()(bool)
  is: 'false'
  says: settlement is not paused at the block
  for:
  - what
- id: relay-recover
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  has: address signer = _recoverInner(inner, v, r, s);
  says: relay recovers the signer of a relayed instruction
  line: 232
  for:
  - what
- id: relay-match
  source: '0x3a362a1966ff5aab35298e1565bda2c9fb124e41'
  file: contracts/ETHEscrowV2.sol
  has: if (signer == seller && instructionByte == RELEASE_ESCROW) {
  says: a relayed release needs the seller's signature and a relayed cancel the buyer's
  lines:
  - 234
  - 243
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3a362a19, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EthEscrowV2: relay settles on a party''s signature; release and buyerCancel do the same acts
    by direct call, checking only the caller. Re-rated MEDIUM to INFORMATIONAL, PQ-19. Refuter agreed.'
related: []
---

## What happens

A seller can release a trade, and a buyer cancel it, by an ECDSA signature someone relays, or by calling the escrow directly. A party whose account takes real code loses only the relayed route; its direct call still pays out the trade.

## Evidence

- [relay](https://etherscan.io/address/0x3a362a1966ff5aab35298e1565bda2c9fb124e41#code) requires the recovered signer to be the seller to release or the buyer to cancel; recovery is ECDSA only.
- [release and buyerCancel](https://etherscan.io/address/0x3a362a1966ff5aab35298e1565bda2c9fb124e41#code) do the same acts when the seller or the buyer calls them itself.

## Reviewer notes

### Mechanism

relay (lines 212-245, also through batchRelay) recovers a signature over the trade hash, instruction, gas price cap and deadline with ECDSA (_recoverInner, line 475); a release runs when the signer is the seller and a cancel when it is the buyer (lines 234-243), otherwise it returns false. release (188-198) and buyerCancel (200-210) do the same acts when msg.sender is the seller or the buyer, and pay through Address.sendValue with all gas (lines 499, 518), so a party with real code still settles and receives. Settlement is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a party with code: _recoverInner uses ECDSA.recover only (line 475).
- Ruled out: funds locked: release and buyerCancel need no signature and pay with all gas.
- Ruled out: the dispute path, which needs a party's signature with no direct call, is the separate own-signature finding on this address.
- Ruled out: the relayer signer keys checked at createEscrow are a separate card; the dossier's replay 0xae0b8789 is a createEscrow signed by relayer signer 0x8e466cdd, so it is not cited here.
- Ruled out: new trades with a party that has any code, an EIP-7702 delegation included, already revert today (line 171): only parties who take real code after funding are affected.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
