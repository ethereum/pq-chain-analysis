---
id: exchange-1b73aea1-entry-by-own-signature-only
format: 2
title: Futures orders stall if a trader's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The admin sends futuresTrade and checks maker and taker signatures; a trader with real code cannot
  vouch there.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b73aea1875a0d603fd06cbc41f06d1eb2f9e3ce'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0x1b73aea1875a0d603fd06cbc41f06d1eb2f9e3ce#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Tell traders to close futures positions before moving accounts to code, or accept ERC-1271 in futuresTrade.
evidence_level: source
checks:
- id: ft-admin
  source: '0x1b73aea1875a0d603fd06cbc41f06d1eb2f9e3ce'
  file: Exchange.sol
  line: 482
  has: ) onlyAdmin returns (uint filledTakerTokenAmount)
  says: futuresTrade has the onlyAdmin modifier
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: only-admin
  source: '0x1b73aea1875a0d603fd06cbc41f06d1eb2f9e3ce'
  file: Exchange.sol
  line: 325
  has: if (msg.sender != owner && !admins[msg.sender]) throw;
  says: onlyAdmin admits the owner or an admin, not the trader
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ft-sig-maker
  source: '0x1b73aea1875a0d603fd06cbc41f06d1eb2f9e3ce'
  file: Exchange.sol
  line: 556
  has: v[0], rs[0], rs[1]) != t.maker)
  says: futuresTrade recovers the maker and requires the recovered address to equal t.maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ft-sig-taker
  source: '0x1b73aea1875a0d603fd06cbc41f06d1eb2f9e3ce'
  file: Exchange.sol
  line: 563
  has: v[1], rs[2], rs[3]) != t.taker)
  says: futuresTrade recovers the taker and requires the recovered address to equal t.taker
  for:
  - evidence-1
  - justification
  - what
- id: addmargin
  source: '0x1b73aea1875a0d603fd06cbc41f06d1eb2f9e3ce'
  file: Exchange.sol
  line: 1613
  has: function addMargin (bytes32 futuresContractHash, address user, bool side, uint8 vs, bytes32 r, bytes32 s,
    uint64 marginToAdd, uint256 operationFee)
  says: addMargin has no caller modifier
  for:
  - notes
- id: addmargin-sig
  source: '0x1b73aea1875a0d603fd06cbc41f06d1eb2f9e3ce'
  file: Exchange.sol
  line: 1627
  has: vs, r, s) != user) revert();
  says: addMargin requires the recovered address to equal the named user
  for:
  - notes
- id: no-1271
  bytecode: '0x1b73aea1875a0d603fd06cbc41f06d1eb2f9e3ce'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x1b73aea1875a0d603fd06cbc41f06d1eb2f9e3ce'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers a 7702 delegation
  for:
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1b73aea1, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-21 INFORMATIONAL migration notice, unfixed third-party. futuresTrade (Exchange.sol 482
    onlyAdmin, 556/563 ecrecover maker and taker) is sent by the owner or an admin, so a trader whose account takes
    real code cannot vouch; addMargin (1613) has no modifier and can be sent by the user, so it is not the unfixed
    path. No ERC-1271 selector in the runtime code. Author and refuter agree; no reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "5635b7b5a437c3d34cacb89d852605365049a5f4b7e3fcfab10cff6088eca290"
related: []
---

## What happens

Exchange's futuresTrade matches maker and taker orders after checking each ECDSA signature with ecrecover. Only the owner or an admin can call futuresTrade, so a trader whose account takes real code cannot vouch and its orders stop matching. An EIP-7702 delegation still works.

## Evidence

- [futuresTrade](https://etherscan.io/address/0x1b73aea1875a0d603fd06cbc41f06d1eb2f9e3ce#code) is onlyAdmin and compares the recovered maker and taker with the order's named maker and taker.
- [onlyAdmin](https://etherscan.io/address/0x1b73aea1875a0d603fd06cbc41f06d1eb2f9e3ce#code) admits the owner or an admin, so the trader does not send the transaction.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

futuresTrade (Exchange.sol 475-567) has the onlyAdmin modifier (482; modifier 324-327 admits owner or admins[msg.sender]). It builds makerOrderHash and takerOrderHash from tradeAddresses and tradeValues (517-518), recovers the maker with ecrecover (556) and the taker (563), and returns 0 on a mismatch. The owner or an admin sends the transaction, so a maker or taker whose account has real code cannot run its code first to vouch. addMargin (1613-1642) has no caller modifier and checks the named user's signature (1627), so the user can send it directly and vouch; the finding is futuresTrade. Neither ERC-1271 selector is in the runtime code. Under EIP-8151 ecrecover returns nothing for an account with real code (an EIP-7702 delegation still recovers), so the comparison fails and the futures order cannot match.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy).
- Ruled out: A direct path for futuresTrade: the function is onlyAdmin; no other function matches futures orders.
- Ruled out: addMargin: it has no caller modifier (addmargin), so the user can send it and vouch; it is not the finding's path.
- Ruled out: Re-checked signature (PQ-15): the signature is checked in the same call that matches the orders.
- Ruled out: Unused implementation: verified source at the address in use, not a proxy (EIP-1967 slots empty, no delegatecall).
- Ruled out: Fixed gas (PQ-14): ecrecover is the builtin, forwarding all gas.
- Ruled out: Dormant or closed: futuresTrade has no pause; its checks are the contract's futures state and the signatures.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
