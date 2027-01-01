---
id: crosschainclaim2-bf5a8462-fixed-signer
format: 2
title: "Buyers' LEGION locks if this contract's fixed signer takes real code"
status: confirmed
severity: CRITICAL
justification: "If the key takes real code, sale buyers can't claim their LEGION; nothing replaces the key or pays without it."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf5a8462610661ee3aef901ff21fd675af5793ff'
  name: CrossChainClaim2
  code: verified
  code_url: https://etherscan.io/address/0xbf5a8462610661ee3aef901ff21fd675af5793ff#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Pay every buyer the LEGION still owed before the claim signer's account takes real code; no function replaces the signer."
evidence_level: source
checks:
- id: withdraw-to-self
  source: "0xbf5a8462610661ee3aef901ff21fd675af5793ff"
  file: "sale-common/sale/CrossChainClaim2.sol"
  line: 62
  has: "_multiSigWithdrawToken(token, amount, msg.sender);"
  says: "the admin can withdraw only to itself, not to a buyer"
  for:
  - what
  - justification
  - notes
- id: claim
  source: '0xbf5a8462610661ee3aef901ff21fd675af5793ff'
  file: sale-common/sale/CrossChainClaim2.sol
  line: 88
  has: require (_verify(msg.sender, entitlement, signature), "Invalid");
  says: a claim needs a voucher for the caller, msg.sender, and the claimable entitlement
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: payout
  source: '0xbf5a8462610661ee3aef901ff21fd675af5793ff'
  file: sale-common/sale/CrossChainClaim2.sol
  line: 105
  has: _transferTokenOut(tokenAddress, claimable, msg.sender);
  says: the claimable tokens go to the caller
  for:
  - evidence-1
  - what
  - whose
- id: compare
  source: '0xbf5a8462610661ee3aef901ff21fd675af5793ff'
  file: base/OfficialSignatureHelper.sol
  lines:
  - 19
  - 20
  has: return (signer == _officialSigner);
  says: the recovered address must equal the official signer
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xbf5a8462610661ee3aef901ff21fd675af5793ff'
  file: base/OfficialSignatureHelper.sol
  line: 10
  has: address private immutable _officialSigner;
  says: the signer is immutable, set once at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signerbyte
  bytecode: '0xbf5a8462610661ee3aef901ff21fd675af5793ff'
  has: 7f0000000000000000000000005cefa79645a66f8940dd2177497fff40667dcbdf6001600160a01b0316816001600160a01b031614
  says: the runtime code compares the recovered address with 0x5cefa796...cbdf
  for:
  - what
- id: signercode
  code: '0x5cefa79645a66f8940dd2177497fff40667dcbdf'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: signernonce
  nonce: '0x5cefa79645a66f8940dd2177497fff40667dcbdf'
  is: 0
  says: the signer's account has never sent a transaction
  for:
  - notes
- id: no1271
  selector: '0xbf5a8462610661ee3aef901ff21fd675af5793ff'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call
  for:
  - notes
- id: paused
  call: '0xbf5a8462610661ee3aef901ff21fd675af5793ff'
  fn: isPausedReturnable()(bool,bool)
  is:
  - false
  - false
  says: claims are not paused
  for:
  - what
- id: vstart
  call: '0xbf5a8462610661ee3aef901ff21fd675af5793ff'
  fn: vestStartTime()(uint256)
  is: 1718633700
  says: vesting started at 1718633700
  for:
  - what
- id: vdur
  call: '0xbf5a8462610661ee3aef901ff21fd675af5793ff'
  fn: vestDuration()(uint256)
  is: 10368000
  says: vesting lasts 10,368,000 seconds, 120 days
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's timestamp is past the end of vesting
  for:
  - what
- id: token
  call: '0xbf5a8462610661ee3aef901ff21fd675af5793ff'
  fn: tokenAddress()(address)
  is: '0xb2a25f7d864636e44bc1bf7a316897652bf07463'
  says: the claimed token
  for:
  - notes
- id: symbol
  call: '0xb2a25f7d864636e44bc1bf7a316897652bf07463'
  fn: symbol()(string)
  is: LEGION
  says: the token is LEGION
  for:
  - notes
- id: balance
  call: '0xb2a25f7d864636e44bc1bf7a316897652bf07463'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbf5a8462610661ee3aef901ff21fd675af5793ff'
  is: 1530478342833104405382022
  says: the contract holds 1,530,478 LEGION (18 decimals)
  for:
  - what
  - whose
- id: fundin
  call: '0xbf5a8462610661ee3aef901ff21fd675af5793ff'
  fn: totalFundIn()(uint256)
  is: 2519167000000000000000000
  says: 2,519,167 LEGION were funded in for claimants
  for:
  - whose
- id: claimed
  call: '0xbf5a8462610661ee3aef901ff21fd675af5793ff'
  fn: totalClaimed()(uint256)
  is: 988688657166895594617978
  says: 988,689 LEGION were claimed; the balance is the unclaimed rest
  for:
  - whose
