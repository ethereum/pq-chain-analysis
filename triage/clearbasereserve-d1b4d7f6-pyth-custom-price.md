---
id: clearbasereserve-d1b4d7f6-pyth-custom-price
format: 2
title: Clear's reserve prices swaps off a Pyth update anyone can submit
status: candidate
severity: MEDIUM
justification: A forged Pyth price sets the rate Clear's reserve pays; its access manager can point the oracle elsewhere.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xd1b4d7f6f651c13b687a22fc97b718aad3a0e41d"
  name: ClearBaseReserve
  project: clear
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd1b4d7f6f651c13b687a22fc97b718aad3a0e41d#code
  proxy_of: "0xfd47c21108764efc29c9a19b5da911c04235090c"
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 126224
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Point the reserve's custom prices at a post-quantum verifier, through the oracle's access manager, before the Pyth keys can be derived.
evidence_level: source
checks:
- id: clone
  bytecode: "0xd1b4d7f6f651c13b687a22fc97b718aad3a0e41d"
  has: 363d3d373d3d3d363d73
  says: the reserve is an EIP-1167 clone whose implementation is fixed in its code
  for:
  - upgradeable
  - notes
- id: adapter-write
  source: "0x39b548e590ec3b6333a200fa715f9eab04f76858"
  file: project/contracts/oracle/PythOracleAdapter.sol
  lines:
  - 236
  - 254
  has: oracle.updateCustomOraclePrice(asset, price, p.publishTime);
  says: a permissionless adapter verifies a Pyth update and writes its price into the oracle
  for:
  - what
  - evidence-1
  - justification
- id: adapter-pyth
  call: "0x39b548e590ec3b6333a200fa715f9eab04f76858"
  fn: pyth()(address)
  is: "0x4305FB66699C3B2702D4d05CF36551390A4c69C6"
  says: the adapter reads prices from the Pyth contract
  for:
  - what
  - evidence-1
- id: adapter-oracle
  call: "0x39b548e590ec3b6333a200fa715f9eab04f76858"
  fn: oracle()(address)
  is: "0x323F9737f4A2763FA419bD679ce0D7a2bc322a30"
  says: the adapter writes into ClearOracle at 0x323f9737
  for:
  - what
  - evidence-1
- id: oracle-store
  source: "0x58f91407cd96ff4f2470e537a98628073b7938d1"
  file: project/contracts/oracle/ClearOracle.sol
  lines:
  - 296
  - 300
  has: oracle.price = _price;
  says: the oracle stores the custom price and its publish time
  for:
  - what
  - evidence-2
- id: oracle-price
  call: "0x323f9737f4a2763fa419bd679ce0d7a2bc322a30"
  fn: getPriceAndRedemptionPrice(address)(uint256,uint256)
  args:
  - "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  is:
  - 99985740
  - 100000000
  says: at the block the oracle serves USDC a market price of $0.99986
  for:
  - what
  - evidence-2
  - justification
- id: reserve-read
  source: "0xfd47c21108764efc29c9a19b5da911c04235090c"
  file: project/contracts/reserve/ClearBaseReserve.sol
  lines:
  - 1241
  - 1244
  has: (price, redemption) = factory.oracle().getPriceAndRedemptionPrice(asset);
  says: the reserve prices assets from the protocol oracle
  for:
  - what
  - evidence-3
  - justification
- id: reserve-swap
  source: "0xfd47c21108764efc29c9a19b5da911c04235090c"
  file: project/contracts/reserve/ClearBaseReserve.sol
  line: 654
  has: (uint256 priceIn, uint256 redemptionIn) = _oracleRates(tokenIn);
  says: the swap path reads the oracle price of the token it takes
  for:
  - what
  - evidence-3
- id: authority
  call: "0x323f9737f4a2763fa419bd679ce0d7a2bc322a30"
  fn: authority()(address)
  is: "0x5601D10AB86d2b119F169232Baab39b317dD498E"
  says: an access manager gates the oracle's configuration
  for:
  - action
  - justification
