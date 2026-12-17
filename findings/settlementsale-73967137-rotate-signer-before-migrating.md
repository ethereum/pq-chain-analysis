---
id: settlementsale-73967137-rotate-signer-before-migrating
format: 2
title: 'Ended SettlementSale: replace the permit signer before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the permit signer moves to real code; the admin can grant the role to another key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x739671374466aceb2c58b9449e310089f9a0601d'
  name: SettlementSale
  code: verified
  code_url: https://etherscan.io/address/0x0e8e60b7f861d993ff3ecd666d5eee9d7317c832#code
  proxy_of: '0x0e8e60b7f861d993ff3ecd666d5eee9d7317c832'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before the signer's account moves to real code, have the admin 0xc9fd…addd grant the purchase permit signer
  role to another key.
evidence_level: source
checks:
- id: clone-code
  bytecode: '0x739671374466aceb2c58b9449e310089f9a0601d'
  has: 363d3d373d3d3d363d730e8e60b7f861d993ff3ecd666d5eee9d7317c8325af4
  says: this address is a minimal proxy that runs the SettlementSale code of 0x0e8e…c832
  for:
  - evidence-1
  - what
- id: bid-fn
  source: '0x0e8e60b7f861d993ff3ecd666d5eee9d7317c832'
  file: src/sales/SettlementSale.sol
  lines:
  - 617
  - 618
  has: uint256 amountDelta = _processBid(token, bid, purchasePermit, purchasePermitSignature);
  says: a bid needs the Commitment stage and goes through _processBid with the purchase permit
  for:
  - what