- id: withdraw
  source: '0xbf5a8462610661ee3aef901ff21fd675af5793ff'
  file: sale-common/sale/CrossChainClaim2.sol
  lines:
  - 61
  - 62
  has: function multiSigWithdrawToken(address token, uint amount) external onlyDaoAdmin {
  says: an admin can withdraw any token to itself
  for:
  - action
  - evidence-2
  - what
- id: roles
  call: '0xbf5a8462610661ee3aef901ff21fd675af5793ff'
  fn: getRoles()(address)
  is: '0x28ca8ff7803c03df1ea1e42358854236960bb9ae'
  says: the roles contract that decides who is admin
  for:
  - action
  - evidence-2
  - what
- id: admin
  call: '0x28ca8ff7803c03df1ea1e42358854236960bb9ae'
  fn: isAdmin(address)(bool)
  args:
  - '0x1fd6fbf88420a612069ceabaca78214b0c711cbd'
  is: true
  says: Safe 0x1fd6...1cbd holds the admin role
  for:
  - action
  - evidence-2
  - what
- id: threshold
  call: '0x1fd6fbf88420a612069ceabaca78214b0c711cbd'
  fn: getThreshold()(uint256)
  is: 3
  says: the admin Safe needs 3 signatures
  for:
  - evidence-2
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-bf5a8462, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-199, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CrossChainClaim2: pays LEGION only for vouchers signed by one immutable key (no code, nonce 0; no
    ERC-1271); claimants send claim and cannot make the key vouch; claims are open (not paused, vesting ended),
    1,530,478 LEGION held for claimants (whose users), and the admin Safe (3 of 5) can withdraw any token, so impact
    liveness. PQ-17 INFORMATIONAL with unfixed: third-party under the owner''s PQ-17 ruling of 2026-12-19. Refuter
    agrees; no corrections.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. CrossChainClaim2: pays LEGION only for vouchers signed by one immutable key (no code, nonce 0; no ERC-1271); claimants send claim and cannot make the k"
  claims: "2bb63ecd30e3b48ed39a4fe9bebb9b3730a080adb28ff9557d8c0bca571502ed"
- who: "skylenet:T-01a2bd2a-87a0-77cf-8be7-1f4da1c4dabf, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable official signer compared to ecrecover, claim pays caller, 1,530,478 LEGION held, claims unpaused, admin withdraw only to itself."
  claims: "86d159aa154ee1a4bad203f95e3a9edc4901ffbb2c491290bc51af9b57a43761"
---

## What happens

Sale buyers get their vested LEGION only on a voucher signed by one key fixed at deployment. Claims are open and 1,530,478 LEGION is held. If that key's account takes real code, every claim fails for good and buyers can't make it vouch. The admin Safe can withdraw the tokens, but only to itself.

## Evidence

- [claimTokens](https://etherscan.io/address/0xbf5a8462610661ee3aef901ff21fd675af5793ff#code) requires a voucher whose recovered signer equals the immutable official signer, then pays msg.sender.
- [multiSigWithdrawToken](https://etherscan.io/address/0xbf5a8462610661ee3aef901ff21fd675af5793ff#code) lets an address with the admin role, a Safe needing 3 signatures at the block, withdraw any token.

## Reviewer notes

### Mechanism

claimTokens (CrossChainClaim2.sol, line 86-114) calls _verify(msg.sender, entitlement, signature), which hashes (saleContractAddress, user, entitlement), adds the eth_sign prefix and calls _verifyHash (OfficialSignatureHelper.sol, lines 17-21): ecrecover with all gas, compared with the immutable _officialSigner set in the constructor from the manager's getOfficialSigner. The runtime code pushes 0x5cefa79645a66f8940dd2177497fff40667dcbdf before that comparison; that account has no code and nonce 0 at the block. On a match the vested share is sent to msg.sender. No function writes the signer, and the contract is not a proxy. Under EIP-8151, once the signer's account has real code, ecrecover returns nothing unless that account vouches in the same transaction; claimants send the claim and cannot make the signer's code run, so the amended text does not cover them (third-party). The admin role (roles contract 0x28ca8ff7803c03df1ea1e42358854236960bb9ae, isAdmin true for Safe 0x1fd6fbf88420a612069ceabaca78214b0c711cbd, threshold 3) can withdraw any token with multiSigWithdrawToken (lines 61-67), so the tokens are not locked.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated CRITICAL (#6011): the entitlement is what a buyer is owed from the sale the voucher names (saleContractAddress); the tokens leave only on the voucher or to the admin, and nothing can be updated.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifyHash only compares the ecrecover result, and the ERC-1271 selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a rated finding for a voucher re-checked later: the admin can already withdraw the tokens without the signer migrating, and the owner's ruling of 2026-12-19 files claim vouchers under the trusted-key notice.
- Ruled out: a fixed gas amount: ecrecover is the Solidity built-in, which forwards all gas.
- Ruled out: a closed path: isPausedReturnable is (false, false), vesting started 1718633700 and lasts 10,368,000 seconds, ending before the block's timestamp, and totalFundIn exceeds totalClaimed.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
