---
id: exchange-e72ad135-own-signature-only-exit
format: 2
title: DMEX users with real code can no longer trade or cancel their orders
status: candidate
severity: INFORMATIONAL
justification: Trades and cancels need the user's own signature; the only unsigned ETH exit is a 2,300-gas send.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe72ad13534af73a603f1ee888fd3befa7185cb0c'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0xe72ad13534af73a603f1ee888fd3befa7185cb0c#code
  copies: 2
  family: 18aac52dec2fbdd8ee8046477a173be4
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 1880
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Cancel open orders and withdraw ETH before moving this account to real code.
evidence_level: source
checks:
- id: adminwd
  source: '0xe72ad13534af73a603f1ee888fd3befa7185cb0c'
  file: Exchange.sol
  line: 433
  has: if (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) != user) throw;
  says: adminWithdraw requires the recovered address to equal the named user
  for:
  - whose
- id: trade-maker
  source: '0xe72ad13534af73a603f1ee888fd3befa7185cb0c'
  file: Exchange.sol
  line: 586
  has: '!= t.maker'
  says: trade requires the maker's own signature
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: allow-signed
  source: '0xe72ad13534af73a603f1ee888fd3befa7185cb0c'
  file: Exchange.sol
  line: 399
  has: '!= user) throw;'
  says: allowFuturesContractForUser requires the named user's signature
  for:
  - notes
- id: allow-direct
  source: '0xe72ad13534af73a603f1ee888fd3befa7185cb0c'
  file: Exchange.sol
  line: 390
  has: userAllowedFuturesContracts[msg.sender][futuresContract] = true;
  says: a user grants the same permission by a direct call
  for:
  - notes
- id: withdraw
  source: '0xe72ad13534af73a603f1ee888fd3befa7185cb0c'
  file: Exchange.sol
  lines:
  - 371
  - 377
  has: subBalance(token, msg.sender, amount);
  says: withdraw pays the caller from its own balance without a signature
  for:
  - evidence-1
  - justification
  - what
- id: send
  source: '0xe72ad13534af73a603f1ee888fd3befa7185cb0c'
  file: Exchange.sol
  line: 380
  has: if (!msg.sender.send(amount)) throw;
  says: ETH leaves by a 2,300-gas send
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe72ad13534af73a603f1ee888fd3befa7185cb0c'
  is: 1041617790000000000
  says: the contract holds 1.0416 ETH
  for:
  - what
- id: owner
  call: '0xe72ad13534af73a603f1ee888fd3befa7185cb0c'
  fn: owner()(address)
  is: '0x95445852148540acB6FcB9e39856D15F1C416381'
  says: the owner
  for:
  - notes
- id: owner-code
  code: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: trade-admin
  source: '0xe72ad13534af73a603f1ee888fd3befa7185cb0c'
  file: Exchange.sol
  line: 541
  has: ) onlyAdmin returns (uint filledTakerTokenAmount)
  says: trade is admin-only, and the user acts on it only through a signature
  for:
  - justification
  - what
- id: cancel-signed
  source: '0xe72ad13534af73a603f1ee888fd3befa7185cb0c'
  file: Exchange.sol
  line: 828
  has: == cancelAddresses[3]);
  says: cancelling an order needs the user's signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: available-only
  source: '0xe72ad13534af73a603f1ee888fd3befa7185cb0c'
  file: Exchange.sol
  line: 374
  has: if (availableBalanceOf(token, msg.sender) < amount) throw;
  says: direct withdraw is capped at balance minus reserve
  for:
  - what
- id: reserve-futures-only
  source: '0xe72ad13534af73a603f1ee888fd3befa7185cb0c'
  file: Exchange.sol
  line: 286
  has: function addBalanceSubReserve(address token, address user, uint256 addBalance, uint256 subReserve) onlyFuturesContract
  says: only a futures contract releases a reserve
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e72ad135, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: DMEX exchange (verified; same Exchange.sol as 0x10591b8e, lines shifted by 6). The operator''s trade
    and cancelOrder accept a user''s order or cancel only on that user''s ECDSA signature: no direct call does either,
    and there is no ERC-1271 path. adminWithdraw and the futures permission keep direct counterparts. Moved signed-shortcut-lost
    LOW -> own-signature-only-exit INFORMATIONAL PQ-16, funds-locked, per the lead''s ruling on #874: the only unsigned
    ETH exit is withdraw''s 2,300-gas send (line 380). Holds 1.04 ETH. The owner is a live account without code.
    Candidate: whether the futures contracts release reserves without the user''s signature. The author wrote PQ-19;
    the reader rewrote the draft per the ruling before the refuter read it, and the refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade (Exchange.sol:586) and cancelOrder (828) recover the named user, no direct twin; withdraw pays ETH by send (380); matches the #874 DMEX ruling PQ-16"
  claims: "35c354ebc138eb2e6db396e27e3a16d10971ab301637ab2a8cf80626304bf84d"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the holder sends withdraw itself, with no signature (withdraw), and the 2,300-gas send pays it in its own transaction (send), which does not lock under the owner's #3455 ruling; trade and cancel move nothing out."
related: []
---

## What happens

This exchange holds users' deposits. Its operator trades or cancels a user's orders only with that user's ECDSA signature; no direct call does either. A user whose account takes real code can no longer trade or cancel; its ETH leaves only by a 2,300-gas send. An EIP-7702 delegation keeps working.

## Evidence

- [trade and cancelOrder](https://etherscan.io/address/0xe72ad13534af73a603f1ee888fd3befa7185cb0c#code) require the recovered address to equal the user; withdraw pays ETH by send.

## Reviewer notes

### Mechanism

adminWithdraw (lines 420-456, onlyAdmin) hashes the request and requires ecrecover == user (line 433), then pays user. trade (536+, onlyAdmin) requires the maker's and taker's recovered addresses to equal the named maker and taker (lines 586, 593). cancelOrder (787+) likewise. allowFuturesContractForUser (395-403) and allowFuturesContractForUserByFuturesContract (405-415) recover the named user. Direct counterparts: withdraw (371-385) pays msg.sender its available balance with send (2,300 gas, line 380 for ETH); userAllowFuturesContract (387-393) sets the same permission for msg.sender. No ERC-1271 path exists. Owner (also feeAccount) 0x9544...6381 is an EOA with nonce 921 at the block, so admin paths could be used again. Pattern and impact (reader, the lead's ruling on #874 for the DMEX copies): PQ-16, because trade (line 586) and cancelOrder (lines 824-828) act on the user's own orders and balance only on the user's own signature with no direct call; funds-locked, because the only ETH exit without a signature is withdraw's 2,300-gas send (line 380).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for users with code: none of the recovering functions asks the signer.
- Ruled out: no fixed gas for the precompile: the scanner found no constant gas (ec_gas_const null); recovery uses the plain ecrecover builtin.
- Ruled out: the contract is dormant: no calls in the 90 days before the block (dossier use), but it holds ETH and has a live owner, so it is not retired.
- Ruled out: PQ-19: the signed withdrawal and futures permission keep direct calls, but trade and cancelOrder have none, so the card's root issue is PQ-16 (the lead's ruling on #874).

### Questions

- Withdraw covers only the balance not reserved by the futures contracts; whether they release reserves without the user's signature was not checked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3673: moved to fixed/ under the owner's 2,300-gas ruling (#3455): the holder sends its own exit.
