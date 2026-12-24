---
id: exchange-d2a7dc13-entry-by-own-signature-only
format: 2
title: Futures traders whose accounts take real code can no longer open positions
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the owner or admin earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd2a7dc131cc43ca4f2de5ab71ee919eddf20109b'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0xd2a7dc131cc43ca4f2de5ab71ee919eddf20109b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Trade out of any position before moving the trader account to real code; after that, only settlement stays
  open.
evidence_level: source
checks:
- id: trade-admin
  source: '0xd2a7dc131cc43ca4f2de5ab71ee919eddf20109b'
  file: Exchange.sol
  line: 301
  has: ) onlyAdmin returns (uint filledTakerTokenAmount)
  says: futuresTrade can be sent only by an admin
  for:
  - evidence-1
  - what
  - justification

- id: admin-mod
  source: '0xd2a7dc131cc43ca4f2de5ab71ee919eddf20109b'
  file: Exchange.sol
  lines:
  - 219
  - 221
  has: if (msg.sender != owner && !admins[msg.sender]) throw;
  says: onlyAdmin admits only the owner and the accounts the owner sets as admins
  for:
  - evidence-1
  - what
  - justification

- id: ecr-maker
  source: '0xd2a7dc131cc43ca4f2de5ab71ee919eddf20109b'
  file: Exchange.sol
  line: 370
  has: t.makerOrderHash), v[0], rs[0], rs[1]) != t.maker)
  says: the maker's order signature is recovered with ecrecover and compared with the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr-taker
  source: '0xd2a7dc131cc43ca4f2de5ab71ee919eddf20109b'
  file: Exchange.sol
  line: 377
  has: t.takerOrderHash), v[1], rs[2], rs[3]) != t.taker)
  says: the taker's order signature is recovered with ecrecover and compared with the taker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: record-maker
  source: '0xd2a7dc131cc43ca4f2de5ab71ee919eddf20109b'
  file: Exchange.sol
  line: 498
  has: recordNewPosition(t.makerPositionHash, tv.qty, t.makerPrice, 1, block.number);
  says: futuresTrade records the maker's new position after the signature checks
  for:
  - what
- id: record-taker
  source: '0xd2a7dc131cc43ca4f2de5ab71ee919eddf20109b'
  file: Exchange.sol
  line: 634
  has: recordNewPosition(t.takerPositionHash, tv.qty, t.makerPrice, 0, block.number);
  says: futuresTrade records the taker's new position after the signature checks
  for:
  - what
- id: close-direct
  source: '0xd2a7dc131cc43ca4f2de5ab71ee919eddf20109b'
  file: Exchange.sol
  lines:
  - 1509
  - 1511
  has: bytes32 positionHash = keccak256(this, msg.sender, futuresContract, side);
  says: closeFuturesPosition settles the position of msg.sender, with no signature
  for:
  - action
  - evidence-2
  - justification
- id: force-release
  source: '0xd2a7dc131cc43ca4f2de5ab71ee919eddf20109b'
  file: Exchange.sol
  lines:
  - 1391
  - 1397
  has: bytes32 positionHash = keccak256(this, msg.sender, futuresContract, side);
  says: forceReleaseReserve is public and releases the caller's own position, with no signature
  for:
  - action
  - evidence-2
- id: whose-reserve
  source: '0xd2a7dc131cc43ca4f2de5ab71ee919eddf20109b'
  file: Exchange.sol
  line: 1523
  has: 'reserve         : EtherMium(exchangeContract).getReserve(baseToken, msg.sender),'
  says: a trader's reserve is kept per user in the exchange contract
  for:
  - whose
- id: exchange
  call: '0xd2a7dc131cc43ca4f2de5ab71ee919eddf20109b'
  fn: exchangeContract()(address)
  args: []
  is: '0x5c2ED62830F2a3898aF43916FF0D0E87fed04ea9'
  says: the exchange contract that holds traders' balances
  for:
  - whose
- id: owner
  call: '0xd2a7dc131cc43ca4f2de5ab71ee919eddf20109b'
  fn: owner()(address)
  args: []
  is: '0x95445852148540acB6FcB9e39856D15F1C416381'
  says: the owner, who passes onlyAdmin
  for:
  - what
- id: owner-eoa
  code: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-nonce
  nonce: '0x95445852148540acb6fcb9e39856d15f1c416381'
  min: 921
  says: the owner key has sent transactions
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd2a7dc131cc43ca4f2de5ab71ee919eddf20109b'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: fee-account
  call: '0xd2a7dc131cc43ca4f2de5ab71ee919eddf20109b'
  fn: feeAccount()(address)
  is: '0x95445852148540acb6fcb9e39856d15f1c416381'
  says: feeAccount is 0x9544..., the owner's account
  for:
  - what
  - justification

