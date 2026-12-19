---
id: dataexchange-d077c09a-rotate-signer-before-migrating
format: 2
title: Wibson data sales stall if a notary's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a notary's account takes real code; it can close its responses and the owner
  add a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd077c09a7e65c4cca490a776d5e395fb4fe7179a'
  name: DataExchange
  project: wibson
  code: verified
  code_url: https://etherscan.io/address/0xd077c09a7e65c4cca490a776d5e395fb4fe7179a#code
  copies: 1
  admin: '0x0183b6ffc017ac4f767e460886291d09229a848b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have each notary close its pending responses before its account takes real code, and register any new notary
  key with registerNotary.
evidence_level: source
checks:
- id: recover
  source: '0xd077c09a7e65c4cca490a776d5e395fb4fe7179a'
  file: DataExchange.sol
  lines:
  - 949
  - 950
  has: address recovered = ECRecovery.recover(prefixedHash, signature); return recovered == signer;
  says: isSignedBy recovers the signature with ECDSA and compares it with the expected signer, with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: verdict
  source: '0xd077c09a7e65c4cca490a776d5e395fb4fe7179a'
  file: DataExchange.sol
  lines:
  - 1391
  - 1401
  has: CryptoUtils.isNotaryVeredictValid(
  says: closeDataResponse requires the verdict signature of the notary stored for the seller
  for:
  - evidence-1
  - what
- id: closer
  source: '0xd077c09a7e65c4cca490a776d5e395fb4fe7179a'
  file: DataExchange.sol
  line: 1392
  has: require(msg.sender == buyer || msg.sender == notary);
  says: the buyer or the notary itself sends the verdict
  for:
  - action
  - evidence-1
  - justification
- id: allowed
  source: '0xd077c09a7e65c4cca490a776d5e395fb4fe7179a'
  file: DataExchange.sol
  line: 1266
  has: require(allowedNotaries.exist(notary));
  says: an order accepts only a notary on the allowed list
  for:
  - what
- id: register
  source: '0xd077c09a7e65c4cca490a776d5e395fb4fe7179a'
  file: DataExchange.sol
  lines:
  - 1141
  - 1149
  has: onlyOwner whenNotPaused validAddress(notary) returns (bool) { bool isNew = notaryInfo[notary].addr == address(0);
    require(allowedNotaries.insert(notary));
  says: the owner adds a notary to the allowed list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unregister
  source: '0xd077c09a7e65c4cca490a776d5e395fb4fe7179a'
  file: DataExchange.sol
  lines:
  - 1170
  - 1173
  has: require(allowedNotaries.remove(notary));
  says: the owner removes a notary from the allowed list
  for:
  - evidence-2
- id: owner
  call: '0xd077c09a7e65c4cca490a776d5e395fb4fe7179a'
  fn: owner()(address)
  is: '0x0183b6ffc017ac4f767e460886291d09229a848b'
  says: the owner that edits the notary list
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x0183b6ffc017ac4f767e460886291d09229a848b'
  is: contract
  bytes: 9021
  says: the owner is a contract
  for:
  - notes
- id: owners
  call: '0x0183b6ffc017ac4f767e460886291d09229a848b'
  fn: getOwners()(address[])
  is:
  - '0xaab734b89ebd547a25ba287391d9c7772420847e'
  - '0xeb50fb8646ce315a90487ea160a01eb07c2386e0'
  says: the owner contract lists two owners
  for:
  - notes
- id: required
  call: '0x0183b6ffc017ac4f767e460886291d09229a848b'
  fn: required()(uint256)
  is: 2
  says: the owner contract requires 2
  for:
  - notes
- id: owner1
  nonce: '0xaab734b89ebd547a25ba287391d9c7772420847e'
  is: 56
  says: the first owner key has sent 56 transactions
  for:
  - notes
- id: owner2
  nonce: '0xeb50fb8646ce315a90487ea160a01eb07c2386e0'
  is: 16
  says: the second owner key has sent 16 transactions
  for:
  - notes
- id: paused
  call: '0xd077c09a7e65c4cca490a776d5e395fb4fe7179a'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - evidence-2
- id: notaries
  call: '0xd077c09a7e65c4cca490a776d5e395fb4fe7179a'
  fn: getAllowedNotaries()(address[])
  is:
  - '0x60f36e8863d93440ec6c584567cbea3ce76d0232'
  - '0x18d8da1f3e24a7842500bf0faf460739bbe42951'
  says: two notaries are allowed
  for:
  - notes
- id: notary1
  code: '0x60f36e8863d93440ec6c584567cbea3ce76d0232'
  is: empty
  says: the first notary has no code
  for:
  - what
- id: notary2
  code: '0x18d8da1f3e24a7842500bf0faf460739bbe42951'
  is: empty
  says: the second notary has no code
  for:
  - what
- id: openorders
  storage: '0xd077c09a7e65c4cca490a776d5e395fb4fe7179a'
  slot: 2
  is: '0x51'
  says: the open-orders list (its address array, slot 2) holds 81 orders
  for:
  - notes
- id: wib
  call: '0x3f17dd476faf0a4855572f0b6ed5115d9bba22ad'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd077c09a7e65c4cca490a776d5e395fb4fe7179a'
  is: 393080590000000
  says: the contract holds 393,080.59 WIB (9 decimals)
  for:
  - evidence-2
- id: wibname
  call: '0x3f17dd476faf0a4855572f0b6ed5115d9bba22ad'
  fn: symbol()(string)
  is: WIB
  says: the token is WIB
  for:
  - evidence-2
- id: wibdec
  call: '0x3f17dd476faf0a4855572f0b6ed5115d9bba22ad'
  fn: decimals()(uint8)
  is: 9
  says: WIB has 9 decimals
  for:
  - notes
- id: token
  storage: '0xd077c09a7e65c4cca490a776d5e395fb4fe7179a'
  slot: 12
  is: '0x3f17dd476faf0a4855572f0b6ed5115d9bba22ad'
  says: the contract's token is WIB at 0x3f17…22ad
  for:
  - notes
- id: library
  bytecode: '0xd077c09a7e65c4cca490a776d5e395fb4fe7179a'
  has: 7348819464877341cb7e0bbd91e0c268016ae5e6ad
  says: the code calls the CryptoUtils library at 0x48819464…e6ad
  for:
  - notes
- id: nogas
  bytecode: '0x48819464877341cb7e0bbd91e0c268016ae5e6ad'
  has: 610bb8
  absent: true
  says: the library code pushes no 3,000-gas constant
  for:
  - notes
- id: refund
  source: '0xd077c09a7e65c4cca490a776d5e395fb4fe7179a'
  file: DataExchange.sol
  lines:
  - 1436
  - 1443
  has: require(token.transfer(buyer, remainingBudget));
  says: closing an order returns the buyer's audit budget
  for:
  - notes
- id: project
  source: '0xd077c09a7e65c4cca490a776d5e395fb4fe7179a'
  file: DataExchange.sol
  line: 1051
  has: '@author Wibson Development Team'
  says: the verified source names the Wibson team as its author
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d077c09a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: Wibson DataExchange. Payment to sellers or refund to buyers needs an ECDSA-signed notary
    verdict checked in the same call; no ERC-1271. Nothing breaks unless a notary moves to code: PQ-17 INFORMATIONAL.
    The notary can close its open responses first and the owner (2-of-2 multisig, live keys) can register a new
    notary. Refuter agrees; no corrections.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "b6d67775edaa1c5825315925b1d0fb050b371d126d6e96d3feb0825ad629827c"
related: []
---

## What happens

Wibson's data exchange sends a buyer's payment to the seller, or back to the buyer, on a verdict the notary signs with ECDSA; the owner keeps the list of notaries. If a notary's account takes real code, its verdicts stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [closeDataResponse](https://etherscan.io/address/0xd077c09a7e65c4cca490a776d5e395fb4fe7179a#code) pays out only when the ECDSA signature matches the notary stored for that seller.
- The [owner](https://etherscan.io/address/0x0183b6ffc017ac4f767e460886291d09229a848b) adds and removes notaries; the contract is not paused and holds 393,080.59 WIB.

## Reviewer notes

### Mechanism

closeDataResponse (lines 1380-1420) reads the notary stored for the seller, lets the buyer or that notary call, and requires CryptoUtils.isNotaryVeredictValid, which hashes the order, seller and verdict, adds the eth_sign prefix and compares ECRecovery.recover with the notary (lines 942-951). It then pays the seller, the notary or the buyer from the buyer's escrow (payPlayers). The library runs at 0x48819464877341cb7e0bbd91e0c268016ae5e6ad, linked into this code. addNotaryToOrder (lines 1253-1292) also needs a notary signature and a notary on the allowed list, which the owner edits with registerNotary and unregisterNotary (onlyOwner, whenNotPaused). The notary of a response is fixed in its order; no function replaces it. At the block the contract is not paused, its owner is a 9,021-byte contract whose required() is 2 of two owners, the two allowed notaries have no code, and the open-orders list holds 81 orders.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a notary with code: isSignedBy has none (lines 942-951).
- Ruled out: a rated finding for a verdict the buyer holds: the notary can sign another verdict and send it itself (line 1392), so migrating takes back nothing it cannot take back today.
- Ruled out: a loss for a buyer holding a notary's acceptance signature: the buyer can close the order and get its audit budget back (lines 1430-1443).
- Ruled out: a fixed gas amount: the library code holds no 3,000-gas push (0x610bb8 absent).
- Ruled out: seller signatures (addDataResponseToOrder) are compared with the seller named in the call; a seller whose account takes real code can no longer sell here. That is a separate notice for sellers, not folded in here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
