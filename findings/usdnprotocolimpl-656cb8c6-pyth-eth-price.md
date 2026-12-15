---
id: usdnprotocolimpl-656cb8c6-pyth-eth-price
format: 2
title: USDN prices deposits, positions and liquidations off a forgeable Pyth feed
status: confirmed
severity: MEDIUM
justification: A forged ETH price sets USDN's deposit, position and liquidation prices; the admin Safe can install another middleware.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x656cb8c6d154aad29d8771384089be5b5141f01a"
  name: UsdnProtocolImpl
  project: smardex
  label:
  code: verified
  code_url: https://etherscan.io/address/0x656cb8c6d154aad29d8771384089be5b5141f01a#code
  proxy_of: "0x271df5517a4daacb7cab988aa64d23debda4c498"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1e3e1128f6bc2264a19d7a065982696d356879c5"
value:
  usd: 860665
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Install an oracle middleware that checks a post-quantum signature, through the protocol's admin, before the Pyth keys can be derived.
evidence_level: source
checks:
- id: middleware
  call: "0x656cb8c6d154aad29d8771384089be5b5141f01a"
  fn: getOracleMiddleware()(address)
  is: "0xC1459fcFe23d5db9Ddb04935ab7a426Bd398EAb0"
  says: the protocol reads prices from the WstETH oracle middleware
  for:
  - what
  - evidence-2
- id: protocol-read
  source: "0x271df5517a4daacb7cab988aa64d23debda4c498"
  file: src/UsdnProtocol/libraries/UsdnProtocolUtilsLibrary.sol
  line: 135
  has: 'price_ = s._oracleMiddleware.parseAndValidatePrice{ value: validationCost }('
  says: each action's price comes from the middleware
  for:
  - what
  - evidence-2
  - justification
- id: pyth-call
  source: "0xc1459fcfe23d5db9ddb04935ab7a426bd398eab0"
  file: src/OracleMiddleware/oracles/PythOracle.sol
  line: 84
  has: 'priceFeeds = _pyth.parsePriceFeedUpdates{ value: pythFee }('
  says: the middleware verifies the caller's Pyth update with Pyth
  for:
  - what
  - evidence-1
  - justification
- id: pyth-address
  call: "0xc1459fcfe23d5db9ddb04935ab7a426bd398eab0"
  fn: getPyth()(address)
  is: "0x4305FB66699C3B2702D4d05CF36551390A4c69C6"
  says: the middleware reads the Pyth contract at 0x4305fb66
  for:
  - what
  - evidence-1
- id: pyth-feed
  call: "0xc1459fcfe23d5db9ddb04935ab7a426bd398eab0"
  fn: getPythFeedId()(bytes32)
  is: "0xff61491a931112ddf1bd8147cd1b641375f79f5825126d665480874634fd0ace"
  says: the middleware reads Pyth feed 0xff6149
  for:
  - what
- id: eth-feed
  source: "0xc1459fcfe23d5db9ddb04935ab7a426bd398eab0"
  file: src/OracleMiddleware/WstEthOracleMiddleware.sol
  line: 19
  has: '@param pythPriceID The ID of the ETH Pyth price feed.'
  says: the middleware's own comment names its Pyth feed the ETH price feed
  for:
  - what
- id: low-latency
  call: "0xc1459fcfe23d5db9ddb04935ab7a426bd398eab0"
  fn: getLowLatencyDelay()(uint16)
  is: '1200'
  says: Pyth prices serve actions for 20 minutes before the Chainlink round is used
  for:
  - what
  - notes
- id: setter
  source: "0xd4e615ab327324e9f2bb492c42d47ee8213959c0"
  file: src/UsdnProtocol/UsdnProtocolFallback.sol
  lines:
  - 483
  - 485
  has: function setOracleMiddleware(IBaseOracleMiddleware newOracleMiddleware)
  says: the SET_EXTERNAL_ROLE holder replaces the middleware
  for:
  - action
  - justification
  - evidence-3
- id: role
  call: "0x656cb8c6d154aad29d8771384089be5b5141f01a"
  fn: hasRole(bytes32,address)(bool)
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - "0x1e3e1128f6bc2264a19d7a065982696d356879c5"
  is: 'true'
  says: the admin 0x1e3e1128 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
- id: admin-safe
  code: "0x1e3e1128f6bc2264a19d7a065982696d356879c5"
  is: contract
  says: the admin is a contract, a Safe
  for:
  - action
  - notes
