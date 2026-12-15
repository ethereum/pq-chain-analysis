---
id: freedsale-e5c37916-rotate-signer-before-migrating
format: 2
title: FreedSale purchases stop if its KYC signer account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account moves to real code, and the admin can grant the role
  to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5c379165f0bc9b267b1576716a8628843db3f9f'
  name: FreedSale
  code: verified
  code_url: https://etherscan.io/address/0x3651533c75350fd44f201342a702555809c8784d#code
  proxy_of: '0x3651533c75350fd44f201342a702555809c8784d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5a207963bb92b56d7bb15a721b3763c601395c49'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant SIGNER_ROLE to a new key and revoke 0x6f06b92d before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3651533c75350fd44f201342a702555809c8784d'
  file: src/FreedSale.sol
  lines:
  - 969
  - 970
  has: address signer = ECDSA.recover(hash, params.signature);
  says: the purchase approval is recovered with ECDSA and must come from a SIGNER_ROLE holder
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-nft
  source: '0x3651533c75350fd44f201342a702555809c8784d'
  file: src/FreedSale.sol
  lines:
  - 785
  - 786
  has: if (!hasRole(SIGNER_ROLE, signer)) revert InvalidSignature();
  says: buyNft requires the same signer role on an ECDSA-recovered approval
  for:
  - evidence-1
  - what
- id: grant
  source: '0x3651533c75350fd44f201342a702555809c8784d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 142
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the holder of a role's admin role can grant it
  for:
  - action
  - evidence-3
  - justification
- id: roleadmin
  call: '0xe5c379165f0bc9b267b1576716a8628843db3f9f'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role of SIGNER_ROLE is DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
  - justification
- id: admin-role
  call: '0xe5c379165f0bc9b267b1576716a8628843db3f9f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x5a207963bb92b56d7bb15a721b3763c601395c49'
  is: true
  says: the owner multisig holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
  - justification
- id: safe-owners
  call: '0x5a207963bb92b56d7bb15a721b3763c601395c49'
  fn: getOwners()(address[])
  is:
  - '0x9a7477b818e4f9dc88816eb2cd82ce6efe521bbb'
  - '0x744fe3db13e4f2caeb73ec489b7f0db7abd639b4'
  - '0xf56533f3d7848c853112a84728e72b3a0f695ab6'
  - '0xad1c9e303e3307a9fd95e06f792049dd9e1bfc8b'
  - '0xe769c5086fd5b8a12eb7c7ccf9f9d7c990e9a918'
  says: the admin is a multisig with five owners
  for:
  - evidence-3
- id: safe-threshold
  call: '0x5a207963bb92b56d7bb15a721b3763c601395c49'
  fn: getThreshold()(uint256)
  is: 3
  says: three of the five owners must sign
  for:
  - evidence-3
- id: paused
  call: '0xe5c379165f0bc9b267b1576716a8628843db3f9f'
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - evidence-2
- id: phase-id
  call: '0xe5c379165f0bc9b267b1576716a8628843db3f9f'
  fn: currentPhaseId()(uint8)
  is: 1
  says: phase 1 is the active phase
  for:
  - evidence-2
