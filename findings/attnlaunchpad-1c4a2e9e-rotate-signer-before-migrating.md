---
id: attnlaunchpad-1c4a2e9e-rotate-signer-before-migrating
format: 2
title: ATTN launchpad refuses purchases if its signer account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the role's admin can grant the role to
  a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  name: ATTNLaunchpad
  code: verified
  code_url: https://etherscan.io/address/0x1c4a2e9e43527cf1afe75f599d6aa237439f130a#code
  copies: 2
  family: 87ad24dc53e375da2c5bd966c93c2d0f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  file: contracts/ATTNLaunchpad.sol
  line: 743
  has: return ECDSA.recover(hash, v, r, s);
  says: the purchase signature is recovered with ECDSA, with no ERC-1271 path
  for:
  - evidence-1
  - what
- id: role
  source: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  file: contracts/ATTNLaunchpad.sol
  line: 697
  has: if (!hasRole(SIGNER_ROLE, signer)) revert Launchpad_InvalidSignature();
  says: the recovered address must hold the signer role or the purchase reverts
  for:
  - evidence-1
  - justification
  - what
- id: buy1
  source: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  file: contracts/ATTNLaunchpad.sol
  line: 255
  has: _verifyAndConsumeNonce(roundId, paymentToken, msg.sender, amount, v, r, s);
  says: purchaseTokens checks the signer's signature before buying
  for:
  - what
- id: buy2
  source: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  file: contracts/ATTNLaunchpad.sol
  line: 280
  has: _verifyAndConsumeNonce(roundId, paymentToken, buyer, amount, v, r, s);
  says: purchaseTokensViaExternalContract checks the same signature; executeData calls it
  for:
  - what
- id: buy3
  source: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  file: contracts/ATTNLaunchpad.sol
  line: 301
  has: this.purchaseTokensViaExternalContract(roundId, amount, paymentToken, buyer, v, r, s);
  says: executeData routes into the signed external purchase
  for:
  - what
- id: grant
  source: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 122
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the admin of a role can grant it to another account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 137
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the admin of a role can revoke it from an account
  for:
  - action
  - evidence-2
- id: roleadmin
  call: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: vesting
  call: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  fn: getVestingAddress()(address)
  is: '0xce5508c27e1b9b1d568a1b312e99d1a21c2a48ca'
  says: the launchpad points at this vesting contract
  for:
  - what
- id: vtoken
  call: '0xce5508c27e1b9b1d568a1b312e99d1a21c2a48ca'
  fn: getVestingToken()(address)
  is: '0x728df6d622f5cbc28f4298e2febd6b0e4e1e146d'
  says: the vesting contract names this address as the sale token
  for:
  - what
- id: nocode
  code: '0x728df6d622f5cbc28f4298e2febd6b0e4e1e146d'
  is: empty
  says: the sale token address has no code at the block
  for:
  - evidence-3
  - what
- id: decimals
  source: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  file: contracts/ATTNLaunchpad.sol
  line: 683
  has: uint256 decimals = IERC20Metadata(vesting.getVestingToken()).decimals();
  says: pricing a purchase calls decimals() on the sale token
  for:
  - evidence-3
- id: price
  source: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  file: contracts/ATTNLaunchpad.sol
  line: 334
  has: uint256 amountToPay = _getAmountToBuy(roundProperty.price, amount, paymentToken);
  says: every purchase prices itself through _getAmountToBuy
  for:
  - evidence-3
