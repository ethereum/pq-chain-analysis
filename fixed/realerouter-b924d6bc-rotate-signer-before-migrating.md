---
id: realerouter-b924d6bc-rotate-signer-before-migrating
format: 2
title: RealeRouter maker and exchange signers must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: A trusted signer stops counting once its account takes real code; a function replaces each trusted
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb924d6bc8cb01b8c86bd5f8d8eb8dcf96de93aba'
  name: RealeRouter
  code: verified
  code_url: https://etherscan.io/address/0x4788713f42be625262c9db841d5a0268ac3e6d2b#code
  proxy_of: '0x4788713f42be625262c9db841d5a0268ac3e6d2b'
  copies: 2
  family: b4c99d2340c3cc98398be6cc5437ad23
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 149
impact: liveness
action: Delegate a new order signer or add a new exchange signer, and remove the old one, before moving a signer's
  account to real code.
evidence_level: source
checks:
- id: maker-instant
  source: '0x4788713f42be625262c9db841d5a0268ac3e6d2b'
  file: contracts/RealeRouter.sol
  lines:
  - 544
  - 546
  has: address makerSigner = orderHash.recover(makerSig);
  says: instantSettle recovers the maker signature with ECDSA and requires an authorised maker signer
  for:
  - evidence-1
  - what
- id: maker-settle
  source: '0x4788713f42be625262c9db841d5a0268ac3e6d2b'
  file: contracts/RealeRouter.sol
  lines:
  - 399
  - 401
  has: address makerSigner = authorizationHash.recover(makerSig);
  says: settle recovers the maker signature with ECDSA and requires an authorised maker signer
  for:
  - evidence-1
  - justification
- id: exch-instant
  source: '0x4788713f42be625262c9db841d5a0268ac3e6d2b'
  file: contracts/RealeRouter.sol
  lines:
  - 554
  - 555
  has: if (!_allowedExchangeSigners[platformSigner]) revert ErrorsLib.unauthorizedExchangeSigner();
  says: the exchange attestation must recover to a stored exchange signer
  for:
  - evidence-1
  - justification
  - what
- id: authz
  source: '0x4788713f42be625262c9db841d5a0268ac3e6d2b'
  file: contracts/RealeRouter.sol
  lines:
  - 813
  - 814
  has: _allowedOrderSigners[makerFundingAddress][signer];
  says: a maker signer is the funding address itself or a signer it delegated
  for:
  - evidence-1
  - what
- id: set-order
  source: '0x4788713f42be625262c9db841d5a0268ac3e6d2b'
  file: contracts/RealeRouter.sol
  line: 235
  has: _allowedOrderSigners[msg.sender][signer] = allowed;
  says: a funding address adds or removes its own delegated signers
  for:
  - action
  - evidence-2
  - justification
