---
id: fillorder-b7198f6b-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code cannot have orders filled here
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a maker with real code; the taker sends and loses the fill, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  name: FillOrder
  code: verified
  code_url: https://etherscan.io/address/0xb7198f6be19077bdbf6819f1db5a512576128664#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell makers that orders cannot be filled once their account takes real code, so place orders first; an EIP-7702
  delegation still works.
evidence_level: source
checks:
- id: maker-sig
  source: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  file: LibOrder.sol
  lines:
  - 66
  - 73
  has: return ECDSA.recover(ECDSA.toEthSignedMessageHash(orderHash), makerSig) == order.maker;
  says: checkSignature recovers the signer with ECDSA and compares it with order.maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: assert-taker
  source: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  file: LibOrder.sol
  lines:
  - 95
  - 102
  has: checkSignature(order, makerSig),
  says: assertValidAsTaker requires checkSignature to pass
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  file: ECDSA.sol
  line: 45
  has: return ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with all gas
  for:
  - what
- id: order-valid
  source: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  file: BaseFillOrder.sol
  line: 201
  has: order.assertValidAsTaker(taker, makerSig);
  says: assertOrderValid checks each order through assertValidAsTaker
  for:
  - what
- id: fill-valid
  source: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  file: FillOrder.sol
  lines:
  - 242
  - 249
  has: makerSigs[i]
  says: areOrdersValidAndSimilar runs assertOrderValid on every order
  for:
  - what
- id: fill-public
  source: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  file: FillOrder.sol
  lines:
  - 23
  - 27
  has: bytes memory executorSig ) public
  says: 'fillOrders is public: whoever sends it becomes the taker'
  for:
  - evidence-2
  - what
- id: fill-taker
  source: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  file: FillOrder.sol
  lines:
  - 66
  - 72
  has: fillDetails.fills.makerSigs, msg.sender,
  says: fillOrders passes the sender as the taker
  for:
  - evidence-2
  - justification
  - what
- id: not-maker-taker
  source: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  file: LibOrder.sol
  line: 101
  has: require(order.maker != taker, "TAKER_NOT_MAKER");
  says: the taker cannot be the maker, so the maker cannot send fillOrders
  for:
  - evidence-2
  - justification
  - what
- id: meta-public
  source: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  file: FillOrder.sol
  lines:
  - 81
  - 87
  has: bytes memory takerSig, bytes memory executorSig ) public
  says: metaFillOrders is public and names the taker in the call
  for:
  - what
- id: meta-fill
  source: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  file: FillOrder.sol
  lines:
  - 135
  - 141
  has: fillDetails.fills.makerSigs,
  says: metaFillOrders checks the same maker signatures through _fillOrders
  for:
  - what
- id: meta-executor
  source: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  file: FillOrder.sol
  lines:
  - 106
  - 110
  has: msg.sender == executor,
  says: metaFillOrders requires the executor to send it when the order names one
  for:
  - what
- id: no-1271
  selector: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature function
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: impl-slot
  storage: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - notes
- id: init-done
  call: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  fn: initialized()(bool)
  is: true
  says: the contract is initialized
  for:
  - notes
- id: init-closed
  call: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  fn: initialize(address,address,address,address)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  reverts_with: ALREADY_INITIALIZED
  says: initialize reverts with ALREADY_INITIALIZED once the contract is initialized
  for:
  - notes
- id: fill-sel
  selector: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  fn: fillOrders((string,string,string,string,string,string,((bytes32,address,uint256,uint256,uint256,uint256,address,address,bool)[],bytes[],uint256[],uint256)),bytes)
  says: the deployed code has fillOrders
  for:
  - notes
- id: meta-sel
  selector: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  fn: metaFillOrders((string,string,string,string,string,string,((bytes32,address,uint256,uint256,uint256,uint256,address,address,bool)[],bytes[],uint256[],uint256)),address,bytes,bytes)
  says: the deployed code has metaFillOrders
  for:
  - notes
- id: fills-slot
  storage: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  slot: 1
  is: '0x000000000000000000000000bb2e0be2e9eac1a90a70725cb13990796995f875'
  says: the fills pointer is set to the fills contract
  for:
  - notes
- id: fills-call
  call: '0xbb2e0be2e9eac1a90a70725cb13990796995f875'
  fn: getFillHashSubmitted(bytes32)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: false
  says: the fills contract answers getFillHashSubmitted at the block
  for:
  - notes
- id: escrow-slot
  storage: '0xc5b5debf9551fca8b0ad281be71af4c3f75452bf'
  slot: 1
  is: '0x000000000000000000000000b7198f6be19077bdbf6819f1db5a512576128664'
  says: the escrow contract's fillOrder slot holds this address
  for:
  - notes
- id: escrow-settle
  source: '0xc5b5debf9551fca8b0ad281be71af4c3f75452bf'
  file: Escrow.sol
  lines:
  - 79
  - 83
  has: address baseTokenAddress ) public
  says: Escrow.settleBet is public and names the owner to pay
  for:
  - notes
- id: escrow-pay
  source: '0xc5b5debf9551fca8b0ad281be71af4c3f75452bf'
  file: Escrow.sol
  line: 147
  has: require(baseToken.transfer(owner, payout), "CANNOT_TRANSFER_ESCROW");
  says: settleBet pays the recorded owner
  for:
  - notes
- id: hasher-slot
  storage: '0xb7198f6be19077bdbf6819f1db5a512576128664'
  slot: 5
  is: '0x000000000000000000000000de8e036a931fb6302ff3e73cce55a9bcc1982df6'
  says: the EIP-712 hasher pointer is set
  for:
  - notes
