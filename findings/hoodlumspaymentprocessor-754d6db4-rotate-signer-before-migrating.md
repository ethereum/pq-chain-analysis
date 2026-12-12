---
id: hoodlumspaymentprocessor-754d6db4-rotate-signer-before-migrating
format: 2
title: Unused Hoodlums payment contract stops if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner, an active account, can add
  another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x754d6db47885a05e52624a22bb9c647396618805'
  name: HoodlumsPaymentProcessor
  code: verified
  code_url: https://etherscan.io/address/0x754d6db47885a05e52624a22bb9c647396618805#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7603bbf6c100465a24b71ae56e82600521b62bfe'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigner and remove the old one with removeSigner before the signer's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x754d6db47885a05e52624a22bb9c647396618805'
  file: contracts/HoodlumsPaymentProcessor.sol
  line: 97
  has: address signer = messageHash.recover(signature);
  says: payOrder recovers the quote's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x754d6db47885a05e52624a22bb9c647396618805'
  file: contracts/HoodlumsPaymentProcessor.sol
  line: 98
  has: if (!authorizedSigners[signer]) revert InvalidSignature();
  says: the payment reverts unless the recovered address is an authorized signer
  for:
  - evidence-1
  - justification
  - what
- id: countline
  source: '0x754d6db47885a05e52624a22bb9c647396618805'
  file: contracts/HoodlumsPaymentProcessor.sol
  line: 104
  has: uint256 orderIndex = ++currentOrderCount;
  says: every paid order increments currentOrderCount
  for:
  - what
