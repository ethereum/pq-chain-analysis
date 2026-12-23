---
id: bettingv2-f3a88131-rotate-signer-before-migrating
format: 2
title: BettingV2 commission claims stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3a881314a14e2ef3fd2a412d2fe9e78a7933bf3'
  name: BettingV2
  code: verified
  code_url: https://etherscan.io/address/0x4391187cbcab7be1db403fcc71a2fc1be673863e#code
  proxy_of: '0x4391187cbcab7be1db403fcc71a2fc1be673863e'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 5368
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the signer using updateVeraSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: claim
  source: '0x4391187cbcab7be1db403fcc71a2fc1be673863e'
  file: contracts/Betting.sol
  line: 266
  has: function claimCommissionWithSignature(uint256 poolId_, uint256 amount_, uint256 signedBlockNum_, bytes memory
    signature_) external validPool(poolId_)
  says: the player calls claimCommissionWithSignature to claim a signed commission
  for:
  - evidence-1
  - what
- id: verify
  source: '0x4391187cbcab7be1db403fcc71a2fc1be673863e'
  file: contracts/Betting.sol
  line: 496
  has: recoverSigner(signedHash, signature_) == signer(),
  says: the signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x4391187cbcab7be1db403fcc71a2fc1be673863e'
  file: contracts/Betting.sol
  line: 525
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: recovery calls ecrecover directly, with no ERC-1271 path
  for:
  - evidence-1
  - what
- id: signer-get
  source: '0x4391187cbcab7be1db403fcc71a2fc1be673863e'
  file: contracts/Betting.sol
  line: 112
  has: return bettingAdmin.signer();
  says: signer() reads the signer stored in the BettingAdmin contract
  for:
  - evidence-1
  - what
- id: signer-call
  call: '0xf3a881314a14e2ef3fd2a412d2fe9e78a7933bf3'
  fn: signer()(address)
  is: '0x682d4c86fb5c10f4fb836a5c8d3e121ca7b98bdf'
  says: at the block the contract reads signer 0x682d4c86
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0x682d4c86fb5c10f4fb836a5c8d3e121ca7b98bdf'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-3
  - what
- id: setter
  source: '0xb8ac9a8f6a7d52bd5ce7b5271234985d01bc4811'
  file: contracts/admin/BettingAdmin.sol
  lines:
  - 217
  - 223
  has: function updateVeraSignerAddress(address signer_) external onlyRole(ADMIN_ROLE)
  says: updateVeraSignerAddress replaces the stored signer, called directly by an ADMIN_ROLE holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-slot
  source: '0xb8ac9a8f6a7d52bd5ce7b5271234985d01bc4811'
  file: contracts/admin/BettingAdmin.sol
  line: 28
  has: address public signer;
  says: BettingAdmin stores the signer in its own storage
  for:
  - notes
- id: role-admin
  call: '0xfd466212f39bbbce38cee467207e0f63b64205ba'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers ADMIN_ROLE on BettingAdmin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: default-admin
  call: '0xfd466212f39bbbce38cee467207e0f63b64205ba'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb15bb9465065a58eb883bbbd7a11fdca6985d761'
  is: true
  says: the deployer holds DEFAULT_ADMIN_ROLE on BettingAdmin at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-code
  code: '0xb15bb9465065a58eb883bbbd7a11fdca6985d761'
  is: empty
  says: the default admin account has no code
  for:
  - action
  - evidence-2
  - what
- id: admin-nonce
  nonce: '0xb15bb9465065a58eb883bbbd7a11fdca6985d761'
  is: 54
  says: the default admin account has sent 54 transactions, a live key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: betting-ptr
  call: '0xfd466212f39bbbce38cee467207e0f63b64205ba'
  fn: betting()(address)
  is: '0xf3a881314a14e2ef3fd2a412d2fe9e78a7933bf3'
  says: BettingAdmin points at this contract
  for:
  - notes
- id: balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf3a881314a14e2ef3fd2a412d2fe9e78a7933bf3'
  is: 5373231999
  says: the contract holds 5,373.23 USDT at the block
  for:
  - whose
- id: bet-in
  source: '0x4391187cbcab7be1db403fcc71a2fc1be673863e'
  file: contracts/Betting.sol
  line: 166
  has: erc20Contract().safeTransferFrom(msg.sender, address(this), _netAmount);
  says: bets pull USDT from the player into the contract
  for:
  - whose
- id: pay-out
  source: '0x4391187cbcab7be1db403fcc71a2fc1be673863e'
  file: contracts/Betting.sol
  line: 194
  has: erc20Contract().safeTransfer(player_, _winningAmount);
  says: winning payouts are paid to the player
  for:
  - whose
- id: refund-out
  source: '0x4391187cbcab7be1db403fcc71a2fc1be673863e'
  file: contracts/Betting.sol
  line: 219
  has: erc20Contract().safeTransfer(player, _refundAmount);
  says: refunds are paid to the player
  for:
  - whose
- id: commission-out
  source: '0x4391187cbcab7be1db403fcc71a2fc1be673863e'
  file: contracts/Betting.sol
  line: 284
  has: erc20Contract().safeTransfer(player, amount_);
  says: the signed commission claim pays the player
  for:
  - whose
- id: claim-commission
  source: '0x4391187cbcab7be1db403fcc71a2fc1be673863e'
  file: contracts/Betting.sol
  lines:
  - 243
  - 261
  has: function claimCommission(uint256 poolId_) external validPool(poolId_)
  says: claimCommission lets the player claim the on-chain computed commission without a signature
  for:
  - what
- id: claim-commission-pay
  source: '0x4391187cbcab7be1db403fcc71a2fc1be673863e'
  file: contracts/Betting.sol
  line: 258
  has: erc20Contract().safeTransfer(player, _commissionAmount);
  says: claimCommission transfers the on-chain commission to the player
  for:
  - what
  - whose