- id: configure
  source: "0x58f91407cd96ff4f2470e537a98628073b7938d1"
  file: project/contracts/oracle/ClearOracle.sol
  lines:
  - 192
  - 199
  has: function configureOracle(
  says: a restricted caller can configure an asset's oracle and source
  for:
  - action
  - notes
- id: guardian
  source: "0x8d289cdd60e7f73f352f42c8524a06ef1ad746f8"
  file: contracts/wormhole-receiver/ReceiverMessages.sol
  line: 267
  has: if (ecrecover(hash, v, r, s) != guardianSetKey) {
  says: Pyth's receiver checks each guardian signature with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: project
  source: "0x58f91407cd96ff4f2470e537a98628073b7938d1"
  file: project/contracts/oracle/ClearOracle.sol
  line: 34
  has: '@author Clear Protocol Team'
  says: the verified source names the Clear protocol team as its author
  for:
  - project
- id: deposit
  source: "0xfd47c21108764efc29c9a19b5da911c04235090c"
  file: project/contracts/reserve/ClearBaseReserve.sol
  line: 422
  has: function deposit(
  says: users deposit the assets the reserve holds
  for:
  - whose
- id: pyth-receiver
  call: "0x4305fb66699c3b2702d4d05cf36551390a4c69c6"
  fn: wormhole()(address)
  is: "0x3a2dd09b4739d905183d503d594c8fb3e3d41820"
  says: Pyth verifies updates with its own Wormhole receiver 0x3a2dd09b
  for:
  - what
  - notes
- id: gs-index
  call: "0x3a2dd09b4739d905183d503d594c8fb3e3d41820"
  fn: getCurrentGuardianSetIndex()(uint32)
  is: 1
  says: the receiver's current guardian set is set 1
  for:
  - what
  - notes
- id: gs-keys
  call: "0x3a2dd09b4739d905183d503d594c8fb3e3d41820"
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - 1
  is:
  - - "0x41534bb176e461a3fb30479400f210549ecce638"
    - "0x6502987b62f21cab7eb5ccd8f0173084b60d5b41"
    - "0x44a3e8f6a382412cf6bb90a3f8106e68977476c9"
    - "0x13edc776d3063549fdb0702af182edc905a539d4"
    - "0x3af088854bb768065f4929e5bbdfa4cbb04c9af9"
  - 0
  says: guardian set 1 holds five ECDSA keys and does not expire
  for:
  - what
  - notes
- id: gs-quorum
  source: "0x8d289cdd60e7f73f352f42c8524a06ef1ad746f8"
  file: contracts/wormhole-receiver/ReceiverImplementationHalf.sol
  line: 16
  has: return numGuardians / 2 + 1;
  says: the receiver needs half its guardians plus one, three of five
  for:
  - what
  - notes
- id: recv-impl
  storage: "0x3a2dd09b4739d905183d503d594c8fb3e3d41820"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000008d289cdd60e7f73f352f42c8524a06ef1ad746f8"
  says: the receiver is an EIP-1967 proxy running the code at 0x8d289cdd
  for:
  - what
  - notes
- id: recv-half
  source: "0x8d289cdd60e7f73f352f42c8524a06ef1ad746f8"
  file: contracts/wormhole-receiver/ReceiverImplementationHalf.sol
  line: 12
  has: contract ReceiverImplementationHalf is ReceiverImplementation {
  says: that code is the receiver variant whose quorum is half the guardians plus one
  for:
  - what
  - notes
- id: reserve-factory
  call: "0xd1b4d7f6f651c13b687a22fc97b718aad3a0e41d"
  fn: factory()(address)
  is: "0x2b2a51bbf9d3794490b9edda1b2b46d5aefd0a95"
  says: the reserve's factory is 0x2b2a51bb
  for:
  - what
  - notes
- id: factory-oracle
  call: "0x2b2a51bbf9d3794490b9edda1b2b46d5aefd0a95"
  fn: oracle()(address)
  is: "0x323f9737f4a2763fa419bd679ce0d7a2bc322a30"
  says: that factory's oracle is ClearOracle 0x323f9737, the one the adapter writes
  for:
  - what
  - notes
sources:
- who: skylenet:T-01a27852-1b27-7258-bd6b-48687906d27c
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Clear's base reserve prices its swaps and IOU redemptions from ClearOracle. An adapter any caller can use is built to write those prices from a Pyth update that 3 of Pyth's 5 guardian ECDSA keys sign; a forged update would set the rate the reserve pays.

## Evidence

- [PythOracleAdapter](https://etherscan.io/address/0x39b548E590eC3B6333a200fa715F9eAb04F76858#code) takes a Pyth update from anyone and passes its price to ClearOracle.
- [ClearOracle](https://etherscan.io/address/0x323F9737f4A2763FA419bD679ce0D7a2bc322a30#code) stores that price and serves it to the reserve.
- [ClearBaseReserve](https://etherscan.io/address/0xfd47C21108764efc29C9a19B5DA911c04235090C#code) prices its swaps from the oracle.

## Reviewer notes

### Mechanism

PythOracleAdapter.updatePrice is permissionless and payable (PythOracleAdapter.sol 236). It pays Pyth's fee, calls pyth.updatePriceFeeds, reads the verified price with pyth.getPriceNoOlderThan, checks the confidence ratio and that the feed advanced, and calls oracle.updateCustomOraclePrice (247-254). ClearOracle._updateCustomOraclePrice stores the price and publish time when the publish time is newer (ClearOracle.sol 280-300). ClearBaseReserve._oracleRates reads factory.oracle().getPriceAndRedemptionPrice(asset) (1241-1244) and the swap path prices tokenIn from it (654, 694, 707). The reserve's depeg route opens on the distance between that market price and the redemption price, so a forged market price changes what a swap pays. The adapter and oracle are `restricted` by the AccessManager at 0x5601D10A, which can configure another oracle or source for an asset.

### Checks

- The reserve at block 26,600,000 is a 45-byte EIP-1167 clone of 0xfd47c211; its code cannot be upgraded.
- ClearOracle at block 26,600,000 serves USDC a custom price of 99,985,740 (8 decimals) and a redemption price of 100,000,000; USDe gets 99,982,868 and 99,980,000.
- The adapter's oracle() is 0x323f9737; its pyth() is 0x4305fb66699c3b2702d4d05cf36551390a4c69c6.
- Value at block 26,600,000: 0.00 ETH + 2 priced tokens = $126,224.
- Ruled out: a price path that bypasses the custom oracle for USDC. getPriceAndRedemptionPrice returns the stored custom price, and the reserve reads it on every swap.
- Ruled out: a price source nobody can replace. configureOracle and updateCustomOraclePrice are restricted to the AccessManager's roles.
- The reserve reads ClearOracle 0x323f9737 through its factory (reserve-factory, factory-oracle), the same oracle the adapter writes (adapter-oracle).
- Pyth's receiver (pyth-receiver), a proxy running the half-quorum receiver code (recv-impl, recv-half), checks updates against guardian set 1 (gs-index), five ECDSA keys with no expiry (gs-keys), and accepts a message signed by three of them (gs-quorum).
### Questions

- Whether the AccessManager 0x5601D10A lets the adapter call updateCustomOraclePrice (restricted, ClearOracle.sol 312), and whether a price id is set for each asset: not read at the block.
- Whether the reserve is paused at the block (swap is whenNotPaused, ClearBaseReserve.sol 643): not read.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-15: written from the adapter, oracle and reserve source and the oracle's prices at the block.
- 2026-12-15: second reading (casparschwa): Pyth's guardian set and quorum read at the block.
- 2026-12-15: second reading (casparschwa): the adapter's role and the reserve's pause state left as questions; stays a candidate.
