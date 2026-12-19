---
id: trade-4e1a4f75-rotate-signer-before-migrating
format: 2
title: 'Trade: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e1a4f750406fadd5a2e534c33fe40e6d284784c'
  name: Trade
  code: verified
  code_url: https://etherscan.io/address/0x4e1a4f750406fadd5a2e534c33fe40e6d284784c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x364ecd7fbb15b62d667a68c216755fb3b6195633'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4e1a4f750406fadd5a2e534c33fe40e6d284784c'
  file: contracts/Trade.sol
  line: 501
  has: signer == getSigner(hash, sign),
  says: verifyOwnerSign recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4e1a4f750406fadd5a2e534c33fe40e6d284784c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4e1a4f750406fadd5a2e534c33fe40e6d284784c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4e1a4f750406fadd5a2e534c33fe40e6d284784c'
  file: contracts/Trade.sol
  line: 237
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4e1a4f750406fadd5a2e534c33fe40e6d284784c'
  fn: signer()(address)
  is: '0xe25b1e128c143fecf49352b6df0e2b71ed08f122'
  says: The signer it keeps in storage is 0xe25b1e128c143fecf49352b6df0e2b71ed08f122 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xe25b1e128c143fecf49352b6df0e2b71ed08f122'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pay-call
  source: '0x4e1a4f750406fadd5a2e534c33fe40e6d284784c'
  file: contracts/Trade.sol
  lines:
  - 717
  - 724
  has: transferProxy.erc20safeTransferFrom( IERC20(order.erc20Address), erc20TokenFrom, order.seller, fee.assetFee.mul(1000 - referral.referralFee).div(1000) );
  says: tradeAsset always ends by paying the seller through the transfer proxy
  for:
  - what
  - evidence-1
  - notes
- id: proxy-now
  call: '0x4e1a4f750406fadd5a2e534c33fe40e6d284784c'
  fn: transferProxy()(address)
  is: '0x9cf4f4fc1294f6eccb19a81d77530b7f7e4c86f0'
  says: Trade pays through the proxy 0x9cf4…86f0 at the block
  for:
  - what
  - evidence-3
  - notes
