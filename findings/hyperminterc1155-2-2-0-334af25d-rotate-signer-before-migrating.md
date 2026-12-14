---
id: hyperminterc1155-2-2-0-334af25d-rotate-signer-before-migrating
format: 2
title: Signed buys and transfers stop if the authorisation key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the authorisation key's account moves to real code; the manager can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x334af25dbd2cd6b1bc99dda88f77a46e6091e957'
  name: HyperMintERC1155_2_2_0
  code: verified
  code_url: https://etherscan.io/address/0x334af25dbd2cd6b1bc99dda88f77a46e6091e957#code
  copies: 3
  family: a1d4bd36ff406fcd935229754e8d6e8e
  upgradeable: 'no'
  admin: '0x8fb9f0baefa3265167918af66142bbcd7ffa8099'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the authorisation address with setAddresses before the account behind it moves to real code.
evidence_level: source
checks:
- id: rec-buy
  source: '0x334af25dbd2cd6b1bc99dda88f77a46e6091e957'
  file: src/contracts/HyperMintERC1155_2_2_0.sol
  line: 270
  has: ECDSA.recover(message, _signature) != addresses.authorisationAddress
  says: buyAuthorised reverts unless ECDSA recovers the stored authorisation address
  for:
  - evidence-1
  - justification
  - what
- id: rec-transfer
  source: '0x334af25dbd2cd6b1bc99dda88f77a46e6091e957'
  file: src/contracts/HyperMintERC1155_2_2_0.sol
  line: 406
  has: ECDSA.recover(message, _signature) != addresses.authorisationAddress
  says: transferAuthorised reverts unless ECDSA recovers the stored authorisation address
  for:
  - evidence-1
  - justification
  - what
- id: buyer
  source: '0x334af25dbd2cd6b1bc99dda88f77a46e6091e957'
  file: src/contracts/HyperMintERC1155_2_2_0.sol
  lines:
  - 245
  - 259
  has: msg.sender,
  says: the signed buy is made by the buyer, who pays and receives the tokens
  for:
  - whose
- id: authkey
  storage: '0x334af25dbd2cd6b1bc99dda88f77a46e6091e957'
  slot: 17
  is: '0x02baf04f2a14f9ab1b5218b896888b501a165fd4'
  says: the stored authorisation address at the block
  for:
  - action
  - evidence-1
  - what
- id: setaddr
  source: '0x334af25dbd2cd6b1bc99dda88f77a46e6091e957'
  file: src/contracts/HyperMintERC1155_2_2_0.sol
  lines:
  - 150
  - 163
  has: addresses = _addresses;
  says: setAddresses, callable by the contract manager, replaces the stored addresses, the authorisation address
    included
  for:
  - action
  - evidence-2
  - justification
- id: setdates
  source: '0x334af25dbd2cd6b1bc99dda88f77a46e6091e957'
  file: src/contracts/HyperMintERC1155_2_2_0.sol
  lines:
  - 129
  - 135
  has: generalConfig.saleCloseDate = _saleClosed;
  says: the contract manager can reset the sale dates
  for:
  - evidence-2
  - what
- id: manager
  call: '0x334af25dbd2cd6b1bc99dda88f77a46e6091e957'
  fn: contractManager()(address)
  is: '0xb4a8955a0e3e447f6e223db7d03a911e25280d6c'
  says: the contract manager at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: managernonce
  nonce: '0xb4a8955a0e3e447f6e223db7d03a911e25280d6c'
  min: 2238
  says: the manager is a key that has sent at least 2,238 transactions
  for:
  - evidence-2
- id: closedate
  storage: '0x334af25dbd2cd6b1bc99dda88f77a46e6091e957'
  slot: 11
  is: '0x000000000000000000000000000000000000000000000000000000006853b570'
  says: saleCloseDate is 1750316400, 2025-06-19, before the block
  for:
  - what
- id: closed
  source: '0x334af25dbd2cd6b1bc99dda88f77a46e6091e957'
  file: src/contracts/HyperMintERC1155_2_2_0.sol
  lines:
  - 290
  - 292
  has: revert SaleClosed();
  says: buys revert once the sale close date has passed
  for:
  - what
- id: name
  call: '0x334af25dbd2cd6b1bc99dda88f77a46e6091e957'
  fn: name()(string)
  is: PUMA Digital Wearables
  says: the collection's on-chain name
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-334af25d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HypermintERC1155 2.2.0: buyAuthorised and transferAuthorised revert unless ECDSA recovers the
    stored authorisation key (slot 17, no code); the manager, a live account, replaces it with setAddresses and
    can reopen the closed sale with setDates. Public transfers are open. PQ-17 migration notice, INFORMATIONAL (was
    LOW). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; one stored key a live party replaces, a PQ-17 INFORMATIONAL notice"
  claims: "1ad06f6163384ac4889d8dfec8cedb17b0fb41f0218a2fac9fdd9ed598343153"
related: []
---

## What happens

The PUMA Digital Wearables collection accepts signed buys and signed transfers only when ECDSA recovers its stored authorisation address. If that account takes real code, both are refused; an EIP-7702 delegation keeps working. The sale closed in June 2025; the manager can reopen it.

## Evidence

- [buyAuthorised and transferAuthorised](https://etherscan.io/address/0x334af25dbd2cd6b1bc99dda88f77a46e6091e957#code) revert unless ECDSA recovers the stored authorisation address.
- The [contract manager](https://etherscan.io/address/0xb4a8955a0e3e447f6e223db7d03a911e25280d6c) can replace that address with setAddresses and reopen the sale with setDates.

## Reviewer notes

### Mechanism

buyAuthorised (lines 245-274) hashes the contract, the buyer (msg.sender), amount, total price, cap, expiry and id, recovers the signer with OpenZeppelin ECDSA.recover and reverts NotAuthorised unless it equals addresses.authorisationAddress (storage slot 17, 0x02baf04f...5fd4); it then calls _buy, which reverts SaleClosed once saleCloseDate (slot 11, 1750316400, 2025-06-19) has passed (lines 290-293). transferAuthorised (lines 381-410) does the same check on a transfer message, then calls ERC1155.safeTransferFrom, which still requires the caller to be the holder or approved; the signature only lets the transfer pass the allowPublicTransfer gate. setAddresses (lines 150-164, onlyContractManager) replaces the whole Addresses struct, the authorisation address included (only the recovery address is fixed). setDates (lines 129-135) resets the sale dates. The contract manager at the block is the EOA 0xb4a8...0d6c (nonce 2,238); the recovery address 0x4b26...41f4 can also take the manager role with recoverContract.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an authorisation key with code: both functions compare the ECDSA result only (lines 269-271, 405-407).
- Ruled out: a break with nobody migrating: ECDSA.recover calls the precompile with all gas, no fixed amount; the dossier lists no replays for this code.
- Ruled out: key state: the authorisation address has no code and nonce 0 at the block; it is the one address the public table shows recovered here (1,325 times up to block 20,402,279).
- Ruled out: path closed for good: the sale is closed by date, but the live manager can reopen it with setDates, and transferAuthorised is open now.
- Ruled out: direct path: holders can transfer directly with safeTransferFrom while allowPublicTransfer is on (slot 9 = 0x010101), so a refused signed transfer loses nothing today; buy() is closed by the same date as buyAuthorised.
- Ruled out: copies: two other addresses run this code; their state was not read for this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
