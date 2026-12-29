---
id: salesmanager-32b109ae-rotate-signer-before-migrating
format: 2
title: IMPT sales stop if a back-end signing key moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a back-end key moves to real code, and the role's admin can give the role to
  a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32b109ae207f7f627f14607f0a1850baba93969a'
  name: SalesManager
  project: impt
  code: verified
  code_url: https://etherscan.io/address/0x8c75c274ce4f960016fa7c100297a83b1a19ed7e#code
  proxy_of: '0x8c75c274ce4f960016fa7c100297a83b1a19ed7e'
  copies: 5
  family: 87d08b72e810dbfd4db2ac3c72b3caef
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the back-end role to a new key and revoke the old one before moving a signing key's account to real
  code.
evidence_level: source
checks:
- id: rec
  source: '0x8c75c274ce4f960016fa7c100297a83b1a19ed7e'
  file: contracts/implementations/libraries/SigRecovery.sol
  line: 45
  has: recoveredAddress = ecrecover(hashOfMessage, v, r, s);
  says: the signature is recovered with a bare ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: purchase
  source: '0x8c75c274ce4f960016fa7c100297a83b1a19ed7e'
  file: contracts/implementations/SalesManager.sol
  line: 98
  has: if (!AccessManager.hasRole(LibIMPT.IMPT_BACKEND_ROLE, recoveredAddress)) {
  says: a purchase signature counts only if the recovered address holds the back-end role
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0x8c75c274ce4f960016fa7c100297a83b1a19ed7e'
  file: contracts/implementations/SalesManager.sol
  line: 577
  has: if (!AccessManager.hasRole(LibIMPT.IMPT_BACKEND_ROLE, recoveredAddress)) {
  says: a reward-claim signature counts only if the recovered address holds the back-end role
  for:
  - evidence-1
  - what
- id: buyerpays
  source: '0x8c75c274ce4f960016fa7c100297a83b1a19ed7e'
  file: contracts/implementations/SalesManager.sol
  line: 239
  has: IMPTAddress.safeTransferFrom(msg.sender, address(this), burnAmount);
  says: the buyer pays IMPT for a purchase
  for:
  - whose
- id: pays
  source: '0x8c75c274ce4f960016fa7c100297a83b1a19ed7e'
  file: contracts/implementations/SalesManager.sol
  line: 590
  has: IMPTAddress.transfer(msg.sender, _rewardsClaim.amount);
  says: a reward claim pays IMPT to the user
  for:
  - whose
- id: backend
  source: '0x8c75c274ce4f960016fa7c100297a83b1a19ed7e'
  file: contracts/implementations/libraries/LibIMPT.sol
  line: 25
  has: auth signature from the IMPT back-end is invalid
  says: the signatures come from IMPT's own back-end
  for:
  - action
- id: projectline
  source: '0x8c75c274ce4f960016fa7c100297a83b1a19ed7e'
  file: contracts/implementations/libraries/LibIMPT.sol
  line: 8
  has: data structures / state in IMPT
  says: the verified source names the IMPT project
  for:
  - project
- id: am
  call: '0x32b109ae207f7f627f14607f0a1850baba93969a'
  fn: AccessManager()(address)
  is: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  says: the access manager this sales manager asks
  for:
  - evidence-2
  - what
- id: bkcount
  call: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  is: 2
  says: two addresses hold the back-end role
  for:
  - what
- id: bk0
  call: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  - 0
  is: '0x5e9e847218efdf916f7155e3b6dea9a97ffdde1f'
  says: the first back-end key
  for:
  - what
- id: bk1
  call: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  - 1
  is: '0x0f904c1c2ce72a62564174f6e7ad7eff507192d8'
  says: the second back-end key
  for:
  - what
- id: bk0code
  code: '0x5e9e847218efdf916f7155e3b6dea9a97ffdde1f'
  is: empty
  says: the first back-end key has no code
  for:
  - what
- id: bk1code
  code: '0x0f904c1c2ce72a62564174f6e7ad7eff507192d8'
  is: empty
  says: the second back-end key has no code
  for:
  - what
- id: roleadmin
  call: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x81d2ab4e362bdcb20cd7c861e0d022d10f4d86836828fdc77fc915bcf303a0c7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the back-end role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: defcount
  call: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one address holds the default admin role
  for:
  - evidence-2
- id: defadmin
  call: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x4fa92619b2fa7cf2c8e6eb5cff6fec868b1f20ea'
  says: the default admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: defcode
  code: '0x4fa92619b2fa7cf2c8e6eb5cff6fec868b1f20ea'
  is: empty
  says: the default admin is a key without code
  for:
  - evidence-2
- id: grant
  selector: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: grantRole(bytes32,address)
  says: the access manager has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  selector: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: revokeRole(bytes32,address)
  says: the access manager has revokeRole
  for:
  - action
  - evidence-2
- id: paused
  call: '0x32b109ae207f7f627f14607f0a1850baba93969a'
  fn: paused()(bool)
  is: false
  says: the sales manager is not paused
  for:
  - notes
- id: minter
  call: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x8d3497845c642504007f9656b9a681160708108f2138ad1ff5fd5152b7c34ff9'
  - '0x32b109ae207f7f627f14607f0a1850baba93969a'
  is: true
  says: the sales manager holds the NFT's minter role
  for:
  - notes
- id: nft
  call: '0x32b109ae207f7f627f14607f0a1850baba93969a'
  fn: CarbonCreditNFTContract()(address)
  is: '0x105d5e535879c6225bdd5afdbe26b3e94579abd1'
  says: the carbon-credit NFT it mints
  for:
  - notes
- id: nftpaused
  call: '0x105d5e535879c6225bdd5afdbe26b3e94579abd1'
  fn: paused()(bool)
  is: false
  says: the NFT is not paused
  for:
  - notes
- id: dex
  call: '0xb736f8d3d19fab43ac1065a95843ae6106b646f2'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x442b28f9e83f97745ed75b067d0663bd985c0a386c9386d899cbbf5c7f426927'
  is: 0
  says: no address holds the approved-DEX role
  for:
  - notes
- id: imptbal
  call: '0x04c17b9d3b29a78f7bd062a57cf44fc633e71f85'
  fn: balanceOf(address)(uint256)
  args:
  - '0x32b109ae207f7f627f14607f0a1850baba93969a'
  is: 0
  says: the sales manager holds no IMPT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-32b109ae, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IMPT SalesManager (a proxy): purchases and reward claims need an ECDSA signature by a back-end-role
    key; the role''s admin, an EOA, can grant the role to a new key first. A migration notice (PQ-17), re-rated
    from the old LOW to INFORMATIONAL. It holds nothing. The refuter agreed. Copy in use 0x406698d0528627a7a4e1dfa0cfc0eca3c884c604
    (same code, about 388 IMPT) is listed on the task, no row.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SalesManager.sol 98 and 577 revert unless the ecrecover'd signer (SigRecovery.sol:45) holds IMPT_BACKEND_ROLE; two codeless holders; default admin can grant/revoke."
  claims: "52ff845c11a115744eeae0ffc0c7cb00a999954ad98185dcbd24e85af6eebc4b"
related: []
---

## What happens

IMPT's sales manager sells carbon-credit NFTs and pays reward claims on an ECDSA signature by a key holding the back-end role; two keys without code hold it. A key whose account takes real code stops counting until the role's admin gives the role to a new key. It holds no IMPT today.

## Evidence

- The [verified source](https://etherscan.io/address/0x8c75c274ce4f960016fa7c100297a83b1a19ed7e#code) recovers each purchase and claim signature with ecrecover and requires the back-end role.
- The [access manager](https://etherscan.io/address/0xb736f8d3d19fab43ac1065a95843ae6106b646f2)'s admin, a key without code, can grant and revoke the back-end role.

## Reviewer notes

### Mechanism

purchaseWithIMPT, purchaseWithIMPTWithoutSwap and purchaseSoulboundToken call _verifyPurchaseSignature (SalesManager.sol 71-103); userRewardsClaim calls _verifyUserRewardClaimSignature (556-583). Both hash the request with the caller, recover it with ecrecover through SigRecovery.recoverAddressFromMessage (line 45) and revert unless AccessManager.hasRole(IMPT_BACKEND_ROLE, recovered) (lines 98, 577). The role's admin is DEFAULT_ADMIN_ROLE, held by one key without code, which can grant and revoke it in the access manager. At the block the proxy is not paused, holds the carbon-credit NFT's minter role, and the NFT is not paused, so purchases without a swap and soulbound purchases are open; no address holds the approved-DEX role, so purchaseWithIMPT reverts until the admin adds one; the proxy holds no IMPT, so reward claims fail until it is funded.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the recovery is a bare ecrecover (SigRecovery.sol line 45) and the result goes only to hasRole.
- Ruled out: a direct path for the same act: buyers and claimants have none; bulkPurchaseAndRetire is the back-end's own call that buys and retires for itself, another act, and keeps working for a back-end account with code.
- Ruled out: a gas finding: the Solidity ecrecover builtin forwards all remaining gas; the scanner lists no constant gas and no replays.
- Ruled out: keys gated elsewhere: upgrades, pauses and settings are direct calls by the admin role (onlyIMPTRole on msg.sender), not signatures, so they keep working for an admin with code.
- Ruled out: copies: 0x406698d0528627a7a4e1dfa0cfc0eca3c884c604 runs the same implementation with its own access manager (0x113bc880af9ad5114e66615f151972c36c6b0617) and holds IMPT; it is a separate row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: the mechanical pass's probed role bytes32 did not match IMPT_BACKEND_ROLE's own hash; the access manager's default admin (a live key) can grant and revoke the role, as this card already documents. Holds.
