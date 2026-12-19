---
id: trexdexmain-2fca5f25-signed-shortcut-lost
format: 2
title: TrexDex makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: Only a maker that moves its account to real code loses signed orders; it can still post them on chain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fca5f257895b8bcede0c0d06141b718ec9a3041'
  name: TrexDexMain
  code: verified
  code_url: https://etherscan.io/address/0x2fca5f257895b8bcede0c0d06141b718ec9a3041#code
  copies: 1
  upgradeable: 'no'
  admin: '0xad271a0aa5380f37653c8fb9385ea1671509409d'
value:
  usd: 9578
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell makers whose accounts take real code to post orders with order(), and to check the new code accepts
  2,300-gas ETH before withdrawing.
evidence_level: source
checks:
- id: signed
  source: '0x2fca5f257895b8bcede0c0d06141b718ec9a3041'
  file: TrexDexMain.sol
  line: 328
  has: return (orders[_makeAddress][_hash] || ecrecover(
  says: an order passes when the maker posted it on chain or its ECDSA signature recovers to the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: trade
  source: '0x2fca5f257895b8bcede0c0d06141b718ec9a3041'
  file: TrexDexMain.sol
  line: 214
  has: require (_checkHash(hash, _makeAddress, _v, _r, _s));
  says: trade fills an order only if that test passes for the named maker; the taker is the caller
  for:
  - evidence-1
  - what
- id: order
  source: '0x2fca5f257895b8bcede0c0d06141b718ec9a3041'
  file: TrexDexMain.sol
  line: 198
  has: orders[msg.sender][hash] = true;
  says: order() posts an order on chain for the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pairs
  source: '0x2fca5f257895b8bcede0c0d06141b718ec9a3041'
  file: TrexDexMain.sol
  line: 195
  has: require (_checkTrade(
  says: order() applies the same pair test that trade applies at line 211
  for:
  - evidence-2
- id: deposit
  source: '0x2fca5f257895b8bcede0c0d06141b718ec9a3041'
  file: TrexDexMain.sol
  line: 161
  has: deposits[_tokenAddress][_userAddress] = deposits[_tokenAddress][_userAddress].add(_amount.sub(fee));
  says: a deposit is credited to the depositor, less the fee
  for:
  - what
  - whose
- id: withdraw
  source: '0x2fca5f257895b8bcede0c0d06141b718ec9a3041'
  file: TrexDexMain.sol
  line: 168
  has: msg.sender.transfer(_amount - fee);
  says: ETH leaves by transfer to the caller, which forwards 2,300 gas
  for:
  - action
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2fca5f257895b8bcede0c0d06141b718ec9a3041'
  is: '307845161083683827'
  says: the exchange holds 0.31 ETH
  for:
  - what
  - whose
- id: bnb
  call: '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2fca5f257895b8bcede0c0d06141b718ec9a3041'
  is: '15248000000000000000'
  says: the exchange holds 15.248 BNB
  for:
  - what
- id: fee-eth
  call: '0x2fca5f257895b8bcede0c0d06141b718ec9a3041'
  fn: deposits(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x04af3b747614879ec1db4e80c941dc8dc40839c4'
  is: '0'
  says: the fee account has no ETH balance inside the exchange
  for:
  - notes
- id: fee-bnb
  call: '0x2fca5f257895b8bcede0c0d06141b718ec9a3041'
  fn: deposits(address,address)(uint256)
  args:
  - '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  - '0x04af3b747614879ec1db4e80c941dc8dc40839c4'
  is: '0'
  says: the fee account has no BNB balance inside the exchange
  for:
  - notes
- id: no-1271
  bytecode: '0x2fca5f257895b8bcede0c0d06141b718ec9a3041'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2fca5f257895b8bcede0c0d06141b718ec9a3041'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: owner
  call: '0x2fca5f257895b8bcede0c0d06141b718ec9a3041'
  fn: owner()(address)
  is: '0xad271a0AA5380f37653c8fb9385ea1671509409d'
  says: the owner is 0xad271a0a
  for:
  - notes
- id: owner-code
  code: '0xad271a0aa5380f37653c8fb9385ea1671509409d'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: owner-dep-bnb
  call: '0x2fca5f257895b8bcede0c0d06141b718ec9a3041'
  fn: deposits(address,address)(uint256)
  args:
  - '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  - '0xad271a0aa5380f37653c8fb9385ea1671509409d'
  is: '4850000000000000000'
  says: the owner's own account inside the exchange holds 4.85 of the 15.248 BNB
  for:
  - what
  - whose
- id: eth-18m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2fca5f257895b8bcede0c0d06141b718ec9a3041'
  at: 18000000
  is: '307845161083683827'
  says: the exchange held the same ETH at block 18,000,000
  for:
  - what
- id: bnb-10m
  call: '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2fca5f257895b8bcede0c0d06141b718ec9a3041'
  at: 10000000
  is: '15248000000000000000'
  says: the exchange held the same BNB at block 10,000,000
  for:
  - what
- id: owner-dep-18m
  call: '0x2fca5f257895b8bcede0c0d06141b718ec9a3041'
  fn: deposits(address,address)(uint256)
  args:
  - '0xb8c77482e45f1f44de1745f52c74426c631bdd52'
  - '0xad271a0aa5380f37653c8fb9385ea1671509409d'
  at: 18000000
  is: '4850000000000000000'
  says: the owner's deposit is unchanged since block 18,000,000
  for:
  - what
- id: owner-nonce-24m
  nonce: '0xad271a0aa5380f37653c8fb9385ea1671509409d'
  at: 24000000
  is: 226
  says: the owner account had sent 226 transactions at block 24,000,000
  for:
  - what
- id: owner-nonce
  nonce: '0xad271a0aa5380f37653c8fb9385ea1671509409d'
  is: 226
  says: 'and 226 at the pinned block: the owner sent nothing since'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2fca5f25, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card says users, but the operator''s own account holds 4.85 of the 15.248 BNB inside
    the exchange; it should be mixed (or null) and what-1 should not say ''of depositors'' alone; dormancy: the
    exchange is idle (same ETH and BNB at old blocks, owner nonce unchanged since 24M, no signed trade since block
    9.12M) yet its pair is enabled; the card must state the dormancy with a re-runnable check (the card was edited
    after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TrexDex (verified): fills orders a maker posted with order() or signed with ECDSA (_checkHash, lines
    327-329), no ERC-1271; ETH withdrawals send 2,300 gas (funds-locked unless the new code accepts it). The refuter
    objected to whose=users (the owner''s own 4.85 of the 15.248 BNB is inside) and to the missing idleness: whose
    is now mixed and a sentence with the refuter''s checks states ETH, BNB and the owner nonce unchanged since blocks
    18M, 10M and 24M. INFORMATIONAL PQ-19.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: _checkHash accepts posted or ecrecover-signed orders (TrexDexMain.sol:328), order() posts without signature (:198), withdraw uses transfer (:168), no 1271."
  claims: "4ce2868c0c1ec0cb068b235917cd28e49b307dc0c402d361e8258b0ad64f509e"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the maker sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer; it can still post orders on chain, and its wallet vouches for a signed order when the taker calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the maker sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "4ce2868c0c1ec0cb068b235917cd28e49b307dc0c402d361e8258b0ad64f509e"
related: []
---

## What happens

This exchange holds 0.31 ETH and 15.2 BNB, 4.85 BNB the owner's own; it fills orders a maker posted or signed. A maker whose account takes real code loses signed orders but can post them; ETH withdrawals send only 2,300 gas. Its ETH, BNB and owner nonce are unchanged since 18M, 10M, 24M.

## Evidence

- [trade](https://etherscan.io/address/0x2fca5f257895b8bcede0c0d06141b718ec9a3041#code) fills an order its maker posted on chain or signed with ECDSA; no ERC-1271 path.
- [order](https://etherscan.io/address/0x2fca5f257895b8bcede0c0d06141b718ec9a3041#code) posts an order on chain for its caller with no signature, under the same pair rules as trade.
- [withdraw](https://etherscan.io/address/0x2fca5f257895b8bcede0c0d06141b718ec9a3041#code) sends ETH to the caller with transfer, which forwards 2,300 gas.

## Reviewer notes

### Mechanism

trade (TrexDexMain.sol lines 209-218) requires _checkHash(hash, _makeAddress, v, r, s) (line 214). _checkHash (lines 327-329) is true when orders[maker][hash] is set or ecrecover of the eth_sign-prefixed sha256 order hash equals the named maker. The taker is msg.sender and needs no signature. order (lines 194-201) sets orders[msg.sender][hash] with no signature after the same _checkTrade pair test as trade, so a maker can post the same order directly. Under EIP-8151 ecrecover returns nothing for a maker whose account has real code, so its signed orders stop filling; posted orders still fill, and an EIP-7702 delegation still recovers. cancelOrder (line 317) uses the same test for msg.sender. withdraw (line 168) uses msg.sender.transfer, 2,300 gas; withdrawToken calls the token. State: the study's data show no call to this address in the 90 days before the block, and its last signed-order recoveries date from blocks 6.5M-9.1M (not re-run here); an enabled-pair state (tokenTrades) was not read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a maker with code: _checkHash calls only ecrecover (lines 327-329) and neither ERC-1271 selector is in the runtime code.
- Ruled out: an owner path that changes the signed check: the owner (an account with no code) can set fees, pairs, token flags and the owner, none of which touches _checkHash; the code is not upgradeable (no delegatecall).
- Ruled out: a signature another party relies on later: the order signature is checked in the same call that fills it.
- Ruled out: a fee-account share of the holdings: the fee account holds zero ETH and zero BNB inside the exchange.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
