---
id: portfoliotokenmanager-54ac0e5f-rotate-signer-before-migrating
format: 2
title: Ondo portfolio token trades stop if their quote signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the quote signer's account moves to real code; the admin can grant the role
  to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54ac0e5f60ec257385f134d5fa490a00e5ddd17c'
  name: PortfolioTokenManager
  project: ondo
  code: verified
  code_url: https://etherscan.io/address/0x2889bcd2e5d6141f98106dffa8a66ab21b5c84d6#code
  proxy_of: '0x2889bcd2e5d6141f98106dffa8a66ab21b5c84d6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9e9904eff49b996bacdf8ec56625334c1a96ff3d'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Grant the attestation signer role to a new key and revoke the old one before the current signer's account
  moves to real code.
evidence_level: source
checks:
- id: author
  source: '0x2889bcd2e5d6141f98106dffa8a66ab21b5c84d6'
  file: contracts/globalMarkets/portfolioToken/portfolioTokenManager/PortfolioTokenManager.sol
  line: 53
  has: '@author Ondo Finance'
  says: the verified source names Ondo Finance as its author
  for:
  - project
  - what
- id: callmint
  source: '0x2889bcd2e5d6141f98106dffa8a66ab21b5c84d6'
  file: contracts/globalMarkets/portfolioToken/portfolioTokenManager/PortfolioTokenManager.sol
  line: 227
  has: _verifyQuote(quote, signature, userId);
  says: mintWithAttestation verifies the signed quote
  for:
  - what
- id: callredeem
  source: '0x2889bcd2e5d6141f98106dffa8a66ab21b5c84d6'
  file: contracts/globalMarkets/portfolioToken/portfolioTokenManager/PortfolioTokenManager.sol
  line: 273
  has: _verifyQuote(quote, signature, userId);
  says: redeemWithAttestation verifies the signed quote
  for:
  - what
