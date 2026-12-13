---
id: stakedderivetoken-d21d1d05-signed-shortcut-lost
format: 2
title: Staked Derive holders lose permit and signed delegation on moving to real code
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing is locked: holders whose accounts take real code keep direct approve and delegate calls.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd21d1d05a980503c9682c9802860ea363efe35ca'
  name: StakedDeriveToken
  project: derive
  code: verified
  code_url: https://etherscan.io/address/0x136082098fb59c006c3db2f1eacd51b30702415e#code
  proxy_of: '0x136082098fb59c006c3db2f1eacd51b30702415e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1c22d38f196d7fd80b7bb1d5ac192ea97eec2201'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell stDRV holders to call approve and delegate directly, or sign delegations through ERC-1271, once their
  accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x136082098fb59c006c3db2f1eacd51b30702415e'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - evidence-1
  - justification
  - what
- id: delegatebysig
  source: '0x136082098fb59c006c3db2f1eacd51b30702415e'
  file: lib/agora-votes-partial-delegation/src/VotesPartialDelegationUpgradeable.sol
  lines:
  - 287
  - 292
  has: ECDSA.recover(_hashTypedDataV4(keccak256(abi.encode(DELEGATION_TYPEHASH, delegatee, nonce, expiry))), v,
    r, s);
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x136082098fb59c006c3db2f1eacd51b30702415e'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0x136082098fb59c006c3db2f1eacd51b30702415e'
  file: lib/agora-votes-partial-delegation/src/VotesPartialDelegationUpgradeable.sol
  lines:
  - 246
  - 251
  has: function delegate(address delegatee) public virtual {
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: erc1271
  source: '0x136082098fb59c006c3db2f1eacd51b30702415e'
  file: lib/agora-votes-partial-delegation/src/VotesPartialDelegationUpgradeable.sol
  lines:
  - 328
  - 342
  has: bool _isValidSignature = SignatureChecker.isValidSignatureNow(
  says: delegatePartiallyOnBehalf checks the delegator through SignatureChecker, which asks a signer with code through
    ERC-1271
  for:
  - action
  - what
- id: convert
  source: '0x136082098fb59c006c3db2f1eacd51b30702415e'
  file: src/StakedDeriveToken.sol
  lines:
  - 404
  - 413
  has: deriveToken.safeTransferFrom(msg.sender, address(this), amount);
  says: each stDRV is minted against DRV the converting user pays in
  for:
  - whose
- id: drv-held
  call: '0xb1d1eae60eea9525032a6dcb4c1ce336a1de71be'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd21d1d05a980503c9682c9802860ea363efe35ca'
  is: '245409544237812028016867619'
  says: the proxy holds 245,409,544 DRV
  for:
  - whose
- id: supply
  call: '0xd21d1d05a980503c9682c9802860ea363efe35ca'
  fn: totalSupply()(uint256)
  is: '245409544237812028016867619'
  says: the stDRV supply equals the DRV held, so the DRV backs holders' stDRV
  for:
  - whose
- id: team
  source: '0x136082098fb59c006c3db2f1eacd51b30702415e'
  file: src/StakedDeriveToken.sol
  line: 16
  has: stDRV is Derive's escrowed governance token
  says: the verified source names Derive as the token's project
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r57-d21d1d05, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: delegateBySig does not compare the recovered signer with a holder, it delegates the
    recovered signer''s own votes; the bullet should say permit compares the signer with the owner and delegateBySig
    delegates for whoever ECDSA recovers (the card was edited after this answer)'
- who: reader-57, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Staked Derive (stDRV) proxy running 0x13608209: permit and delegateBySig recover with ECDSA only,
    beside direct approve and delegate; delegatePartiallyOnBehalf asks code accounts through ERC-1271. In use: about
    245.4M DRV held equals the stDRV supply (whose: users; DRV unpriced). Re-rated LOW to INFORMATIONAL, PQ-19;
    project derive. Refuter''s objection (evidence-1: delegateBySig delegates for whoever signed, it compares with
    no holder, lines 287-292) resolved by rewording the bullet; corrected by reader-57 and resubmitted.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires owner, delegateBySig acts for whoever signed (lines 287-292), ECDSA only; direct approve, delegate and ERC-1271 partial delegation remain"
  claims: "51a64dbfed6d319fc120fc3aab40c9bb1547bebeed478b8abd701963661788e0"
related: []
---

## What happens

Staked Derive lets holders approve a spender by ECDSA permit and delegate votes by ECDSA signature, beside direct approve and delegate calls. Holders whose accounts take real code (not an EIP-7702 delegation) lose both signed paths; direct calls and ERC-1271 signed delegation still work.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x136082098fb59c006c3db2f1eacd51b30702415e#code) recover the signer with ECDSA alone; permit requires the owner, delegateBySig acts for whoever signed.
- [approve and delegate](https://etherscan.io/address/0x136082098fb59c006c3db2f1eacd51b30702415e#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy runs StakedDeriveToken, which inherits ERC20PermitUpgradeable and Agora's VotesPartialDelegationUpgradeable. permit (ERC20PermitUpgradeable.sol lines 47-70) recovers the signer with ECDSA.recover and reverts unless it equals owner, then approves. delegateBySig (VotesPartialDelegationUpgradeable.sol lines 280-293) recovers the signer with ECDSA and delegates that signer's votes. Under EIP-8151 a holder whose account has real code recovers to nothing, so both revert for it. approve (ERC20Upgradeable.sol line 143) and delegate (VotesPartialDelegationUpgradeable.sol lines 246-268) act for msg.sender with no signature. delegatePartiallyOnBehalf (lines 312-349) uses SignatureChecker, which asks a signer with code through ERC-1271, so signed delegation stays open to a holder whose code answers it. stDRV transfers are limited to whitelisted senders or receivers (StakedDeriveToken.sol line 501), which limits what a permit allowance can be spent on. At the block the token is initialized and in use: totalSupply is 245,409,544.24 stDRV and the proxy holds the same amount of DRV, converted by users.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards the available gas (ECDSA.sol line 190); nothing here fails with nobody migrating.
- Ruled out: an unused implementation: the proxy is initialized (name Staked Derive, owner 0x169a99b9958386a5d91e732ed08b344946a92391) and holds 2.454e26 DRV against an equal stDRV supply.
- Ruled out: a signature checked later on chain: permit and delegateBySig use the signature in the same call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