- id: hasher-call
  call: '0xde8e036a931fb6302ff3e73cce55a9bcc1982df6'
  fn: getDomainHash()(bytes32)
  is: '0xe889804781ece093cd3192452b802b5ed1c24340c7c034f75fd85f89435e4a47'
  says: the hasher contract answers getDomainHash at the block
  for:
  - notes
- id: report-call
  call: '0x0d73ef6f0479f45f9b7200740d021d4a8675b344'
  fn: getReportTime(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0
  says: the outcome reporter answers getReportTime at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b7198f6b, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FillOrder 0xb7198f6b: fillOrders (FillOrder.sol 23-74) is public and passes msg.sender as the taker
    (66-72); assertValidAsTaker requires order.maker != taker (LibOrder.sol 101) and checkSignature requires ECDSA.recover
    of the order hash to equal order.maker (LibOrder.sol 72), with no ERC-1271 selector. PQ-21 entry-by-own-signature-only,
    migration notice, INFORMATIONAL, liveness: a maker whose account takes real code cannot have orders filled;
    the taker sends the fill and the maker''s account is never called before the check, so the maker cannot vouch;
    unfixed: no-vouch (lead ruling #4197). Warming changes gas, not the recovery. initialized() is true, the address
    is not a proxy and has no upgrade; Escrow.settleBet pays the recorded owner without a signature. Refuter r-b7198f6b
    agreed with no objection.'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: fillOrders passes msg.sender as taker and assertValidAsTaker requires maker != taker, checkSignature compares ECDSA.recover with order.maker (LibOrder.sol 72), no ERC-1271, initialized and no upgrade, so unfixed: no-vouch fits #4197."
  claims: "cd19f8600c2f8323ec72d35c32ed86898e4fa0a6846d4076bad0e8ba2224803e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the taker sends the call and loses the fill when the maker's signature fails, so it calls the maker's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The taker sends the call and loses the fill if the maker's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "fea57043e2cf8d7ddc04929fab12e7093c4e1ed1125157c2caac9e04854749ae"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fill-public and fill-taker show whoever sends becomes the taker and loses the fill when the maker's signature fails, so it calls that wallet first: covered"
  claims: "fea57043e2cf8d7ddc04929fab12e7093c4e1ed1125157c2caac9e04854749ae"
related: []
---

## What happens

FillOrder fills an order if ECDSA recovers its maker, who cannot be the taker. The taker sends the call and loses the fill if that signature fails, so it can call the maker's wallet first, which vouches.

## Evidence

- [checkSignature](https://etherscan.io/address/0xb7198f6be19077bdbf6819f1db5a512576128664#code) recovers the signer with ECDSA and compares it with order.maker; the code has no ERC-1271 path.
- [fillOrders](https://etherscan.io/address/0xb7198f6be19077bdbf6819f1db5a512576128664#code) is public and passes the sender as the taker, who cannot be the maker; the taker sends each fill.
- The [amended EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

fillOrders (FillOrder.sol 23-74) is public and passes msg.sender as the taker to _fillOrders (66-72), which runs areOrdersValidAndSimilar (162-167, 228-249) and assertOrderValid for every order (BaseFillOrder.sol 188-210); assertOrderValid calls assertValidAsTaker (201), requiring checkSignature (LibOrder.sol 95-102). checkSignature (66-73) requires ECDSA.recover(ECDSA.toEthSignedMessageHash(getOrderHash(order)), makerSig) == order.maker (72); ECDSA.recover (ECDSA.sol 16-47) calls ecrecover for a 65-byte signature with v 27 or 28 (45), returning address(0) otherwise. assertValidAsTaker requires order.maker != taker (LibOrder.sol 101), so the maker cannot send fillOrders. metaFillOrders (FillOrder.sol 81-144) names the taker, checks the same maker signatures, and requires msg.sender == executor when the order names one (106-110). Under EIP-8151 ecrecover returns nothing for real code, so ECDSA.recover returns address(0) and the comparison with a nonzero maker fails; an EIP-7702 delegation still recovers. The contract is initialized, not a proxy, and has no upgrade path: initialize (BaseFillOrder.sol 48-63) only writes pointers and is blocked once initialized. The taker sends the call and loses the fill when the maker's signature fails, so it can call the maker's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a maker with real code: the runtime code has neither 0x1626ba7e nor 0x20c13b0b, and checkSignature compares the ecrecover result with order.maker (LibOrder.sol 72).
- Ruled out: a direct call that places a maker order: the public functions are fillOrders and metaFillOrders (FillOrder.sol 23-27, 81-87), both checking every maker signature through assertValidAsTaker (BaseFillOrder.sol 201; FillOrder.sol 242-249); initialize (BaseFillOrder.sol 48-56) sets pointers and reverts ALREADY_INITIALIZED.
- Ruled out: an unused implementation or closed path: not a proxy (EIP-1967 implementation slot empty), initialized() is true, both fill functions are in the code, and the fills, escrow, outcomeReporter and hasher pointers answer.
- Ruled out: a signature checked again later (PQ-15) or fixed gas (PQ-14, PQ-18): the maker's signature is checked in the same call that fills, ECDSA.recover calls the ecrecover builtin with all gas (ECDSA.sol 45), and no transaction or replay is listed.
- Ruled out: a lock on already-staked funds: Escrow.settleBet is public and pays the recorded owner (Escrow.sol 79-83, 147); the Escrow at 0xc5b5debf9551fca8b0ad281be71af4c3f75452bf points here (slot 1).
- Ruled out: the taker signature in metaFillOrders and the executor signature: separate checks, not this row's maker entry path.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
