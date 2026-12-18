---
id: acetradersubscriptionv2-1a4f0771-rotate-signer-before-migrating
format: 2
title: AceTrader discount signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Discounted subscribes revert once the stored signer's account takes real code; the admin can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a4f0771ec9f6652ebf575e351ed01e12911e80e'
  name: AceTraderSubscriptionV2
  code: verified
  code_url: https://etherscan.io/address/0x71a2668a9fb55983542c71cc630a5c8fa3f94534#code
  proxy_of: '0x71a2668a9fb55983542c71cc630a5c8fa3f94534'
  copies: 2
  family: 42bb54c7819260de7aadfe78cab04f29
  upgradeable: 'yes'
  admin: '0xba100e05c4f0f5ae272fb130f6f2e91622399ee8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 52
impact: liveness
action: Replace the discount signer with updateDiscountGateSigner before that key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x71a2668a9fb55983542c71cc630a5c8fa3f94534'
  file: packages/acetrader/src/subscriptionV2/AceTraderSubscriptionV2.sol
  line: 962
  has: address recoveredSigner = ECDSA.recover(_hashTypedDataV4(_structHash), _discountSignature.signature);
  says: the discount signature is recovered with ECDSA over the EIP-712 digest
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x71a2668a9fb55983542c71cc630a5c8fa3f94534'
  file: packages/acetrader/src/subscriptionV2/AceTraderSubscriptionV2.sol
  lines:
  - 964
  - 966
  has: if (recoveredSigner != _getSubscriptionStorage()._discountGateSigner) { revert InvalidSignature(); }
  says: the recovered address must equal the stored signer or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: optional
  source: '0x71a2668a9fb55983542c71cc630a5c8fa3f94534'
  file: packages/acetrader/src/subscriptionV2/AceTraderSubscriptionV2.sol
  lines:
  - 857
  - 859
  has: if (_discountSignature.signature.length == 0) { return false; }
  says: a call with no discount signature skips the check and pays the tier price
  for:
  - what
- id: renew
  source: '0x71a2668a9fb55983542c71cc630a5c8fa3f94534'
  file: packages/acetrader/src/subscriptionV2/AceTraderSubscriptionV2.sol
  line: 345
  has: uint256 charge) = _processSubscription(actionCtx, _discountSignature);
  says: renewals hand their discount signature to the same subscribe validation
  for:
  - what
- id: upgrade-discount
  source: '0x71a2668a9fb55983542c71cc630a5c8fa3f94534'
  file: packages/acetrader/src/subscriptionV2/AceTraderSubscriptionV2.sol
  lines:
  - 896
  - 898
  has: _validateDiscountSignature(structHash, _discountSignature);
  says: the upgrade path hands its discount digest to the same signer check
  for:
  - what
