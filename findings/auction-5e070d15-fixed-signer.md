---
id: auction-5e070d15-fixed-signer
format: 2
title: 'Auction bidders'' reserved ETH locks if its fixed hot-wallet key takes code'
status: confirmed
severity: CRITICAL
justification: 'Bidders submit the hot wallet''s signature; it cannot vouch in their transactions, and the key is a constant.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e070d15c14e5d6731adbdd930d55b4c9d1b8e40'
  name: Auction
  code: verified
  code_url: https://etherscan.io/address/0x5e070d15c14e5d6731adbdd930d55b4c9d1b8e40#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Settle or cancel every reserved bid before moving the hot wallet's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5e070d15c14e5d6731adbdd930d55b4c9d1b8e40'
  file: contracts/2_Owner.sol
  line: 46
  has: address _signer = ecrecover(_hash, _v, _r, _s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x5e070d15c14e5d6731adbdd930d55b4c9d1b8e40'
  file: contracts/2_Owner.sol
  line: 47
  has: return _signer == hotwallet;
  says: the recovered address must equal the hot wallet
  for:
  - evidence-1
  - justification
  - what
- id: const
  source: '0x5e070d15c14e5d6731adbdd930d55b4c9d1b8e40'
  file: contracts/2_Owner.sol
  line: 18
  has: address constant hotwallet = address(0xf3F78a32B36299364aCa311aDF3b9EB91FdDABE6);
  says: the hot wallet is a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: bytecode
  bytecode: '0x5e070d15c14e5d6731adbdd930d55b4c9d1b8e40'
  has: f3f78a32b36299364aca311adf3b9eb91fddabe6
  says: the hot wallet address is embedded in the runtime code
  for:
  - evidence-1
- id: make
  source: '0x5e070d15c14e5d6731adbdd930d55b4c9d1b8e40'
  file: contracts/2_Owner.sol
  line: 60
  has: require(isSigned(b, _bidID, msg.value, _r, _s, _v), "bad-signature");
  says: makeBid needs the hot wallet's signature
  for:
  - what
- id: up
  source: '0x5e070d15c14e5d6731adbdd930d55b4c9d1b8e40'
  file: contracts/2_Owner.sol
  line: 79
  has: require(isSigned(up, _bidID, msg.value, _r, _s, _v), "bad-signature");
  says: upBid needs the hot wallet's signature
  for:
  - what
- id: store
  source: '0x5e070d15c14e5d6731adbdd930d55b4c9d1b8e40'
  file: contracts/2_Owner.sol
  line: 63
  has: bid.amount = msg.value;
  says: a bid holds the ETH its bidder sent
  for:
  - whose
- id: cancel
  source: '0x5e070d15c14e5d6731adbdd930d55b4c9d1b8e40'
  file: contracts/2_Owner.sol
  lines:
  - 96
  - 101
  has: require(isSigned(cancel, _bidID, 0, _r, _s, _v), "bad-signature");
  says: cancelBid refunds a reserved bid only with the hot wallet's signature
  for:
  - action
  - what
- id: claim
  source: '0x5e070d15c14e5d6731adbdd930d55b4c9d1b8e40'
  file: contracts/2_Owner.sol
  lines:
  - 114
  - 121
  has: require(isSigned(claim, _bidID, 0, _r, _s, _v), "bad-signature");
  says: claimBid pays out a reserved bid only with the hot wallet's signature
  for:
  - action
  - what
- id: owner
  call: '0x5e070d15c14e5d6731adbdd930d55b4c9d1b8e40'
  fn: owner()(address)
  is: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  says: the owner is the hot wallet itself
  for:
  - action
  - evidence-2
- id: hwcode
  code: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  is: empty
  says: the hot wallet has no code
  for:
  - evidence-2
- id: hwnonce
  nonce: '0xf3f78a32b36299364aca311adf3b9eb91fddabe6'
  is: 1145
  says: the hot wallet has sent 1,145 transactions
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5e070d15c14e5d6731adbdd930d55b4c9d1b8e40'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-5e070d15, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An auction contract whose bid, raise, cancel and claim accept only an ecrecover signature from
    a hot wallet fixed in the code (0xf3f7...abe6), with no setter, no upgrade path and no ERC-1271 path; ETH leaves
    only through cancel and claim. PQ-17 migration notice, INFORMATIONAL (was HIGH), impact funds-locked: if the
    hot wallet''s account takes real code no bid can be cancelled or claimed. At block 26,438,999 the hot wallet,
    also the owner, has no code and has sent 1,145 transactions, and the contract holds 0 ETH. The refuter agreed
    with every part.'
- who: "reader-16"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isSigned (2_Owner.sol:45-47) accepts only the constant hotwallet (line 18) for make/up/cancel/claimBid; no setter, proxy or ERC-1271; node: owner=hotwallet, no code, nonce 1145, balance 0"
  claims: "f32a2315340deaf4140660a3d60df2f851ea86a26ccbc063b3d655c47222c4e4"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block. The signing key is fixed, or replaced only by the same keys' signatures, and the affected users send the transaction themselves (the payout pays the caller, or the entry takes any caller, backed by the card's checks). Under the amended text that is the third-party case: the users who lose send, and the key's account runs no code there to vouch. It stays a migration notice at INFORMATIONAL."
  claims: "3aba62b5999cb0d9825fd9aceb8d1914343ff35b8514dd1287c191f68a904d13"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 13 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "24104083c6a2a366930577ff01102a7bc80f1eeedd40fc6f65d723399146b0df"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 13 checks and header facts re-ran ok, no other card covers this issue; the owner can only change the fee or ownership, and reserved bids stay locked: CRITICAL by R3/R4."
  claims: "24104083c6a2a366930577ff01102a7bc80f1eeedd40fc6f65d723399146b0df"
