---
id: navupdater-b04c9c98-rotate-signer-before-migrating
format: 2
title: NAV voters must be replaced before their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: A voter whose account takes real code is refused until replaced; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  name: NavUpdater
  code: verified
  code_url: https://etherscan.io/address/0xb04c9c981a751ce0596bfac610621cf8de48a71f#code
  copies: 10
  family: f79c4765a09c983c69e942938959e7bd
  upgradeable: 'no'
  admin: '0xaa96baa2af77e33004ca03b46f6505aefebbfb98'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any voter with removeVoter and addVoter before that voter's account moves to real code.
evidence_level: source
checks:
- id: voter
  source: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  file: contracts/vaultNav/navUpdater/NavUpdater.sol
  line: 182
  has: if (!_voters.contains(_signer)) {
  says: the named signer must be in the stored voter set
  for:
  - evidence-1
  - what
- id: recover
  source: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  file: contracts/vaultNav/navUpdater/NavUpdater.sol
  line: 200
  has: if (ECDSA.recover(hash, _signature) != _signer) {
  says: the vote's ECDSA signature must recover to the named voter
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA checks each signature through the ecrecover precompile
  for:
  - justification
  - what
- id: zero
  source: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 144
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a recovery that returns nothing is treated as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 167
  has: revert ECDSAInvalidSignature();
  says: an invalid signature makes ECDSA.recover revert
  for:
  - justification
  - what
- id: trigger
  source: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  file: contracts/vaultNav/navUpdater/NavUpdater.sol
  lines:
  - 227
  - 233
  has: if (votedCount >= threshold) {
  says: reaching the vote threshold starts the NAV update
  for:
  - what
- id: update
  source: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  file: contracts/vaultNav/navUpdater/NavUpdater.sol
  line: 244
  has: vaultNav.appendNav(LSD, _nav, uint48(block.timestamp + effectiveDelay));
  says: a completed vote calls VaultNav to append a new NAV
  for:
  - what
- id: add
  source: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  file: contracts/vaultNav/navUpdater/NavUpdater.sol
  lines:
  - 131
  - 134
  has: function addVoter(address _voter) external onlyOwner { _voters.add(_voter);
  says: the owner can add a voter to the set
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  file: contracts/vaultNav/navUpdater/NavUpdater.sol
  lines:
  - 138
  - 146
  has: function removeVoter(address _voter) external onlyOwner { _voters.remove(_voter);
  says: the owner can remove a voter from the set
  for:
  - action
  - evidence-2
  - justification
- id: ivault
  source: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  file: contracts/vaultNav/IVaultNav.sol
  line: 16
  has: function setNavUpdater(address lsd, address updater) external;
  says: the interface declares setNavUpdater(address,address)
  for:
  - what
- id: setselector
  selector: '0xdfadd093dffddebf816c3acc159255d44a814998'
  fn: setNavUpdater(address,address)
  says: VaultNav's code contains the setNavUpdater(address,address) selector
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: owner
  call: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  fn: owner()(address)
  is: '0xaa96baa2af77e33004ca03b46f6505aefebbfb98'
  says: the owner that can add and remove voters
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: ownercode
  code: '0xaa96baa2af77e33004ca03b46f6505aefebbfb98'
  is: empty
  says: the owner has no real code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xaa96baa2af77e33004ca03b46f6505aefebbfb98'
  is: 855
  says: the owner is a live account that has sent 855 transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: voters
  call: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  fn: voters()(address[])
  is:
  - '0xaa96baa2af77e33004ca03b46f6505aefebbfb98'
  - '0x2886d6792503e04b19640c1f1430d23219af177f'
  says: the two stored voters are the owner and 0x2886...177f
  for:
  - evidence-2
  - what
- id: threshold
  call: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  fn: threshold()(uint64)
  is: 1
  says: one vote meets the update threshold
  for:
  - what
- id: lsd
  call: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  fn: LSD()(address)
  is: '0x917bfef9524731b8fee9c8726094a17f24191ef4'
  says: the token address whose NAV this contract updates
  for:
  - evidence-3
  - what
- id: vaultowner
  call: '0xdfadd093dffddebf816c3acc159255d44a814998'
  fn: owner()(address)
  is: '0xaa96baa2af77e33004ca03b46f6505aefebbfb98'
  says: VaultNav's owner is the same account that owns this contract
  for:
  - evidence-3
  - what
- id: navupdater
  call: '0xdfadd093dffddebf816c3acc159255d44a814998'
  fn: navUpdaters(address)(address)
  args:
  - '0x917bfef9524731b8fee9c8726094a17f24191ef4'
  is: '0xaa96baa2af77e33004ca03b46f6505aefebbfb98'
  says: VaultNav names the owner, not this contract, as the token's updater
  for:
  - evidence-3
  - what
- id: append-revert
  call: '0xdfadd093dffddebf816c3acc159255d44a814998'
  fn: appendNav(address,uint256,uint48)
  args:
  - '0x917bfef9524731b8fee9c8726094a17f24191ef4'
  - 1000000000000000000
  - 1800000000
  from: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  reverts_with: '0xe3d037f1000000000000000000000000b04c9c981a751ce0596bfac610621cf8de48a71f'
  says: a NAV update sent from this contract is refused as an invalid updater
  for:
  - evidence-3
  - what
- id: set-back
  call: '0xdfadd093dffddebf816c3acc159255d44a814998'
  data: '0xc61ad875000000000000000000000000917bfef9524731b8fee9c8726094a17f24191ef4000000000000000000000000b04c9c981a751ce0596bfac610621cf8de48a71f'
  from: '0xaa96baa2af77e33004ca03b46f6505aefebbfb98'
  is: 0x
  says: the owner can call setNavUpdater to set this contract back as the token's updater
  for:
  - what
- id: set-other
  call: '0xdfadd093dffddebf816c3acc159255d44a814998'
  data: '0xc61ad875000000000000000000000000917bfef9524731b8fee9c8726094a17f24191ef4000000000000000000000000b04c9c981a751ce0596bfac610621cf8de48a71f'
  from: '0x2886d6792503e04b19640c1f1430d23219af177f'
  reverts_with: '0x118cdaa70000000000000000000000002886d6792503e04b19640c1f1430d23219af177f'
  says: any other caller is refused by VaultNav's owner check
  for:
  - what
- id: pending
  call: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: round
  call: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  fn: round()(uint64)
  is: 1
  says: one voting round has completed
  for:
  - notes
- id: votedcount
  call: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  fn: votedCount()(uint256)
  is: 0
  says: no voter has voted in the current round
  for:
  - notes
- id: maxdiff
  call: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  fn: maxNavDiff()(uint256)
  is: 273972602739726
  says: the maximum allowed NAV difference is above zero
  for:
  - what
- id: votenonce
  call: '0xb04c9c981a751ce0596bfac610621cf8de48a71f'
  fn: nonces(address)(uint256)
  args:
  - '0x2886d6792503e04b19640c1f1430d23219af177f'
  is: 1
  says: voter 0x2886...177f has used one vote nonce
  for:
  - notes
- id: voter2code
  code: '0x2886d6792503e04b19640c1f1430d23219af177f'
  is: empty
  says: the second voter has no real code
  for:
  - notes
- id: voter2nonce
  nonce: '0x2886d6792503e04b19640c1f1430d23219af177f'
  is: 339
  says: the second voter is a live account that has sent 339 transactions
  for:
  - notes
- id: lsdcode
  code: '0x917bfef9524731b8fee9c8726094a17f24191ef4'
  is: empty
  says: the LSD address has no code at the block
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
- who: r-b04c9c98, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): NavUpdater''s NAV updates need ECDSA signatures
    from two stored voters, which the live owner can replace with addVoter/removeVoter. At block 26,438,999 both
    voters are code-less EOAs (the owner 0xaa96... is one, nonce 855), the path is dormant because VaultNav names
    the owner rather than this contract as updater (owner can setNavUpdater back), and no ERC-1271 path exists.
    A voter account taking real code stops recovering until replaced, a 7702 delegation keeps working. Refuter agreed;
    no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: updateNav recovers ECDSA to stored voters; owner can add/remove voters; path dormant because VaultNav names owner as updater but owner can restore; no ERC-1271."
  claims: "8ae80c5b2dda305d197cf5a88f2d49870bcf1bc797deef9746fb692fd61f1c24"
related: []
---

## What happens

This contract records NAV votes signed with ECDSA by two stored voters; one vote meets the threshold. It is dormant: VaultNav names the owner, not it, as the updater, so updates revert; the owner can set it back. A voter whose account takes real code is refused; an EIP-7702 delegation still works.

## Evidence

- [updateNav](https://etherscan.io/address/0xb04c9c981a751ce0596bfac610621cf8de48a71f#code) accepts a vote from a stored voter when the ECDSA signature recovers to that voter.
- The [owner](https://etherscan.io/address/0xaa96baa2af77e33004ca03b46f6505aefebbfb98), an account with no real code and one of the two voters, can add and remove voters.
- [VaultNav](https://etherscan.io/address/0xdfadd093dffddebf816c3acc159255d44a814998#code) names the owner, not this contract, as the updater of the token; an update from this contract reverts.

## Reviewer notes

### Mechanism

updateNav (NavUpdater.sol, lines 181-214) requires _signer to be in the stored voter set (line 182), checks the LSD, NAV value and round, builds an EIP-712 hash with the signer's nonce and requires ECDSA.recover(hash, _signature) to equal _signer (line 200). There is no ERC-1271 branch. Each vote is stored; when votedCount reaches threshold (1 at the block) the average is appended to VaultNav (lines 227-245). Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover treats the zero result as an invalid signature and reverts (ECDSA.sol lines 142-144, 166-167); an EIP-7702 delegation still recovers. addVoter and removeVoter (lines 131-146) are onlyOwner; owner() is 0xAA96... (no code, nonce 855), and the two voters are the owner and 0x2886...177f (no code, nonce 339). At block 26,438,999: round is 1, votedCount 0, threshold 1, maxNavDiff is 273972602739726; the LSD address 0x917b... has no code. VaultNav.navUpdaters(LSD) is 0xAA96..., not this contract, so appendNav from this contract reverts InvalidNavUpdater. VaultNav's owner is the same 0xAA96...; setNavUpdater(LSD, this) from it succeeds and from another caller reverts OwnableUnauthorizedAccount, so the signed path is dormant, not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for voters with real code: updateNav has no isValidSignature call; it verifies with ECDSA.recover directly (line 200).
- Ruled out: a direct call without a signature: updateNav always checks ECDSA.recover against _signer (line 200), and no other function writes votes.
- Ruled out: an owner nobody can reach: owner() is 0xAA96... with no code and nonce 855 at the block; pendingOwner is zero.
- Ruled out: a path closed for good: VaultNav's updater is the owner EOA, not this contract, so updates revert today; VaultNav's owner (the same 0xAA96...) can call setNavUpdater(LSD, this) and succeeds, so the path is dormant.
- Ruled out: a fixed gas amount: NavUpdater calls OpenZeppelin ECDSA.recover, which passes all gas to ecrecover (ECDSA.sol line 142); the dossier lists no replays and no fixed gas.
- Ruled out: a rechecked signature another party holds: updateNav checks the signature in the same call that records the vote; no other party acts on a stored signature.
- Ruled out: not an unused implementation: round is 1 and voter 0x2886... has used one vote nonce, so this address has been used.
- Ruled out: other addresses running this code (10 in the family): not read; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
