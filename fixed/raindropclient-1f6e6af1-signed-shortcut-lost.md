---
id: raindropclient-1f6e6af1-signed-shortcut-lost
format: 2
title: Users whose accounts take real code lose the signed Raindrop sign-up
status: confirmed
severity: INFORMATIONAL
justification: Only the signed sign-up fails, and only once a user's account has real code; a direct sign-up stays
  open.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f6e6af195376fb39bb7fede37aa5fb28ac12b44'
  name: RaindropClient
  code: verified
  code_url: https://etherscan.io/address/0x1f6e6af195376fb39bb7fede37aa5fb28ac12b44#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0fccb4868b7f13ede288aff9298fce67541e3d38'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users to complete a signed sign-up before their account takes real code, or to call signUpUser themselves.
evidence_level: source
checks:
- id: signed
  source: '0x1f6e6af195376fb39bb7fede37aa5fb28ac12b44'
  file: RaindropClient.sol
  lines:
  - 90
  - 96
  has: require(isSigned(userAddress, keccak256("Create RaindropClient Hydro Account"), v, r, s));
  says: the delegated sign-up requires the signature of the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x1f6e6af195376fb39bb7fede37aa5fb28ac12b44'
  file: RaindropClient.sol
  line: 165
  has: return ecrecover(messageHash, v, r, s) == _address;
  says: the plain form is recovered with ecrecover and compared with the user's address
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-prefixed
  source: '0x1f6e6af195376fb39bb7fede37aa5fb28ac12b44'
  file: RaindropClient.sol
  line: 177
  has: return ecrecover(prefixedMessageHash, v, r, s) == _address;
  says: the prefixed form is recovered with ecrecover and compared with the user's address
  for:
  - evidence-1
  - justification
  - what
- id: either
  source: '0x1f6e6af195376fb39bb7fede37aa5fb28ac12b44'
  file: RaindropClient.sol
  line: 156
  has: return (_isSigned(_address, messageHash, v, r, s) || _isSignedPrefixed(_address, messageHash, v, r, s));
  says: 'these two recoveries are the whole check: no ERC-1271 path'
  for:
  - evidence-1
  - justification
  - what
- id: sender-stake
  source: '0x1f6e6af195376fb39bb7fede37aa5fb28ac12b44'
  file: RaindropClient.sol
  line: 92
  has: requireStake(msg.sender, minimumHydroStakeDelegatedUser)
  says: the one condition on the sender of the delegated sign-up is its HYDRO balance
  for:
  - notes
- id: direct
  source: '0x1f6e6af195376fb39bb7fede37aa5fb28ac12b44'
  file: RaindropClient.sol
  lines:
  - 99
  - 101
  has: return _userSignUp(userName, msg.sender, false);
  says: signUpUser registers the caller, without a signature, as not delegated
  for:
  - action
  - evidence-2
  - justification
  - what
- id: record
  source: '0x1f6e6af195376fb39bb7fede37aa5fb28ac12b44'
  file: RaindropClient.sol
  lines:
  - 181
  - 190
  has: userDirectory[userNameHash] = User(userName, userAddress, delegated, true);
  says: both sign-ups write the same user record, with a flag for delegated
  for:
  - evidence-2
  - what
- id: delete
  source: '0x1f6e6af195376fb39bb7fede37aa5fb28ac12b44'
  file: RaindropClient.sol
  lines:
  - 104
  - 114
  has: bytes32 userNameHash = nameDirectory[msg.sender];
  says: a user deletes its account by a direct call, without a signature
  for:
  - notes
- id: min-user
  call: '0x1f6e6af195376fb39bb7fede37aa5fb28ac12b44'
  fn: minimumHydroStakeUser()(uint256)
  args: []
  is: '0'
  says: a direct sign-up needs no HYDRO at the block
  for:
  - what
- id: min-delegated
  call: '0x1f6e6af195376fb39bb7fede37aa5fb28ac12b44'
  fn: minimumHydroStakeDelegatedUser()(uint256)
  args: []
  is: '0'
  says: the sender of a delegated sign-up needs no HYDRO at the block
  for:
  - what
- id: signer-sends
  call: '0x1f6e6af195376fb39bb7fede37aa5fb28ac12b44'
  data: '0x2e5df0fe00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000008ea2f3ae282204f0ad2eea945dbe49350cbdb5b1000000000000000000000000000000000000000000000000000000000000001b678b95f13709d6ed9ccfbaee689e6f7f1d4da2d5bbe7ed8e7896768f05648d137a8b924d0bd45a8da2b8b54ae996af26c5bf14a51e01b9f80fee73509a9f9892000000000000000000000000000000000000000000000000000000000000000f63656e7375732d636865636b2d61310000000000000000000000000000000000'
  from: '0x8EA2f3AE282204F0ad2eea945dbe49350Cbdb5b1'
  is: 0x
  says: 'a test signer''s own call with its signature passes at the block: the signer can send the checking call
    itself'
  for:
  - what
