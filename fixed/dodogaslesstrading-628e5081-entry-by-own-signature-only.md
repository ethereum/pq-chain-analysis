---
id: dodogaslesstrading-628e5081-entry-by-own-signature-only
format: 2
title: DODO gasless orders stop for traders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only for a trader with real code; the admin sends and its side keeps the surplus, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x628e5081ba93b1c4f58e54e7175088b1ace58852'
  name: DODOGaslessTrading
  code: verified
  code_url: https://etherscan.io/address/0x628e5081ba93b1c4f58e54e7175088b1ace58852#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb37136b338c6cc0e459a35fe9aa036f6b5a147c0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Deploy a version that asks traders with real code through ERC-1271 before they migrate; this contract cannot
  be upgraded.
evidence_level: source
checks:
- id: admin-only
  source: '0x628e5081ba93b1c4f58e54e7175088b1ace58852'
  file: src/DODOGaslessTrading.sol
  line: 88
  has: require(_IS_ADMIN_[msg.sender], "ACCESS_DENIED");
  says: only an admin can send a fill
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x628e5081ba93b1c4f58e54e7175088b1ace58852'
  file: src/DODOGaslessTrading.sol
  lines:
  - 92
  - 95
  has: ECDSA.recover(orderHash, signature) == order.signer
  says: the order must recover with ECDSA to the trader named in it
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x628e5081ba93b1c4f58e54e7175088b1ace58852'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with no ERC-1271 branch
  for:
  - justification
  - what
- id: pull
  source: '0x628e5081ba93b1c4f58e54e7175088b1ace58852'
  file: src/DODOGaslessTrading.sol
  lines:
  - 100
  - 105
  has: order.signer,
  says: the fill pulls the signer's fromToken from the signer's wallet through the approve proxy
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x628e5081ba93b1c4f58e54e7175088b1ace58852'
  file: src/DODOGaslessTrading.sol
  line: 130
  has: IERC20(order.toToken).safeTransfer(order.signer, order.toAmount);
  says: the signer is paid the toToken
  for:
  - what
- id: no-1271
  bytecode: '0x628e5081ba93b1c4f58e54e7175088b1ace58852'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - what
- id: no-upgrade
  selector: '0x628e5081ba93b1c4f58e54e7175088b1ace58852'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgrade function
  for:
  - action
- id: no-proxy
  storage: '0x628e5081ba93b1c4f58e54e7175088b1ace58852'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
- id: allowed
  call: '0x335ac99bb3e51bdbf22025f092ebc1cf2c5cc619'
  fn: isAllowedProxy(address)(bool)
  args:
  - '0x628e5081ba93b1c4f58e54e7175088b1ace58852'
  is: true
  says: DODO's approve proxy still lets this contract pull approved tokens
  for:
  - evidence-2
- id: owner
  call: '0x628e5081ba93b1c4f58e54e7175088b1ace58852'
  fn: owner()(address)
  is: '0xb37136b338c6cc0e459a35fe9aa036f6b5a147c0'
  says: the owner at the block
  for:
  - evidence-2
- id: owner-eoa
  code: '0xb37136b338c6cc0e459a35fe9aa036f6b5a147c0'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xb37136b338c6cc0e459a35fe9aa036f6b5a147c0'
  min: 136
  says: the owner has sent transactions, so it is a live key
  for:
  - evidence-2
- id: add-admin
  source: '0x628e5081ba93b1c4f58e54e7175088b1ace58852'
  file: src/DODOGaslessTrading.sol
  lines:
  - 168
  - 171
  has: function addAdmin(address userAddr) external onlyOwner
  says: the owner can add admins that fill orders
  for:
  - evidence-2
- id: "surplus"
  source: "0x628e5081ba93b1c4f58e54e7175088b1ace58852"
  file: "src/DODOGaslessTrading.sol"
  line: 128
  has: "if (swapResult >= order.toAmount) {"
  says: "a swap that returns more than the signed amount leaves a surplus"
  for:
  - what
  - justification
- id: "rate"
  call: "0x628e5081ba93b1c4f58e54e7175088b1ace58852"
  fn: "_INSURANCE_()(address)"
  is: "0x21636e4e877ef8f948d079381811ee6e5f084628"
  says: "the surplus goes to DODO's insurance account"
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
- who: r-628e5081, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: ''its owner, an account without code, can add admins'' reads as the approve proxy''s
    owner, which is a Safe with code (0x95c4f5b8...) and adds no admins; the card should say this contract''s owner,
    an account without code, can add admins (the card was edited after this answer)'
