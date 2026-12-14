---
id: hoodlumspaymentprocessor-84f3e348-rotate-signer-before-migrating
format: 2
title: Signed order payments refuse a signer whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer's account takes real code; operators can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  name: HoodlumsPaymentProcessor
  code: verified
  code_url: https://etherscan.io/address/0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigner and remove the old one before that signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  file: contracts/HoodlumsPaymentProcessor.sol
  line: 105
  has: address signer = hash.recover(signature);
  says: payOrder recovers the signer of the EIP-712 payment pass with OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: gate
  source: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  file: contracts/HoodlumsPaymentProcessor.sol
  line: 107
  has: if (!authorizedSigners[signer]) revert InvalidSignature();
  says: the payment is accepted only if the recovered address is a stored authorized signer
  for:
  - evidence-1
  - justification
  - what
- id: guards
  source: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  file: contracts/HoodlumsPaymentProcessor.sol
  lines:
  - 93
  - 98
  has: if (block.timestamp > deadline) revert SignatureExpired();
  says: the other guards of payOrder are the exact price, a non-zero price, the pass deadline and an unpaid order
    id; none is a pause or a phase
  for:
  - what
- id: ecrecover
  source: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero result of the ecrecover precompile is reported as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 276
  - 277
  has: revert ECDSAInvalidSignature();
  says: recover reverts ECDSAInvalidSignature on that error, before payOrder compares any signer
  for:
  - what