- id: other-sends
  call: '0x1f6e6af195376fb39bb7fede37aa5fb28ac12b44'
  data: '0x2e5df0fe00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000008ea2f3ae282204f0ad2eea945dbe49350cbdb5b1000000000000000000000000000000000000000000000000000000000000001b678b95f13709d6ed9ccfbaee689e6f7f1d4da2d5bbe7ed8e7896768f05648d137a8b924d0bd45a8da2b8b54ae996af26c5bf14a51e01b9f80fee73509a9f9892000000000000000000000000000000000000000000000000000000000000000f63656e7375732d636865636b2d61310000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11ce'
  is: 0x
  says: 'the same call from another account passes at the block: the signed path is open'
  for:
  - what
- id: direct-user
  call: '0x1f6e6af195376fb39bb7fede37aa5fb28ac12b44'
  data: '0x450043100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f63656e7375732d636865636b2d61310000000000000000000000000000000000'
  from: '0x8EA2f3AE282204F0ad2eea945dbe49350Cbdb5b1'
  is: 0x
  says: a direct sign-up from an account without code passes at the block
  for:
  - action
- id: direct-contract
  call: '0x1f6e6af195376fb39bb7fede37aa5fb28ac12b44'
  data: '0x450043100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f63656e7375732d636865636b2d61310000000000000000000000000000000000'
  from: '0xcA11bde05977b3631167028862bE2a173976CA11'
  is: 0x
  says: a direct sign-up from an address with real code (Multicall3) passes at the block
  for:
  - action
  - justification
  - what
- id: caller-code
  code: '0xca11bde05977b3631167028862be2a173976ca11'
  is: contract
  says: the caller of that direct sign-up is an address with real code
  for:
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1f6e6af1, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-204, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RaindropClient: the user signs a delegated sign-up, and anyone who stakes the minimum can send it;
    that minimum is 0 at the block, so the user can send it itself. Covered: no unfixed (15:00 interim; the census
    said third-party). PQ-19, INFORMATIONAL, liveness; the direct signUpUser stays open. The refuter agreed; no
    correction by the reader.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. RaindropClient: the user signs a delegated sign-up, and anyone who stakes the minimum can send it; that minimum is 0 at the block, so the user can send"
  claims: "e1e46d4a1295a21cb88cce69ab57c25623cc84871444d7ee860ccac900a5be34"
related: []
---

## What happens

RaindropClient records user names, and an app can sign a user up with that user's ECDSA signature. The signature stops counting once the user's account has real code; an EIP-7702 delegation keeps working. Both sign-ups are open; the user can still sign up by a direct call.

## Evidence

- [signUpDelegatedUser](https://etherscan.io/address/0x1f6e6af195376fb39bb7fede37aa5fb28ac12b44#code) requires a signature that recovers to the user's address.
- [signUpUser](https://etherscan.io/address/0x1f6e6af195376fb39bb7fede37aa5fb28ac12b44#code) registers the caller without a signature, and records the account as not delegated.

## Reviewer notes

### Mechanism

signUpDelegatedUser (lines 90-96) checks the sender's HYDRO balance against minimumHydroStakeDelegatedUser, then isSigned: ecrecover over a fixed message, plain or prefixed, must return the userAddress argument (lines 155-178). When the recovery returns nothing for a user's address, both comparisons fail and the call reverts. _userSignUp (lines 181-190) then stores the name, the address and the delegated flag. signUpUser (lines 99-101) stores the same record for msg.sender with the flag false and no signature. At the block both minimums are 0, so any account can send either call. The user is the signer and the one who loses the signed sign-up. The user can send the signed call itself, from a wallet that vouches for the signature in the same transaction, so the amended EIP-8151 covers it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a sender the signer cannot be: the one sender condition is a HYDRO balance (line 92), the minimum is 0 at the block, and the signer's own call passes (checks sender-stake, min-delegated, signer-sends). The old note's staking app as the sole sender does not hold at the block.
- Ruled out: a closed or dormant path: the signed call and the direct call both pass at the block (checks other-sends, direct-user).
- Ruled out: an ERC-1271 path: isSigned has the two ecrecover comparisons and nothing else (line 156).
- Ruled out: a direct call closed to accounts with real code: signUpUser passes from an address with real code (checks direct-contract, caller-code).
- Ruled out: a signature checked again later: it is checked in the call that uses it, and deleting an account needs no signature (check delete).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
