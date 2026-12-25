---
id: wiskersuniswapv2action-34975207-entry-by-own-signature-only
format: 2
title: Wiskers swap orders stop running for creators whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; Gelato's relay sends and earns the fee, so it calls the wallet first.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x349752079ee6b7fb4f3ca6b75c401bb0e65d2f83'
  name: WiskersUniswapV2Action
  code: verified
  code_url: https://etherscan.io/address/0x349752079ee6b7fb4f3ca6b75c401bb0e65d2f83#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e8af4bf3e7ed420bfcb5356ad24b9f0d2240d6b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell order creators that their orders stop running once their accounts take real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x349752079ee6b7fb4f3ca6b75c401bb0e65d2f83'
  file: WiskersUniswapV2Action.sol
  line: 952
  has: return ecrecover(messageHash, signature._v, signature._r, signature._s);
  says: signatures are recovered with plain ecrecover
  for:
  - action
  - evidence-1
  - what
- id: creator
  source: '0x349752079ee6b7fb4f3ca6b75c401bb0e65d2f83'
  file: WiskersUniswapV2Action.sol
  line: 1266
  has: validateSignature(wa.actionHash, wa.creatorSignature, wa.action.creator)
  says: a run requires the creator's signature over the action hash, checked against the order's creator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x349752079ee6b7fb4f3ca6b75c401bb0e65d2f83'
  file: WiskersUniswapV2Action.sol
  line: 1161
  has: if (signer == address(0) || signer != assumedSigner) {
  says: the run reverts unless the recovered address equals the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: operator
  source: '0x349752079ee6b7fb4f3ca6b75c401bb0e65d2f83'
  file: WiskersUniswapV2Action.sol
  lines:
  - 1267
  - 1270
  has: operator
  says: the stored operator must also sign the action hash and guardrails
  for:
  - what
- id: pull
  source: '0x349752079ee6b7fb4f3ca6b75c401bb0e65d2f83'
  file: WiskersUniswapV2Action.sol
  line: 1189
  has: assetIn.safeTransferFrom(creator, address(this), amountIn);
  says: the swapped tokens are the creator's, pulled at run time
  for:
  - justification
  - what
  - whose
- id: gelato
  source: '0x349752079ee6b7fb4f3ca6b75c401bb0e65d2f83'
  file: WiskersUniswapV2Action.sol
  line: 1302
  has: ) public onlyGelatoRelay {
  says: gelatoRunAction accepts calls only from Gelato's relay
  for:
  - evidence-1
  - justification
  - what
- id: gelato-addr
  source: '0x349752079ee6b7fb4f3ca6b75c401bb0e65d2f83'
  file: WiskersUniswapV2Action.sol
  line: 795
  has: ': _forwarder == GELATO_RELAY;'
  says: on mainnet the allowed sender is the constant GELATO_RELAY
  for:
  - evidence-1
  - justification
  - what
- id: relay-gate
  call: '0xabcc9b596420a9e9172fd5938620e265a0f9df92'
  data: '0x0c44357d000000000000000000000000349752079ee6b7fb4f3ca6b75c401bb0e65d2f830000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Only callable by gelato
  says: Gelato's relay refuses callWithSyncFeeV2 from any sender other than Gelato, so a creator cannot submit its
    own order through it
  for:
  - justification
  - what
- id: exec-fee
  source: '0x349752079ee6b7fb4f3ca6b75c401bb0e65d2f83'
  file: WiskersUniswapV2Action.sol
  lines:
  - 1198
  - 1200
  has: uint256 _executionFee = _payExecutionFee(assetIn, slippage);
  says: the run pays Gelato's execution fee from the creator's tokens
  for:
  - justification
  - what
- id: relay-fee
  source: '0x349752079ee6b7fb4f3ca6b75c401bb0e65d2f83'
  file: WiskersUniswapV2Action.sol
  line: 1134
  has: __transferRelayFee();
  says: the execution fee is paid to the fee collector Gelato's relay appends
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-34975207, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-182, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WiskersUniswapV2Action (another deployment of the 0x2e5bb758 code shape): a swap order runs only
    when its signature recovers to the creator named in it (plain ecrecover, no ERC-1271), and only Gelato''s relay
    may call gelatoRunAction, the only path into _runAction (it refuses other senders with ''Only callable by gelato'').
    PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch: the creator never sends the transaction and cannot
    run its code first. The co-signing operator (owner, no code) is a separate stored-key notice. Refuter agrees;
    no corrections.'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. WiskersUniswapV2Action (another deployment of the 0x2e5bb758 code shape): a swap order runs only when its signature recovers to the creator named in it (plain ecrecover, no ERC-1271), and only Gelato's relay may call gelatoRunAction, the only path into _runAction (it refuses other senders with 'Only callable by gelato'). PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch: the creator never sends the transaction and cannot run its code first. The co-signing operator (owner, no code) is a separate stored-key notice. Refuter agrees; no corrections."
  claims: "bf9e26bbee6263dd2aaa5797f99a32ba22f2e4348a35e670f805e4b58220546c"
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: Gelato's relay sends gelatoRunAction and its side earns the execution fee, so it can call the creator's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: Gelato's relay sends gelatoRunAction and earns the execution fee, so it can call the creator's wallet first; checks ok on node"
  claims: "17dd4e642509c0ceee0bcc12c0e58ebbbceedf2e23804eebcea5cf0e71987870"
related: []
---

## What happens

This contract swaps a creator's tokens on Uniswap V2 when the creator's ECDSA signature recovers to the order's creator and its operator co-signs. Gelato's relay sends the call and earns the execution fee, so it can call the creator's wallet first. A 7702 delegation still works.

## Evidence

- [gelatoRunAction](https://etherscan.io/address/0x349752079ee6b7fb4f3ca6b75c401bb0e65d2f83#code) takes calls only from Gelato's relay and requires the creator's ECDSA signature to recover to the order's creator.

## Reviewer notes

### Mechanism

gelatoRunAction (line 1302) is onlyGelatoRelay: msg.sender must be the constant GELATO_RELAY 0xabcc9b59...f9df92 (lines 785-796). It calls _runAction, whose first validateSignature modifier (line 1266) recovers the creator's signature over the action hash with plain ecrecover (line 952, eth_sign prefix) and reverts unless it equals action.creator (line 1161); the second (lines 1267-1270) requires the stored operator's signature over the hash and guardrails. swapAssets then pulls amountIn from the creator by transferFrom on its allowance (line 1189), swaps on Uniswap V2 and sends the output back to the creator (line 1237). The contract escrows nothing between orders. Under EIP-8151 a creator whose account has real code recovers nothing, so its orders revert. Only Gelato's relay may call this function; its callWithSyncFeeV2 reverts 'Only callable by gelato' for any other sender. The run pays Gelato's execution fee from the creator's tokens (checks exec-fee, relay-fee), so under the owner's sender ruling Gelato's side earns the fee and can call the creator's wallet first, whose code vouches: covered by the amended EIP-8151. The relay is a Gelato proxy that Gelato can upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for creators with code: the code has no isValidSignature selector (0x1626ba7e) and the only check is lines 1158-1164.
- Ruled out: a direct call by the creator for the same swap: gelatoRunAction is the only state-changing entry to swapAssets, and it is gated to Gelato's relay (line 1302).
- Covered by the amended text: Gelato's relay sends gelatoRunAction and its side earns the execution fee (checks exec-fee, relay-fee).
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin with all remaining gas (line 952).
- Ruled out: the operator check (lines 1267-1270) trusts a stored key that the owner can replace with setOperator (line 1056); operator and owner are the same EOA 0x4e8af4bf...240d6b with no code at the block. That is a separate stored-signer notice, not this card's issue.
- Ruled out: funds locked here: the contract holds $0 at the block and pulls tokens from creators only during a run; the owner has recover() and withdraw() sweeps (lines 955-967).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged under the owner's sender ruling: Gelato's relay sends and its side earns the execution fee; covered by the amended text, moves to fixed/.
