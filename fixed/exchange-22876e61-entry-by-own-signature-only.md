---
id: exchange-22876e61-entry-by-own-signature-only
format: 2
title: Futures traders whose accounts take real code can no longer trade here
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the owner or admin earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22876e61a2b85bc33fcee2cbc4c3f07b3d45b2db'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0x22876e61a2b85bc33fcee2cbc4c3f07b3d45b2db#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell traders that an account with real code can no longer sign trades here; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: trade-fn
  source: '0x22876e61a2b85bc33fcee2cbc4c3f07b3d45b2db'
  file: Exchange.sol
  lines:
  - 327
  - 334
  has: function futuresTrade(
  says: futuresTrade opens or changes futures positions and carries the onlyAdmin modifier
  for:
  - evidence-1
  - what
  - justification

- id: trade-gate
  source: '0x22876e61a2b85bc33fcee2cbc4c3f07b3d45b2db'
  file: Exchange.sol
  line: 334
  has: ) onlyAdmin returns (uint filledTakerTokenAmount)
  says: futuresTrade can be sent only by the owner or an admin, never by a trader
  for:
  - justification
  - what
- id: admin
  source: '0x22876e61a2b85bc33fcee2cbc4c3f07b3d45b2db'
  file: Exchange.sol
  line: 253
  has: if (msg.sender != owner && !admins[msg.sender]) throw;
  says: onlyAdmin admits only the owner or an admin
  for:
  - evidence-1
  - justification
  - what
- id: maker-sig
  source: '0x22876e61a2b85bc33fcee2cbc4c3f07b3d45b2db'
  file: Exchange.sol
  line: 401
  has: v[0], rs[0], rs[1]) != t.maker)
  says: the maker's signature must recover to the maker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: taker-sig
  source: '0x22876e61a2b85bc33fcee2cbc4c3f07b3d45b2db'
  file: Exchange.sol
  line: 408
  has: v[1], rs[2], rs[3]) != t.taker)
  says: the taker's signature must recover to the taker named in the call
  for:
  - action
  - evidence-1
  - what
- id: no-1271
  selector: '0x22876e61a2b85bc33fcee2cbc4c3f07b3d45b2db'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: close
  source: '0x22876e61a2b85bc33fcee2cbc4c3f07b3d45b2db'
  file: Exchange.sol
  lines:
  - 1553
  - 1555
  has: bytes32 positionHash = keccak256(this, msg.sender, futuresContract, side);
  says: closeFuturesPosition closes the caller's own position, with no signature
  for:
  - evidence-2
  - justification
  - what
- id: reserve
  source: '0x22876e61a2b85bc33fcee2cbc4c3f07b3d45b2db'
  file: Exchange.sol
  line: 1491
  has: EtherMium(exchangeContract).subBalanceAddReserve(token, user, subBalance, addReserve * 1e10);
  says: trades move the traders' own balances and reserves in the base exchange
  for:
  - whose
- id: base
  call: '0x22876e61a2b85bc33fcee2cbc4c3f07b3d45b2db'
  fn: exchangeContract()(address)
  is: '0x335Fe4a7Ff2150D88f66B8cFD6eaDbE0656e9Ca9'
  says: the base exchange this contract changes balances in
  for:
  - notes
- id: base-ok
  call: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  fn: futuresContracts(address)(bool)
  args:
  - '0x22876e61a2b85bc33fcee2cbc4c3f07b3d45b2db'
  is: 'true'
  says: the base exchange still lists this address as a futures contract
  for:
  - notes
- id: owner
  call: '0x22876e61a2b85bc33fcee2cbc4c3f07b3d45b2db'
  fn: owner()(address)
  is: '0x95445852148540acB6FcB9e39856D15F1C416381'
  says: the owner, who can submit trades and set admins
  for:
  - notes
- id: owner-live
  nonce: '0x95445852148540acb6fcb9e39856d15f1c416381'
  min: 921
  says: the owner has sent at least 921 transactions
  for:
  - notes
- id: owner-code
  code: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: value-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x22876e61a2b85bc33fcee2cbc4c3f07b3d45b2db'
  is: '0'
  says: this contract holds 0 ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns no address for an account with real code and still recovers one with an EIP-7702 delegation
  for:
  - action
  - what
- id: fee-account
  call: '0x22876e61a2b85bc33fcee2cbc4c3f07b3d45b2db'
  fn: feeAccount()(address)
  is: '0x95445852148540acb6fcb9e39856d15f1c416381'
  says: feeAccount is 0x9544..., the owner's account
  for:
  - what
  - justification