- id: deposit
  source: "0x271df5517a4daacb7cab988aa64d23debda4c498"
  file: src/UsdnProtocol/libraries/UsdnProtocolVaultLibrary.sol
  lines:
  - 113
  - 113
  has: function initiateDeposit(
  says: users deposit into the vault whose assets this contract holds
  for:
  - whose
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
  source: "0x271df5517a4daacb7cab988aa64d23debda4c498"
  file: src/interfaces/UsdnProtocol/IUsdnProtocolLong.sol
  line: 4
  has: '@smardex-solidity-libraries-1/HugeUint.sol'
  says: the verified source imports Smardex's own Solidity library
  for:
  - project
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
sources:
- who: skylenet:T-01a27852-1b27-7258-bd6b-48687906d27c
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every action's price is the caller's Pyth update (OracleMiddleware.sol 72-116, PythOracle.sol 84); Pyth's receiver takes 3 of 5 ecrecover'd guardians; setOracleMiddleware (Fallback 483) fixes it"
  claims: "7bdd96cfce3966ba53ef1774ceb78716725553ef182be4d544958754293462e7"
related: []
---

## What happens

USDN prices deposits, withdrawals, positions and liquidations off the ETH price its oracle middleware reads from a Pyth update the caller supplies. Pyth accepts an update 3 of its 5 guardian ECDSA keys sign; a forged update sets the price for every action inside the 20-minute low-latency window.

## Evidence

- [OracleMiddleware](https://etherscan.io/address/0xC1459fcFe23d5db9Ddb04935ab7a426Bd398EAb0#code) reads the ETH price with Pyth's parsePriceFeedUpdates.
- [UsdnProtocolUtilsLibrary](https://etherscan.io/address/0x271df5517a4daacb7cab988aa64d23debda4c498#code) sends every action's price through that middleware.
- [UsdnProtocolFallback](https://etherscan.io/address/0xd4e615ab327324e9f2bb492c42d47ee8213959c0#code) lets the SET_EXTERNAL_ROLE holder replace the middleware.

## Reviewer notes

### Mechanism

UsdnProtocolUtilsLibrary calls s._oracleMiddleware.parseAndValidatePrice with the caller's price data (line 135). The middleware is WstEthOracleMiddleware 0xC1459fcf; its OracleMiddleware.parseAndValidatePrice picks _getLowLatencyPrice for every action inside _lowLatencyDelay (1,200 s) and the Chainlink round after it. _getLowLatencyPrice calls _getPythPrice, which calls _pyth.parsePriceFeedUpdates (or parsePriceFeedUpdatesUnique) on the Pyth contract 0x4305fb66 with the caller's update data (PythOracle.sol 84, 93). Pyth verifies the update with its Wormhole receiver, whose guardian signatures are ECDSA. WstEthOracleMiddleware then multiplies the ETH price by stEthPerToken. The protocol's fallback lets the SET_EXTERNAL_ROLE holder call setOracleMiddleware (UsdnProtocolFallback.sol 483-488), checking only that the new middleware's low-latency delay covers the protocol's deadline; the DEFAULT_ADMIN_ROLE holder can grant that role.

### Checks

- getOracleMiddleware() at block 26,600,000: 0xC1459fcFe23d5db9Ddb04935ab7a426Bd398EAb0.
- The middleware's getPyth() is 0x4305fb66699c3b2702d4d05cf36551390a4c69c6; getPythFeedId() is Pyth's ETH/USD feed; getLowLatencyDelay() is 1,200 s; getValidationDelay() is 24 s.
- hasRole(DEFAULT_ADMIN_ROLE, 0x1e3e1128f6bc2264a19d7a065982696d356879c5) is true; 0x1e3e1128 is a Safe.
- Value at block 26,600,000: 0.00 ETH + 1 priced token = $860,665.
- Ruled out: a price path that does not use Pyth for the low-latency actions. The middleware's parseAndValidatePrice sends every action to _getLowLatencyPrice first; the Chainlink round serves only the validate actions after the delay.
- Ruled out: a middleware nobody can replace. setOracleMiddleware is gated on SET_EXTERNAL_ROLE, which the DEFAULT_ADMIN_ROLE holder can grant.
- The Pyth path is live at the block: the protocol's actions call the middleware, and the middleware's update calls reached Pyth in the same windows.
- Pyth's receiver (pyth-receiver), a proxy running the half-quorum receiver code (recv-impl, recv-half), checks updates against guardian set 1 (gs-index), five ECDSA keys with no expiry (gs-keys), and accepts a message signed by three of them (gs-quorum).
### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-15: written from the verified source, the middleware reads and the protocol's role state.
- 2026-12-15: second reading (casparschwa): Pyth's guardian set and quorum read at the block.