- id: addsigner
  source: '0x754d6db47885a05e52624a22bb9c647396618805'
  file: contracts/HoodlumsPaymentProcessor.sol
  lines:
  - 175
  - 177
  has: function addSigner(address signer) external onlyOwner {
  says: the owner can authorize a signer
  for:
  - action
  - justification
  - what
- id: removesigner
  source: '0x754d6db47885a05e52624a22bb9c647396618805'
  file: contracts/HoodlumsPaymentProcessor.sol
  lines:
  - 184
  - 186
  has: function removeSigner(address signer) external onlyOwner {
  says: the owner can remove a signer
  for:
  - action
- id: withdrawall
  source: '0x754d6db47885a05e52624a22bb9c647396618805'
  file: contracts/HoodlumsPaymentProcessor.sol
  line: 163
  has: function withdrawAll(address payable to) external onlyOwner nonReentrant {
  says: the owner withdraws the ETH paid in
  for:
  - whose
- id: ecrecover
  source: '0x754d6db47885a05e52624a22bb9c647396618805'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - what
- id: zero
  source: '0x754d6db47885a05e52624a22bb9c647396618805'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 191
  - 192
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery becomes the InvalidSignature error
  for:
  - what
- id: throw
  source: '0x754d6db47885a05e52624a22bb9c647396618805'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 276
  - 277
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() on that error
  for:
  - what
- id: owner
  call: '0x754d6db47885a05e52624a22bb9c647396618805'
  fn: owner()(address)
  is: '0x7603bbf6c100465a24b71ae56e82600521b62bfe'
  says: the owner at the block
  for:
  - action
  - justification
  - whose
- id: ownernonce
  nonce: '0x7603bbf6c100465a24b71ae56e82600521b62bfe'
  is: 11
  says: the owner has sent 11 transactions
  for:
  - action
  - justification
- id: ownercode
  code: '0x7603bbf6c100465a24b71ae56e82600521b62bfe'
  is: empty
  says: the owner has no code at the block
  for:
  - justification
- id: signer
  call: '0x754d6db47885a05e52624a22bb9c647396618805'
  fn: authorizedSigners(address)(bool)
  args:
  - '0x1defbd76fae518eed628d5b02a20c9baf1754d07'
  is: 'true'
  says: 0x1def…4d07 is an authorized signer at the block
  for:
  - evidence-2
  - what
- id: signercode
  code: '0x1defbd76fae518eed628d5b02a20c9baf1754d07'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: signernonce
  nonce: '0x1defbd76fae518eed628d5b02a20c9baf1754d07'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: count
  call: '0x754d6db47885a05e52624a22bb9c647396618805'
  fn: currentOrderCount()(uint256)
  is: '0'
  says: no order has ever been paid here
  for:
  - evidence-2
  - what
- id: predeploy
  code: '0x754d6db47885a05e52624a22bb9c647396618805'
  is: empty
  at: 24481681
  says: no code at block 24,481,681
  for:
  - what
- id: deployed
  code: '0x754d6db47885a05e52624a22bb9c647396618805'
  is: contract
  at: 24481682
  says: the contract exists from block 24,481,682
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x754d6db47885a05e52624a22bb9c647396618805'
  is: '0'
  says: the contract holds 0 ETH
  for:
  - whose
- id: addtx
  tx: '0x3a42d9e986c5974308fe1228bfdd42d4b9f3b46a139013968e1bba74930a2f23'
  to: '0x754d6db47885a05e52624a22bb9c647396618805'
  ok: true
  says: the transaction that authorized the signer succeeded
  for:
  - evidence-2
- id: addlog
  logs: '0x754d6db47885a05e52624a22bb9c647396618805'
  topic: '0x47d1c22a25bb3a5d4e481b9b1e6944c2eade3181a0a20b495ed61d35b5323f24'
  from: 24481682
  to: 24481682
  count: 1
  has: 1defbd76fae518eed628d5b02a20c9baf1754d07
  says: SignerAdded for 0x1def…4d07 at the deployment block 24,481,682
  for:
  - evidence-2
- id: newpre
  code: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  is: empty
  at: 24481727
  says: the second payment contract has no code at block 24,481,727
  for:
  - what
- id: newdeployed
  code: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  is: contract
  at: 24481728
  says: the second payment contract exists from block 24,481,728
  for:
  - what
- id: newadmin
  call: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x7603bbf6c100465a24b71ae56e82600521b62bfe'
  is: 'true'
  says: this contract's owner holds the admin role of the second payment contract
  for:
  - what
- id: newsigner
  call: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  fn: authorizedSigners(address)(bool)
  args:
  - '0x1defbd76fae518eed628d5b02a20c9baf1754d07'
  is: 'true'
  says: the second payment contract trusts the same signer
  for:
  - what
- id: newcount
  call: '0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd'
  fn: currentOrderCount()(uint256)
  is: '1'
  says: the second payment contract has recorded 1 order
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
- who: r-754d6db4, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''the owner runs a second payment contract'' overstates it. The same owner deployed 0x84f3…3ddd
    46 blocks later (block 24,481,728) and it trusts the same signer. But its only order was the owner paying itself
    0.007 ETH (block 24,482,449), withdrawn at 24,482,694, and it holds 0 ETH. The card should say: ''the same owner
    deployed a second payment contract 46 blocks later that trusts the same signer; its one order was the owner''s
    own payment.'' (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HoodlumsPaymentProcessor (first deployment): payOrder takes a payment only with a quote that
    ECDSA recovers to an authorized signer 0x1def (no code); a zero recovery reverts ECDSAInvalidSignature(). The
    owner (EOA, nonce 11) can swap signers. Live but unused: currentOrderCount 0 since block 24,481,682; holds 0
    ETH. LOW -> INFORMATIONAL PQ-17, liveness. The refuter objected that ''the owner runs a second payment contract''
    overstated it (its one order was the owner''s own payment); I reworded it (''the owner then deployed a second
    payment contract with the same signer'') and resubmitted.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: payOrder's live ECDSA-only signer gate and owner rotation functions match PQ-17; pinned reads confirm the authorized signer, owner and zero orders, with no duplicate finding."
  claims: "851c8dc8203aadc5e0a01fa54006d1d5a5b197d470d7dcef0a85dd8abfb5df47"
related: []
---

## What happens

Buyers pay ETH for an order only with a quote signed by a signer the owner authorized. If the signer's account takes real code, quotes fail; an EIP-7702 delegation keeps working. No order paid since block 24,481,682; the owner then deployed a second payment contract with the same signer.

## Evidence

- [payOrder](https://etherscan.io/address/0x754d6db47885a05e52624a22bb9c647396618805#code) recovers the quote with ECDSA and reverts unless the recovered address is an authorized signer.
- The owner authorized signer 0x1def…4d07 in [this transaction](https://etherscan.io/tx/0x3a42d9e986c5974308fe1228bfdd42d4b9f3b46a139013968e1bba74930a2f23) at deployment; the order count is still 0.

## Reviewer notes

### Mechanism

payOrder (lines 73-121) requires msg.value equal to a non-zero price, an unpaid order id and an unused signature, recovers the EIP-191 hash of (orderId, price, this address, chain id) with OpenZeppelin 5.5 ECDSA.recover (line 97) and reverts InvalidSignature unless authorizedSigners holds the result (line 98). Under EIP-8151 ecrecover returns zero for a signer with real code; tryRecover maps zero to InvalidSignature and recover reverts ECDSAInvalidSignature(). addSigner and removeSigner (onlyOwner) change the set. At the block the owner 0x7603…2bfe is an account with no code and nonce 11; signer 0x1def…4d07 is authorized, has no code and has sent nothing. Nothing pauses payOrder, so the signed path is live, but currentOrderCount, which every payment increments, is 0 and the contract holds 0 ETH. The owner holds the admin role of 0x84f3…3ddd, a payment contract deployed at block 24,481,728 that trusts the same signer and has recorded 1 order. ETH paid here is withdrawn by the owner (withdraw, withdrawAll); refunds are the owner's choice.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: payOrder has none (lines 97-98), only ECDSA recovery.
- Ruled out: a direct path: receive() accepts ETH but records no order; only payOrder with a signer's quote records one.
- Ruled out: path closed: nothing pauses payOrder and the signer is authorized at the block, so the path is live though unused.
- Ruled out: breaks by itself: recovery goes through Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: the second payment contract 0x84f3e348f8bdce65de00b2f1428cadf1743c3ddd trusts the same signer and is a separate row; nothing about it beyond the reads cited is claimed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
