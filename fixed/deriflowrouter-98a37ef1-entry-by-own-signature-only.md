---
id: deriflowrouter-98a37ef1-entry-by-own-signature-only
format: 2
title: DeriFlow quote makers whose accounts take real code lose their quotes
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a maker with real code; the taker sends and loses the trade, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  name: DeriFlowRouter
  code: verified
  code_url: https://etherscan.io/address/0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9951fb73c8e7afd80e6ca22cb76b54992b92e0f2'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell quote makers to have open quotes taken before moving their accounts to real code, and deploy a router
  that accepts ERC-1271.
evidence_level: source
checks:
- id: code
  code: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  is: contract
  bytes: 17467
  says: the router runs 17,467 bytes of its own code at the block
  for:
  - notes
- id: quote-recover
  source: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  file: project/contracts/DeriFlowVerification.sol
  lines:
  - 166
  - 172
  has: signer = ECDSA.recover(hash, signature);
  says: the escrow quote signature is recovered with OpenZeppelin ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: swap-recover
  source: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  file: project/contracts/DeriFlowVerification.sol
  lines:
  - 158
  - 164
  has: signer = ECDSA.recover(hash, signature);
  says: swap quote signatures are recovered with OpenZeppelin ECDSA
  for:
  - evidence-3
  - what
- id: settle-recover
  source: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  file: project/contracts/DeriFlowVerification.sol
  lines:
  - 174
  - 184
  has: signer = ECDSA.recover(hash, signature);
  says: settlement signatures are recovered with OpenZeppelin ECDSA
  for:
  - notes
- id: quote-maker
  source: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  file: project/contracts/DeriFlowRouter.sol
  line: 291
  has: (preview.msgHash, preview.maker) = hashEscrowQuotePayloadAndRecover(payload, payload.quote.signature);
  says: the recovered address becomes the escrow quote's maker
  for:
  - evidence-1
  - what
- id: swap-maker
  source: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  file: project/contracts/DeriFlowRouter.sol
  line: 336
  has: (bytes32 msgHash, address maker) = hashSwapQuoteAndRecover(swapQuote, swapQuote.signature);
  says: the recovered address becomes the swap quote's maker
  for:
  - evidence-3
- id: taker-sends
  source: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  file: project/contracts/DeriFlowRouter.sol
  lines:
  - 111
  - 121
  has: msg.sender,
  says: takeEscrowQuote is called by the taker, who previews with msg.sender as taker
  for:
  - justification
  - what
- id: maker-side
  source: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  file: project/contracts/DeriFlowRouter.sol
  lines:
  - 132
  - 137
  has: '? preview.maker // maker receives collateral (bid)'
  says: the recovered maker is the beneficiary or the provider of the escrow
  for:
  - notes
- id: pull-provider
  source: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  file: project/contracts/DeriFlowRouter.sol
  line: 158
  has: IERC20Metadata(payload.escrowInfo.collateralToken).safeTransferFrom(collatProvider, escrow, preview.collateral);
  says: collateral moves from the provider's own account into the escrow
  for:
  - what
  - whose
