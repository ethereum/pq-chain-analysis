---
id: subscriptionsmanager-abaefe8a-rotate-signer-before-migrating
format: 2
title: VANRY subscriptions stop if the price signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the price signer's account takes real code; the live admin can grant the role to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  name: SubscriptionsManager
  code: verified
  code_url: https://etherscan.io/address/0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant PRICE_SIGNER_ROLE to a new key with grantRole, and revoke the old one, before the price signer's account
  moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  file: contracts/SubscriptionsManager.sol
  line: 146
  has: address signer = ECDSA.recover(digest, signature);
  says: the price check recovers the signer with OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: hasrole
  source: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  file: contracts/SubscriptionsManager.sol
  line: 147
  has: return hasRole(PRICE_SIGNER_ROLE, signer);
  says: the recovered signer counts only if it holds PRICE_SIGNER_ROLE
  for:
  - evidence-1
  - what
- id: use-oneoff
  source: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  file: contracts/SubscriptionsManager.sol
  lines:
  - 155
  - 181
  has: require(_verifyPriceSigner(digest, signature), "BAD_SIGNATURE");
  says: purchaseOneOff requires the price signer's signature before it pulls the payment
  for:
  - evidence-1
  - what
- id: use-buy
  source: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  file: contracts/SubscriptionsManager.sol
  lines:
  - 191
  - 218
  has: require(_verifyPriceSigner(digest, signature), "BAD_SIGNATURE");
  says: buyPlan requires the price signer's signature before it pulls the payment
  for:
  - evidence-1
  - what
- id: use-charge
  source: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  file: contracts/SubscriptionsManager.sol
  lines:
  - 239
  - 269
  has: require(_verifyPriceSigner(digest, signature), "BAD_SIGNATURE");
  says: chargeSubscription requires the price signer's signature before it pulls the payment
  for:
  - evidence-1
  - evidence-2
  - what
- id: use-upgrade
  source: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  file: contracts/SubscriptionsManager.sol
  lines:
  - 283
  - 314
  has: require(_verifyPriceSigner(digest, signature), "BAD_SIGNATURE");
  says: upgradePlan requires the price signer's signature before it pulls the payment
  for:
  - evidence-1
  - what
- id: to-treasury
  source: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  file: contracts/SubscriptionsManager.sol
  line: 181
  has: TOKEN.safeTransferFrom(msg.sender, treasury, amountTokens);
  says: payments go from the buyer straight to the treasury, not to this contract
  for:
  - notes
- id: zero
  source: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is turned into an InvalidSignature error
  for:
  - what
- id: zero-revert
  source: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'that error reverts with ''ECDSA: invalid signature'' before any role check'
  for:
  - what
- id: no1271
  bytecode: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: token
  call: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  fn: TOKEN()(address)
  is: '0x8DE5B80a0C1B02Fe4976851D030B36122dbb8624'
  says: the accepted token is 0x8de5b80a...
  for:
  - what
- id: token-sym
  call: '0x8de5b80a0c1b02fe4976851d030b36122dbb8624'
  fn: symbol()(string)
  is: VANRY
  says: that token is VANRY
  for:
  - what
- id: signer-role
  call: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x93cd68bd8b3b522c3202ac238e98b1c5f1b6e5b2b15d36fe64671b0411a44436'
  - '0x3fa16a780522069d6cd091b96257b1571c541001'
  is: true
  says: 0x3fa16a78... holds PRICE_SIGNER_ROLE
  for:
  - what
- id: signer-code
  code: '0x3fa16a780522069d6cd091b96257b1571c541001'
  is: empty
  says: the price signer's account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x3fa16a780522069d6cd091b96257b1571c541001'
  is: 0
  says: the price signer has sent no transaction
  for:
  - notes
- id: admin
  call: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x5fa2eae3c1b467208f8d29f26140cfc6c73dfddb'
  is: true
  says: 0x5fa2eae3... holds the default admin role
  for:
  - action
  - justification
  - what
- id: admin-code
  code: '0x5fa2eae3c1b467208f8d29f26140cfc6c73dfddb'
  is: empty
  says: the admin is an account without code
  for:
  - justification
- id: admin-nonce
  nonce: '0x5fa2eae3c1b467208f8d29f26140cfc6c73dfddb'
  is: 8
  says: the admin has sent 8 transactions, so its key is live
  for:
  - action
  - justification
- id: admin-done
  nonce: '0x5fa2eae3c1b467208f8d29f26140cfc6c73dfddb'
  is: 8
  at: 23891242
  says: the admin had already sent those 8 transactions by block 23,891,242, the setup block of its last plan
  for:
  - notes
