---
id: navupdater-7d088c90-rotate-signer-before-migrating
format: 2
title: NAV voters must be replaced before their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a voter moves its account to real code; the owner can replace that voter first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d088c903dfc393afd3952ce89d12cf99002de35'
  name: NavUpdater
  code: verified
  code_url: https://etherscan.io/address/0x7d088c903dfc393afd3952ce89d12cf99002de35#code
  copies: 4
  family: 286c10545ddddbb82a6c795a4576cd41
  upgradeable: 'no'
  admin: '0xaa96baa2af77e33004ca03b46f6505aefebbfb98'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a voter with removeVoter and addVoter before that voter's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7d088c903dfc393afd3952ce89d12cf99002de35'
  file: contracts/vaultNav/navUpdater/NavUpdater.sol
  line: 220
  has: if (ECDSA.recover(hash, _signature) != _signer) {
  says: the vote's signature is recovered with ECDSA and must equal the named voter
  for:
  - evidence-1
  - justification
  - what
- id: voter
  source: '0x7d088c903dfc393afd3952ce89d12cf99002de35'
  file: contracts/vaultNav/navUpdater/NavUpdater.sol
  line: 202
  has: if (!_voters.contains(_signer)) {
  says: the named signer must be in the stored voter set
  for:
  - evidence-1
  - what
- id: add
  source: '0x7d088c903dfc393afd3952ce89d12cf99002de35'
  file: contracts/vaultNav/navUpdater/NavUpdater.sol
  lines:
  - 142
  - 145
  has: function addVoter(address _voter) external onlyOwner {
  says: the owner can add a voter
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x7d088c903dfc393afd3952ce89d12cf99002de35'
  file: contracts/vaultNav/navUpdater/NavUpdater.sol
  lines:
  - 149
  - 157
  has: function removeVoter(address _voter) external onlyOwner {
  says: the owner can remove a voter
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x7d088c903dfc393afd3952ce89d12cf99002de35'
  fn: owner()(address)
  is: '0xaa96baa2af77e33004ca03b46f6505aefebbfb98'
  says: the owner that can add and remove voters
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  nonce: '0xaa96baa2af77e33004ca03b46f6505aefebbfb98'
  is: 855
  says: the owner is a live account that has sent 855 transactions
  for:
  - action
  - evidence-2
  - justification
- id: ownerempty
  code: '0xaa96baa2af77e33004ca03b46f6505aefebbfb98'
  is: empty
  says: the owner has no code
  for:
  - action
  - evidence-2
  - justification
- id: voters
  call: '0x7d088c903dfc393afd3952ce89d12cf99002de35'
  fn: voters()(address[])
  is:
  - '0xaa96baa2af77e33004ca03b46f6505aefebbfb98'
  - '0x2886d6792503e04b19640c1f1430d23219af177f'
  says: 'the two stored voters: the owner and 0x2886...177f'
  for:
  - evidence-2
  - what
- id: threshold
  call: '0x7d088c903dfc393afd3952ce89d12cf99002de35'
  fn: threshold()(uint64)
  is: 1
  says: one vote is enough to set the NAV
  for:
  - what
- id: navupdater
  call: '0xdfadd093dffddebf816c3acc159255d44a814998'
  fn: navUpdaters(address)(address)
  args:
  - '0x64e536ba65a1890ce8397eeff35f66fa5f4e2d71'
  is: '0x7d088c903dfc393afd3952ce89d12cf99002de35'
  says: VaultNav names this contract as the NAV updater of its token
  for:
  - what
- id: lastnav
  call: '0xdfadd093dffddebf816c3acc159255d44a814998'
  fn: getNavByTimestamp(address,uint48)(uint256,uint48)
  args:
  - '0x64e536ba65a1890ce8397eeff35f66fa5f4e2d71'
  - 1794969479
  is:
  - 1510069479856703864
  - 1736565035
  says: the latest NAV VaultNav holds for the token took effect at 1736565035, 2025-01-11
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7d088c90, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NavUpdater: NAV votes count only as ECDSA signatures of stored voters; the live owner replaces voters
    with removeVoter/addVoter; INFORMATIONAL PQ-17. Idle since 2025-01-11 but still VaultNav''s updater. Refuter
    agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: updateNav requires a stored voter whose ECDSA signature recovers to it (NavUpdater.sol 202, 220); the live owner adds and removes voters (142-157)"
  claims: "111b00029c820e7eff4bc1ce62328389f2727207403e187bae1d59e6b2703f71"
related: []
---

## What happens

This contract sets the NAV that VaultNav records for one token, from votes signed with ECDSA by a stored list of two voters; one vote is enough. A voter whose account moves to real code can no longer vote; an EIP-7702 delegation keeps working. It has set no new NAV for almost two years.

## Evidence

- [updateNav](https://etherscan.io/address/0x7d088c903dfc393afd3952ce89d12cf99002de35#code) accepts a vote only from a stored voter whose ECDSA signature recovers to that voter.
- The [owner](https://etherscan.io/address/0xaa96baa2af77e33004ca03b46f6505aefebbfb98), an account without code and one of the two voters, can add and remove voters.

## Reviewer notes

### Mechanism

updateNav (NavUpdater.sol, lines 201-234) requires _signer to be in the stored voter set (line 202), builds an EIP-712 hash with the signer's nonce and requires ECDSA.recover of the signature to equal _signer (line 220); there is no ERC-1271 branch and no path without a signature, even when the voter sends the call itself. Each vote is stored; once votedCount reaches threshold (1 at the block) the average is appended to VaultNav, which names this contract as the updater of its token (navUpdaters). addVoter and removeVoter (lines 142-157) are onlyOwner and check msg.sender, so an owner that moves to real code keeps them. At block 26,438,999: owner 0xaa96...fb98 has no code and nonce 855; voters are the owner and 0x2886...177f (no code, nonce 339); round is 59; the latest NAV VaultNav holds took effect at timestamp 1736565035 (2025-01-11; effectiveDelay is 3,600 s), so the contract has been idle since. The token address 0x64e5...2d71 has no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for voters with real code: updateNav calls only ECDSA.recover (line 220).
- Ruled out: a direct call without a signature: updateNav always checks the signature, and no other function records a vote (lines 201-234).
- Ruled out: an owner nobody can reach: the owner has no code and a nonce of 855 at the block.
- Ruled out: a fixed gas amount: OpenZeppelin's ECDSA.recover calls the precompile with all gas; the dossier lists no replays.
- Ruled out: other addresses running this code (4 in the family): not read; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