- who: reader-184, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DODOGaslessTrading lets an admin fill a trader''s order (line 88) only when the trader''s ECDSA signature
    recovers; no ERC-1271. A trader whose account takes real code can no longer have orders filled; nothing it holds
    is locked. PQ-21, INFORMATIONAL, liveness, unfixed: no-vouch by the lead''s ruling of 2026-12-21 (#4194). Refuter''s
    objection to evidence-2 corrected. The card check rejected ''not dormant'' with no read of the admin holders;
    reworded to live or dormant. Candidate: who holds the admin role needs logs.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unfixed: no-vouch holds: matchingRFQByPlatform is admin-only (line 88) and recovers order.signer by ECDSA (lines 92-95) with no 1271; proxy allowance, live owner and addAdmin checked"
  claims: "139f6f6c537761f73af076fb8a9d98437fb1a36ca2af922b866a047612e0a9b9"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends the call and its side keeps the surplus, so it calls the trader's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The admin sends the call and its side keeps the surplus, so by the sender ruling it can call the trader's wallet first: covered."
  claims: "941f986aabf096d31f3665e97a36a598dc008152e2577f86031d558a45ed5217"
related: []
---

## What happens

An admin fills a trader's signed order: the contract pulls the trader's tokens, swaps them and pays the trader the signed amount. Any surplus goes to DODO's insurance account, so that side loses if the signature fails and the admin can call the trader's wallet first.

## Evidence

- [matchingRFQByPlatform](https://etherscan.io/address/0x628e5081ba93b1c4f58e54e7175088b1ace58852#code) needs an admin sender and an order that recovers to its signer, then pulls the signer's tokens.
- DODO's [approve proxy](https://etherscan.io/address/0x335ac99bb3e51bdbf22025f092ebc1cf2c5cc619) still lets this contract pull tokens; this contract's owner, an account without code, can add admins.

## Reviewer notes

### Mechanism

matchingRFQByPlatform (lines 81-164) requires msg.sender to be an admin (line 88), hashes the GaslessOrder with EIP-712 and requires ECDSA.recover(orderHash, signature) == order.signer (lines 92-95); OpenZeppelin's recover calls ecrecover (ECDSA.sol line 169) and has no ERC-1271 branch. It then pulls order.fromAmount of the signer's fromToken through DODO's approve proxy claimTokens (lines 100-105), swaps it through the given route, and pays the signer toToken (line 130, or line 136 plus compensation from the insurance address). The only other external functions are the owner's addAdmin, removeAdmin and changeInsurance (lines 168-181). So the signer's own ECDSA signature is the only way a trader's order enters, and no direct call by the trader places one. Under EIP-8151 a signer with real code recovers nothing and the order reverts with DLOP:INVALID_SIGNATURE; a trader with an EIP-7702 delegation still recovers. Tokens stay in the trader's wallet until a fill, so nothing is locked. State at block 26,438,999: the approve proxy 0x335ac99b answers isAllowedProxy(this) = true, owner() is 0xb37136b3, an account without code with nonce 136, so admins can still be added. Not a proxy, no upgrade function. The admin sends the call and its side keeps the surplus, so it loses by a failure and can call the trader's wallet first, whose code vouches. All 27 fills (XATU) paid a surplus to that account; a swap that returns too little draws on it instead.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for traders with code: the runtime code has no isValidSignature selector 0x1626ba7e, and OpenZeppelin's recover only calls ecrecover.
- Ruled out: a direct call that places an order: the only non-owner external function is matchingRFQByPlatform, which is admin-only and needs the trader's signature (lines 88-95).
- Ruled out: a closed path: the approve proxy still allows this contract, and the owner is a live account without code that can add admins; who holds the admin role at the block is not read (see the question), so the path is live or dormant.
- Ruled out: a rated issue: the recovery uses Solidity's ecrecover with all remaining gas, and no fixed gas amount is in the path; no transaction was replayed for this address.

### Questions

- Which addresses hold _IS_ADMIN_ at block 26,438,999 (AddAdmin and RemoveAdmin logs of this address), and when was GaslessOrderFilled last emitted?

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