- id: pull-premium
  source: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  file: project/contracts/DeriFlowRouter.sol
  lines:
  - 161
  - 165
  has: IERC20Metadata(preview.premiumToken).safeTransferFrom(
  says: the premium moves from the beneficiary's own account
  for:
  - what
  - whose
- id: pull-taker-swap
  source: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  file: project/contracts/DeriFlowRouter.sol
  line: 347
  has: IERC20Metadata(swapQuote.takerGiveToken).safeTransferFrom(msg.sender, maker, swapQuote.takerGiveAmount);
  says: the taker sends its tokens to the maker directly
  for:
  - what
  - whose
- id: pull-maker-swap
  source: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  file: project/contracts/DeriFlowRouter.sol
  line: 351
  has: IERC20Metadata(swapQuote.makerGiveToken).safeTransferFrom(maker, to, swapQuote.makerGiveAmount);
  says: the maker's tokens move from its own account to the recipient
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: no1271
  selector: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no final ERC-1271 signature check
  for:
  - action
  - evidence-1
  - justification
- id: no1271-legacy
  selector: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 signature check
  for:
  - evidence-1
- id: invalidate
  source: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  file: project/contracts/DeriFlowRouter.sol
  lines:
  - 188
  - 195
  has: mapping(bytes32 => bool) storage isQuoteInvalidatedPerMaker = isQuoteInvalidated[msg.sender];
  says: a maker's direct call only marks its own quote invalid
  for:
  - notes
- id: owner
  call: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  fn: owner()(address)
  is: '0x9951Fb73C8E7afd80e6ca22CB76B54992B92e0F2'
  says: the owner at the block
  for:
  - notes
- id: setter
  source: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  file: project/contracts/DeriFlowRouter.sol
  lines:
  - 272
  - 279
  has: function setDistributionManager(address newDistributionManager) external onlyOwner {
  says: the owner can only set the distribution manager
  for:
  - action
- id: impl-slot
  storage: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the code is fixed at the address
  for:
  - action
- id: tx
  tx: '0xa91d0fc0fada729aec10c27954afd934d512c39abdce98ad5f0788e7e79a2a24'
  to: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  ok: true
  says: a takeEscrowQuote in block 24,888,580 succeeded in April 2026
  for:
  - evidence-2
- id: replay
  call: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  data: '0x051781c000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000989680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000002d1f7226bd1f780af6b9a49dcc0ae00e8df4bdee00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000069e95b240000000000000000000000000000000000000000000000000000000069e6b068000000000000000000000000000000000000000000000000001661d10e15c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000003a980000000000000000000000000000000000000000000000000000000069e4b40c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000989680000000000000000000000000000000000000000000000000000000000098968000000000000000000000000000000000000000000000000000000000000000007aeb0a9f8761e4c5a59c04d00826c9684c00da660d52772b257963df2371843800000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000041e0368b8518bbacc1654c8033b8fcf427cd64533d3ab1d7696c881a5db769bab7515c68f2c37880c53afb50377f715bd7803adffec811e300636b537b28149e661b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc55a0bf83fcea377826a3d99d373f179dd7c9a80'
  at: 24888579
  is: 0x
  says: the recorded takeEscrowQuote's exact calldata succeeds against the state before its block
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  is: 0
  says: the router holds 0 ETH at the block
  for:
  - notes
- id: escrows
  call: '0x5c590b3851820edbae5c2686ea5437ec5b8b4f68'
  fn: getEscrows(uint256,uint256)(address[])
  args:
  - 0
  - 20
  is:
  - '0x46De696410ea3ea6ae591b072E2D8002291fDc1f'
  - '0xb71a671cea0EB4E43fBced244Ea0076Ca0d1E1F8'
  - '0xA6bE7a5d0F2341e611b41B38FB8545c21A5E4F16'
  - '0xc3b42d116cb95ECc4Ed37DDd5b028b1791A7d206'
  - '0x9016b7780Bd5c0322Af9E128f80Bb38ABcEa3C30'
  - '0x5A06F51d3978b62425838cc9fa87167101a8eB2d'
  - '0x5D773B01288a38AA076e20444573AAF9f0b78944'
  - '0xEAdCc8326106bC91Cd33491178f7161fadB6Ec53'
  - '0x4f50e0B6186B1d2f04dE2510E7C97BE90Ab7712a'
  says: the CP token lists nine escrows created by this router
  for:
  - notes
- id: settle-gate
  source: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  file: project/contracts/DeriFlowRouter.sol
  lines:
  - 218
  - 220
  has: revert Errors.SettleNotEnabled();
  says: settle reverts unless the escrow allows generic settlement
  for:
  - notes
- id: settle-signers
  source: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  file: project/contracts/DeriFlowRouter.sol
  lines:
  - 231
  - 234
  has: if (!signerIsCPSingleHolder && !signerIsCPDelegate && !signerIsCollatBeneficiary) revert Errors.InvalidSigner();
  says: settle accepts the single CP holder, the CP delegate or the named beneficiary as signer
  for:
  - notes
- id: settle-sender
  source: '0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b'
  file: project/contracts/DeriFlowRouter.sol
  lines:
  - 241
  - 249
  has: senderOk = (msg.sender == collatBeneficiary || msg.sender == settlementFacilitator);
  says: the counterparty or facilitator must send the settlement
  for:
  - notes
- id: escrow0
  call: '0x46de696410ea3ea6ae591b072e2d8002291fdc1f'
  fn: getSettlementAuthorizationInfo()(address,address,bool,address)
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0x311dBA370BF2C0Fa76e27b19d71ab5818A65D034'
  - false
  - '0x0000000000000000000000000000000000000000'
  says: escrow 0 has generic settlement off, no delegate and no facilitator
  for:
  - notes
- id: escrow1
  call: '0xb71a671cea0eb4e43fbced244ea0076ca0d1e1f8'
  fn: getSettlementAuthorizationInfo()(address,address,bool,address)
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - false
  - '0x0000000000000000000000000000000000000000'
  says: escrow 1 has generic settlement off, no delegate and no facilitator
  for:
  - notes
- id: escrow2
  call: '0xa6be7a5d0f2341e611b41b38fb8545c21a5e4f16'
  fn: getSettlementAuthorizationInfo()(address,address,bool,address)
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0xA6f2434B63ed85838Ccc0f7255B030447D57FccB'
  - false
  - '0x0000000000000000000000000000000000000000'
  says: escrow 2 has generic settlement off, no delegate and no facilitator
  for:
  - notes
- id: escrow3
  call: '0xc3b42d116cb95ecc4ed37ddd5b028b1791a7d206'
  fn: getSettlementAuthorizationInfo()(address,address,bool,address)
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0x311dBA370BF2C0Fa76e27b19d71ab5818A65D034'
  - false
  - '0x0000000000000000000000000000000000000000'
  says: escrow 3 has generic settlement off, no delegate and no facilitator
  for:
  - notes
- id: escrow4
  call: '0x9016b7780bd5c0322af9e128f80bb38abcea3c30'
  fn: getSettlementAuthorizationInfo()(address,address,bool,address)
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0xA6f2434B63ed85838Ccc0f7255B030447D57FccB'
  - false
  - '0x0000000000000000000000000000000000000000'
  says: escrow 4 has generic settlement off, no delegate and no facilitator
  for:
  - notes
- id: escrow5
  call: '0x5a06f51d3978b62425838cc9fa87167101a8eb2d'
  fn: getSettlementAuthorizationInfo()(address,address,bool,address)
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - false
  - '0x0000000000000000000000000000000000000000'
  says: escrow 5 has generic settlement off, no delegate and no facilitator
  for:
  - notes
- id: escrow6
  call: '0x5d773b01288a38aa076e20444573aaf9f0b78944'
  fn: getSettlementAuthorizationInfo()(address,address,bool,address)
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0x311dBA370BF2C0Fa76e27b19d71ab5818A65D034'
  - false
  - '0x0000000000000000000000000000000000000000'
  says: escrow 6 has generic settlement off, no delegate and no facilitator
  for:
  - notes
- id: escrow7
  call: '0xeadcc8326106bc91cd33491178f7161fadb6ec53'
  fn: getSettlementAuthorizationInfo()(address,address,bool,address)
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0x311dBA370BF2C0Fa76e27b19d71ab5818A65D034'
  - false
  - '0x0000000000000000000000000000000000000000'
  says: escrow 7 has generic settlement off, no delegate and no facilitator
  for:
  - notes
- id: escrow8
  call: '0x4f50e0b6186b1d2f04de2510e7c97be90ab7712a'
  fn: getSettlementAuthorizationInfo()(address,address,bool,address)
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0xC55A0Bf83fcea377826a3D99D373F179Dd7C9A80'
  - false
  - '0x0000000000000000000000000000000000000000'
  says: escrow 8 has generic settlement off, no delegate and no facilitator
  for:
  - notes
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-98a37ef1, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved: DeriFlowRouter 0x98a37ef1 (verified, not a proxy) belongs to entry-by-own-signature-only
    (PQ-21): takeEscrowQuote, takeSwapQuote and takeRedemptionQuote recover the quote maker with ECDSA.recover and
    set it as maker, with the taker sending the call; no ERC-1271 path. INFORMATIONAL migration notice, impact liveness,
    unfixed: no-vouch: the maker loses the quote, the taker sends the call and nothing runs the maker''s account
    before the check, so the maker cannot vouch. Reader added unfixed: no-vouch and reworded the mechanism and ruled-out
    text to match; the old settle path is noted in the reviewer notes as a separate matter. Refuter agreed with
    no objection.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Taker-sent quote calls recover the maker's ECDSA with no ERC-1271 path; maker cannot vouch; no other card."
  claims: "65aacbcde2af10ceedcbc163def0cdbac89b47d899b9b90000fc03e75befb697"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Taker-sent quote calls recover the maker's ECDSA with no ERC-1271 path; maker cannot vouch; no other card."
  claims: "65aacbcde2af10ceedcbc163def0cdbac89b47d899b9b90000fc03e75befb697"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the taker sends the call and loses the trade when the maker's signature fails, so it calls the maker's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The taker sends the call and loses the trade if the maker's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "1f078eb095551020624247c16eee82404f3a57ca2ee25644aba7aba56c4aea53"
related: []
---

## What happens

DeriFlowRouter opens trades from quotes a maker signs with ECDSA; the recovered address is taken as the maker. The taker sends the call and loses the trade if that signature fails, so it can call the maker's wallet first, which vouches.

## Evidence

- [takeEscrowQuote](https://etherscan.io/address/0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b#code) recovers the maker with ECDSA and takes that address as the maker; no ERC-1271 path.
- [A takeEscrowQuote](https://etherscan.io/tx/0xa91d0fc0fada729aec10c27954afd934d512c39abdce98ad5f0788e7e79a2a24) in block 24,888,580 succeeded on a maker's signature; its calldata passes before it.
- [swap quotes](https://etherscan.io/address/0x98a37ef1e3ec4f6dd1f66d771ff133d0b394be8b#code) recover the maker the same way and pull its tokens from its own account.

## Reviewer notes

### Mechanism

takeEscrowQuote (DeriFlowRouter.sol 111-176) calls previewTakeEscrowQuote (285-315), which recovers the quote signer with hashEscrowQuotePayloadAndRecover (DeriFlowVerification.sol 166-172, ECDSA.recover) and sets it as preview.maker (291). The caller is the taker (117); the recovered maker is the beneficiary or provider (132-137). Each party pays or provides from its own account (158, 161-171). takeSwapQuote and takeRedemptionQuote (178-186) go through _takeSwapQuote (317-366): hashSwapQuoteAndRecover (336; DeriFlowVerification.sol 158-164) recovers the maker, the taker pays the maker (347), and the maker's tokens move from its own account (351, 355). No ERC-1271 branch exists; a maker's only direct call is invalidateQuote (188-195), which voids its quote. Under EIP-8151 ECDSA.recover gets no address for a signer with real code, so a quote it signed reverts; an EIP-7702 delegation still recovers. The taker sends the call and loses the trade when the maker's signature fails, so it can call the maker's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the runtime code.
- Ruled out: a fixed gas amount: ECDSA.recover calls Solidity's ecrecover, which forwards all gas, so nothing fails with nobody migrating.
- Ruled out: a signature relied on before the check: each quote is checked in the same call that uses it, and the maker can void it with invalidateQuote; not PQ-15.
- Ruled out: a direct call for the maker: invalidateQuote only marks the caller's quote invalid; takeEscrowQuote, takeSwapQuote and takeRedemptionQuote need the maker's signature; a maker can fill another quote as taker, a different act; not PQ-19.
- Ruled out: funds locked: the router holds 0 ETH and 0 priced tokens at the block; a quote moves tokens between the parties' own accounts when it is taken.
- Ruled out: the settlement path: settle needs an escrow with generic settlement on; all nine escrows have it off at the block; a new signed quote can create one, and settle accepts the CP holder, CP delegate or beneficiary as signer with the counterparty or facilitator sending; a separate matter, not this card.
- Ruled out: an owner or upgrade: the owner at the block is 0x9951fb73c8e7afd80e6ca22cb76b54992b92e0f2 and the only owner function is setDistributionManager; the EIP-1967 implementation slot is empty.
- Ruled out: a retired copy: this router is the only address; it created the nine escrows through its CP token and its nonce is 12.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