- id: stuck
  call: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  fn: getAmountToBuy(bytes32,uint256,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '1000000000000000000'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  override:
    '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a':
      stateDiff:
        '0xb39221ace053465ec3453ce2b36430bd138b997ecea25c1043da0c366812b82c': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: with a round set up by override, pricing reverts because the sale token has no code
  for:
  - evidence-3
  - what
- id: control
  call: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  fn: getAmountToBuy(bytes32,uint256,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '1000000000000000000'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  override:
    '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a':
      stateDiff:
        '0xb39221ace053465ec3453ce2b36430bd138b997ecea25c1043da0c366812b82c': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x728df6d622f5cbc28f4298e2febd6b0e4e1e146d':
      code: '0x601260005260206000f3'
  is: 0
  says: the same call succeeds once the sale token address answers decimals()
  for:
  - evidence-3
  - what
- id: setvesting
  source: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  file: contracts/ATTNLaunchpad.sol
  line: 414
  has: function setVesting(address vestingAddress) external onlyRole(ADMIN_ROLE) {
  says: an admin can point the launchpad at another vesting contract
  for:
  - notes
- id: sold
  call: '0xce5508c27e1b9b1d568a1b312e99d1a21c2a48ca'
  fn: getVestingSchedulesTotalAmount()(uint256)
  is: 0
  says: no purchased tokens are booked in vesting at the block
  for:
  - notes
- id: usdc
  call: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  fn: isPaymentTokenSupported(address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: true
  says: USDC is the payment token the launchpad accepts
  for:
  - notes
- id: usdcbal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  is: 0
  says: the launchpad holds no USDC
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  is: 0
  says: the launchpad holds no ETH
  for:
  - notes
- id: tokens1
  storage: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  slot: 6
  is: 1
  says: the payment token list has one entry
  for:
  - notes
- id: refund
  source: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  file: contracts/ATTNLaunchpad.sol
  line: 516
  has: function requestRefund(bytes32 roundId) external {
  says: buyers claim refunds by a direct call with no signature
  for:
  - notes
- id: signer-role
  call: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff'
  is: true
  says: 0x7a7d...75ff holds the signer role at the block
  for:
  - justification
- id: signer-eoa
  code: '0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff'
  is: empty
  says: the signer account has no code (no contract, no delegation) at the block
  for:
  - notes
- id: admin-role
  call: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff'
  is: true
  says: the same account holds DEFAULT_ADMIN_ROLE, the admin of the signer role
  for:
  - action
  - justification
- id: admin-has-adminrole
  call: '0x1c4a2e9e43527cf1afe75f599d6aa237439f130a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff'
  is: true
  says: the same account holds ADMIN_ROLE, which can call setVesting
  for:
  - notes
- id: admin-live
  nonce: '0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff'
  min: 200
  says: the admin and signer account has sent transactions, so it is a live key
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1c4a2e9e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ATTN launchpad: every purchase needs an ECDSA signature of a signer-role holder, no ERC-1271; no
    sale can run at the block (the vesting contract''s sale token has no code) but ADMIN_ROLE can repoint it with
    setVesting, so the path is dormant. Migration notice, PQ-17, INFORMATIONAL. Correction by the reader: the author''s
    open questions are answered with the refuter''s checks (0x7a7d…75ff, no code, over 200 transactions, holds the
    signer, default admin and admin roles), adopted into the draft; questions removed, card confirmed. Refuter agreed.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA.recover (line 743) gated by SIGNER_ROLE (line 697), no ERC-1271; role admin is a live key; dormant sale shown by stuck/control simulated calls, setVesting named"
  claims: "921002427ca70efa3e8316a01655a293541f19cabf1b6b5501b11c39c737def1"
related: []
---

## What happens

This launchpad sells tokens to buyers who bring an ECDSA signature from an account with its signer role. If that account moves to real code, purchases fail until the role is granted to a new key. At the block no sale can run: its sale token address has no code.

## Evidence

- The [verified source](https://etherscan.io/address/0x1c4a2e9e43527cf1afe75f599d6aa237439f130a#code) recovers the purchase signature with ECDSA and reverts unless the signer holds the signer role.
- The signer role can be granted and revoked by its admin, the [contract's](https://etherscan.io/address/0x1c4a2e9e43527cf1afe75f599d6aa237439f130a#code) default admin role.
- Pricing a purchase [calls decimals()](https://etherscan.io/address/0x1c4a2e9e43527cf1afe75f599d6aa237439f130a#code) on the sale token, an address with no code at the block, so it reverts.

## Reviewer notes

### Mechanism

purchaseTokens (line 255), purchaseTokensViaExternalContract (line 280) and executeData (line 301, which calls the latter) all run _verifyAndConsumeNonce: it hashes the EIP-712 LaunchpadData with the buyer's nonce, recovers the signer with ECDSA.recover (line 743) and reverts unless hasRole(SIGNER_ROLE, signer) (line 697). There is no ERC-1271 path. SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE, whose holder can grantRole/revokeRole. At the block the launchpad points at vesting 0xce55...48ca, whose sale token is 0x728d...146d, the same address as receiver and fee receiver; it has no code, so _getAmountToBuy reverts at decimals() (line 683) and no purchase can complete. An ADMIN_ROLE holder can reopen sales with setVesting (line 414), or code could appear at that address. Refunds (requestRefund, claimFullRefund) and withdrawals need no signature. At the block 0x7a7d…75ff (no code, over 200 transactions) holds the signer role, DEFAULT_ADMIN_ROLE and ADMIN_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _getSigner uses ECDSA.recover only (line 743) and line 697 compares the result with the role.
- Ruled out: the path closed for good: the sale token address has no code, but setVesting (ADMIN_ROLE) can point at another vesting contract, and the role holders are not known to be dead.
- Ruled out: a rated issue: nothing here gives the precompile a fixed gas amount, and no signature another party holds is rechecked later; refunds need no signature.
- Ruled out: copies: review/data lists no other address running this code at the block; runs.tsv shows no proxy or delegate running it.
- Ruled out: funds at stake: no ETH and no USDC (its one payment token) at the block, and vesting books 0 purchased tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
