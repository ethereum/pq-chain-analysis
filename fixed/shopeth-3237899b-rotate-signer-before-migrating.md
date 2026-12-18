---
id: shopeth-3237899b-rotate-signer-before-migrating
format: 2
title: ShopETH order signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Orders fail once a signer moves to real code; the owner can add a new signer key with no upgrade.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3237899b1b942031e0d34194ea93a09de32709e9'
  name: ShopETH
  code: verified
  code_url: https://etherscan.io/address/0x3237899b1b942031e0d34194ea93a09de32709e9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x93713d9da791a369b9a2a32630f5dde645e8e625'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer key with batchAddSigners before any signer's account moves to real code, then remove the
  old one.
evidence_level: source
checks:
- id: recover
  source: '0x3237899b1b942031e0d34194ea93a09de32709e9'
  file: contracts/ShopETH.sol
  line: 120
  has: address _signer = ECDSA.recover(
  says: processOrder recovers the order's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: listed
  source: '0x3237899b1b942031e0d34194ea93a09de32709e9'
  file: contracts/ShopETH.sol
  lines:
  - 134
  - 136
  has: if (!signers[_signer]) {
  says: the order reverts unless the recovered address is on the signer list
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x3237899b1b942031e0d34194ea93a09de32709e9'
  file: contracts/ShopETH.sol
  lines:
  - 223
  - 236
  has: signers[_signers[i]] = true;
  says: batchAddSigners, owner only, adds keys to the signer list
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x3237899b1b942031e0d34194ea93a09de32709e9'
  file: contracts/ShopETH.sol
  lines:
  - 238
  - 248
  has: signers[_signers[i]] = false;
  says: batchRemoveSigners, owner only, removes keys from the signer list
  for:
  - action
  - evidence-2
- id: onlyowner
  source: '0x3237899b1b942031e0d34194ea93a09de32709e9'
  file: contracts/ShopETH.sol
  line: 78
  has: if (msg.sender != contractOwner) {
  says: the owner functions check the caller, not a signature
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x3237899b1b942031e0d34194ea93a09de32709e9'
  fn: contractOwner()(address)
  is: '0x93713d9da791a369b9a2a32630f5dde645e8e625'
  says: the contract owner that can change the signer list
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x93713d9da791a369b9a2a32630f5dde645e8e625'
  is: empty
  says: the owner is an account with no code at the block
  for:
  - action
- id: owner-live
  nonce: '0x93713d9da791a369b9a2a32630f5dde645e8e625'
  min: 7
  says: the owner has sent transactions
  for:
  - notes
- id: owner-signer
  call: '0x3237899b1b942031e0d34194ea93a09de32709e9'
  fn: signers(address)(bool)
  args:
  - '0x93713d9da791a369b9a2a32630f5dde645e8e625'
  is: true
  says: the owner's key is on the signer list
  for:
  - notes
- id: paused
  call: '0x3237899b1b942031e0d34194ea93a09de32709e9'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: other-token
  source: '0x3237899b1b942031e0d34194ea93a09de32709e9'
  file: contracts/ShopETH.sol
  lines:
  - 155
  - 163
  has: emit OrderCompleted(msg.sender, _userId, _orderId, 0);
  says: orders in other ERC-20 tokens take payment and return before the randomness request
  for:
  - what
- id: vrf-path
  source: '0x3237899b1b942031e0d34194ea93a09de32709e9'
  file: contracts/ShopETH.sol
  lines:
  - 166
  - 178
  has: uint256 requestId = coordinator.requestRandomWords(
  says: ETH and USDT orders request randomness from the coordinator
  for:
  - what
- id: vrf-fixed
  source: '0x3237899b1b942031e0d34194ea93a09de32709e9'
  file: contracts/ShopETH.sol
  lines:
  - 51
  - 54
  has: uint256 public immutable subscriptionId =
  says: the coordinator and subscription id are immutables
  for:
  - what
- id: vrf-sub
  call: '0xd7f86b4b8cae7d942340ff628f82735b7a20893a'
  fn: getSubscription(uint256)(uint96,uint96,uint64,address,address[])
  args:
  - '35577930100350716124835190970449654529595915029458135801347791581878729339919'
  reverts_with: '0x1f6a65b6'
  says: the subscription does not exist at the block (InvalidSubscription)
  for:
  - what
- id: vrf-request
  call: '0xd7f86b4b8cae7d942340ff628f82735b7a20893a'
  data: '0x9b1c385e00000000000000000000000000000000000000000000000000000000000000208077df514608a09f83e4e8d300645594e5d7234665448ba83f51a50f842bd3d94ea8651391c974e587a100b24ce71cbed4ae639398cf417c96cb00660278740f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000030d40000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000002492fd1338000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3237899b1b942031e0d34194ea93a09de32709e9'
  reverts_with: '0x1f6a65b6'
  says: ShopETH's own randomness request reverts with InvalidSubscription at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3237899b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ETH and USDT orders already revert today (the immutable VRF subscription no longer exists,
    InvalidSubscription), so only orders paid in another ERC-20 still take payment; the card should say so instead
    of presenting order payment as live. (the card was edited after this answer)'
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL (migration notice): processOrder takes payment only on an ECDSA signature
    from the owner-managed signer list. Refuter''s objection resolved: ETH and USDT orders already revert (fixed
    VRF subscription gone), so the card now says only other ERC-20 orders take payment, with two checks.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: ShopETH.sol:120-136 recovers via ECDSA and reverts unless signers[_signer]; the owner-only batchAddSigners (223) rotates keys. paused() is false, and VRF checks show only other-token orders run."
  claims: "40e74d5fe2f368855c29b3f299e80f68d289f5b69331e2fef3850bab65b90503"
related: []
---

## What happens

ShopETH takes an order's payment only with an ECDSA signature from a listed signer. Only orders paid in tokens other than ETH and USDT go through: the others revert on a missing randomness subscription. A signer whose account takes real code stops counting; an EIP-7702 delegation still works.

## Evidence

- [processOrder](https://etherscan.io/address/0x3237899b1b942031e0d34194ea93a09de32709e9#code) recovers the order signature with ECDSA and reverts unless the signer is on the list.
- [batchAddSigners and batchRemoveSigners](https://etherscan.io/address/0x3237899b1b942031e0d34194ea93a09de32709e9#code) let the contract owner change the signer list.

## Reviewer notes

### Mechanism

processOrder (ShopETH.sol, lines 103-181) checks the order is under 5 minutes old and not processed, recovers the signer of the order hash with OpenZeppelin ECDSA.recover (line 120) and reverts unless signers[_signer] is true (line 134). It then forwards the buyer's ETH or token payment to treasuryAddress (lines 143-160) and requests Chainlink VRF randomness. Under EIP-8151 a signer whose account has real code recovers to nothing, so every order it signs reverts. batchAddSigners and batchRemoveSigners (lines 223-248) are gated by onlyContractOwner (line 78), a msg.sender check, so the owner can rotate keys without signing. contractOwner at the block is 0x93713d9d..., an EOA with nonce 7 that is itself on the signer list. paused() is false. ETH and USDT orders then call requestRandomWords (lines 166-178) on the coordinator and subscription id fixed as immutables (lines 51-54); at the block that subscription does not exist (getSubscription reverts with InvalidSubscription, 0x1f6a65b6) and the same request sent from ShopETH reverts with it, so those orders revert whatever the signature. Orders in any other ERC-20 return before the request (lines 155-163) and still take payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: processOrder has none (lines 120-136).
- Ruled out: a direct payment path without a signature: processOrder is the only payment function, and every branch follows the signature check.
- Ruled out: a fixed gas amount to the precompile: OpenZeppelin ECDSA.recover uses a plain ecrecover call that forwards all gas.
- Ruled out: a nobody-can-rotate case: contractOwner is an EOA with code empty and nonce 7 at the block, not zero or dead.
- Ruled out: the full signer list: additions emit no event, so only the owner's own entry is read; other signers may exist.
- Ruled out: ETH and USDT orders as a working path: their randomness request reverts at the block, so only other-token orders are live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