- id: ecdsa
  source: '0x2889bcd2e5d6141f98106dffa8a66ab21b5c84d6'
  file: contracts/globalMarkets/portfolioToken/portfolioTokenManager/PortfolioTokenManager.sol
  line: 341
  has: address signer = ECDSA.recover(digest, signature);
  says: the quote's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x2889bcd2e5d6141f98106dffa8a66ab21b5c84d6'
  file: contracts/globalMarkets/portfolioToken/portfolioTokenManager/PortfolioTokenManager.sol
  line: 342
  has: if (!hasRole(ATTESTATION_SIGNER_ROLE, signer)) {
  says: the recovered address must hold the attestation signer role
  for:
  - evidence-1
  - justification
  - what
- id: lib
  source: '0x2889bcd2e5d6141f98106dffa8a66ab21b5c84d6'
  file: contracts/external/openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 153
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile and nothing else
  for:
  - evidence-1
  - what
- id: mintuser
  source: '0x2889bcd2e5d6141f98106dffa8a66ab21b5c84d6'
  file: contracts/globalMarkets/portfolioToken/portfolioTokenManager/PortfolioTokenManager.sol
  line: 247
  has: IRWALike(quote.asset).mint(_msgSender(), quote.quantity);
  says: a signed mint gives the tokens to the user
  for:
  - whose
- id: redeemuser
  source: '0x2889bcd2e5d6141f98106dffa8a66ab21b5c84d6'
  file: contracts/globalMarkets/portfolioToken/portfolioTokenManager/PortfolioTokenManager.sol
  line: 293
  has: IERC20(stablecoin).safeTransfer(_msgSender(), stablecoinAmount);
  says: a signed redemption pays the stablecoin to the user
  for:
  - whose
- id: grant
  source: '0x2889bcd2e5d6141f98106dffa8a66ab21b5c84d6'
  file: contracts/external/openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol
  lines:
  - 179
  - 183
  has: onlyRole(getRoleAdmin(role))
  says: grantRole is open to the holders of the role's admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: usdc
  call: '0x54ac0e5f60ec257385f134d5fa490a00e5ddd17c'
  fn: stablecoin()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the stablecoin is USDC
  for:
  - what
- id: signers
  call: '0x54ac0e5f60ec257385f134d5fa490a00e5ddd17c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x023d9737d781c665e5048e4dfd034f07fec540e8ecb2336b3d85a375b90a3a35'
  is: '1'
  says: the attestation signer role has one member
  for:
  - evidence-2
  - what
- id: signer0
  call: '0x54ac0e5f60ec257385f134d5fa490a00e5ddd17c'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x023d9737d781c665e5048e4dfd034f07fec540e8ecb2336b3d85a375b90a3a35'
  - '0'
  is: '0xad228f9d838368466a5674290aece8673c6a16c6'
  says: the one attestation signer
  for:
  - evidence-2
  - what
- id: signercode
  code: '0xad228f9d838368466a5674290aece8673c6a16c6'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: roleadmin
  call: '0x54ac0e5f60ec257385f134d5fa490a00e5ddd17c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x023d9737d781c665e5048e4dfd034f07fec540e8ecb2336b3d85a375b90a3a35'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role's admin is the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincount
  call: '0x54ac0e5f60ec257385f134d5fa490a00e5ddd17c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: the default admin role has one member
  for:
  - evidence-2
- id: admin
  call: '0x54ac0e5f60ec257385f134d5fa490a00e5ddd17c'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1'
  says: the default admin that can grant the signer role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delay
  call: '0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1'
  fn: getMinDelay()(uint256)
  is: '7200'
  says: the default admin is a contract with a minimum delay of 7,200 seconds
  for:
  - notes
- id: mintpause
  call: '0x54ac0e5f60ec257385f134d5fa490a00e5ddd17c'
  fn: globalMintingPaused()(bool)
  is: 'false'
  says: minting is not paused globally
  for:
  - what
- id: redeempause
  call: '0x54ac0e5f60ec257385f134d5fa490a00e5ddd17c'
  fn: globalRedeemingPaused()(bool)
  is: 'false'
  says: redemption is not paused globally
  for:
  - what
- id: execid
  call: '0x54ac0e5f60ec257385f134d5fa490a00e5ddd17c'
  fn: executionId()(uint256)
  is: '1396'
  says: 1,396 signed trades have been executed
  for:
  - what
- id: hours
  call: '0x5c8ad93f75805fb504fac767378a170420671c32'
  data: '0xe8c7e728'
  is: 0x
  says: the issuance hours check passes at the block
  for:
  - notes
- id: hoursaddr
  call: '0x54ac0e5f60ec257385f134d5fa490a00e5ddd17c'
  fn: issuanceHours()(address)
  is: '0x5c8ad93f75805fb504fac767378a170420671c32'
  says: the issuance hours contract this manager asks
  for:
  - notes
- id: proxyowner
  call: '0x9e9904eff49b996bacdf8ec56625334c1a96ff3d'
  fn: owner()(address)
  is: '0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1'
  says: the proxy's admin contract is owned by the same default admin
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
- who: r57-54ac0e5f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ondo PortfolioTokenManager proxy (code of 0x2889bcd2): signed mints and redemptions accept only
    quotes recovered with ECDSA.recover from the one attestation signer 0xad22...16c6 (no code, nonce 0), no ERC-1271.
    Live: global pauses unset, executionId 1,307 at block 26,388,000 and 1,396 at the block. The default admin 0x3715...34f1,
    a 7,200 s timelock whose proposer is a live 4-of-7 Safe, can grant the role to a new key; adminProcessMint covers
    mints, not redemptions. Re-rated LOW to INFORMATIONAL, PQ-17; candidate (per-token flags keyed by tokens only
    logs list). Refuter agrees.'
- who: "reader-57"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: quotes recovered with ECDSA.recover from the one attestation signer, no 1271; live (unpaused, 1,396 executions); timelock admin can grant the role"
  claims: "b97331e39ed6f165992994a72025dadd8734e73c5fe290be28b2ddf8751a3cbd"
related: []
---

## What happens

Ondo's portfolio token manager mints and redeems tokens for USDC only on a quote signed with ECDSA by its one attestation signer. If that account moves to real code, signed trades stop until the admin grants the role to a new key. At the block both are unpaused and 1,396 trades have run.

## Evidence

- [The verified code](https://etherscan.io/address/0x2889bcd2e5d6141f98106dffa8a66ab21b5c84d6#code) recovers each quote's signer with ECDSA and requires the attestation signer role.
- The role has [one member](https://etherscan.io/address/0xad228f9d838368466a5674290aece8673c6a16c6), an account without code; the [default admin](https://etherscan.io/address/0x3715b2154d2ff4c5b027c7a1f734b53f27bc34f1) can grant it to another key.

## Reviewer notes

### Mechanism

mintWithAttestation and redeemWithAttestation (PortfolioTokenManager.sol lines 215-298) call _verifyQuote, which checks the attestation id is unused, the expiry, the user id, the issuance hours, the sanity oracle price, that the asset is accepted and the chain id, then builds the EIP-712 digest and recovers the signer with OpenZeppelin ECDSA.recover (line 341, ecrecover at ECDSA.sol line 153); the recovered address must hold ATTESTATION_SIGNER_ROLE (line 342). At the block that role has one member, 0xad22...16c6, an account with no code and nonce 0. The role's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin is zero), held by one account, 0x3715...34f1, a contract whose getMinDelay returns 7,200 seconds; grantRole and revokeRole are onlyRole(getRoleAdmin(role)) (AccessControlUpgradeable.sol lines 179-203). The proxy's EIP-1967 admin is 0x9e99...3ff3d, whose owner() is the same 0x3715...34f1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifyQuote calls only ECDSA.recover and hasRole (lines 341-342), and this ECDSA library has no ERC-1271 call.
- Ruled out: a fixed gas amount: the library uses Solidity's ecrecover (ECDSA.sol line 153), which forwards all remaining gas.
- Ruled out: a direct path: adminProcessMint (lines 376-391) lets ADMIN_MINT_ROLE mint without a quote, so minting has a fallback; redemption has none besides the admin's retrieveTokens of tokens held here.
- Ruled out: the path being closed: globalMintingPaused and globalRedeemingPaused are false, executionId is 1,396 and the issuance hours check passes at the block.
- Ruled out: a sender-gas-limits issue on this address is a separate row handled by another agent; it is not folded into this notice.

### Questions

- Which portfolio tokens are accepted (portfolioTokenAccepted) and is any of them paused per token (portfolioTokenMintingPaused, portfolioTokenRedemptionsPaused) at block 26,438,999? These are mappings keyed by the token, and the tokens are listed only in PortfolioTokenRegistered logs, which the author cannot read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
