---
id: exchange-10591b8e-own-signature-only-exit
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
  address: '0x10591b8e3e83cd9852172f022a5a70edfb66063d'
  name: Exchange
  label: 'deployed by DMEX: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x10591b8e3e83cd9852172f022a5a70edfb66063d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 1843
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Cancel open orders and withdraw ETH before moving this account to real code.
evidence_level: source
checks:
- id: ecdsa-withdraw
  source: '0x10591b8e3e83cd9852172f022a5a70edfb66063d'
  file: Exchange.sol
  line: 427
  has: if (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) != user) throw;
  says: adminWithdraw requires the user's own ECDSA signature
  for:
  - notes
- id: direct-withdraw
  source: '0x10591b8e3e83cd9852172f022a5a70edfb66063d'
  file: Exchange.sol
  lines:
  - 365
  - 371
  has: subBalance(token, msg.sender, amount);
  says: withdraw lets the caller take its available balance without a signature
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ecdsa-allow
  source: '0x10591b8e3e83cd9852172f022a5a70edfb66063d'
  file: Exchange.sol
  line: 393
  has: '!= user) throw;'
  says: the operator grants a futures permission only on the user's ECDSA signature
  for:
  - notes
- id: direct-allow
  source: '0x10591b8e3e83cd9852172f022a5a70edfb66063d'
  file: Exchange.sol
  lines:
  - 381
  - 386
  has: userAllowedFuturesContracts[msg.sender][futuresContract] = true;
  says: a user grants the futures permission directly
  for:
  - notes
- id: ecdsa-trade
  source: '0x10591b8e3e83cd9852172f022a5a70edfb66063d'
  file: Exchange.sol
  line: 580
  has: '!= t.maker)'
  says: trade accepts a maker's order only on its ECDSA signature
  for:
  - evidence-1
  - what
- id: deposit
  source: '0x10591b8e3e83cd9852172f022a5a70edfb66063d'
  file: Exchange.sol
  line: 326
  has: addBalance(address(0), msg.sender, msg.value);
  says: deposits are credited to the depositing user
  for:
  - what
  - whose
- id: owner
  call: '0x10591b8e3e83cd9852172f022a5a70edfb66063d'
  fn: owner()(address)
  is: '0x95445852148540acB6FcB9e39856D15F1C416381'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: empty
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: ecdsa-trade-gated
  source: '0x10591b8e3e83cd9852172f022a5a70edfb66063d'
  file: Exchange.sol
  line: 535
  has: ) onlyAdmin returns (uint filledTakerTokenAmount)
  says: trade is admin-only, and the user acts on it only through a signature
  for:
  - justification
  - what
- id: cancel-signed
  source: '0x10591b8e3e83cd9852172f022a5a70edfb66063d'
  file: Exchange.sol
  line: 822
  has: == cancelAddresses[3]);
  says: cancelling an order needs the user's signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-available-only
  source: '0x10591b8e3e83cd9852172f022a5a70edfb66063d'
  file: Exchange.sol
  line: 368
  has: if (availableBalanceOf(token, msg.sender) < amount) throw;
  says: direct withdraw is capped at balance minus reserve
  for:
  - what
- id: reserve-futures-only
  source: '0x10591b8e3e83cd9852172f022a5a70edfb66063d'
  file: Exchange.sol
  line: 286
  has: function addBalanceSubReserve(address token, address user, uint256 addBalance, uint256 subReserve) onlyFuturesContract
  says: only a futures contract releases a reserve
  for:
  - notes
- id: no-1271
  bytecode: '0x10591b8e3e83cd9852172f022a5a70edfb66063d'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
- id: owner-eoa
  code: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: empty
  says: the owner who sets admins is a key-held account
  for:
  - notes
- id: code-present
  bytecode: '0x10591b8e3e83cd9852172f022a5a70edfb66063d'
  has: 1626ba7e
  absent: true
  says: the address runs its own code (no ERC-1271 in it)
  for:
  - notes
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x10591b8e3e83cd9852172f022a5a70edfb66063d'
  is: '1021245928000000000'
  says: the address holds about 1.02 ETH itself
  for:
  - notes