- id: taker-fee
  call: '0x22876e61a2b85bc33fcee2cbc4c3f07b3d45b2db'
  fn: takerFee()(uint256)
  is: 2500000000000000
  says: the taker fee is 0.25% at the block
  for:
  - what
  - justification

- id: fee-line
  source: '0x22876e61a2b85bc33fcee2cbc4c3f07b3d45b2db'
  file: Exchange.sol
  line: 1376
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
- who: r-22876e61, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-21 is Fixed by vouch but the card has no unfixed, while its own sentences show only
    an admin submits futuresTrade, so the trader''s code cannot run first to vouch; the card should state unfixed:
    no-vouch. (the card was edited after this answer)'
- who: reader-182, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Futures exchange: futuresTrade and batchFuturesTrade need both the maker''s and the taker''s ECDSA
    signatures and run only for the owner or an admin (check trade-gate, line 334; admin, line 253); settled positions
    close by direct call. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s interim
    rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/
    until the owner rules (#3673). Corrected after the rule: unfixed added with the admin gate; this also resolves
    the refuter''s no-vouch objection in its favour.'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Futures exchange: futuresTrade and batchFuturesTrade need both the maker's and the taker's ECDSA signatures and run only for the owner or an admin (check trade-gate, line 334; admin, line 253); settled positions close by direct call. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the owner rules (#3673). Corrected after the rule: unfixed added with the admin gate; this also resolves the refuter's no-vouch objection in its favour."
  claims: "3a4cc7fb9922fc68c9446238ca97ca37b6dc3be8ef86d55468066d2a446947e1"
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
  claims: "22ea22b277502abb4d9b90eadcaea41e27f4e85605c71185c31120a64aa80a8b"

related: []
---

## What happens

Only an admin can submit a trade here, and it needs the ECDSA signatures of both maker and taker. Every trade pays its fee to feeAccount, the owner's account, so the admin's side earns the fee and can call the traders' wallets first. Settled positions still close by direct call.

## Evidence

- [futuresTrade](https://etherscan.io/address/0x22876e61a2b85bc33fcee2cbc4c3f07b3d45b2db#code) is admin-only and returns 0 unless ecrecover gives the maker and the taker named in the call.
- [closeFuturesPosition](https://etherscan.io/address/0x22876e61a2b85bc33fcee2cbc4c3f07b3d45b2db#code) closes the caller's position in a settled contract with no signature.

## Reviewer notes

### Mechanism

futuresTrade (lines 327-334) is onlyAdmin (line 253: the owner or an address setAdmin marked). It hashes the maker's and the taker's orders with the users named in tradeAddresses and returns 0 with LogError unless ecrecover of each eth-signed hash equals the maker (line 401) and the taker (line 408). batchFuturesTrade (from line 1212, onlyAdmin) only loops over futuresTrade. Passing trades move balances and reserves of the two traders in the base exchange (exchangeContract 0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9) through subBalanceAddReserve and setReserve (lines 1491, 1512). No function opens or changes a position on the trader's own call, and the code has no ERC-1271 selector. A trader whose account takes real code (an EIP-7702 delegation still recovers) can be neither maker nor taker. Exits need no signature: closeFuturesPosition (line 1553) closes the caller's own position once the futures contract is closed, forceReleaseReserve (line 1435) releases the caller's collateral after expiry plus the inactivity period, and closeFuturesPositionForUser (line 1732) lets an admin close it. The owner 0x95445852148540acb6fcb9e39856d15f1c416381 has no code and nonce 921 at the block; the base exchange answers futuresContracts(this) = true. The owner or an admin sends the call and its side earns the trading fee (the fee goes to feeAccount, the owner's account, and the taker fee is 0.25% at the block (checks fee-account, taker-fee, fee-line)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: selector 0x1626ba7e is absent and both checks compare the ecrecover result with the named trader (lines 401, 408).
- Ruled out: direct-path: futuresTrade and batchFuturesTrade are onlyAdmin; no other function opens or changes a position.
- Ruled out: own-signature-only-exit: closeFuturesPosition (1553) and forceReleaseReserve (1435) act for msg.sender with no signature; the contract holds 0 ETH.
- Ruled out: rechecked-later: both signatures are checked in the same call that opens the position.
- Ruled out: path-closed: the owner is a live account without code (nonce 921) and the base exchange still lists this contract; whether a futures contract is open was not read.
- Ruled out: gas / breaks-by-itself: Solidity 0.4 ecrecover forwards the remaining gas; the dossier lists no replays.
- Ruled out: unused-implementation: not a proxy; the address runs its own code with its owner and exchangeContract set.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