- id: taker-fee
  call: '0xd2a7dc131cc43ca4f2de5ab71ee919eddf20109b'
  fn: takerFee()(uint256)
  is: 2500000000000000
  says: the taker fee is 0.25% at the block
  for:
  - what
  - justification

- id: fee-line
  source: '0xd2a7dc131cc43ca4f2de5ab71ee919eddf20109b'
  file: Exchange.sol
  line: 1332
  has: addBalance(addressValues[0], feeAccount, EtherMium(exchangeContract).balanceOf(addressValues[0], feeAccount), pam[0]);
  says: each trade sends its fee to feeAccount
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d2a7dc13, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-188, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EtherMium futures Exchange: a position opens only through the admin-only futuresTrade or batchFuturesTrade
    with both traders'' ECDSA order signatures (no ERC-1271), while closeFuturesPosition and forceReleaseReserve
    settle by direct call. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s interim
    rule (15:00 UTC on #209): the admin sends the checking call. Kept as a candidate: its open question (are positions
    still open) stays; the refuter showed the EtherMium exchange still accepts this address (futuresContracts true)
    and its owner is a live EOA. A lead from XATU, not on the card: 12 transactions to it, all in 2019 (last block
    8,035,662). Refuter agrees; no corrections.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. EtherMium futures Exchange: a position opens only through the admin-only futuresTrade or batchFuturesTrade with both traders' ECDSA order signatures (no ERC-1271), while closeFuturesPosition and forceReleaseReserve settle by direct call. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the admin sends the checking call. Kept as a candidate: its open question (are positions still open) stays; the refuter showed the EtherMium exchange still accepts this address (futuresContracts true) and its owner is a live EOA. A lead from XATU, not on the card: 12 transactions to it, all in 2019 (last block 8,035,662). Refuter agrees; no corrections."
  claims: "aca34c3a5db8d1c010a97fccff53b42f9594944e9cf10d46dc4089046b9b7515"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner or admin sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the owner or admin earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "566baa6f7eb6e5ac21d0ef4b1b0cbde625875555d2066ee165a78ce0b53aff78"

related: []
---

## What happens

Positions open only through a trade an admin sends with both traders' ECDSA order signatures. Every trade pays its fee to feeAccount, the owner's account, so the admin's side earns the fee and can call the traders' wallets first. Settled positions still close by direct call.

## Evidence

- [futuresTrade](https://etherscan.io/address/0xd2a7dc131cc43ca4f2de5ab71ee919eddf20109b#code) is admin-only and compares each recovered order signer with the maker and the taker.
- [closeFuturesPosition and forceReleaseReserve](https://etherscan.io/address/0xd2a7dc131cc43ca4f2de5ab71ee919eddf20109b#code) settle the caller's own position by a direct call, with no signature.

## Reviewer notes

### Mechanism

futuresTrade (onlyAdmin, line 301; the modifier at lines 219-221 admits the owner and accounts set by setAdmin) builds the maker and taker order hashes and recovers each signature (lines 370 and 377); a recovered address that differs from the maker or taker named in the call makes it log INVALID_SIGNATURE and return 0. Only after both match does it record new positions (recordNewPosition at lines 498, 634, 773, 899) or change their size, with balances and reserves held in the EtherMium exchange contract (exchangeContract). Under EIP-8151 alone a trader whose account has real code recovers nothing, so it cannot open, add to or reduce a position. The owner or an admin sends the call and its side earns the trading fee (the fee goes to feeAccount, the owner's account, and the taker fee is 0.25% at the block (checks fee-account, taker-fee, fee-line)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. After a futures contract is closed by an admin, closeFuturesPosition settles the caller's position by msg.sender; after expiry plus the exchange's inactivity period, forceReleaseReserve releases the caller's reserve. Neither checks a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a maker or taker with code: the only recoveries are at lines 370 and 377, compared directly with the addresses in the call.
- Ruled out: a direct call that opens a position: recordNewPosition is private and called only inside futuresTrade (lines 498, 634, 773, 899).
- Ruled out: a proxy or upgrade path: the scaffold read no proxy slots and no DELEGATECALL; the code is fixed.
- Ruled out: funds held here: the address holds no ETH at the block; traders' balances and reserves are kept in the exchange contract it calls.

### Questions

- Whether any futures contract of this exchange is open at the block, and whether the EtherMium exchange still accepts this contract's balance and reserve updates, needs this address's event logs and the exchange's source; neither was read.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