- id: admin-only-deploy
  code: '0x470266cc369d2fce272423b3b5607b6830b620c3'
  is: empty
  says: the admin's CREATE address at nonce 1 holds no code
  for:
  - notes
- id: role-admin
  call: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x93cd68bd8b3b522c3202ac238e98b1c5f1b6e5b2b15d36fe64671b0411a44436'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers PRICE_SIGNER_ROLE
  for:
  - action
  - justification
  - what
- id: grant-src
  source: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 145
  - 147
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
    _grantRole(role, account);
  says: grantRole lets a holder of the role's admin role grant it
  for:
  - action
  - justification
  - what
- id: revoke-src
  source: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 160
  - 162
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
    _revokeRole(role, account);
  says: revokeRole lets the same admin take the role back
  for:
  - action
- id: sim-grant
  call: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  data: '0x2f2ff15d93cd68bd8b3b522c3202ac238e98b1c5f1b6e5b2b15d36fe64671b0411a444360000000000000000000000000000000000000000000000000000000000000001'
  from: '0x5fa2eae3c1b467208f8d29f26140cfc6c73dfddb'
  is: 0x
  says: grantRole of PRICE_SIGNER_ROLE called by the admin succeeds at the block
  for:
  - action
  - justification
  - what
- id: sim-grant-mgr
  call: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  data: '0x2f2ff15d93cd68bd8b3b522c3202ac238e98b1c5f1b6e5b2b15d36fe64671b0411a444360000000000000000000000000000000000000000000000000000000000000001'
  from: '0x487014eb4031529771d27445e294f8d4440334ec'
  reverts_with: is missing role
  says: the subscription manager cannot grant the role
  for:
  - notes
- id: tx-charge
  tx: '0x78d400830b811aca46542ac95bbe44f021401cbbdc303870fd493965a1269ded'
  to: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  ok: true
  says: a chargeSubscription by the manager succeeded at block 25,219,698, so the price signer's signature was accepted
  for:
  - evidence-2
- id: mgr-role
  call: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7bdb6b596b843035ddd2e81fd6f76604e18d00b7a5869d7d8f70d84e3c9965b4'
  - '0x487014eb4031529771d27445e294f8d4440334ec'
  is: true
  says: 0x487014eb... holds SUBSCRIPTION_MANAGER_ROLE
  for:
  - evidence-2
- id: mgr-then
  nonce: '0x487014eb4031529771d27445e294f8d4440334ec'
  is: 4
  at: 25219698
  says: the manager had sent 4 transactions by block 25,219,698
  for:
  - evidence-2
- id: mgr-now
  nonce: '0x487014eb4031529771d27445e294f8d4440334ec'
  is: 4
  says: 'the manager has sent 4 transactions at the block: none after block 25,219,698'
  for:
  - evidence-2
- id: sub-1
  call: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  fn: subs(address)(bytes32,uint8,uint64,bool)
  args:
  - '0x09557c7522146C204Fc70E56a269c05D43c9bAf8'
  is:
  - '0xa542bebe0be4ee37844e1023969dcdf99c908139f19a527065ff05d1a0ac2e34'
  - 0
  - 1775145779
  - true
  says: 0x09557c75... holds an active monthly subscription
  for:
  - notes
- id: sub-2
  call: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  fn: subs(address)(bytes32,uint8,uint64,bool)
  args:
  - '0x9cde4942fD8417C27885FD4ccc87a13aA7B488C0'
  is:
  - '0x3b61c0fe064f998f32a3661de12f8ef66f69d3eed20df1d23c30fc57463ab9b2'
  - 0
  - 1782874883
  - true
  says: 0x9cde4942... holds an active monthly subscription
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: vanry-bal
  call: '0x8de5b80a0c1b02fe4976851d030b36122dbb8624'
  fn: balanceOf(address)(uint256)
  args:
  - '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  is: 0
  says: the contract holds no VANRY
  for:
  - notes
- id: plan-basic
  call: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  fn: plans(bytes32)(bytes32,bool,bool,uint256,uint256,uint256)
  args:
  - '0xa542bebe0be4ee37844e1023969dcdf99c908139f19a527065ff05d1a0ac2e34'
  is:
  - '0xa542bebe0be4ee37844e1023969dcdf99c908139f19a527065ff05d1a0ac2e34'
  - true
  - true
  - 6990000
  - 59880000
  - 0
  says: plan 0xa542bebe... is set and active
  for:
  - what
- id: plan-pro
  call: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  fn: plans(bytes32)(bytes32,bool,bool,uint256,uint256,uint256)
  args:
  - '0x3b61c0fe064f998f32a3661de12f8ef66f69d3eed20df1d23c30fc57463ab9b2'
  is:
  - '0x3b61c0fe064f998f32a3661de12f8ef66f69d3eed20df1d23c30fc57463ab9b2'
  - true
  - true
  - 19990000
  - 179880000
  - 0
  says: plan 0x3b61c0fe... is set and active
  for:
  - what