- id: add
  source: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  file: contracts/HoodlumsPaymentProcessor.sol
  lines:
  - 177
  - 179
  has: function addSigner(address signer) external onlyRole(OPERATOR_ROLE) {
  says: an OPERATOR_ROLE holder adds a signer
  for:
  - action
  - evidence-1
  - justification
- id: remove
  source: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  file: contracts/HoodlumsPaymentProcessor.sol
  lines:
  - 186
  - 188
  has: authorizedSigners[signer] = false;
  says: an OPERATOR_ROLE holder removes a signer
  for:
  - action
  - evidence-1
  - justification
- id: grant
  source: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 120
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the admin role of a role grants it
  for:
  - notes
- id: opadmin
  call: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: OPERATOR_ROLE is granted by DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: s1
  call: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  fn: authorizedSigners(address)(bool)
  args:
  - '0x1defbd76fae518eed628d5b02a20c9baf1754d07'
  is: 'true'
  says: 0x1def...4d07 is an authorized signer at the block
  for:
  - what
- id: s2
  call: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  fn: authorizedSigners(address)(bool)
  args:
  - '0xb2955792213e5a6f246f2760e7729d0b8f73c599'
  is: 'true'
  says: 0xb295...c599 is an authorized signer at the block
  for:
  - evidence-2
  - what
- id: s1code
  code: '0x1defbd76fae518eed628d5b02a20c9baf1754d07'
  is: empty
  says: signer 0x1def...4d07 has no code at the block
  for:
  - what
- id: s2code
  code: '0xb2955792213e5a6f246f2760e7729d0b8f73c599'
  is: empty
  says: signer 0xb295...c599 has no code at the block
  for:
  - what
- id: s1op
  call: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x1defbd76fae518eed628d5b02a20c9baf1754d07'
  is: 'true'
  says: signer 0x1def...4d07 also holds OPERATOR_ROLE
  for:
  - action
  - justification
- id: s2op
  call: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xb2955792213e5a6f246f2760e7729d0b8f73c599'
  is: 'true'
  says: signer 0xb295...c599 also holds OPERATOR_ROLE
  for:
  - action
  - justification
- id: admin
  call: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x7603bbf6c100465a24b71ae56e82600521b62bfe'
  is: 'true'
  says: 0x7603...2bfe holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: adminop
  call: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x7603bbf6c100465a24b71ae56e82600521b62bfe'
  is: 'true'
  says: 0x7603...2bfe holds OPERATOR_ROLE
  for:
  - action
  - justification
- id: adminwd
  call: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x10dac8c06a04bec0b551627dad28bc00d6516b0caacd1c7b345fcdb5211334e4'
  - '0x7603bbf6c100465a24b71ae56e82600521b62bfe'
  is: 'true'
  says: 0x7603...2bfe holds WITHDRAWER_ROLE
  for:
  - whose
- id: adminnonce
  nonce: '0x7603bbf6c100465a24b71ae56e82600521b62bfe'
  is: 11
  says: the admin is an account that has sent 11 transactions
  for:
  - action
  - justification
- id: withdrawall
  source: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  file: contracts/HoodlumsPaymentProcessor.sol
  lines:
  - 165
  - 169
  has: '(bool success, ) = to.call{value: balance}("");'
  says: a WITHDRAWER_ROLE holder sends the whole ETH balance wherever it chooses
  for:
  - whose
- id: count
  call: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  fn: currentOrderCount()(uint256)
  is: '1'
  says: one order has been paid since deployment
  for:
  - evidence-2
- id: paid
  call: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  fn: isOrderPaid(string)(bool)
  args:
  - f883d6af-06e7-4445-b77d-551a9cc6fafe
  is: 'true'
  says: the order id paid in the cited transaction is recorded as paid
  for:
  - evidence-2
- id: tx
  tx: '0xf31a3d9b92f165c1808213a59f2fd51f150a49cbdd4027e38f2f97b58507cb98'
  to: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  ok: true
  says: the payOrder call for that order id succeeded
  for:
  - evidence-2
- id: txsigner
  call: '0x0000000000000000000000000000000000000001'
  data: '0x114caef21d5894014ed6d1f89ba37abff64ccd6ac157595a8fbe016c07b4bbbb000000000000000000000000000000000000000000000000000000000000001bf125c00667e62480e8f3595334e7a3183990e09d42454c73824a8370e23ab09a1593b62f11955cc03052e3cce049504094da37bca57aa7e8d1ea3f52d3efa6f5'
  is: '0x000000000000000000000000b2955792213e5a6f246f2760e7729d0b8f73c599'
  says: the pass in that transaction, over its EIP-712 digest, recovers signer 0xb295...c599
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  is: '0'
  says: the contract holds 0 wei at the block
  for:
  - notes
- id: receive
  source: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  file: contracts/HoodlumsPaymentProcessor.sol
  lines:
  - 221
  - 223
  has: revert UsePayOrder();
  says: plain ETH transfers are refused; payments go through payOrder
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-84f3e348, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HoodlumsPaymentProcessor: payOrder takes ETH only with an EIP-712 pass that ECDSA recovers to
    an authorized signer; no ERC-1271. Operators (the admin, a live EOA with 11 transactions, and both signers)
    can replace signers with addSigner and removeSigner. Live: no pause, and at least two signers without code are
    set. One past payment, which looks like a test, was withdrawn; the contract holds 0. LOW -> INFORMATIONAL PQ-17,
    liveness. The refuter agreed and rebuilt the cited payment''s digest. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: payOrder's ECDSA gate and pinned signer/role checks establish a live, replaceable signer path affected by real-code migration under PQ-17; no duplicate is filed."
  claims: "769d93230fc4816131c4bd8735c229ed43d4d452029b6625b53d40ceae18af20"
related: []
---

## What happens

This contract takes ETH payments for orders only with a pass signed by a stored signer key; at least two signers are set and payments are open at this block. If a signer's account takes real code, its passes are refused; an EIP-7702 delegation keeps working.

## Evidence

- [payOrder](https://etherscan.io/address/0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd#code) takes a payment only if ECDSA recovers an authorized signer; operators use addSigner and removeSigner.
- [The one order paid so far](https://etherscan.io/tx/0xf31a3d9b92f165c1808213a59f2fd51f150a49cbdd4027e38f2f97b58507cb98) carries a pass from signer 0xb295…c599, still authorized at this block.

## Reviewer notes

### Mechanism

payOrder (lines 87-127) requires the exact non-zero price, an unexpired deadline and an unpaid order id (93-98), recovers the EIP-712 pass with OpenZeppelin ECDSA (105) and requires authorizedSigners[signer] (107). There is no pause or phase. Under EIP-8151 ecrecover returns zero for a signer with real code, so ECDSA.recover reverts ECDSAInvalidSignature (ECDSA.sol 190-192, 276-277) before any signer comparison; that signer's passes stop counting while the other signers' keep working. At the block at least two signers are authorized, 0x1def...4d07 and 0xb295...c599, both accounts without code; each also holds OPERATOR_ROLE. addSigner and removeSigner (177-190) are OPERATOR_ROLE only, so the signed path is live and its keys replaceable. OPERATOR_ROLE is administered by DEFAULT_ADMIN_ROLE, held with OPERATOR_ROLE and WITHDRAWER_ROLE by 0x7603...2bfe, an account that has sent 11 transactions. One order has been paid since deployment; its pass recovers 0xb295...c599. The contract holds 0 wei; withdrawAll lets a WITHDRAWER_ROLE holder take the whole ETH balance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: payOrder has none, only ECDSA recovery (lines 105-107).
- Ruled out: another way to pay: receive() reverts UsePayOrder (line 221-223) and no other function records an order.
- Ruled out: breaks by itself: Solidity's ecrecover forwards all gas, so no fixed gas amount; refunds and withdrawals need no signature.
- Ruled out: path closed: at least two authorized signers without code are set, and payOrder has no pause, so the path is live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
