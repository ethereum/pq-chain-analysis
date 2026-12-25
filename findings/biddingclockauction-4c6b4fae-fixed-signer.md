---
id: biddingclockauction-4c6b4fae-fixed-signer
format: 2
title: Pony auction deposits lock if its fixed system key takes real code
status: confirmed
severity: CRITICAL
justification: Breaks only if the system key takes code; bidders submit its signature, cannot make it vouch, and nothing
  replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c6b4faea2db52fc3c64049a75f46d4b879e7ff3'
  name: BiddingClockAuction
  code: verified
  code_url: https://etherscan.io/address/0x4c6b4faea2db52fc3c64049a75f46d4b879e7ff3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 492
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Keep the system key''s account free of real code: bidders submit its signatures, so it cannot vouch, and no
  function here replaces it.'
evidence_level: source
checks:
- id: ecdsa
  source: '0x4c6b4faea2db52fc3c64049a75f46d4b879e7ff3'
  file: BiddingClockAuction.sol
  line: 236
  has: return ecrecover(prefixedHash, v, r, s);
  says: signatures are recovered with ecrecover only
  for:
  - evidence-1
  - what
- id: sys-compare
  source: '0x4c6b4faea2db52fc3c64049a75f46d4b879e7ff3'
  file: BiddingClockAuction.sol
  lines:
  - 318
  - 321
  has: signer == systemAddress
  says: signedBySystem accepts a signature only when it recovers to the stored system address
  for:
  - evidence-1
  - justification
  - what
- id: withdraw-eth
  source: '0x4c6b4faea2db52fc3c64049a75f46d4b879e7ff3'
  file: BiddingClockAuction.sol
  lines:
  - 2590
  - 2605
  has: require(signedBySystem(hashedTx, _sig));
  says: withdrawEth pays out a user's ETH deposit only with a system signature
  for:
  - action
  - evidence-1
  - what
- id: bidder-sends
  source: '0x4c6b4faea2db52fc3c64049a75f46d4b879e7ff3'
  file: BiddingClockAuction.sol
  lines:
  - 2594
  - 2601
  has: msg.sender.transfer(_amount);
  says: the bidder sends the withdrawal itself, from its own deposit, with the system's signature
  for:
  - action
  - justification
  - what
- id: withdraw-dkl
  source: '0x4c6b4faea2db52fc3c64049a75f46d4b879e7ff3'
  file: BiddingClockAuction.sol
  lines:
  - 2608
  - 2623
  has: require(signedBySystem(hashedTx, _sig));
  says: withdrawDekla pays out a user's token deposit only with a system signature
  for:
  - action
  - what
- id: deposit-ledger
  source: '0x4c6b4faea2db52fc3c64049a75f46d4b879e7ff3'
  file: BiddingClockAuction.sol
  lines:
  - 2566
  - 2570
  has: EthBalances[msg.sender] = EthBalances[msg.sender] + msg.value;
  says: depositETH credits each user's own deposit balance
  for:
  - what
  - whose