- id: plan-oneoff1
  call: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  fn: plans(bytes32)(bytes32,bool,bool,uint256,uint256,uint256)
  args:
  - '0xa0b4203e646fb8d4cc444119a1d8bb21cf65fbdd81beff3c15ffcdd5725a1753'
  is:
  - '0xa0b4203e646fb8d4cc444119a1d8bb21cf65fbdd81beff3c15ffcdd5725a1753'
  - true
  - false
  - 0
  - 0
  - 2000000
  says: plan 0xa0b4203e... is set and active
  for:
  - what
- id: plan-oneoff2
  call: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  fn: plans(bytes32)(bytes32,bool,bool,uint256,uint256,uint256)
  args:
  - '0x2bb6dd6ed3210a45206ac4b43b39e7a21f227c072c8cb2bf182c81df34684e84'
  is:
  - '0x2bb6dd6ed3210a45206ac4b43b39e7a21f227c072c8cb2bf182c81df34684e84'
  - true
  - false
  - 0
  - 0
  - 5000000
  says: plan 0x2bb6dd6e... is set and active
  for:
  - what
- id: plan-oneoff3
  call: '0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303'
  fn: plans(bytes32)(bytes32,bool,bool,uint256,uint256,uint256)
  args:
  - '0xd62049ddf22f61099c792f492c9b29cb53b638b0490b36b9477415c09d62d4bc'
  is:
  - '0xd62049ddf22f61099c792f492c9b29cb53b638b0490b36b9477415c09d62d4bc'
  - true
  - false
  - 0
  - 0
  - 10000000
  says: plan 0xd62049dd... is set and active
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
- who: r-abaefe8a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SubscriptionsManager (VANRY): payments go through only with a quote signed by the PRICE_SIGNER_ROLE
    holder 0x3fa16a78 (no code; the only key ever granted the role); a zero recovery reverts ''ECDSA: invalid signature''.
    The admin (EOA) can grant the role to a new key. Live: five active plans; last charge at block 25,219,698. A
    quote is checked in the same call that pays, so nobody relies on it beforehand: PQ-17, not PQ-15. LOW -> INFORMATIONAL
    PQ-17, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks establish active plans, ECDSA-only price authorization and admin signer rotation; no duplicate covers this address."
  claims: "1db685e6bb5b5bc63c8a211d9fec47f36592caf0fdbddd191ba708bf20f0278f"
related: []
---

## What happens

This VANRY subscription contract takes payments only with its price signer's signature; plans are active and the key holds its role. If that account takes real code, payments revert until the admin grants the role to a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0xabaefe8af5eaa1dbd3aa3a226a9c92758c19b303#code) recovers each price signature with ECDSA and accepts it only from a holder of PRICE_SIGNER_ROLE.
- A [charge](https://etherscan.io/tx/0x78d400830b811aca46542ac95bbe44f021401cbbdc303870fd493965a1269ded) in block 25,219,698 passed the price signer check; the manager has sent nothing since.

## Reviewer notes

### Mechanism

purchaseOneOff, buyPlan, upgradePlan (any caller) and chargeSubscription (SUBSCRIPTION_MANAGER_ROLE) build an EIP-712 digest of the user, plan, amount, per-user nonce and deadline, then call _verifyPriceSigner: OpenZeppelin 4.9 ECDSA.recover, then hasRole(PRICE_SIGNER_ROLE, signer). A zero recovery, which a signer with real code gets under EIP-8151, reverts 'ECDSA: invalid signature' before the role check. Payments go from the user to the treasury; the contract holds no ETH or VANRY. At the block PRICE_SIGNER_ROLE is held by 0x3fa16a78... (no code, nonce 0), the default admin 0x5fa2eae3... (no code, nonce 8, all sent by the setup block 23,891,242) administers it, and the admin's grantRole succeeds in a call. Five plans are active; 0x09557c75... and 0x9cde4942... hold active subscriptions. The manager 0x487014eb... had sent four transactions by block 25,219,698, where a charge passed, and has sent none since.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for a price signer with code: the code holds no isValidSignature selector and every payment function calls the same ECDSA check, which reverts on a zero recovery.
- Ruled out: users whose accounts take real code: users never sign here; they act by calling, so they keep working.
- Ruled out: a rechecked signature: the price signature is the operator's quote, used once at payment, and the operator issues new ones.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all remaining gas.
- Ruled out: a later deployment by the admin: the admin has sent no transaction since the setup block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