- id: no1271
  selector: '0x4391187cbcab7be1db403fcc71a2fc1be673863e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation code holds no ERC-1271 selector
  for:
  - what
- id: no1271-legacy
  selector: '0x4391187cbcab7be1db403fcc71a2fc1be673863e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation code holds no legacy ERC-1271 selector
  for:
  - what
- id: pools
  call: '0xf3a881314a14e2ef3fd2a412d2fe9e78a7933bf3'
  fn: getTotalPools()(uint256)
  is: 78
  says: the BettingAdmin behind this contract reports 78 pools at the block
  for:
  - notes
- id: betting-admin-role
  call: '0xf3a881314a14e2ef3fd2a412d2fe9e78a7933bf3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xb15bb9465065a58eb883bbbd7a11fdca6985d761'
  is: true
  says: the deployer holds ADMIN_ROLE on this contract at the block
  for:
  - notes
- id: upgrade-auth
  source: '0x4391187cbcab7be1db403fcc71a2fc1be673863e'
  file: contracts/Betting.sol
  line: 87
  has: function _authorizeUpgrade (address newImplementation) internal virtual override onlyRole(ADMIN_ROLE) {
  says: only an ADMIN_ROLE holder can upgrade this contract
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f3a88131, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice, covered by the amended text (no unfixed): claimCommissionWithSignature
    recovers the signature with ECDSA and requires it to equal the signer BettingAdmin stores; an ADMIN_ROLE holder
    (the deployer, no code, nonce 54) can replace the signer with updateVeraSignerAddress; claimCommission still
    pays the on-chain amount. Author and refuter agree; no reader correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: claimCommissionWithSignature recovers the signature with ECDSA and requires it to equal the signer BettingAdmin stores; an ADMIN_ROLE holder (the deployer, no code, nonce 54) can replace the signer with updateVeraSignerAddress, so the amended text covers it (no unfixed); claimCommission still pays the on-chain amount; no other card covers this contract."
  claims: "cf1290a11ada071628501d3ccd99628830ff43a7491bee9eada1f16d287f1331"
related: []
---

## What happens

BettingV2 pays a player's commission on an ECDSA signature from BettingAdmin's stored signer key. If that key's account takes real code, the claim fails until an admin replaces the key with updateVeraSignerAddress; an EIP-7702 delegation still works. claimCommission still pays the on-chain amount.

## Evidence

- [claimCommissionWithSignature](https://etherscan.io/address/0x4391187cbcab7be1db403fcc71a2fc1be673863e#code) recovers the signature with ECDSA and requires it to equal the signer BettingAdmin stores.
- [updateVeraSignerAddress](https://etherscan.io/address/0xb8ac9a8f6a7d52bd5ce7b5271234985d01bc4811#code) lets an ADMIN_ROLE holder replace the stored signer; the deployer can grant that role.
- The signer at the block is [0x682d…8Bdf](https://etherscan.io/address/0x682d4c86fB5c10f4fb836a5C8D3e121CA7b98Bdf), an account without code.

## Reviewer notes

### Mechanism

claimCommissionWithSignature (contracts/Betting.sol lines 266-287) calls _verifySignature (lines 484-499), which builds the signed hash and requires recoverSigner(...) == signer() (line 496). recoverSigner (lines 518-526) calls ecrecover directly, with no ERC-1271 branch. signer() (lines 111-113) returns bettingAdmin.signer(), stored in BettingAdmin (contracts/admin/BettingAdmin.sol line 28). updateVeraSignerAddress (lines 217-223) is external onlyRole(ADMIN_ROLE). On BettingAdmin at the block getRoleAdmin(ADMIN_ROLE) is DEFAULT_ADMIN_ROLE (0x00) and the deployer 0xb15b…d761 holds DEFAULT_ADMIN_ROLE, has no code and nonce 54, so it can grant ADMIN_ROLE and call the setter. The stored signer is 0x682d…8Bdf, an account without code. Under EIP-8151 ecrecover returns no address for an account with real code, so the signature is refused; an EIP-7702 delegation still recovers. claimCommission (lines 243-261) pays the commission computed on chain without a signature. The proxy holds 5,373.23 USDT; placeBet pulls USDT from players (line 166) and payouts, refunds and commissions pay players (lines 194, 219, 258, 284).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: _verifySignature compares recoverSigner only with signer(), and the isValidSignature selectors are absent from the implementation bytecode.
- Ruled out: a setter nobody can call: updateVeraSignerAddress is onlyRole(ADMIN_ROLE); ADMIN_ROLE's admin is DEFAULT_ADMIN_ROLE, held at the block by the deployer 0xb15b…d761 (no code, nonce 54), which can grant ADMIN_ROLE and call the setter.
- Ruled out: this address unused or an implementation only: the proxy holds 5,373.23 USDT, its BettingAdmin reports 78 pools and points at this address, and signer() returns the stored key.
- Ruled out: a path closed for good: the signer is set, the admin key is live, the deployer holds ADMIN_ROLE on this contract and can upgrade it, and the admin can grant roles; nothing closes the signed function for good.
- Ruled out: a rated check of a signature another party acted on: the signature is verified in the same call that pays the player; nothing is checked later.
- Ruled out: a second unsigned path removing the notice: claimCommission pays the commission computed on chain, so the signed path stops without locking all commissions; the operator-signed amount path is still lost until the key is replaced.
- Ruled out: the amended EIP-8151 does not cover it: a direct setter behind the ADMIN_ROLE caller check exists, so the key can be rotated without the signer migrating; no unfixed field.
- Ruled out: an EIP-7702 delegation treated as real code: it still recovers under the change, and What happens says so.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