- id: sys-setter
  source: '0x4c6b4faea2db52fc3c64049a75f46d4b879e7ff3'
  file: BiddingClockAuction.sol
  lines:
  - 2560
  - 2562
  has: function setSystemAddress(address _systemAddress, address _tokenAddress) internal {
  says: the only function that writes the system address in this contract is internal
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sys-ctor
  source: '0x4c6b4faea2db52fc3c64049a75f46d4b879e7ff3'
  file: BiddingClockAuction.sol
  line: 2694
  has: setSystemAddress(_systemAddress, _tokenAddress);
  says: the constructor is where the system address is set
  for:
  - evidence-2
  - what
- id: sys-key
  call: '0x4c6b4faea2db52fc3c64049a75f46d4b879e7ff3'
  fn: systemAddress()(address)
  is: '0x315fb673a6fa8720cf0341795faad602061d1267'
  says: the stored system key at the block
  for:
  - justification
- id: sys-key-code
  code: '0x315fb673a6fa8720cf0341795faad602061d1267'
  is: empty
  says: the system key's account has no code at the block, so it still signs
  for:
  - justification
- id: eth-deposits
  call: '0x4c6b4faea2db52fc3c64049a75f46d4b879e7ff3'
  fn: totalEthDeposit()(uint256)
  is: 2140000000000000000
  says: the contract records 2.14 ETH of user deposits
  for:
  - notes
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4c6b4faea2db52fc3c64049a75f46d4b879e7ff3'
  is: 272750000000000000
  says: the contract holds 0.27275 ETH, less than the deposits it records
  for:
  - whose
- id: win-debit
  source: '0x4c6b4faea2db52fc3c64049a75f46d4b879e7ff3'
  file: BiddingClockAuction.sol
  line: 2636
  has: EthBalances[winner] = EthBalances[winner] - (sellerProceeds + auctioneerCut);
  says: settlement debits the winner the full price but does not lower totalEthDeposit
  for:
  - whose
- id: settle-prize
  source: '0x4c6b4faea2db52fc3c64049a75f46d4b879e7ff3'
  file: BiddingClockAuction.sol
  line: 2781
  has: prizeAddress.transfer(prize);
  says: only the prize part of the cut leaves at settlement
  for:
  - whose
- id: owner-cut
  call: '0x4c6b4faea2db52fc3c64049a75f46d4b879e7ff3'
  fn: ownerCut()(uint256)
  is: 500
  says: the auction cut is 5%
  for:
  - whose
- id: prize-cut
  call: '0x4c6b4faea2db52fc3c64049a75f46d4b879e7ff3'
  fn: prizeCut()(uint256)
  is: 100
  says: the prize part is 1%
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4c6b4fae, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the ETH held is mixed, not only users''. Each settled ETH auction leaves the auction''s
    cut (3% of the price at ownerCut 500 and prizeCut 100) in the contract, and held < totalEthDeposit does not
    show otherwise, because settlements never lower totalEthDeposit. (the card was edited after this answer)'
- who: reader-35, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: BiddingClockAuction: bidders'' ETH and token deposits come back only with a signature from the system
    key, set once in the constructor with no setter. Moved from rotate-signer-before-migrating to fixed-signer (PQ-17),
    INFORMATIONAL, funds-locked if the key holder migrates. The old note''s C-level setters replace only CEO/CFO/COO
    keys. Refuter''s objection resolved: whose is now mixed (settled auctions leave the operator''s cut in the contract),
    backed by the refuter''s owner-cut, prize-cut, win-debit and settle-prize checks.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawEth/withdrawDekla (2590-2623) need signedBySystem (318-321, recover == systemAddress); setSystemAddress (2560) is internal, called only from the constructor (2694); node: key 0x315f...1267 has no code"
  claims: "439c9cbeb8b6909ce1a564fc8dda800c59fa3f5675b79740f95ef0c73d44a022"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawEth/withdrawDekla (2590-2623) are sent by the bidder and need a signature of systemAddress, set only in the constructor (2560, 2694); bidders cannot make it vouch"
  claims: "687bb6170f817499d90244c5eb2992ec12f810f04f69c2ffb358ddff064d0f4e"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 16 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "2ac9d1559544a22b32b2903c2e59a701fdd83b1061c92539a7cbd98411157adf"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 16 checks and header facts re-ran ok, no other card covers this issue; the C-level keys can return only the ponies, and users' ETH deposits stay locked: CRITICAL by R3/R4."
  claims: "2ac9d1559544a22b32b2903c2e59a701fdd83b1061c92539a7cbd98411157adf"
related: []
---

## What happens

This pony auction returns bidders' ETH and token deposits only with a signature from a system key set at deployment; nothing replaces it. Bidders send their own withdrawals, and a system account with real code cannot vouch there: its code does not run first. Withdrawals would then stop for good.

## Evidence

- [withdrawEth](https://etherscan.io/address/0x4c6b4faea2db52fc3c64049a75f46d4b879e7ff3#code) requires a signature that recovers to the stored system address.
- [The contract's code](https://etherscan.io/address/0x4c6b4faea2db52fc3c64049a75f46d4b879e7ff3#code) sets the system address only in its constructor, through an internal function.

## Reviewer notes

### Mechanism

recover (lines 216-238) applies the eth_sign prefix and calls ecrecover. signedBySystem (lines 310-323) returns true only when the recovered address equals systemAddress. withdrawEth (lines 2590-2605) and withdrawDekla (lines 2608-2623) debit the caller's deposit only after signedBySystem accepts a signature over the amount and the caller's nonce. systemAddress is written only by setSystemAddress (line 2560), which is internal and called only from the constructor (line 2694). At the block systemAddress is 0x315fb673a6fa8720cf0341795faad602061d1267, an account with no code and nonce 998, the contract is not paused, and it records 2.14 ETH of deposits while holding 0.27275 ETH. cancelAuction also needs a system signature, but C-level keys can pause and return escrowed ponies through cancelAuctionWhenPaused, so ponies are not locked. Amended text: the bidder sends withdrawEth or withdrawDekla and loses its deposit if the check fails; the system key's code never runs in that transaction, so it cannot vouch, and nothing but the constructor sets the key. recover forwards all gas, so the 5,900-gas cold price stops nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A setter for the system key: the only write to systemAddress in this contract is the internal setSystemAddress called from the constructor (lines 2560-2562, 2694); setCEO, setCFO and setCOO (lines 337-412) replace only the C-level keys, which this contract does not use to pay out deposits.
- Ruled out: An ERC-1271 or code-size path for the system key: signedBySystem (lines 310-323) compares the ecrecover result only.
- Ruled out: An owner or C-level path that moves users' deposits: withdrawBalance (lines 2810-2818) is callable only by the pony contract and sends only the balance above totalEthDeposit.
- Ruled out: A rated signature-rechecked finding: auctionEthEnd and auctionDeklaEnd (lines 2770-2804) check the winner's bid signature when the system settles, but the system sends that call itself and the seller's pony can come back through cancelAuction or cancelAuctionWhenPaused, so no party is left with a voided signature it acted on irreversibly.
- Ruled out: The C-level keys (signedByCLevel, lines 289-305) are a stored set that setCEO, setCFO and setCOO can replace with another C-level's signature; they gate only key changes here, not payouts.
- Ruled out: No replay or fixed gas amount: the dossier lists no replays, and recover calls ecrecover with all gas (line 236).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: sorted for the amended EIP-8151 (#3439): unfixed third-party.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
