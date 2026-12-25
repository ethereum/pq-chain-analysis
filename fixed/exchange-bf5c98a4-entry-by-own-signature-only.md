---
id: exchange-bf5c98a4-entry-by-own-signature-only
format: 2
title: Traders whose accounts take real code cannot have orders matched here
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a trader with real code; the broker''s side is paid, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf5c98a4ed00c28957b6e15a01102dc2568d2650'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0xbf5c98a4ed00c28957b6e15a01102dc2568d2650#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell traders to finish matching orders here before moving their accounts to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: match
  source: '0xbf5c98a4ed00c28957b6e15a01102dc2568d2650'
  file: Exchange.sol
  line: 948
  has: function matchOrders(
  says: matchOrders is public and takes the order signatures
  for:
  - evidence-2
  - justification
  - what
- id: broker
  source: '0xbf5c98a4ed00c28957b6e15a01102dc2568d2650'
  file: Exchange.sol
  line: 954
  has: require(globalConfig.brokers(msg.sender), "unauthorized broker");
  says: only a whitelisted broker may send matchOrders
  for:
  - evidence-2
  - justification
  - what
- id: validate
  source: '0xbf5c98a4ed00c28957b6e15a01102dc2568d2650'
  file: Exchange.sol
  line: 1153
  has: require(orderParam.signature.isValidSignature(orderHash, orderParam.trader), "invalid signature");
  says: validateOrderParam requires the order signature to match orderParam.trader
  for:
  - action
  - evidence-1
  - justification
  - what
- id: is-valid
  source: '0xbf5c98a4ed00c28957b6e15a01102dc2568d2650'
  file: Exchange.sol
  lines:
  - 448
  - 471
  has: return signerAddress == recovered;
  says: isValidSignature compares the recovered address with the trader
  for:
  - evidence-1
  - what
- id: recover
  source: '0xbf5c98a4ed00c28957b6e15a01102dc2568d2650'
  file: Exchange.sol
  line: 484
  has: address signer = ecrecover(hash, v, r, s);
  says: recover calls ecrecover and rejects an empty answer
  for:
  - action
  - evidence-1
  - what
- id: revert
  source: '0xbf5c98a4ed00c28957b6e15a01102dc2568d2650'
  file: Exchange.sol
  line: 485
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: an empty recovery reverts
  for:
  - evidence-1
  - what
- id: cancel
  source: '0xbf5c98a4ed00c28957b6e15a01102dc2568d2650'
  file: Exchange.sol
  line: 1052
  has: require(msg.sender == order.trader || msg.sender == order.broker, "invalid caller");
  says: cancelOrder requires the trader or broker to send and only cancels
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0xbf5c98a4ed00c28957b6e15a01102dc2568d2650'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
- id: no-1271-legacy
  selector: '0xbf5c98a4ed00c28957b6e15a01102dc2568d2650'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
- id: code
  code: '0xbf5c98a4ed00c28957b6e15a01102dc2568d2650'
  is: contract
  bytes: 13301
  says: the address runs its verified code directly, with no proxy
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbf5c98a4ed00c28957b6e15a01102dc2568d2650'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 17,518 recoveries on this code, the last at block 11,955,541
  for:
  - notes
- id: "pays"
  source: "0xbf5c98a4ed00c28957b6e15a01102dc2568d2650"
  file: "Exchange.sol"
  line: 1174
  has: "perpetual.transferCashBalance(trader, msg.sender, fee.toUint256());"
  says: "the trading fee goes to the broker that sends the call"
  for:
  - what
  - justification
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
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
- who: r-bf5c98a4, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Exchange 0xbf5c98a4: matchOrders (Exchange.sol 948-1001) is public and requires globalConfig.brokers(msg.sender)
    (954), so only a whitelisted broker sends it. validateOrderParam (1142-1157) hashes the order with msg.sender
    as broker (1151) and requires orderParam.signature.isValidSignature(orderHash, orderParam.trader) (1153); isValidSignature
    (448-471) recovers with recover (458-465, ecrecover 484, rejects address(0) 485) and compares it with the trader
    (470). PQ-21 entry-by-own-signature-only, migration notice, INFORMATIONAL, liveness: a trader whose account
    takes real code cannot have its order matched; the broker sends matchOrders and the trader''s account is never
    called before the check, so the trader cannot vouch; unfixed: no-vouch (lead ruling #4197). cancelOrder (1051-1058)
    needs the trader or broker as caller and only cancels. No ERC-1271 path; contract holds 0 ETH. Refuter r-bf5c98a4
    agreed; draft and refute written in the reader session (subagent quota unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source checks at the block: matchOrders requires a whitelisted broker as caller, validateOrderParam requires the signature to recover orderParam.trader with ecrecover, cancelOrder needs the trader or broker, there is no ERC-1271 path, and 0 ETH is held."
  claims: "fc63b62fcd9ce19a46e52517142a1f372a0725bd3c2e6b3c1c38df9958be551c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the broker sends the call and is paid the signed trading fee, so it calls the trader's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The broker sends the call and is paid the signed trading fee, so by the sender ruling it can call the trader's wallet first: covered."
  claims: "abf22eee6e7132561e107a5922185d03a5bf9c1fa30d8c0c8c6ee045a318ca7f"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: broker and pays show only a whitelisted broker sends matchOrders and the trading fee goes to it: covered"
  claims: "abf22eee6e7132561e107a5922185d03a5bf9c1fa30d8c0c8c6ee045a318ca7f"
related: []
---

## What happens

matchOrders matches traders' ECDSA-signed orders when a whitelisted broker sends them. cancelOrder needs no signature. The broker sends the call and is paid the signed trading fee, so it loses if the signature fails and can call the trader's wallet first, which vouches.

## Evidence

- [Exchange.sol](https://etherscan.io/address/0xbf5c98a4ed00c28957b6e15a01102dc2568d2650#code) recovers the order's trader with ecrecover and requires it to equal order.trader; no ERC-1271 path.
- [matchOrders](https://etherscan.io/address/0xbf5c98a4ed00c28957b6e15a01102dc2568d2650#code) requires a whitelisted broker as caller, so the trader is not the caller.
- [cancelOrder](https://etherscan.io/address/0xbf5c98a4ed00c28957b6e15a01102dc2568d2650#code) requires the trader or broker to send and only cancels the order.

## Reviewer notes

### Mechanism

matchOrders (Exchange.sol 948-1001) is public and requires globalConfig.brokers(msg.sender) (954), so only a whitelisted broker sends it. validateOrderParam (1142-1157) builds the order hash with msg.sender as broker (1151) and requires orderParam.signature.isValidSignature(orderHash, orderParam.trader) (1153). isValidSignature (448-471) recovers with recover (458-465), which calls ecrecover (484) and rejects address(0) (485), then returns signerAddress == recovered (470). Neither ERC-1271 selector is in the runtime code. Passing opens and fills positions for the trader through fillOrder (985). cancelOrder (1051-1058) requires msg.sender == order.trader || msg.sender == order.broker (1052) and only sets cancelled[orderHash] (1055). The broker sends the call and is paid the signed trading fee, so it loses by a failure and can call the trader's wallet first, whose code vouches. The contract holds 0 ETH at the block. The census records 17,518 recoveries on this code, the last at block 11,955,541.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for traders with real code: the runtime code has neither isValidSignature selector and isValidSignature recovers with ecrecover only.
- Ruled out: a direct call for the signed order: matchOrders is the function that matches orders and it requires a whitelisted broker (954).
- Ruled out: cancelOrder replaces the match: it requires the trader or broker to send (1052) and only sets cancelled (1055).
- Ruled out: the trader is called first: validateOrderParam checks the signature (1153) before fillOrder (985) and never calls the trader's account.
- Ruled out: a fixed or tight gas amount: recover calls ecrecover with all remaining gas (484).
- Ruled out: a closed path: the contract is not a proxy and the census records 17,518 recoveries, the last at block 11,955,541.
- Ruled out: another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
