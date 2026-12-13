---
id: v3automation-84c4c905-signed-shortcut-lost
format: 2
title: Position owners whose accounts take real code lose signed automation orders
status: confirmed
severity: INFORMATIONAL
justification: Only owners who move their accounts to real code lose automated orders; they still manage positions
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84c4c905fc18313f0a8e20855a067b7caaca5922'
  name: V3Automation
  code: verified
  code_url: https://etherscan.io/address/0x84c4c905fc18313f0a8e20855a067b7caaca5922#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 116
impact: liveness
action: Tell position owners that signed orders stop once their account takes real code, or accept ERC-1271 orders
  from them.
evidence_level: source
checks:
- id: exec
  source: '0x84c4c905fc18313f0a8e20855a067b7caaca5922'
  file: src/V3Automation.sol
  lines:
  - 84
  - 88
  has: function execute(ExecuteParams calldata params) public payable onlyRole(OPERATOR_ROLE) whenNotPaused { require(_isWhitelistedNfpm(address(params.nfpm)));
    address positionOwner = params.nfpm.ownerOf(params.tokenId); _validateOrder(params.abiEncodedUserOrder, params.orderSignature,
    positionOwner); _execute(params, positionOwner);
  says: only an operator, while not paused, executes an order validated against the position's owner
  for:
  - evidence-1
  - what
- id: validate
  source: '0x84c4c905fc18313f0a8e20855a067b7caaca5922'
  file: src/V3Automation.sol
  lines:
  - 435
  - 436
  has: address userAddress = _recover(abiEncodedUserOrder, orderSignature); require(userAddress == actor);
  says: the recovered signer must equal the owner (or the caller, for cancelOrder)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x84c4c905fc18313f0a8e20855a067b7caaca5922'
  file: src/EIP712.sol
  lines:
  - 19
  - 21
  has: bytes32 digest = _hashTypedDataV4(StructHash._hash(order)); return ECDSA.recover(digest, signature);
  says: the order signature is recovered with ECDSA only
  for:
  - evidence-1
  - what
- id: cancel
  source: '0x84c4c905fc18313f0a8e20855a067b7caaca5922'
  file: src/V3Automation.sol
  lines:
  - 440
  - 442
  has: _validateOrder(abiEncodedUserOrder, orderSignature, msg.sender); _cancelledOrder[keccak256(orderSignature)]
    = true;
  says: cancelOrder requires the recovered signer to be the caller
  for:
  - evidence-1
- id: take
  source: '0x84c4c905fc18313f0a8e20855a067b7caaca5922'
  file: src/V3Automation.sol
  line: 92
  has: params.nfpm.transferFrom(positionOwner, address(this), params.tokenId);
  says: the position acted on is the owner's NFT
  for:
  - whose
- id: giveback
  source: '0x84c4c905fc18313f0a8e20855a067b7caaca5922'
  file: src/V3Automation.sol
  line: 427
  has: params.nfpm.transferFrom(address(this), positionOwner, params.tokenId);
  says: the NFT goes back to the owner
  for:
  - whose
- id: no1271
  bytecode: '0x84c4c905fc18313f0a8e20855a067b7caaca5922'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - action
- id: paused
  call: '0x84c4c905fc18313f0a8e20855a067b7caaca5922'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: wl0
  storage: '0x84c4c905fc18313f0a8e20855a067b7caaca5922'
  slot: '0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ace'
  is: '0xc36442b4a4522e871399cd717abdd847ab11fe88'
  says: the first entry of the position-manager whitelist is Uniswap V3's position manager
  for:
  - what
- id: op-role
  call: '0x84c4c905fc18313f0a8e20855a067b7caaca5922'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x4b82847c82087ea19418bed079966810f64f39f4'
  is: true
  says: the sender of the order of 2026-11-14 holds OPERATOR_ROLE at the block
  for:
  - evidence-2
- id: admin-role
  call: '0x84c4c905fc18313f0a8e20855a067b7caaca5922'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xb40596162ab7ec3b6ef0f99d8ecc8e9c7bef2a08'
  is: true
  says: 0xb4059616 holds ADMIN_ROLE, which can pause, unpause and set the whitelist
  for:
  - notes
- id: default-admin
  call: '0x84c4c905fc18313f0a8e20855a067b7caaca5922'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb40596162ab7ec3b6ef0f99d8ecc8e9c7bef2a08'
  is: true
  says: 0xb4059616 holds DEFAULT_ADMIN_ROLE, the admin of OPERATOR_ROLE
  for:
  - notes
- id: tx-ok
  tx: '0xac566762d0f7b2b9d5c505bd8f0e1044c8bcf34027804a18b45c42f1a68f00be'
  to: '0x84c4c905fc18313f0a8e20855a067b7caaca5922'
  ok: true
  says: a call to execute succeeded on 2026-11-14
  for:
  - evidence-2
- id: owner
  call: '0xc36442b4a4522e871399cd717abdd847ab11fe88'
  fn: ownerOf(uint256)(address)
  args:
  - 1377404
  is: '0x20c84a6d8e1f120a1e2923962e31a3c6f08a5f9b'
  says: the position of that order belongs to 0x20c84a6d
  for:
  - evidence-2
- id: signer-code
  code: '0x20c84a6d8e1f120a1e2923962e31a3c6f08a5f9b'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: that owner's account holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
- id: collect-owner
  call: '0xc36442b4a4522e871399cd717abdd847ab11fe88'
  fn: collect((uint256,address,uint128,uint128))(uint256,uint256)
  args:
  - - 1377404
    - '0x20c84a6d8e1f120a1e2923962e31a3c6f08a5f9b'
    - 340282366920938463463374607431768211455
    - 340282366920938463463374607431768211455
  from: '0x20c84a6d8e1f120a1e2923962e31a3c6f08a5f9b'
  is:
  - 0
  - 0
  says: the owner calls Uniswap's position manager on its position directly, without a signature
  for:
  - justification
  - what
- id: collect-other
  call: '0xc36442b4a4522e871399cd717abdd847ab11fe88'
  fn: collect((uint256,address,uint128,uint128))(uint256,uint256)
  args:
  - - 1377404
    - '0x20c84a6d8e1f120a1e2923962e31a3c6f08a5f9b'
    - 340282366920938463463374607431768211455
    - 340282366920938463463374607431768211455
  from: '0x4b82847c82087ea19418bed079966810f64f39f4'
  reverts_with: Not approved
  says: a caller that is not the owner or approved cannot do the same
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-84c4c905, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. V3Automation 0x84c4c905 acts on a Uniswap V3 position only when an operator
    brings an order that ecrecover attributes to the position''s owner, with no ERC-1271 path; an owner whose account
    takes real code loses automated orders but can still manage the position directly on Uniswap''s position manager:
    PQ-19, INFORMATIONAL. The path is live (not paused, operator role held). The refuter agreed with no objections,
    noting the card leaves upgradeable unestablished although the code has no upgrade path.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute and cancelOrder require ECDSA.recover to equal owner/caller (V3Automation.sol:84-88,430-442; EIP712.sol:19-21), no 1271; live: not paused, operator role, tx 0xac5667 is execute"
  claims: "38d00229f909437e2e4b9fd891b18b29faa86428bb6cc3d67938c9ceb65111f8"
related: []
---

## What happens

Its operator rebalances, compounds or exits a Uniswap V3 position on an ECDSA order its owner signed; it is live, not paused. An owner whose account takes real code stops counting; an EIP-7702 delegation still works, and the owner can still manage the position directly.

## Evidence

- [execute](https://etherscan.io/address/0x84c4c905fc18313f0a8e20855a067b7caaca5922#code) recovers the order's signer and requires it to be the position's owner; cancelOrder checks the caller the same way.
- [An order executed on 2026-11-14](https://etherscan.io/tx/0xac566762d0f7b2b9d5c505bd8f0e1044c8bcf34027804a18b45c42f1a68f00be) for an owner whose account holds an EIP-7702 delegation.

## Reviewer notes

### Mechanism

execute (V3Automation.sol, line 84) is restricted to OPERATOR_ROLE and whenNotPaused, and requires a whitelisted position manager (line 85). It reads the position's owner with ownerOf (line 86) and calls _validateOrder (lines 430-438), which recovers the EIP-712 order signature with OpenZeppelin ECDSA.recover (EIP712.sol, lines 19-21) and requires the recovered address to equal the owner. It then pulls the NFT from the owner (line 92), acts, and sends the NFT back (line 427). cancelOrder (lines 440-444) recovers the signature and requires it to equal msg.sender. No ERC-1271 path exists. Under EIP-8151 an owner whose account takes real code recovers nothing, so its orders and cancels revert; an EIP-7702 delegation still recovers. Guards at block 26,438,999: paused() is false; the whitelist holds the Uniswap V3 position manager 0xc36442b4 and two others; operator 0x4b82847c holds OPERATOR_ROLE (nonce 6,532) and sent the order of 2026-11-14. Setters: pause/unpause and setWhitelistNfpm need ADMIN_ROLE, which the EOA 0xb4059616 holds; it also holds DEFAULT_ADMIN_ROLE, the admin of OPERATOR_ROLE, so it can grant or revoke operators. The direct act stays open: the owner calls the position manager itself (collect from the owner succeeds; from others it reverts Not approved), and can stop automation by revoking the NFT approval.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover through ECDSA.recover (EIP712.sol line 21), which forwards all gas.
- Ruled out: a sender gas limit: the order of 2026-11-14 used 1,191,605 gas of a 1,644,766 limit, one recovery; the study has no replay for it.
- Ruled out: an ERC-1271 path for owners with code: the runtime code has no 1626ba7e (no1271), and _validateOrder (lines 430-438) only compares the recovered address.
- Ruled out: a signature held and relied on later: the order is checked in the same call that uses it, and the owner can cancel or revoke the NFT approval without migrating.
- Ruled out: an implementation or retired copy: the address is not a proxy, is initialized (slot 8 is 1) and was called in November 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