- id: send
  source: '0x10591b8e3e83cd9852172f022a5a70edfb66063d'
  file: Exchange.sol
  line: 374
  has: if (!msg.sender.send(amount)) throw;
  says: direct withdraw pays ETH by a 2,300-gas send
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-10591b8e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: trade (and cancelOrder) moves the user''s own balance only on the user''s signature,
    with no direct equivalent; this is PQ-16, not PQ-19; what-2/justification: withdraw reaches only balance minus
    reserve; reserved amounts need the futures contract, which I could not check; title: users keep withdrawals;
    they lose trading and cancelling (the card was edited after this answer)'
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: DMEX exchange (verified). The operator''s trade and cancelOrder accept a user''s order or cancel
    only when ecrecover returns that user: no direct call does either, and there is no ERC-1271 path. The signed
    withdraw (adminWithdraw) and the futures permission keep direct counterparts (withdraw, userAllowFuturesContract).
    Moved signed-shortcut-lost LOW -> own-signature-only-exit INFORMATIONAL PQ-16, funds-locked, per the lead''s
    ruling on #874: the pattern follows trade and cancel; the impact follows AGENTS.md, since the only unsigned
    ETH exit is withdraw''s 2,300-gas send. Direct withdraw is capped at balance minus reserve, and only a futures
    contract releases a reserve. Candidate: whether futures contract 0xb561…c753 releases reserves without the user''s
    signature. The owner is an EOA (nonce 921). Reader corrections after the refuter: pattern PQ-16 (the refuter''s
    point), impact and action per the lead.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade (580) and cancelOrder (822) require the user signature, trade is onlyAdmin, no ERC-1271, direct withdraw pays by 2,300-gas send (374); lead ruled PQ-16 on #874"
  claims: "026e198c8016a99a591b1dd8b42fca6e90ad1f18ceaebd4a75128f871a587fc7"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the holder sends withdraw itself, with no signature (direct-withdraw), and the 2,300-gas send pays it in its own transaction (send), which does not lock under the owner's #3455 ruling; trade and cancel move nothing out."
related: []
---

## What happens

This exchange holds users' deposits. Its operator trades or cancels a user's orders only with that user's ECDSA signature; no direct call does either. A user whose account takes real code can no longer trade or cancel; its ETH leaves only by a 2,300-gas send. An EIP-7702 delegation keeps working.

## Evidence

- [trade and cancelOrder](https://etherscan.io/address/0x10591b8e3e83cd9852172f022a5a70edfb66063d#code) require the recovered address to equal the user; withdraw pays the caller directly.

## Reviewer notes

### Mechanism

adminWithdraw (lines 414-447, onlyAdmin) hashes (this, token, amount, user, nonce) and throws unless ecrecover returns the named user. allowFuturesContractForUser and allowFuturesContractForUserByFuturesContract (389-410) do the same for a futures permission. trade (530+) recovers the maker and taker order signatures and must match each named party; cancelOrder (781+) also requires the user's signature. Direct counterparts: withdraw (365) lets msg.sender take its available balance (no inactivity check in this version), and userAllowFuturesContract (381) grants the futures permission from msg.sender. No direct trade or cancel exists. Owner 0x9544...6381 has no code and nonce 921 at the block, so the operator side is live; the contract is dormant (no calls in 90 days, last recoveries 2020). Pattern (reader, after the refuter): PQ-16, not PQ-19: trade and cancelOrder move or release the user's own orders and balance only on the user's own signature, with no direct counterpart (patterns.md, PQ-16 detection); the signed withdraw and futures permission keep direct counterparts. Withdraw is capped at balance minus reserve, and only a futures contract releases a reserve. Impact (lead's ruling on #874): funds-locked, because the only ETH exit without a signature is withdraw's 2,300-gas send (line 374) and every other path needs the user's signature (AGENTS.md).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: own-signature-only exit: withdraw (line 365) releases the available balance to the caller with no signature, so funds stay reachable.
- Ruled out: ERC-1271 path: none; every check compares ecrecover with an address (lines 393, 403, 427, 580, 587, 818, 822).
- Ruled out: retired for good: the owner account has no code and can still act (owner() call, nonce).

### Questions

- Withdraw covers only the balance not reserved by the futures contract 0xb561239d96ba2283bab9aabc3401828c05bdc753; whether that contract releases reserves without a signature was not checked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3673: moved to fixed/ under the owner's 2,300-gas ruling (#3455): the holder sends its own exit.
