---
id: itticket-6b31a2ef-rotate-signer-before-migrating
format: 2
title: ITTK vouchers stop redeeming once their key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only once a voucher key's account takes real code; the admin can reissue it under a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b31a2ef5986d283332e4a3a608adb3c09ffdd13'
  name: ITTicket
  label: 'ImperialThrone Ticket: ITTK Token'
  code: verified
  code_url: https://etherscan.io/address/0x6b31a2ef5986d283332e4a3a608adb3c09ffdd13#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe8478559f5c775bc1d25e636186d90faac5fdbd4'
value:
  usd: 1534
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Issue any unredeemed voucher again under a new id and key with addTicketHash before moving its key's account
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6b31a2ef5986d283332e4a3a608adb3c09ffdd13'
  file: ITTicket.sol
  line: 1277
  has: require(ecrecover(keccak256(abi.encodePacked(owner)), v, r, s) == hashInfo.key);
  says: the signature over the redeemer's address must recover to the voucher's stored key
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x6b31a2ef5986d283332e4a3a608adb3c09ffdd13'
  file: ITTicket.sol
  line: 1282
  has: _mint(owner, _curTicketId);
  says: a valid voucher mints the next ticket to the redeemer
  for:
  - evidence-1
  - what
- id: exchange
  source: '0x6b31a2ef5986d283332e4a3a608adb3c09ffdd13'
  file: ITTicket.sol
  line: 1296
  has: _addOwnerTicket(channelId, msg.sender, id, v, r, s);
  says: exchangeOwnerTicket redeems for the caller
  for:
  - evidence-1
  - what
- id: once
  source: '0x6b31a2ef5986d283332e4a3a608adb3c09ffdd13'
  file: ITTicket.sol
  line: 1221
  has: require(hashInfo.ticketType == TICKET_TYPE.TICKET_TYPE_NULL);
  says: a voucher id's key is set once and cannot be replaced
  for:
  - action
  - justification
- id: add
  source: '0x6b31a2ef5986d283332e4a3a608adb3c09ffdd13'
  file: ITTicket.sol
  line: 1242
  has: function addTicketHash(uint256 id, address key, TICKET_TYPE ticketType) external onlyAdmin
  says: an admin stores a new voucher id with its key
  for:
  - action
  - justification
- id: admin
  call: '0x6b31a2ef5986d283332e4a3a608adb3c09ffdd13'
  fn: isAdmin(address)(bool)
  args:
  - '0xe8478559f5c775bc1d25e636186d90faac5fdbd4'
  is: 'true'
  says: the owner account is an admin at the block
  for:
  - action
  - justification
- id: admin-eoa
  code: '0xe8478559f5c775bc1d25e636186d90faac5fdbd4'
  is: empty
  says: the admin is an account without code, so it can act
  for:
  - justification
- id: unpaused
  call: '0x6b31a2ef5986d283332e4a3a608adb3c09ffdd13'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - justification
- id: withdraw-owner
  source: '0x6b31a2ef5986d283332e4a3a608adb3c09ffdd13'
  file: ITTicket.sol
  line: 1342
  has: function withdrawETH(uint256 count) external onlyOwner
  says: only the owner can withdraw the contract's ETH
  for:
  - whose
- id: owner
  call: '0x6b31a2ef5986d283332e4a3a608adb3c09ffdd13'
  fn: owner()(address)
  is: '0xe8478559f5c775bc1d25e636186d90faac5fdbd4'
  says: the owner at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6b31a2ef, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the 0.85 ETH held is the owner''s sale proceeds (withdrawETH is onlyOwner), which the
    vouchers never touch; the card should say so instead of ''whose funds not established''; key-state: the stored
    voucher keys and any unredeemed vouchers could not be listed (log range limit); the card should keep that open
    as a question (the card was edited after this answer)'
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ITTK ticket contract (verified): it mints a ticket to a caller who shows a voucher, an ECDSA
    signature of the caller''s address by the key the admin stored for that voucher. No ERC-1271 path. A voucher''s
    key cannot be replaced (line 1221); the admin, an account without code, can reissue the voucher under a new
    id and key. Re-rated LOW -> INFORMATIONAL PQ-17. Candidate: whether any vouchers are unredeemed (needs AddTicketHash
    logs, beyond the gateway''s log range). Reader correction from the refuter: whose operator, since the 0.85 ETH
    held is the owner''s ticket-sale proceeds (withdrawETH onlyOwner).'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: exchangeOwnerTicket requires ecrecover == stored voucher key (ITTicket.sol:1277), set once (1221), admin can reissue via addTicketHash: PQ-17 per lead's ruling"
  claims: "3ce735bfdddc6c48925d62fcf240526058fc0b04b0264ae2f3c52078f1f8b3ce"
related: []
---

## What happens

The ITTK ticket contract mints a ticket to a caller who shows a voucher: an ECDSA signature of the caller's address by the key the admin stored for that voucher. If that key's account takes real code, the voucher no longer redeems; an EIP-7702 delegation keeps working.

## Evidence

- [exchangeOwnerTicket](https://etherscan.io/address/0x6b31a2ef5986d283332e4a3a608adb3c09ffdd13#code) mints only when the recovered address equals the voucher's stored key.

## Reviewer notes

### Mechanism

exchangeOwnerTicket (line 1293) calls _addOwnerTicket with msg.sender as owner; it requires ecrecover(keccak256(owner), v, r, s) to equal _ticketHashMap[id].key (line 1277), then mints the next ticket to the caller and marks the voucher used. The key of a voucher id is set once by an admin through addTicketHash or addTicketHashList; _addTicketHash refuses an id that already has a type (line 1221), so a voucher's key cannot be replaced, but an admin can store a new id with a new key. The owner at the block is an account without code that is an admin. The contract is not paused. Reader correction from the refuter: whose is operator, since the 0.85 ETH held is the owner's ticket-sale proceeds (withdrawETH is onlyOwner) and no voucher touches it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a code-size branch for a key with code: the only checks are the two ecrecover comparisons (lines 1257 and 1277).
- Ruled out: a gas budget fixed in code: ecrecover is called as a plain Solidity builtin, which forwards all gas.
- Ruled out: the 0.85 ETH held: it is ticket sale money that the owner withdraws with a 2,300-gas transfer (lines 1342-1345); the owner has no code at the block and can hand ownership to another account, so it is not tied to a voucher key.
- Ruled out: verifyOwnerTicket (line 1257) is a view that changes nothing.

### Questions

- Are any vouchers stored but not yet redeemed, and who holds their keys? This needs the contract's AddTicketHash and ExchangeOwnerTicket logs, which the gateway's log-range limit did not allow.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
