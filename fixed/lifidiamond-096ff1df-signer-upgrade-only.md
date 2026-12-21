---
id: lifidiamond-096ff1df-signer-upgrade-only
format: 2
title: Diamond refuses Relay quotes once the Relay solver's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when the Relay solver's account moves to real code; the owner can cut in a facet with
  a new solver.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x096ff1df4fc0a271f3ce03428ce9cb22967a5fd4'
  name: LiFiDiamond
  code: verified
  code_url: https://etherscan.io/address/0x096ff1df4fc0a271f3ce03428ce9cb22967a5fd4#code
  copies: 1
  upgradeable: 'yes'
  admin: '0x773244204d74d038a211598352a2627521b1a619'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Agree with Relay on notice before its solver account takes real code, and cut in a RelayFacet built with
  a new solver address in time.
evidence_level: source
checks:
- id: route-start
  call: '0x096ff1df4fc0a271f3ce03428ce9cb22967a5fd4'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xae328590'
  is: '0xd213b4beea9f586a5fc85265c5bba6e202f41412'
  says: the diamond routes startBridgeTokensViaRelay to RelayFacet
  for:
  - what
  - whose
- id: route-swap
  call: '0x096ff1df4fc0a271f3ce03428ce9cb22967a5fd4'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x25d374e8'
  is: '0xd213b4beea9f586a5fc85265c5bba6e202f41412'
  says: the diamond routes swapAndStartBridgeTokensViaRelay to RelayFacet
  for:
  - what
- id: route-solver
  call: '0x096ff1df4fc0a271f3ce03428ce9cb22967a5fd4'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x81d82dd8'
  is: '0xd213b4beea9f586a5fc85265c5bba6e202f41412'
  says: the diamond routes relaySolver() to RelayFacet
  for:
  - notes
- id: route-ids
  call: '0x096ff1df4fc0a271f3ce03428ce9cb22967a5fd4'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xf21a2116'
  is: '0xd213b4beea9f586a5fc85265c5bba6e202f41412'
  says: the diamond routes consumedIds(bytes32) to RelayFacet
  for:
  - notes
- id: facets
  call: '0x096ff1df4fc0a271f3ce03428ce9cb22967a5fd4'
  fn: facetAddresses()(address[])
  is:
  - '0x9f2b1f53a0bafd450a5fc4ac0c988c0f29a1ac7d'
  - '0x826dfba3ce2564fb86f195c9da084c250884229c'
  - '0xd213b4beea9f586a5fc85265c5bba6e202f41412'
  - '0xd0d6804d5a916137e65efb2707f18b9dc106b9af'
  says: the diamond lists four facets at the block
  for:
  - notes