- id: proxy-condition
  source: '0x9cf4f4fc1294f6eccb19a81d77530b7f7e4c86f0'
  file: contracts/TransferProxy.sol
  lines:
  - 109
  - 114
  has: function erc20safeTransferFrom( IERC20 token, address from, address to, uint256 value ) external override onlyRole("OPERATOR_ROLE") {
  says: the proxy accepts a payment only from a holder of its operator role
  for:
  - what
  - evidence-1
  - notes
- id: operator-role-now
  call: '0x9cf4f4fc1294f6eccb19a81d77530b7f7e4c86f0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x4f50455241544f525f524f4c4500000000000000000000000000000000000000'
  - '0x4e1a4f750406fadd5a2e534c33fe40e6d284784c'
  is: false
  says: Trade does not hold the proxy's operator role at the block, so every signed trade reverts
  for:
  - what
  - evidence-3
  - notes
- id: operator-now
  call: '0x9cf4f4fc1294f6eccb19a81d77530b7f7e4c86f0'
  fn: operator()(address)
  is: '0xddae6ce9fcebfba23cefd660f6e7bc497f5e146d'
  says: the proxy's operator at the block is another Trade contract
  for:
  - notes
- id: proxy-setter
  source: '0x4e1a4f750406fadd5a2e534c33fe40e6d284784c'
  file: contracts/Trade.sol
  lines:
  - 187
  - 190
  has: function setTransferProxy( address _transferProxy ) external onlyRole("ADMIN_ROLE") { transferProxy = ITransferProxy(_transferProxy);
  says: a holder of ADMIN_ROLE can point Trade at another proxy
  for:
  - what
  - evidence-2
  - notes
- id: operator-setter
  source: '0x9cf4f4fc1294f6eccb19a81d77530b7f7e4c86f0'
  file: contracts/TransferProxy.sol
  lines:
  - 24
  - 26
  has: function changeOperator(address _operator) external onlyRole("ADMIN_ROLE")
  says: the proxy's admin can make another address its operator
  for:
  - what
  - notes
- id: admin-role
  call: '0x4e1a4f750406fadd5a2e534c33fe40e6d284784c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x41444d494e5f524f4c4500000000000000000000000000000000000000000000'
  - '0x364ecd7fbb15b62d667a68c216755fb3b6195633'
  is: true
  says: 0x364e…5633 holds ADMIN_ROLE on Trade at the block
  for:
  - what
  - evidence-2
  - evidence-3
  - notes
- id: proxy-admin-role
  call: '0x9cf4f4fc1294f6eccb19a81d77530b7f7e4c86f0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x41444d494e5f524f4c4500000000000000000000000000000000000000000000'
  - '0x364ecd7fbb15b62d667a68c216755fb3b6195633'
  is: true
  says: 0x364e…5633 also holds ADMIN_ROLE on the proxy at the block
  for:
  - evidence-3
  - notes
- id: owner
  call: '0x4e1a4f750406fadd5a2e534c33fe40e6d284784c'
  fn: owner()(address)
  is: '0x364ecd7fbb15b62d667a68c216755fb3b6195633'
  says: the owner at the block
  for:
  - evidence-3
  - notes
- id: owner-code
  code: '0x364ecd7fbb15b62d667a68c216755fb3b6195633'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x364ecd7fbb15b62d667a68c216755fb3b6195633'
  min: 1
  says: the admin's account has sent transactions, so it can restore the path
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyOwnerSign (Trade.sol:501) recovers the stored signer, no 1271 selector; tradeAsset pays via a proxy gated by OPERATOR_ROLE Trade lacks; admin can restore it; changeSigner (237) rotates"
  claims: "e256442d2f048678b028499d0f838f3354c448417d4df00704d643906a12892d"
related: []
---

## What happens

Trade checks the stored signer's ECDSA signature in verifyOwnerSign, but its signed trades are shut at the block: each one pays through a transfer proxy that does not let this contract call it. The admin can point Trade at a proxy that does; then a signer that takes real code breaks them.

## Evidence

- [mintAndBuyAsset and mintAndExecuteBid](https://etherscan.io/address/0x4e1a4f750406fadd5a2e534c33fe40e6d284784c#code) check the signer's ECDSA signature, then pay through a transfer proxy that accepts only callers with its operator role.
- [setTransferProxy and changeSigner](https://etherscan.io/address/0x4e1a4f750406fadd5a2e534c33fe40e6d284784c#code) let role holders switch the proxy (the admin role) and replace the signer (the signer role).
- At the block Trade lacks the operator role on its [proxy](https://etherscan.io/address/0x9cf4f4fc1294f6eccb19a81d77530b7f7e4c86f0#code); the admin of both is [0x364e…5633](https://etherscan.io/address/0x364ecd7fbb15b62d667a68c216755fb3b6195633), an account without code.

## Reviewer notes

### Mechanism

verifyOwnerSign (contracts/Trade.sol, line 491) recovers a signer on line 501 and tests it on line 501 against the signer it keeps in storage (signer() returns 0xe25b1e128c143fecf49352b6df0e2b71ed08f122). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/Trade.sol, line 237) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: tradeAsset ends with an unconditional transferProxy.erc20safeTransferFrom (line 719), which the proxy 0x9cf4…86f0 gates with onlyRole("OPERATOR_ROLE") (TransferProxy.sol line 114); at the block hasRole(OPERATOR_ROLE, Trade) is false and the proxy's operator is another Trade, 0xddae…146d. The holder of ADMIN_ROLE, 0x364e…5633, an account without code that has sent transactions, can point Trade at another proxy with setTransferProxy (line 187) or make it the operator with the proxy's changeOperator (line 24); the path is not closed for good.
- Ruled out: It last recovered a signature on record on 2023-08-18, recovering 0xd4cc…7db3; 0 transactions called the address in the 90 days before the block. 3 different addresses were recovered on record (a wrong signature recovers a random one).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#517) states the missing operator role on the transfer proxy and the admin's way to restore it; migration notice and rating stand.
