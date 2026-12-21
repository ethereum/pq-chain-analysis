---
id: snote-38de42f4-signed-shortcut-lost
format: 2
title: Signed permit and delegation stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signature paths stop for such holders; approve and delegate still work by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38de42f4ba8a35056b33a746a6b45be9b1c3b9d2'
  name: sNOTE
  code: verified
  code_url: https://etherscan.io/address/0x00c2eea3d2f0dac6b88b07b33c6c01a7da65a940#code
  proxy_of: '0x00c2eea3d2f0dac6b88b07b33c6c01a7da65a940'
  copies: 1
  upgradeable: 'yes'
  admin: '0x22341fb5d92d3d801144aa5a925f401a91418a05'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Approve and delegate by direct call before moving an account to real code; an EIP-7702 delegation keeps
  signing working.
evidence_level: source
checks:
- id: permit
  source: '0x00c2eea3d2f0dac6b88b07b33c6c01a7da65a940'
  file: draft-ERC20PermitUpgradeable.sol
  lines:
  - 62
  - 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered signer to equal the owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: sig
  source: '0x00c2eea3d2f0dac6b88b07b33c6c01a7da65a940'
  file: ECDSAUpgradeable.sol
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - what
- id: bysig
  source: '0x00c2eea3d2f0dac6b88b07b33c6c01a7da65a940'
  file: ERC20VotesUpgradeable.sol
  lines:
  - 148
  - 155
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates that account's votes
  for:
  - evidence-2
  - what
- id: approve
  source: '0x00c2eea3d2f0dac6b88b07b33c6c01a7da65a940'
  file: ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: address owner = _msgSender();
  says: approve acts for the caller, with no signature
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0x00c2eea3d2f0dac6b88b07b33c6c01a7da65a940'
  file: ERC20VotesUpgradeable.sol
  lines:
  - 132
  - 134
  has: _delegate(_msgSender(), delegatee);
  says: delegate acts for the caller, with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x38de42f4ba8a35056b33a746a6b45be9b1c3b9d2'
  fn: totalSupply()(uint256)
  args: []
  is: '291059491426981945960050'
  says: holders own this supply at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-38de42f4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): permit and delegateBySig recover the signer with
    ECDSA only, no ERC-1271 branch; approve and delegate stay direct calls.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (draft-ERC20PermitUpgradeable.sol:62-63) and delegateBySig (ERC20VotesUpgradeable.sol:148) recover via ecrecover with no ERC-1271; approve/delegate act on _msgSender, no overrides."
  claims: "684ec48101fcb42fd7bb2309db41cfdfa9459ba97b33cb868850f8f08c2f78fa"
related: []
---

## What happens

This token lets a holder set an allowance, or delegate votes, with a signature that the contract recovers with ECDSA and compares with the holder. A holder whose account takes real code can no longer use those two paths; approve and delegate still work by direct call.

## Evidence

- [permit](https://etherscan.io/address/0x00c2eea3d2f0dac6b88b07b33c6c01a7da65a940#code) recovers the signer with ECDSA and requires it to equal the owner.
- [delegateBySig](https://etherscan.io/address/0x00c2eea3d2f0dac6b88b07b33c6c01a7da65a940#code) recovers the signer the same way and delegates that account's votes.

## Reviewer notes

### Mechanism

The proxy delegates to the implementation. permit (draft-ERC20PermitUpgradeable.sol 62-65) recovers via ECDSAUpgradeable.recover, which calls ecrecover (line 169), requires signer == owner, then approves. delegateBySig (ERC20VotesUpgradeable.sol 139-155) recovers the same way. Both have no ERC-1271 branch. approve (ERC20Upgradeable 141) and delegate (ERC20Votes 132) act on msg.sender, so the same acts remain by direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither permit nor delegateBySig asks a signer with code (lines cited).
- Ruled out: No fixed gas amount is given to the recovery, so nothing fails with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