- id: loupe-doc
  source: '0x826dfba3ce2564fb86f195c9da084c250884229c'
  file: src/Facets/DiamondLoupeFacet.sol
  line: 8
  has: contract DiamondLoupeFacet is IDiamondLoupe, IERC165 {
  says: the second facet is DiamondLoupeFacet
  for:
  - notes
- id: dep-swap
  source: '0xd0d6804d5a916137e65efb2707f18b9dc106b9af'
  file: src/Facets/RelayDepositoryFacet.sol
  lines:
  - 79
  - 99
  has: function swapAndStartBridgeTokensViaRelayDepository(
  says: the depository swap route also carries no quote modifier
  for:
  - what
- id: route-dep
  call: '0x096ff1df4fc0a271f3ce03428ce9cb22967a5fd4'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x092e8fa4'
  is: '0xd0d6804d5a916137e65efb2707f18b9dc106b9af'
  says: the diamond routes startBridgeTokensViaRelayDepository to RelayDepositoryFacet
  for:
  - what
- id: dep-path
  source: '0xd0d6804d5a916137e65efb2707f18b9dc106b9af'
  file: src/Facets/RelayDepositoryFacet.sol
  lines:
  - 56
  - 73
  has: function startBridgeTokensViaRelayDepository(
  says: the depository route takes the deposit with no quote modifier
  for:
  - what
- id: route-dep-swap
  call: '0x096ff1df4fc0a271f3ce03428ce9cb22967a5fd4'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xa3443faa'
  is: '0xd0d6804d5a916137e65efb2707f18b9dc106b9af'
  says: the diamond routes swapAndStartBridgeTokensViaRelayDepository to RelayDepositoryFacet
  for:
  - what
- id: dep-no-solver
  bytecode: '0xd0d6804d5a916137e65efb2707f18b9dc106b9af'
  has: f70da97812cb96acdf810712aa562db8dfa3dbef
  absent: true
  says: RelayDepositoryFacet's code does not hold the solver address, so its route does not depend on the solver
    key
  for:
  - what
- id: dep-call
  source: '0xd0d6804d5a916137e65efb2707f18b9dc106b9af'
  file: src/Facets/RelayDepositoryFacet.sol
  lines:
  - 120
  - 140
  has: IRelayDepository(RELAY_DEPOSITORY).depositErc20(
  says: the depository route deposits into Relay's depository
  for:
  - what
- id: dep-addr
  call: '0xd0d6804d5a916137e65efb2707f18b9dc106b9af'
  fn: RELAY_DEPOSITORY()(address)
  is: '0x4cd00e387622c35bddb9b4c962c136462338bc31'
  says: the depository the facet deposits into
  for:
  - notes
- id: fallback
  source: '0x096ff1df4fc0a271f3ce03428ce9cb22967a5fd4'
  file: src/LiFiDiamond.sol
  line: 50
  has: let result := delegatecall(gas(), facet, 0, calldatasize(), 0, 0)
  says: facet code runs inside the diamond by delegatecall
  for:
  - what
- id: recover
  source: '0xd213b4beea9f586a5fc85265c5bba6e202f41412'
  file: src/Facets/RelayFacet.sol
  line: 95
  has: address signer = ECDSA.recover(message, _relayData.signature);
  says: the quote signer is recovered with Solady ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xd213b4beea9f586a5fc85265c5bba6e202f41412'
  file: src/Facets/RelayFacet.sol
  lines:
  - 96
  - 98
  has: if (signer != relaySolver) {
  says: the call reverts unless the recovered signer is relaySolver
  for:
  - evidence-1
  - justification
  - what
- id: solver-doc
  source: '0xd213b4beea9f586a5fc85265c5bba6e202f41412'
  file: src/Facets/RelayFacet.sol
  lines:
  - 77
  - 79
  has: // Verify that the bridging quote has been signed by the Relay solver
  says: the quote is signed by Relay's solver, through Relay's attestation API
  for:
  - action
  - what
- id: imm
  source: '0xd213b4beea9f586a5fc85265c5bba6e202f41412'
  file: src/Facets/RelayFacet.sol
  line: 32
  has: address public immutable relaySolver;
  says: relaySolver is an immutable of the facet
  for:
  - evidence-1
  - what
- id: ctor
  source: '0xd213b4beea9f586a5fc85265c5bba6e202f41412'
  file: src/Facets/RelayFacet.sol
  lines:
  - 106
  - 113
  has: relaySolver = _relaySolver;
  says: relaySolver is set once, in the constructor
  for:
  - action
- id: solver-imm
  bytecode: '0xd213b4beea9f586a5fc85265c5bba6e202f41412'
  has: 7f000000000000000000000000f70da97812cb96acdf810712aa562db8dfa3dbef
  says: the facet's code holds the solver address 0xf70da978 as an immutable
  for:
  - what
- id: solver
  call: '0x096ff1df4fc0a271f3ce03428ce9cb22967a5fd4'
  fn: relaySolver()(address)
  is: '0xf70da97812cb96acdf810712aa562db8dfa3dbef'
  says: through the diamond, relaySolver is 0xf70da978
  for:
  - notes
- id: solver-code
  code: '0xf70da97812cb96acdf810712aa562db8dfa3dbef'
  is: empty
  says: the solver account has no code at the block
  for:
  - justification
- id: all-gas
  source: '0xd213b4beea9f586a5fc85265c5bba6e202f41412'
  file: lib/solady/src/utils/ECDSA.sol
  line: 63
  has: gas(), // Amount of gas left for the transaction.
  says: the recovery forwards all remaining gas
  for:
  - notes
- id: cut-route
  call: '0x096ff1df4fc0a271f3ce03428ce9cb22967a5fd4'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x1f931c1c'
  is: '0x9f2b1f53a0bafd450a5fc4ac0c988c0f29a1ac7d'
  says: diamondCut is routed to DiamondCutFacet
  for:
  - action
  - admin
  - evidence-2
  - upgradeable
  - what
- id: cut-owner
  source: '0x9f2b1f53a0bafd450a5fc4ac0c988c0f29a1ac7d'
  file: src/Facets/DiamondCutFacet.sol
  lines:
  - 18
  - 25
  has: LibDiamond.enforceIsContractOwner();
  says: only the diamond's owner can cut facets in or out
  for:
  - action
  - admin
  - evidence-2
  - justification
  - upgradeable
  - what
- id: owner-field
  source: '0x096ff1df4fc0a271f3ce03428ce9cb22967a5fd4'
  file: src/Libraries/LibDiamond.sol
  lines:
  - 37
  - 50
  has: address contractOwner;
  says: the owner is the fifth field of the diamond storage struct
  for:
  - admin
- id: owner-slot
  storage: '0x096ff1df4fc0a271f3ce03428ce9cb22967a5fd4'
  slot: '0xc8fcad8db84d3cc18b4c41d551ea0ee66dd599cde068d998e57d5e09332c1320'
  is: '0x000000000000000000000000773244204d74d038a211598352a2627521b1a619'
  says: the diamond's owner (diamond storage position + 4) is 0x77324420
  for:
  - action
  - admin
  - evidence-2
  - justification
  - upgradeable
  - what
- id: dep-native
  source: '0xd0d6804d5a916137e65efb2707f18b9dc106b9af'
  file: src/Facets/RelayDepositoryFacet.sol
  lines:
  - 120
  - 127
  has: IRelayDepository(RELAY_DEPOSITORY).depositNative{
  says: native deposits go to Relay's depository too
  for:
  - notes
- id: dep-warn
  source: '0xd0d6804d5a916137e65efb2707f18b9dc106b9af'
  file: src/Facets/RelayDepositoryFacet.sol
  lines:
  - 115
  - 118
  has: 'WARNING: We cannot validate / guarantee that the off-chain-data associated with the provided'
  says: the depository route does not check the order terms on chain
  for:
  - notes
- id: sim-dep
  call: '0x096ff1df4fc0a271f3ce03428ce9cb22967a5fd4'
  data: '0x092e8fa4000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000572656c61790000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0xfc40ea33816453f766ebc0872d4b5152b468882abe7b6b35528069db4d6e41c4': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
        '0xcb07aaa2ed6fc43cd274691224387a3ceff2f5c88702158dc531205ac6800041': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  is: 0x
  says: with 1 WETH and an allowance to the diamond, a startBridgeTokensViaRelayDepository call with no quote succeeds
    at the block
  for:
  - notes
- id: deposit
  source: '0xd213b4beea9f586a5fc85265c5bba6e202f41412'
  file: src/Facets/RelayFacet.sol
  lines:
  - 120
  - 137
  has: onlyValidQuote(_bridgeData, _relayData)
  says: startBridgeTokensViaRelay checks the quote and then takes the caller's tokens
  for:
  - what
  - whose
- id: bind
  source: '0xd213b4beea9f586a5fc85265c5bba6e202f41412'
  file: src/Facets/RelayFacet.sol
  lines:
  - 80
  - 94
  has: _getMappedChainId(_bridgeData.destinationChainId),
  says: the signed quote covers the diamond, the sending asset, the destination chain, the receiver and the receiving
    asset
  for:
  - notes
- id: pay-solver
  source: '0xd213b4beea9f586a5fc85265c5bba6e202f41412'
  file: src/Facets/RelayFacet.sol
  lines:
  - 192
  - 202
  has: relaySolver,
  says: ERC-20 funds of the quote route are paid to the solver
  for:
  - notes
- id: zero-rec
  source: '0xd213b4beea9f586a5fc85265c5bba6e202f41412'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 72
  - 75
  has: mstore(0x00, 0x8baa579f) // `InvalidSignature()`.
  says: Solady's recover reverts when the precompile returns nothing
  for:
  - what
- id: solver-nonce
  nonce: '0xf70da97812cb96acdf810712aa562db8dfa3dbef'
  min: 5000000
  says: the solver account has sent over 5,000,000 transactions
  for:
  - notes
- id: owner-code
  code: '0x773244204d74d038a211598352a2627521b1a619'
  is: delegation
  says: the owner account holds an EIP-7702 delegation
  for:
  - action
- id: owner-nonce
  nonce: '0x773244204d74d038a211598352a2627521b1a619'
  is: 41
  says: the owner account has sent 41 transactions
  for:
  - action
- id: sim-dep-137
  call: '0x096ff1df4fc0a271f3ce03428ce9cb22967a5fd4'
  data: '0x092e8fa4000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000008900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000572656c61790000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0xfc40ea33816453f766ebc0872d4b5152b468882abe7b6b35528069db4d6e41c4': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
        '0xcb07aaa2ed6fc43cd274691224387a3ceff2f5c88702158dc531205ac6800041': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  is: 0x
  says: 'a 1 WETH depository deposit, order id 0xaa, receiver 0x2222, chain 137, succeeds with no quote: the terms
    are not bound'
  for:
  - notes
- id: sim-quote
  call: '0x096ff1df4fc0a271f3ce03428ce9cb22967a5fd4'
  data: '0xae328590000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000008900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000572656c6179000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0xfc40ea33816453f766ebc0872d4b5152b468882abe7b6b35528069db4d6e41c4': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
        '0xcb07aaa2ed6fc43cd274691224387a3ceff2f5c88702158dc531205ac6800041': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  reverts_with: '0xf8618030'
  says: the quote route with the same terms and no solver signature reverts InvalidQuote()
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-096ff1df-r3, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LiFiDiamond 0x096f (added in review; the address that runs RelayFacet 0xd213): the diamond''s
    RelayFacet route checks each quote, which binds receiver, destination chain and assets, by ECDSA against relaySolver
    0xf70d, an immutable set in the facet''s constructor; no ERC-1271. Only the diamond owner 0x7732 (EIP-7702-delegated,
    nonce 41) can cut a new facet. The RelayDepositoryFacet route needs no quote, but it is a public path on other
    terms (no receiver or chain bound; simulated), so it is not the same act. INFORMATIONAL PQ-17, liveness. History:
    the verify called it not affected; after a redo as a removal, one removal refuter agreed and two objected on
    these terms, so the card was restored with that ruled out; the last refuter then agreed.'
- who: "reader-60"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned routing and signer reads plus RelayFacet's guards establish a live, immutable-solver ECDSA route; source confirms recovery failure under migration and owner-only replacement."
  claims: "0676e0fbe7f471c85fb19bf9c0227843630882d9607b2d3e1fe98e5095a19f30"
related: []
---

## What happens

The diamond's RelayFacet route needs a quote signed by Relay's solver, checked by ECDSA against an address fixed in the facet's code. If that account takes real code, these quotes fail; an EIP-7702 delegation keeps working. The depository route needs no quote; the owner can cut in a new facet.

## Evidence

- [RelayFacet](https://etherscan.io/address/0xd213b4beea9f586a5fc85265c5bba6e202f41412#code) recovers the quote signer with ECDSA and reverts unless it equals the immutable relaySolver.
- [DiamondCutFacet](https://etherscan.io/address/0x9f2b1f53a0bafd450a5fc4ac0c988c0f29a1ac7d#code) lets only the diamond's owner replace facets.

## Reviewer notes

### Mechanism

The diamond's fallback delegatecalls the facet its selector table names. At block 26,438,999 facetAddress returns RelayFacet 0xd213b4be for startBridgeTokensViaRelay, swapAndStartBridgeTokensViaRelay, relaySolver and consumedIds. Both bridge entries run onlyValidQuote before the deposit (lines 120-137, 144-158). onlyValidQuote (lines 60-100) rejects a used requestId, hashes the quote with address(this), the diamond, recovers it with Solady ECDSA.recover and reverts InvalidQuote unless the result equals relaySolver, an immutable set once in the constructor (lines 32, 106-113). The runtime embeds 0xf70da97812cb96acdf810712aa562db8dfa3dbef, which the diamond's relaySolver() also returns; at the block that account has no code and has sent over 5,000,000 transactions. ERC-20 deposits are sent to that same account (lines 192-202). Under EIP-8151 a solver with real code recovers nothing and Solady reverts with InvalidSignature (lines 72-75). The other guards on the route check only the inputs (a zero receiver, a zero amount, the same chain, swap and call flags). diamondCut is routed to DiamondCutFacet 0x9f2b1f53, which calls LibDiamond.enforceIsContractOwner; the owner stored at diamond storage + 4 is 0x77324420, an account with an EIP-7702 delegation and nonce 41.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a code-size branch: none; the ECDSA result is compared directly with relaySolver (lines 95-98).
- Ruled out: a fixed gas amount: Solady ECDSA.recover forwards all remaining gas (line 63), so nothing fails with nobody migrating.
- Ruled out: the key unset or already real code: the constructor rejects zero (lines 107-109) and the solver account is empty at the block.
- Ruled out: the depository route as the same act: it is a public path on other terms. The quote route binds the receiver, destination chain, both assets and the diamond under the solver's signature (RelayFacet lines 80-98) and pays ERC-20 funds to the solver (lines 192-202); RelayDepositoryFacet 0xd0d6804d takes only an order id and a depositor and pays Relay's depository 0x4cd00e38 (lines 106-140), and its own comment says it cannot check that the order matches the bridge data (lines 115-118). At the block a simulated 1 WETH deposit under order id 0xaa with another receiver and destination chain 137 succeeds, while the quote route with those terms and no solver signature reverts InvalidQuote.
- Ruled out: other facets with signed quotes: the diamond lists four facets at the block: DiamondCutFacet (diamondCut only, lines 18-25), DiamondLoupeFacet (the loupe views), this RelayFacet, and RelayDepositoryFacet, whose two entries carry no quote check (lines 56-99).
- Ruled out: the facet address itself: its row was removed as not in use alone; this diamond runs it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