- id: setter
  source: '0x71a2668a9fb55983542c71cc630a5c8fa3f94534'
  file: packages/acetrader/src/subscriptionV2/AceTraderSubscriptionV2.sol
  lines:
  - 594
  - 598
  has: function updateDiscountGateSigner(address _discountGateSigner) external { _checkAdmin();
  says: updateDiscountGateSigner writes the key and only the admin may call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: check-admin
  source: '0x71a2668a9fb55983542c71cc630a5c8fa3f94534'
  file: packages/acetrader/src/subscriptionV2/AceTraderSubscriptionV2.sol
  lines:
  - 1381
  - 1383
  has: if (_msgSender() != _getSubscriptionStorage()._admin) revert Unauthorized();
  says: the admin check compares the caller with the stored admin address
  for:
  - action
  - evidence-2
- id: admin-info
  call: '0x1a4f0771ec9f6652ebf575e351ed01e12911e80e'
  fn: getAdminInfo()((address,address,address,address,address,address))
  is:
  - '0xba100e05c4f0f5ae272fb130f6f2e91622399ee8'
  - '0xba1a493c62f620939dcfb0d2d1f70d736ee2492a'
  - '0xba10b098f9914c8fd0d9abf8dee06cb528c787a9'
  - '0xba1a493c62f620939dcfb0d2d1f70d736ee2492a'
  - '0xf3420d79f6975c5985134bdd03db1238b8b0d3ef'
  - '0xba1550efe781a41d361d214fdd332fec606ae8a4'
  says: the stored admin, upgrader and discount signer at the block
  for:
  - evidence-2
  - what
- id: signer-storage
  storage: '0x1a4f0771ec9f6652ebf575e351ed01e12911e80e'
  slot: '0xe593166590a8c0b6da2481be92f41fd70c774e5afa8cf97404d9b34c2842a205'
  is: '0x000000000000000000000000ba1550efe781a41d361d214fdd332fec606ae8a4'
  says: the discount signer slot holds 0xba1550efe781a41d361d214fdd332fec606ae8a4
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0xba1550efe781a41d361d214fdd332fec606ae8a4'
  is: empty
  says: the stored signer is an account with no code at the block
  for:
  - action
  - evidence-3
- id: signer-nonce
  nonce: '0xba1550efe781a41d361d214fdd332fec606ae8a4'
  is: 0
  says: the signer key has never sent a transaction; such a key is presumed live
  for:
  - notes
- id: admin-code
  code: '0xba1a493c62f620939dcfb0d2d1f70d736ee2492a'
  is: empty
  says: the admin is an account with no code, so it can call the setter
  for:
  - action
  - evidence-2
- id: admin-nonce
  nonce: '0xba1a493c62f620939dcfb0d2d1f70d736ee2492a'
  is: 37
  says: the admin account has sent 37 transactions, so it is live
  for:
  - action
  - evidence-2
  - justification
- id: other-key
  call: '0x1a4f0771ec9f6652ebf575e351ed01e12911e80e'
  fn: subscribe(uint8,address,uint8,bool,(uint256,uint256,uint256,uint256,bytes))()
  args:
  - 0
  - '0xb131f4a55907b10d1f0a50d8ab8fa09ec342cd74'
  - 0
  - false
  - - 9000000000000000000
    - 22500000000000000000000
    - 1
    - 4000000000
    - '0x4e139cd8f2a6eaf0c48debcd8779cae378775e913928d05418074c4753a2e1d2245ea02ebd39a6d0d30670529f7c469638afdf7e7791c3b49ddcafbd5b82d11a1c'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x8baa579f'
  says: a valid discount signature from another key is refused with InvalidSignature
  for:
  - evidence-1
- id: no-signature
  call: '0x1a4f0771ec9f6652ebf575e351ed01e12911e80e'
  fn: subscribe(uint8,address,uint8,bool,(uint256,uint256,uint256,uint256,bytes))()
  args:
  - 0
  - '0xb131f4a55907b10d1f0a50d8ab8fa09ec342cd74'
  - 0
  - false
  - - 0
    - 0
    - 0
    - 0
    - 0x
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'ERC20: insufficient allowance'
  says: a subscribe with no discount signature passes the signature check and stops at the token allowance
  for:
  - what
- id: gate
  call: '0x1a4f0771ec9f6652ebf575e351ed01e12911e80e'
  fn: subscribe(uint8,address,uint8,bool,(uint256,uint256,uint256,uint256,bytes))()
  args:
  - 0
  - '0xb131f4a55907b10d1f0a50d8ab8fa09ec342cd74'
  - 0
  - false
  - - 9000000000000000000
    - 22500000000000000000000
    - 1
    - 4000000000
    - '0x4e139cd8f2a6eaf0c48debcd8779cae378775e913928d05418074c4753a2e1d2245ea02ebd39a6d0d30670529f7c469638afdf7e7791c3b49ddcafbd5b82d11a1c'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0x1a4f0771ec9f6652ebf575e351ed01e12911e80e':
      stateDiff:
        '0xe593166590a8c0b6da2481be92f41fd70c774e5afa8cf97404d9b34c2842a205': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: 'ERC20: insufficient allowance'
  says: with the signer slot set to that key the same signature passes the check
  for:
  - notes
- id: subscribe-entry
  selector: '0x71a2668a9fb55983542c71cc630a5c8fa3f94534'
  fn: subscribe(uint8,address,uint8,bool,(uint256,uint256,uint256,uint256,bytes))
  says: the running code has the subscribe entry that takes a discount signature
  for:
  - notes
- id: gas
  bytecode: '0x71a2668a9fb55983542c71cc630a5c8fa3f94534'
  has: 60015afa
  says: the precompile is called with all remaining gas, not a fixed amount
  for:
  - notes
- id: no-1271
  bytecode: '0x71a2668a9fb55983542c71cc630a5c8fa3f94534'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature entry
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1a4f0771, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AceTraderSubscriptionV2 at 0x1a4f0771 (ERC-1967 proxy to the verified implementation): subscribe,
    renewSubscription and upgradeSubscription take an optional discount signature that recovers with ECDSA and must
    equal the stored discount-gate signer (0xba1550ef..., a code-less account with nonce 0), which the admin role
    (0xba1a493c..., also code-less) replaces with updateDiscountGateSigner. Kept PQ-17, INFORMATIONAL: the signature
    is checked in the call that uses it, paying full price needs no signature, so nothing is locked, and a holder
    of the key must rotate it before its account takes real code. Fix: call updateDiscountGateSigner with a replacement
    key. Open question: whether the discount path is still used at the block, which only its logs show; the card
    stays a candidate. The refuter agreed.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the proxy's implementation slot, the admin and signer reads through the proxy, the stored signer slot, the code-less signer and admin with their nonces, the source lines for the recovery and the comparison, the optional-signature early return, the setter and its admin guard, a signature from another key refused, the same signature accepted once the stored signer is that key, the empty-signature path, and both ERC-1271 selectors absent. PQ-17 INFORMATIONAL follows: a stored signer with an admin-only setter whose migration stops discounted calls."
  claims: "1a47e1a3c5dd446505baf369a48e6e7450d845daf6becd7755e8787ba8a403ad"
related: []
---

## What happens

Subscribing or upgrading at a discount needs a signature from one stored signer key. If that key's account takes real code, discounted subscribes, renewals and upgrades revert until the admin replaces the key; an EIP-7702 delegation keeps working. Paying the full price needs no signature.

## Evidence

- [subscribe](https://etherscan.io/address/0x71a2668a9fb55983542c71cc630a5c8fa3f94534#code) recovers the discount signature with ECDSA and compares it with the stored signer; a valid signature from another key is refused.
- [updateDiscountGateSigner](https://etherscan.io/address/0x71a2668a9fb55983542c71cc630a5c8fa3f94534#code) replaces that key and only the admin can call it; the admin has no code and has sent 37 transactions.
- The stored signer is [0xba15…e8a4](https://etherscan.io/address/0xba1550efe781a41d361d214fdd332fec606ae8a4), an account with no code at the block.

## Reviewer notes

### Mechanism

subscribe (156-200), renewSubscription (316-362) and upgradeSubscription (256-295) take an optional DiscountSignature; when it is not empty, _validateSubscribeDiscountSignature (850-875) or _validateUpgradeDiscountSignature (877-900) builds an EIP-712 digest and _validateDiscountSignature (957-969) recovers it with OpenZeppelin's ECDSA, reverting with InvalidSignature unless the recovered address equals _discountGateSigner. OpenZeppelin's recover reverts with 'ECDSA: invalid signature' when ecrecover returns nothing, which EIP-8151 makes it do for a signer whose account has real code. updateDiscountGateSigner (594-601) writes the key and is _checkAdmin (1381-1383); the admin 0xba1a493c62f620939dcfb0d2d1f70d736ee2492a has no code and nonce 37. The stored signer 0xba1550efe781a41d361d214fdd332fec606ae8a4 (slot keccak(erc7201 namespace)+5) has no code and nonce 0. An empty signature returns false and the charge is the full tier price. A valid EIP-712 subscribe discount signed by 0x7e5f4552091a69125d5dfcb7b8c2659029395bdf reverts 0x8baa579f; with the signer slot overridden to that key the same call passes the check and stops at the MEME allowance, so the gate is the stored signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: the discount path calls ECDSA.recover only (962) and the runtime code has no isValidSignature entry.
- Ruled out: the key unset or held by an account with code: the stored signer 0xba1550...e8a4 has no code at the block and has never sent a transaction.
- Ruled out: the path closed for good: updateDiscountGateSigner is _checkAdmin and the admin 0xba1a...492a has no code and 37 transactions, so it can replace the key.
- Ruled out: a fixed gas amount on the recovery: the precompile is called with all remaining gas (60015afa), so the higher recovery price cannot make it fail.
- Ruled out: another party's signature re-checked later: the discount signature is checked in the call that uses it (873, 898), so this is not a voided-by-migration finding.
- Ruled out: users locked out: a call with no discount signature skips the check (857-859) and stops only at the token allowance.
- Ruled out: a sender's gas limit: the study's record holds no replay of a transaction of this code.
- Ruled out: an upgrade as the only fix: the upgrader is the same account as the admin, and the setter needs no upgrade.
- Ruled out: this address not in use: it answered 52 calls in 90 days; one other address runs this code, and this card is this address's own.

### Questions

- Is the discount path still used at the block? Only the DiscountSignatureConsumed event shows it; the study's trace saw one subscribe at block 26,002,647 recover the stored signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