- id: add-exch
  source: '0x4788713f42be625262c9db841d5a0268ac3e6d2b'
  file: contracts/RealeRouter.sol
  lines:
  - 243
  - 246
  has: function addExchangeSigner(address signer) external onlyRole(STANDARD_ROLE) {
  says: a STANDARD_ROLE holder adds an exchange signer
  for:
  - action
  - evidence-2
  - justification
- id: remove-exch
  source: '0x4788713f42be625262c9db841d5a0268ac3e6d2b'
  file: contracts/RealeRouter.sol
  lines:
  - 250
  - 252
  has: function removeExchangeSigner(address signer) external onlyRole(IMMEDIATE_ROLE) {
  says: an IMMEDIATE_ROLE holder removes an exchange signer
  for:
  - action
- id: refund
  source: '0x4788713f42be625262c9db841d5a0268ac3e6d2b'
  file: contracts/RealeRouter.sol
  lines:
  - 463
  - 471
  has: IERC20(order.tokenIn).safeTransfer(order.taker, order.amountIn);
  says: escrowed tokens belong to takers and return to them after the deadline
  for:
  - whose
- id: paused
  call: '0xb924d6bc8cb01b8c86bd5f8d8eb8dcf96de93aba'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the router is not paused at the block
  for:
  - evidence-3
- id: exch-set
  call: '0xb924d6bc8cb01b8c86bd5f8d8eb8dcf96de93aba'
  fn: isAllowedExchangeSigner(address)(bool)
  args:
  - '0x246bb57065a2674b0e6512d9815be165abe8d459'
  is: 'true'
  says: 0x246b… is a trusted exchange signer at the block
  for:
  - evidence-3
- id: order-set
  call: '0xb924d6bc8cb01b8c86bd5f8d8eb8dcf96de93aba'
  fn: isAllowedOrderSigner(address,address)(bool)
  args:
  - '0x2b5cd5c6e2cf75383d21d9e93d07bb8da48a3321'
  - '0xf554ab77e77fee458b1bd4f8cb206ed74857babb'
  is: 'true'
  says: 0xf554… is a delegated order signer of the maker funding address 0x2b5c… at the block
  for:
  - evidence-3
- id: code-exch
  code: '0x246bb57065a2674b0e6512d9815be165abe8d459'
  is: empty
  says: the exchange signer holds no code at the block
  for:
  - evidence-3
- id: code-order
  code: '0xf554ab77e77fee458b1bd4f8cb206ed74857babb'
  is: empty
  says: the delegated order signer holds no code at the block
  for:
  - evidence-3
- id: old-admin
  call: '0xb924d6bc8cb01b8c86bd5f8d8eb8dcf96de93aba'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x26c45a34dc80cc7bcfc153e27688fb1bb8213c30'
  is: 'false'
  says: the deploy-time admin no longer holds the admin role
  for:
  - notes
- id: used
  tx: '0x31083b2f2038f5face801228cf1f6fd8a14d078a48e84f321b0cb99cea5f5a48'
  to: '0xb924d6bc8cb01b8c86bd5f8d8eb8dcf96de93aba'
  ok: true
  says: a real instantSettle to the router succeeded at block 26,390,360
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b924d6bc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself: the real instantSettle 0x3108… reverts under EIP-8151 with nobody migrating
    (study replay run eip8151); a rated breaks-at-activation finding (likely PQ-18, tight sender gas limit) is missing;
    justification: ''works until a trusted signer moves to real code'' is false; the card should say the backend
    must raise its gas limits before activation, and signers rotate before migrating (the card was edited after
    this answer)'
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RealeRouter: maker and exchange signatures are ECDSA-only against stored signers that setAllowedOrderSigner
    and add/removeExchangeSigner replace; INFORMATIONAL PQ-17, candidate (role holders unknown). Refuter objected
    that the justification hid a failure at activation (replay 0x31083b2f reverts under EIP-8151 alone); reader
    reworded the justification and added a question pointing to the gas row, where that failure is open. Check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: instantSettle and settle recover maker and exchange signatures with ECDSA against stored signers (RealeRouter.sol 399-401, 544-555, 813-814); setAllowedOrderSigner and add/removeExchangeSigner replace them"
  claims: "3312abd89332bc2336428992192f55c9f93a568a24131769e08665b49aea4361"
related: []
---

## What happens

The router settles trades only with an ECDSA signature from the maker's funding address or a signer it delegated, and one from a stored exchange signer. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [instantSettle and settle](https://etherscan.io/address/0x4788713f42be625262c9db841d5a0268ac3e6d2b#code) recover the maker and exchange signatures with ECDSA and compare them with stored signers.
- [setAllowedOrderSigner and addExchangeSigner](https://etherscan.io/address/0x4788713f42be625262c9db841d5a0268ac3e6d2b#code) replace the trusted keys: a funding address names its own signers, a role holder adds exchange signers.
- [At the block](https://etherscan.io/address/0xb924d6bc8cb01b8c86bd5f8d8eb8dcf96de93aba#readProxyContract) the router is not paused and trusts an exchange signer and a maker's delegated signer, neither with code.

## Reviewer notes

### Mechanism

instantSettle (lines 506-650) recovers the maker signature with ECDSA (544) and requires the funding address to be an allowed market maker and the signer to be that address or one it delegated (545-546, 808-815); it then recovers the exchange attestation (554) and requires a stored exchange signer (555). settle (399-401) checks the maker signature the same way; lock (322-323, 348-349) checks the exchange attestation. A funding address sets its own delegated signers with setAllowedOrderSigner (225-237, keyed by msg.sender); exchange signers are added by STANDARD_ROLE (243-248) and removed by IMMEDIATE_ROLE (250-254). A locked order that is not settled returns to the taker through refund after its deadline, with no signature (463-474), so a stuck signer stops trading but locks nothing.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: every check uses ECDSA recover and compares addresses (lines 322, 348, 399, 544, 554, 813-814).
- Ruled out: unused implementation: the proxy is in use (transaction 0x31083b2f2038f5face801228cf1f6fd8a14d078a48e84f321b0cb99cea5f5a48 called instantSettle at block 26,390,360) and is not paused at the block.
- Ruled out: locked funds: refund (lines 463-474) returns escrowed tokenIn to the taker after the deadline without any signature.
- Ruled out: the taker signature in instantSettle (lines 540-541) is the taker's own optional shortcut; the Permit2 path and a direct lock by the taker remain, a separate pattern not filed in this row.
- Ruled out: a rated issue beside this notice: the study's replay of transaction 0x31083b2f… reverts under EIP-8151 alone (today 347,971 gas used with a 376,046 limit; the eip8151 run reverted at 366,163), so a sender-gas-limits finding may be due; it is not cited here because the cause of the revert was not isolated.
- Ruled out: the PCSX module: moduleHandler(keccak256('pcsx')) is 0x719fb1810984907abe3afc4cc2f1d1ce27afa48c at the block; that handler runs by delegatecall and its code is not in the dossier, so its own signature checks were not reviewed.
- Ruled out: the deploy-time admin 0x26c45a34dc80cc7bcfc153e27688fb1bb8213c30 (RoleGranted at block 25,399,685) holds no role at the block, so it is not who rotates exchange signers.

### Questions

- Which accounts hold STANDARD_ROLE (adds exchange signers) and IMMEDIATE_ROLE (removes them) at block 26,438,999? Only RoleGranted/RoleRevoked logs of the proxy after block 25,399,685 show it; the deploy-time admin holds no role now.
- Settlement 0x31083b2f reverts in the study's EIP-8151 replay with no signer migrated. Its cause (the sender's gas limit or a gas budget in code) is open on this address's sender-gas-limits row, pending a replay with more gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