- id: sender
  source: '0x0e8e60b7f861d993ff3ecd666d5eee9d7317c832'
  file: src/sales/SettlementSale.sol
  line: 719
  has: if (permit.wallet != msg.sender) {
  says: the caller must be the wallet named in the permit
  for:
  - notes
- id: recover
  source: '0x0e8e60b7f861d993ff3ecd666d5eee9d7317c832'
  file: src/sales/permits/PurchasePermitV3.sol
  line: 40
  has: return ECDSA.recover(digest(permit), signature);
  says: the permit signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x0e8e60b7f861d993ff3ecd666d5eee9d7317c832'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin
  for:
  - what
- id: zero-check
  source: '0x0e8e60b7f861d993ff3ecd666d5eee9d7317c832'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 143
  has: if (signer == address(0)) {
  says: a recovery that returns no address is an error
  for:
  - what
- id: zero-revert
  source: '0x0e8e60b7f861d993ff3ecd666d5eee9d7317c832'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 167
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover then reverts
  for:
  - what
- id: match
  source: '0x0e8e60b7f861d993ff3ecd666d5eee9d7317c832'
  file: src/sales/SettlementSale.sol
  lines:
  - 723
  - 724
  has: if (!hasRole(PURCHASE_PERMIT_SIGNER_ROLE, recoveredSigner)) {
  says: the recovered address must hold the purchase permit signer role
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0e8e60b7f861d993ff3ecd666d5eee9d7317c832'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0e8e60b7f861d993ff3ecd666d5eee9d7317c832'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer-count
  call: '0x739671374466aceb2c58b9449e310089f9a0601d'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386'
  is: 1
  says: one address holds the purchase permit signer role
  for:
  - what
- id: signer
  call: '0x739671374466aceb2c58b9449e310089f9a0601d'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386'
  - 0
  is: '0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c'
  says: the purchase permit signer is 0x9a19…e24c
  for:
  - justification
  - what
- id: signer-code
  code: '0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c'
  is: empty
  says: the signer has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x9a1964e04d10ccfe1a9ce300d943f71c6e3ae24c'
  is: 0
  says: the signer has nonce 0; it signs off chain
  for:
  - notes
- id: admin-count
  call: '0x739671374466aceb2c58b9449e310089f9a0601d'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one address holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: admin
  call: '0x739671374466aceb2c58b9449e310089f9a0601d'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xc9fdf57e36853edca79248b35c4c59dd9a0daddd'
  says: the admin is 0xc9fd…addd
  for:
  - action
  - evidence-2
  - justification
- id: admin-code
  code: '0xc9fdf57e36853edca79248b35c4c59dd9a0daddd'
  is: empty
  says: the admin has no code
  for:
  - action
  - evidence-2
- id: admin-nonce
  nonce: '0xc9fdf57e36853edca79248b35c4c59dd9a0daddd'
  is: 78
  says: the admin has sent 78 transactions
  for:
  - notes
- id: role-admin
  call: '0x739671374466aceb2c58b9449e310089f9a0601d'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xb0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
- id: grant-src
  source: '0x0e8e60b7f861d993ff3ecd666d5eee9d7317c832'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: grantRole is open to the role's admin
  for:
  - action
  - evidence-2
  - justification
- id: grant-ok
  call: '0x739671374466aceb2c58b9449e310089f9a0601d'
  data: '0x2f2ff15db0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xc9fdf57e36853edca79248b35c4c59dd9a0daddd'
  is: 0x
  says: the admin's grantRole of the signer role to another address succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant-other
  call: '0x739671374466aceb2c58b9449e310089f9a0601d'
  data: '0x2f2ff15db0162d5e61a8d5e2c26413420aa1072eaa0a79f8be9b289410cf8a1b65ce5386000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a plain address cannot grant the role
  for:
  - evidence-2
- id: stage
  call: '0x739671374466aceb2c58b9449e310089f9a0601d'
  fn: stage()(uint8)
  is: 5
  says: the sale is in its Done stage
  for:
  - evidence-3
  - what
- id: bid-closed
  call: '0x739671374466aceb2c58b9449e310089f9a0601d'
  data: '0xd12cf2c5000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000002400000000000000000000000000000000000000000000000000000000000000000848e006cba5e4f5c850a432ef06c6e8200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0xa96cafa20000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  says: a bid at the block reverts with InvalidStage, Done where Commitment is wanted
  for:
  - what
- id: unsafe-src
  source: '0x0e8e60b7f861d993ff3ecd666d5eee9d7317c832'
  file: src/sales/SettlementSale.sol
  line: 1019
  has: function unsafeSetStage(Stage newStage) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin can set any stage
  for:
  - evidence-2
  - what
- id: reopen-ok
  call: '0x739671374466aceb2c58b9449e310089f9a0601d'
  data: '0xa206dcd80000000000000000000000000000000000000000000000000000000000000001'
  from: '0xc9fdf57e36853edca79248b35c4c59dd9a0daddd'
  is: 0x
  says: the admin's unsafeSetStage back to Commitment succeeds at the block
  for:
  - evidence-2
  - what
- id: entities
  call: '0x739671374466aceb2c58b9449e310089f9a0601d'
  fn: numEntities()(uint256)
  is: 5
  says: 5 entities have bid
  for:
  - evidence-3
- id: committed
  call: '0x739671374466aceb2c58b9449e310089f9a0601d'
  fn: totalCommittedAmount()(uint256)
  is: 50000000
  says: the bids committed 50 USDT in six-decimal units
  for:
  - evidence-3
- id: accepted
  call: '0x739671374466aceb2c58b9449e310089f9a0601d'
  fn: totalAcceptedAmount()(uint256)
  is: 49999995
  says: 49.999995 USDT of the commitments were accepted
  for:
  - evidence-3
- id: withdrawn
  call: '0x739671374466aceb2c58b9449e310089f9a0601d'
  fn: withdrawnAmount()(uint256)
  is: 49999995
  says: the accepted 49.999995 USDT were withdrawn
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x739671374466aceb2c58b9449e310089f9a0601d'
  is: 5
  says: the sale holds 0.000005 USDT
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: under EIP-8151 ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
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
- who: r-73967137, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SettlementSale clone (added from implementation 0x0e8e60b7): bids need a purchase permit recovered
    with ECDSA to the signer-role holder (0x9a19, no code), no ERC-1271; the sale is Done, but the admin (no code,
    78 transactions) can reopen it with unsafeSetStage and grant the role to a new key, so the path is dormant.
    Holds USDT dust. Migration notice, PQ-17, INFORMATIONAL. Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA.recover then hasRole(PURCHASE_PERMIT_SIGNER_ROLE) (SettlementSale.sol 723-724); stage Done with admin's unsafeSetStage and grantRole simulated ok at the block"
  claims: "2a7b8de5220412a746100d9dd9e1b47a196e5e7d44d8b75b0fd55b3f3ccf6d24"
related: []
---

## What happens

This sale takes a bid only with a purchase permit signed with ECDSA by its signer role holder 0x9a19…e24c. The sale has ended, and the admin can reopen bidding. If the signer moves to real code, bids revert until the admin grants the role to another key; an EIP-7702 delegation still works.

## Evidence

- [_validatePurchasePermit](https://etherscan.io/address/0x0e8e60b7f861d993ff3ecd666d5eee9d7317c832#code), run by this clone, recovers the permit signer with ECDSA and requires its signer role; it never asks that account.
- The admin [0xc9fd…addd](https://etherscan.io/address/0xc9fdf57e36853edca79248b35c4c59dd9a0daddd), an account without code, can grant the signer role and can move the sale back to bidding.
- The [sale](https://etherscan.io/address/0x739671374466aceb2c58b9449e310089f9a0601d) is in its final stage: 5 entities committed 50 USDT, the 49.999995 accepted were withdrawn, and 0.000005 USDT remains.

## Reviewer notes

### Mechanism

The clone runs SettlementSale 0x0e8e…c832 in its own storage. replaceBidWithPermit and replaceBidWithApproval (SettlementSale.sol 565-621) need the Commitment stage and no pause; _processBid calls _validatePurchasePermit (710-727): sale UUID, expiry, permit.wallet equal to the caller (719), then ECDSA.recover over the permit's eth-signed hash (PurchasePermitV3.sol 40; ecrecover builtin, ECDSA.sol 142) and hasRole(PURCHASE_PERMIT_SIGNER_ROLE) (723-724). Under EIP-8151 a signer with real code recovers to nothing and ECDSA.recover reverts (143, 167). At the block the stage is Done (5): a bid reverts with InvalidStage. The admin 0xc9fd…addd (sole DEFAULT_ADMIN_ROLE holder, no code, nonce 78) can call unsafeSetStage (1019) to reopen Commitment, and grantRole for the signer role (role admin is DEFAULT_ADMIN_ROLE); both succeed from it at the block. The signer 0x9a19…e24c is the sole role holder, no code, nonce 0; it signs permits off chain. Money leaves without the signer: claimRefund (enabled) and processRefunds by refunders in Done, withdraw by the admin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: neither isValidSignature selector is in the implementation's code; _validatePurchasePermit has no such branch (lines 710-727).
- Ruled out: a direct path: the caller must be the permit's wallet (line 719) before the signature is checked, so the signature gates someone else's bid.
- Ruled out: closed for good: the stage is Done, but the live admin (nonce 78) can reopen bidding with unsafeSetStage, simulated at the block.
- Ruled out: locked funds: claimRefund, processRefunds and withdraw need no permit; the remaining 5 USDT units are the unaccepted part of the commitments.
- Ruled out: an unused implementation: this address is an initialized clone with its own roles and a finished sale; its implementation 0x0e8e…c832 and the clones 0x97e3d23f and 0x24782a39 are other rows.
- Ruled out: the same signer 0x9a19…e24c is filed on the SettlementSale clone 0x4a12…91b7 with the same remedy; no conflict.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
