---
id: wiskersuniswapv2action-2e5bb758-entry-by-own-signature-only
format: 2
title: Signed swap orders stop running for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a user with real code; the relay sends and it and the operator are paid, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e5bb758ef828c970101cffb0c4f913fe1718dc8'
  name: WiskersUniswapV2Action
  code: verified
  code_url: https://etherscan.io/address/0x2e5bb758ef828c970101cffb0c4f913fe1718dc8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e8af4bf3e7ed420bfcb5356ad24b9f0d2240d6b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users that their signed swap orders stop running once their account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x2e5bb758ef828c970101cffb0c4f913fe1718dc8'
  file: WiskersUniswapV2Action.sol
  line: 952
  has: return ecrecover(messageHash, signature._v, signature._r, signature._s);
  says: signatures are recovered with ecrecover
  for:
  - action
  - what
- id: match
  source: '0x2e5bb758ef828c970101cffb0c4f913fe1718dc8'
  file: WiskersUniswapV2Action.sol
  line: 1187
  has: if (signer == address(0) || signer != assumedSigner) {
  says: the recovered address must equal the assumed signer
  for:
  - evidence-1
  - justification
  - what
- id: creator-sig
  source: '0x2e5bb758ef828c970101cffb0c4f913fe1718dc8'
  file: WiskersUniswapV2Action.sol
  line: 1295
  has: validateSignature(wa.actionHash, wa.creatorSignature, wa.action.creator)
  says: a run requires the creator's own signature over the action
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-only
  source: '0x2e5bb758ef828c970101cffb0c4f913fe1718dc8'
  file: WiskersUniswapV2Action.sol
  line: 1339
  has: ) public onlyGelatoRelay {
  says: gelatoRunAction accepts only the Gelato relay as caller
  for:
  - evidence-1
  - justification
  - what
- id: relay-const
  source: '0x2e5bb758ef828c970101cffb0c4f913fe1718dc8'
  file: WiskersUniswapV2Action.sol
  line: 779
  has: address constant GELATO_RELAY = 0xaBcC9b596420A9E9172FD5938620E265a0f9Df92;
  says: the accepted relay is a constant Gelato relay address
  for:
  - what
- id: relay-gelato
  call: '0xabcc9b596420a9e9172fd5938620e265a0f9df92'
  fn: callWithSyncFeeV2(address,bytes,bool,bytes32)
  args:
  - '0x2e5bb758ef828c970101cffb0c4f913fe1718dc8'
  - 0x
  - false
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Only callable by gelato
  says: the relay refuses any caller but Gelato, so a creator cannot send the run itself
  for:
  - justification
  - what
- id: pull
  source: '0x2e5bb758ef828c970101cffb0c4f913fe1718dc8'
  file: WiskersUniswapV2Action.sol
  line: 1215
  has: assetIn.safeTransferFrom(creator, address(this), amountIn);
  says: a run pulls the input tokens from the creator's own wallet
  for:
  - what
  - whose
- id: pay
  source: '0x2e5bb758ef828c970101cffb0c4f913fe1718dc8'
  file: WiskersUniswapV2Action.sol
  line: 1266
  has: IERC20(assetOut).safeTransfer(creator, outAmount);
  says: the swap output is sent to the creator
  for:
  - what
  - whose
- id: no-1271
  bytecode: '0x2e5bb758ef828c970101cffb0c4f913fe1718dc8'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: "rate"
  call: "0x2e5bb758ef828c970101cffb0c4f913fe1718dc8"
  fn: "protocolFee()(uint256)"
  is: "33"
  says: "the protocol fee is 0.33% at the block"
  for:
  - what
  - justification
- id: "pays"
  source: "0x2e5bb758ef828c970101cffb0c4f913fe1718dc8"
  file: "WiskersUniswapV2Action.sol"
  line: 1226
  has: "uint256 _executionFee = _payExecutionFee(assetIn, slippage);"
  says: "each run pays the relay an execution fee"
  for:
  - what
  - justification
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
- who: r-2e5bb758, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-182, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WiskersUniswapV2Action runs a swap order only when its signature recovers to the creator named in
    it (no ERC-1271), and only Gelato''s relay may submit a run (onlyGelatoRelay, read at the block). The creator
    never sends that transaction, so its own code cannot vouch first: kept as the census read it, PQ-21 INFORMATIONAL
    migration notice with unfixed: no-vouch. The operator''s own stored-key notice (setOperator, owner = operator,
    no code) is separate and not on this card. Refuter agrees; no corrections.'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. WiskersUniswapV2Action runs a swap order only when its signature recovers to the creator named in it (no ERC-1271), and only Gelato's relay may submit a run (onlyGelatoRelay, read at the block). The creator never sends that transaction, so its own code cannot vouch first: kept as the census read it, PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch. The operator's own stored-key notice (setOperator, owner = operator, no code) is separate and not on this card. Refuter agrees; no corrections."
  claims: "8d546cfd08a25fa5eecee045f2749c4d3d06f8b290df27144f98577ca620fe72"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the relay sends the call and it and the operator are paid, so it calls the user's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The relay sends the call and it and the operator are paid, so by the sender ruling it can call the user's wallet first: covered."
  claims: "dbea5a8fb6d1b50b8cfd2f8c102563bf89aab09e5d3411b90c4cb72f2c7b8dc7"
related: []
---

## What happens

This contract runs swaps a user signs in advance: it pulls the user's approved tokens and pays the output to the user. Gelato's relay submits each run and is paid for it, and the contract's owner earns 0.33%, so they lose if a signature fails and can call the user's wallet first.

## Evidence

- [gelatoRunAction](https://etherscan.io/address/0x2e5bb758ef828c970101cffb0c4f913fe1718dc8#code) takes calls only from Gelato's relay and requires the creator's own signature, with no ERC-1271 check.

## Reviewer notes

### Mechanism

gelatoRunAction (line 1339) is guarded by onlyGelatoRelay (line 787), which accepts only the constant relay 0xaBcC9b59 (lines 779, 795). It builds the action hash and calls _runAction, whose first validateSignature modifier (line 1295) recovers the creator signature with ecrecover over an eth_sign prefixed hash (line 952) and reverts unless it equals action.creator (line 1187). A second modifier requires the stored operator's signature over the hash and the guardrails (lines 1296-1300). swapAssets then pulls amountIn of assetIn from the creator by allowance (line 1215), swaps on the router and sends the output to the creator (line 1266). The relay sends the call and it and the operator are paid, so it loses by a failure and can call the user's wallet first, whose code vouches. The creator's tokens stay in its own wallet until a run pulls them, so a creator whose account has real code loses only the ability to place orders.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a creator with code: the selector 0x1626ba7e is absent from the runtime code, and _runAction checks only the recovered address (line 1187).
- Ruled out: a direct path that runs a swap without the creator's signature: gelatoRunAction is the only function that reaches swapAssets, and it is relay-only (line 1339).
- Ruled out: a signature others relied on and checked later: a run that fails leaves the creator's tokens in its own wallet; the creator alone chooses to migrate, so this is a notice, not a rated finding.
- Ruled out: the operator's signature (stored, replaceable by the owner with setOperator, line 1059; owner and operator are both the account 0x4e8af4bf, which has no code) is a separate stored-key notice and is not this card.
- Ruled out: something failing with nobody migrating: ecrecover is a plain Solidity call that forwards all gas, so no fixed gas amount is given to the precompile (line 952).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