- id: phase1
  call: '0xe5c379165f0bc9b267b1576716a8628843db3f9f'
  fn: phases(uint8)(uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 1
  is:
  - 999990
  - 1000000000000000000000000
  - 339113391133911339113
  - 100000000
  - 0
  - false
  says: phase 1 has a price, a cap of 1,000,000 tokens and about 339 sold
  for:
  - evidence-2
- id: bal-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe5c379165f0bc9b267b1576716a8628843db3f9f'
  is: 0
  says: the sale holds no ETH
  for:
  - notes
- id: bal-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe5c379165f0bc9b267b1576716a8628843db3f9f'
  is: 0
  says: the sale holds no USDC
  for:
  - notes
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe5c379165f0bc9b267b1576716a8628843db3f9f'
  is: 0
  says: the sale holds no USDT
  for:
  - notes
- id: bal-freed
  call: '0x86480a1b72155b58435ba312543855e0bf6ffb25'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe5c379165f0bc9b267b1576716a8628843db3f9f'
  is: 0
  says: the sale holds no FREED
  for:
  - notes
- id: signer-role
  call: '0xe5c379165f0bc9b267b1576716a8628843db3f9f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x6f06b92d4008562abbb5da9bb586944bccce2444'
  is: true
  says: 0x6f06b92d holds SIGNER_ROLE
  for:
  - action
  - evidence-1
- id: old-signer
  call: '0xe5c379165f0bc9b267b1576716a8628843db3f9f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x6cc37e84f86eedcb229a3b4f86048309c3bc4f5e'
  is: false
  says: the first signer 0x6cc37e84 no longer holds SIGNER_ROLE
  for:
  - notes
- id: signer-code
  code: '0x6f06b92d4008562abbb5da9bb586944bccce2444'
  is: empty
  says: the signer 0x6f06b92d is an account without code today, so its approvals still recover
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e5c37916, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FreedSale proxy (implementation 0x3651533c, added in review): buy and buyNft sell only on an
    ECDSA approval from a SIGNER_ROLE holder, with no ERC-1271 path. The 3-of-5 admin Safe can grant the role to
    a new key. A migration notice: INFORMATIONAL (the row came in at LOW), impact liveness. The reader read the
    role logs from deployment: the role went to 0x6cc37e84, then moved to 0x6f06b92d at block 24,235,844. The author
    backed the current holder with hasRole calls and dropped the open question. The sale is open and holds $0 in
    the tokens read. The refuter agreed, with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: buy and buyNft only accept ECDSA.recover from a SIGNER_ROLE holder (FreedSale.sol:969-970, 785-786). No ERC-1271 or unsigned buy exists; the path is live (unpaused, phase 1 open); the Safe can rotate the signer."
  claims: "9b2f18f4fbc89b456b34677eb53235739f7f172166b29dae5c91c0af8de2be12"
related: []
---

## What happens

The FREED sale accepts a purchase only with an approval signed by a key holding its signer role, recovered with ECDSA. If that key's account moves to real code, approvals stop counting and purchases fail; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignature and buyNft](https://etherscan.io/address/0x3651533c75350fd44f201342a702555809c8784d#code) recover the approval with ECDSA and require the signer role, held by an account without code.
- [The sale](https://etherscan.io/address/0xe5c379165f0bc9b267b1576716a8628843db3f9f#readProxyContract) is not paused and phase 1 is open, with about 339 of 1,000,000 tokens sold.
- [The admin](https://etherscan.io/address/0x5a207963bb92b56d7bb15a721b3763c601395c49), a 3-of-5 multisig, holds the role that grants and revokes the signer role.

## Reviewer notes

### Mechanism

buy (FreedSale.sol 662) calls _verifySignature (954-971), which hashes the EIP-712 Purchase struct for the caller and its nonce, recovers it with OpenZeppelin ECDSA.recover (ecrecover) and reverts unless the recovered address has SIGNER_ROLE. buyNft (753-786) does the same for NFTPurchase. Under EIP-8151 a signer account with real code recovers nothing, ECDSA.recover reverts, and both purchase paths stop. SIGNER_ROLE's admin role is DEFAULT_ADMIN_ROLE (getRoleAdmin reads 0x0), held by the owner Safe 0x5a207963 (3 of 5), which can call grantRole/revokeRole (AccessControlUpgradeable 142, 157). The contract is a UUPS proxy whose owner (same Safe) can also upgrade it. At the block it holds no ETH, USDC or USDT: phase 1 is not MiCA, so payments go straight to the treasury. SIGNER_ROLE holder at the block: 0x6f06b92d (no code, nonce 0, signs off chain); the first signer 0x6cc37e84 was revoked at block 24,235,844 (reader's log read).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature and buyNft only use ECDSA.recover and hasRole (lines 969-970, 785-786).
- Ruled out: a path closed for good: paused() is false, currentPhaseId is 1 and phase 1 has most of its 1,000,000-token cap left; nftSold is 0 of 1,000.
- Ruled out: a direct path for buyers: createPrivateDeal and batchPrivateDeals are admin-only allocations, not purchases; the ERC-2771 forwarder only changes the caller, not the approval.
- Ruled out: a rated issue: ECDSA.recover forwards all gas, so no fixed gas amount; the approval is consumed in the same transaction, not rechecked later.
- Ruled out: holdings: no ETH, USDC, USDT or FREED at the block (bal-eth, bal-usdc, bal-usdt, bal-freed); other tokens it may have received are not listed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
