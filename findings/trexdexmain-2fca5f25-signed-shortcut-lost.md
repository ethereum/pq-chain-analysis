---
id: trexdexmain-2fca5f25-signed-shortcut-lost
format: 2
title: "TrexDex ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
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
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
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
  for: [action, evidence-3, what, justification, notes]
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
- id: amended-recovery
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A prior vouch covers one signature in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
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
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "972da02bd8ba56fe0598fef4c851251d9f639767e2645289dac9dca7537d0bad"
related: []
---

## What happens

A maker can post the same order directly. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [trade](https://etherscan.io/address/0x2fca5f257895b8bcede0c0d06141b718ec9a3041#code) fills an order its maker posted on chain or signed with ECDSA; no ERC-1271 path.
- [order](https://etherscan.io/address/0x2fca5f257895b8bcede0c0d06141b718ec9a3041#code) posts an order on chain for its caller with no signature, under the same pair rules as trade.
- [withdraw](https://etherscan.io/address/0x2fca5f257895b8bcede0c0d06141b718ec9a3041#code) sends ETH to the caller with transfer, which forwards 2,300 gas.

## Reviewer notes

### Mechanism

A maker can post the same order directly. ETH leaves by transfer to the caller, which forwards 2,300 gas. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
