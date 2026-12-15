---
id: skillsettoken-31a9e184-signed-shortcut-lost
format: 2
title: ARCX Memes Created permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31a9e1840f968da9ff29e71f2fe3c8493e6bc550'
  name: SkillsetToken
  code: verified
  code_url: https://etherscan.io/address/0x31a9e1840f968da9ff29e71f2fe3c8493e6bc550#code
  copies: 12
  family: 83f99480995e6ab7212f304214b26a7d
  upgradeable: 'no'
  admin: '0xe4fbf25aa95363eff2ff6459476763b34f7c190b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call, not permit, once a holder's account runs real code.
evidence_level: source
checks:
- id: recover
  source: '0x31a9e1840f968da9ff29e71f2fe3c8493e6bc550'
  file: SkillsetToken.sol
  line: 494
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x31a9e1840f968da9ff29e71f2fe3c8493e6bc550'
  file: SkillsetToken.sol
  lines:
  - 500
  - 503
  has: recoveredAddress != address(0) && owner == recoveredAddress
  says: the recovered signer must equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x31a9e1840f968da9ff29e71f2fe3c8493e6bc550'
  file: SkillsetToken.sol
  lines:
  - 661
  - 671
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance by direct call, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x31a9e1840f968da9ff29e71f2fe3c8493e6bc550'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature
  for:
  - notes
- id: supply
  call: '0x31a9e1840f968da9ff29e71f2fe3c8493e6bc550'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token exists at the block
  for:
  - what
- id: minters
  call: '0x31a9e1840f968da9ff29e71f2fe3c8493e6bc550'
  fn: getAllMinters()(address[])
  is: []
  says: no minter is set at the block
  for:
  - what
- id: mintonly
  source: '0x31a9e1840f968da9ff29e71f2fe3c8493e6bc550'
  file: SkillsetToken.sol
  lines:
  - 1059
  - 1067
  has: onlyMinter
  says: only a minter can mint
  for:
  - what
- id: addminter
  source: '0x31a9e1840f968da9ff29e71f2fe3c8493e6bc550'
  file: SkillsetToken.sol
  lines:
  - 1005
  - 1009
  has: onlyOwner
  says: addMinter is owner-only
  for:
  - what
- id: owner
  call: '0x31a9e1840f968da9ff29e71f2fe3c8493e6bc550'
  fn: owner()(address)
  is: '0xe4fbf25aa95363eff2ff6459476763b34f7c190b'
  says: the owner at the block
  for:
  - what
- id: ownernonce
  nonce: '0xe4fbf25aa95363eff2ff6459476763b34f7c190b'
  min: 550
  says: the owner is an account that has sent transactions
  for:
  - notes
- id: ownercall
  call: '0x31a9e1840f968da9ff29e71f2fe3c8493e6bc550'
  fn: addMinter(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0xe4fbf25aa95363eff2ff6459476763b34f7c190b'
  is: []
  says: the owner can add a minter at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x31a9e1840f968da9ff29e71f2fe3c8493e6bc550'
  is: '0'
  says: the address holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-31a9e184-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-118, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice, INFORMATIONAL (was LOW); SkillsetToken, permit ecrecover only, approve stays; dormant
    (supply 0, no minter), the live owner can reopen with addMinter; redrafted after refuter 1 objected to a removal;
    refuter 2 agrees'
- who: "reader-118"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit recovers via ecrecover and requires owner == recoveredAddress (SkillsetToken.sol:494-503), no ERC-1271; direct approve (661-671) stays open; supply 0, no minter, owner live (7702 delegation)."
  claims: "fe1c07c0716d9000f374e20803375bad49efd635d03728f1d2c98ad6321e3204"
related: []
---

## What happens

This token's permit lets a holder approve a spender with an ECDSA signature. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by direct call stays open. No token exists yet and no minter is set; the owner can add one.

## Evidence

- [permit](https://etherscan.io/address/0x31a9e1840f968da9ff29e71f2fe3c8493e6bc550#code) recovers the signer with ecrecover and requires it to equal the holder; approve takes a direct call.

## Reviewer notes

### Mechanism

permit (lines 771-795) calls _permit (451-516): it hashes an EIP-712 Permit message, recovers it with ecrecover (line 494) and requires a nonzero result equal to owner (500-503), with no ERC-1271 branch; then _approve sets the allowance. approve (661-671) sets the allowance for msg.sender with no signature. Under EIP-8151 the recovery returns nothing for an account with real code, so such a holder cannot use permit. Dormant at the block: totalSupply is 0 and getAllMinters is empty; mint (1059-1067) is onlyMinter, and addMinter (1005-1020) is onlyOwner. The owner 0xe4fbf25a is an EOA with an EIP-7702 delegation and 550 transactions; an addMinter call from it succeeds at the block, so the path can reopen.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the code has no isValidSignature selector, and ecrecover appears only in _permit.
- Ruled out: path closed for good: supply 0 and no minter, but the live owner can add a minter with addMinter, which can then mint.
- Ruled out: the address holds no ETH at the block.
- Ruled out: other copies: runs.tsv counts 11 more addresses of the same deployer with this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