related: []
---

## What happens

This auction accepts each bid, raise, cancel and claim, sent by the bidder, only with an ECDSA signature of one hot wallet fixed in its code. If that account takes real code, it recovers nothing in the bidder's transaction, so all four stop and reserved bids stay locked. EIP-7702 still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x5e070d15c14e5d6731adbdd930d55b4c9d1b8e40#code) recovers each signature with ecrecover and accepts only the hot wallet address written into the code.
- The [hot wallet](https://etherscan.io/address/0xf3f78a32b36299364aca311adf3b9eb91fddabe6) has no code, has sent 1,145 transactions and is also the contract's owner.

## Reviewer notes

### Mechanism

isSigned (lines 37-48) hashes the prefix, bid id, amount and caller, recovers the signer with ecrecover and returns true only when it equals the constant hotwallet (line 18). makeBid (line 60) and upBid (line 79) need it to reserve a bid and record msg.value; cancelBid (line 96) refunds the bid to the caller and claimBid (line 114) pays the caller less a fee sent to the hot wallet, each only with the hot wallet's signature. No other function moves ETH. The owner, which is the hot wallet itself, can only change the fee (setFee, lines 128-131) or ownership. If the hot wallet's account takes real code, ecrecover no longer returns it, so no new bid is accepted and any reserved bid's ETH stays in the contract for good, since the code cannot be upgraded. Amended text: the cancel refunds the caller (cancel), so the bidder sends; the hot wallet's code never runs there to vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or second check for a signer with code: isSigned (lines 37-48) only compares the ecrecover result with the constant.
- Ruled out: a way to replace the key: the only owner function besides Ownable's is setFee (lines 128-131), and the address is not a proxy.
- Ruled out: a gas amount fixed in the code: the runtime code has one STATICCALL, preceded by GAS, so the recovery gets all remaining gas and nothing fails with nobody migrating.
- Ruled out: a dormant or closed path: there is no pause or end; makeBid only needs an unexpired timestamp, an unused bid id and the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151: users submit, and the keys cannot vouch there.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
