---
id: rookswap-365eb68b-signed-shortcut-lost
format: 2
title: RookSwap makers whose accounts take real code lose ECDSA-signed orders
status: confirmed
severity: INFORMATIONAL
justification: A migrated signer loses only ECDSA orders; it can still pre-sign orders on chain or sign through
  ERC-1271.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x365eb68b0d07b86b95a41bde5340fbcc8eadbe24'
  name: RookSwap
  project: rook
  code: verified
  code_url: https://etherscan.io/address/0x365eb68b0d07b86b95a41bde5340fbcc8eadbe24#code
  copies: 4
  family: 0dee6993f6ccce1f57e5a58be921aa16
  upgradeable: 'no'
value:
  usd: 300
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers whose accounts move to real code to pre-sign orders with setPreSigns_weQh or to sign through
  ERC-1271.
evidence_level: source
checks:
- id: ecdsa
  source: '0x365eb68b0d07b86b95a41bde5340fbcc8eadbe24'
  file: contracts/signing.sol
  line: 258
  has: signer = ecrecover(message, v, r, s);
  says: the EIP-712 and eth_sign schemes recover the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x365eb68b0d07b86b95a41bde5340fbcc8eadbe24'
  file: contracts/orderUtils.sol
  lines:
  - 271
  - 276
  has: (order.maker == signer) ||
  says: the recovered signer must be the order's maker or a signer the maker registered
  for:
  - evidence-1
  - justification
  - what
- id: e1271
  source: '0x365eb68b0d07b86b95a41bde5340fbcc8eadbe24'
  file: contracts/signing.sol
  line: 178
  has: try EIP1271Verifier(signer).isValidSignature(orderHash, _signature) returns (bytes4 magicValue)
  says: the EIP-1271 scheme asks the signer contract through isValidSignature
  for:
  - action
  - justification
  - what
- id: presign-read
  source: '0x365eb68b0d07b86b95a41bde5340fbcc8eadbe24'
  file: contracts/signing.sol
  line: 203
  has: bool isValid = preSign[orderHash];
  says: the PreSign scheme accepts an order pre-signed on chain
  for:
  - what
- id: presign
  source: '0x365eb68b0d07b86b95a41bde5340fbcc8eadbe24'
  file: contracts/signing.sol
  lines:
  - 275
  - 282
  has: preSign[orderHash] = signed;
  says: setPreSigns_weQh lets the maker or its registered signer pre-sign orders by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fill
  source: '0x365eb68b0d07b86b95a41bde5340fbcc8eadbe24'
  file: contracts/swap.sol
  lines:
  - 303
  - 306
  has: safeTransferFrom(orders[i].maker, makerTokenRecipient, makerAmountsToSpend[i]);
  says: a fill validates the order and its signature, then pulls the maker's tokens
  for:
  - what
- id: keeper
  call: '0x365eb68b0d07b86b95a41bde5340fbcc8eadbe24'
  fn: getKeeperWhitelistPosition__2u3w(address)(uint256)
  args:
  - '0x3D71d79C224998E608d03C5Ec9B405E7a38505F0'
  is: '1'
  says: a keeper is whitelisted at the block, so orders can still be filled
  for:
  - notes
- id: owner
  storage: '0x365eb68b0d07b86b95a41bde5340fbcc8eadbe24'
  slot: '0x1'
  is: '0x000000000000000000000000211b6a1137bf539b2750e02b9e525cf5757a35ae'
  says: the owner is 0x211b6a1137bf539b2750e02b9e525cf5757a35ae
  for:
  - notes
- id: owner-live
  nonce: '0x211b6a1137bf539b2750e02b9e525cf5757a35ae'
  min: 4846
  says: the owner is an account that has sent thousands of transactions
  for:
  - notes
- id: withdraw
  source: '0x365eb68b0d07b86b95a41bde5340fbcc8eadbe24'
  file: contracts/assetManagement.sol
  lines:
  - 44
  - 57
  has: IERC20(token).safeTransfer(msg.sender, amount);
  says: the owner alone withdraws the tokens the contract holds
  for:
  - whose
- id: surplus
  source: '0x365eb68b0d07b86b95a41bde5340fbcc8eadbe24'
  file: contracts/swap.sol
  line: 535
  has: surplusAmount = contractData.surplusTokenBalance_after - contractData.surplusTokenBalance_before;
  says: the contract keeps swap surplus for the operator
  for:
  - whose
- id: team
  source: '0x365eb68b0d07b86b95a41bde5340fbcc8eadbe24'
  file: contracts/swap.sol
  line: 18
  has: <jz@rook.fi>
  says: the verified source names Rook (rook.fi) as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-365eb68b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: RookSwap: a maker or its registered signer loses only ECDSA-signed orders if its account takes real
    code; on-chain pre-signs and ERC-1271 stay open: moved to signed-shortcut-lost, INFORMATIONAL under PQ-19 (was
    LOW). Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA order schemes use ecrecover (signing.sol 258) matched to maker or registered signer (orderUtils.sol 271-276); pre-sign by direct call (signing.sol 275-282) and ERC-1271 (178) remain"
  claims: "754eb23a49c450e0b9f8f7ab96983061d7b8872eebf14f4784dec306567c62f8"
related: []
---

## What happens

RookSwap fills a maker's order if the maker or its registered signer signed it with ECDSA or ERC-1271, or pre-signed it on chain. A signer whose account takes real code loses the ECDSA path; pre-signing and ERC-1271 still work, as does an EIP-7702 delegation.

## Evidence

- The [order check](https://etherscan.io/address/0x365eb68b0d07b86b95a41bde5340fbcc8eadbe24#code) accepts a signer that is the maker or registered by it.
- [setPreSigns_weQh](https://etherscan.io/address/0x365eb68b0d07b86b95a41bde5340fbcc8eadbe24#code) lets the maker or its registered signer approve orders by a direct call.

## Reviewer notes

### Mechanism

swapKeeper__oASr and swapDexAggKeeper_8B77 call _prepareSwapExecution, which runs _validateAndGetOrderRelevantStatus with doRevertOnFailure (swap.sol 303) before pulling the maker's tokens (306). The order's data picks the scheme: EIP-712 or eth_sign recover with ecrecover (signing.sol 143-161, 258); EIP-1271 calls isValidSignature(bytes32,bytes) on the address in the signature (178); PreSign reads preSign[orderHash] (203). The result must equal order.maker or an address the maker registered with registerAllowedOrderSigner (orderUtils.sol 271-276; signing.sol 325). setPreSigns_weQh lets the maker or its registered signer set preSign by a direct call (signing.sol 275-282). Under EIP-8151 ecrecover returns nothing for an account with real code, so only the ECDSA schemes stop for it; a maker can also register a new signer itself. Keepers are whitelisted at the block (one keeper, five DexAgg keepers), and the owner (storage slot 1) is an EOA with 4,846 transactions, so the contract can still fill orders. What it holds is swap surplus the owner withdraws (assetManagement.sol 44-57; swap.sol 535).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: rotate-signer-before-migrating (the old root issue): the recovered address is compared with the maker named in the order or a signer the maker registers itself, and the same act stays open by a direct pre-sign call, so this is a signed shortcut (signing.sol 275-282, 325).
- Ruled out: a rated issue: the signature is checked in the same call that fills the order, and the maker can cancel by a direct call (orderUtils.sol 388-414); no fixed gas: the source uses Solidity's ecrecover, which forwards all gas.
- Ruled out: the dossier shows no transaction calling this address in the 90 days to the block and its last known recoveries at block 17,843,944 (2023); the card states only what the checks show. The three other addresses with this code are not reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
