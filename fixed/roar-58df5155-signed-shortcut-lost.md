---
id: roar-58df5155-signed-shortcut-lost
format: 2
title: Roar holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve and delegate stay open by direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x58df5155f4ac72e7879c84a743f70d25edcd358a'
  name: Roar
  code: verified
  code_url: https://etherscan.io/address/0xf2ae0e070f088719eb30cdcf82ad41cca9960a9a#code
  proxy_of: '0xf2ae0e070f088719eb30cdcf82ad41cca9960a9a'
  copies: 2
  family: ac85208dcf1b2b825e302e61d9b9f50a
  upgradeable: 'yes'
  admin: '0x12c320f8ccef1d7f64fc5c3afd6038c072844429'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve and delegate by direct call before moving their accounts to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xf2ae0e070f088719eb30cdcf82ad41cca9960a9a'
  file: '@openzeppelin/contracts-upgradeable@5.0.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xf2ae0e070f088719eb30cdcf82ad41cca9960a9a'
  file: '@openzeppelin/contracts-upgradeable@5.0.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 67
  - 71
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the owner, then approves the spender
  for:
  - evidence-1
  - what
- id: deleg-recover
  source: '0xf2ae0e070f088719eb30cdcf82ad41cca9960a9a'
  file: '@openzeppelin/contracts-upgradeable@5.0.0/governance/utils/VotesUpgradeable.sol'
  line: 176
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: deleg-apply
  source: '0xf2ae0e070f088719eb30cdcf82ad41cca9960a9a'
  file: '@openzeppelin/contracts-upgradeable@5.0.0/governance/utils/VotesUpgradeable.sol'
  line: 183
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the recovered signer
  for:
  - evidence-1
  - what
- id: approve
  source: '0xf2ae0e070f088719eb30cdcf82ad41cca9960a9a'
  file: '@openzeppelin/contracts-upgradeable@5.0.0/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 158
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0xf2ae0e070f088719eb30cdcf82ad41cca9960a9a'
  file: '@openzeppelin/contracts-upgradeable@5.0.0/governance/utils/VotesUpgradeable.sol'
  lines:
  - 157
  - 160
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - justification
  - what
- id: name
  call: '0x58df5155f4ac72e7879c84a743f70d25edcd358a'
  fn: name()(string)
  args: []
  is: Roar
  says: the token at this address is named Roar
  for:
  - what
- id: supply
  call: '0x58df5155f4ac72e7879c84a743f70d25edcd358a'
  fn: totalSupply()(uint256)
  args: []
  is: '2307980931160000000000000000000'
  says: the token's supply is minted
  for:
  - evidence-2
- id: not-paused
  call: '0x58df5155f4ac72e7879c84a743f70d25edcd358a'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block
  for:
  - evidence-2
- id: impl
  storage: '0x58df5155f4ac72e7879c84a743f70d25edcd358a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xf2ae0e070f088719eb30cdcf82ad41cca9960a9a'
  says: the proxy runs the Roar implementation
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-58df5155, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: Roar permit and delegateBySig ECDSA-only, no isValidSignature; approve and delegate
    open; live, not paused, fully minted. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: roar-58df5155-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "3043fe3e5fa9f765c8a1441bc77bc9e15e30b73360da7a40856e3a441cb23cc4"
related: []
---

## What happens

The Roar token lets a holder approve a spender with a signed permit and delegate votes with a signature, both checked with ECDSA. A holder whose account takes real code loses both signed paths; approve and delegate by direct call still work, and an EIP-7702 delegation keeps signing.

## Evidence

- [permit](https://etherscan.io/address/0xf2ae0e070f088719eb30cdcf82ad41cca9960a9a#code) recovers the signer with ECDSA and requires it to equal the owner; delegateBySig delegates for the recovered signer.
- [Roar](https://etherscan.io/address/0x58df5155f4ac72e7879c84a743f70d25edcd358a#code) is a live token: its supply is minted and it is not paused.

## Reviewer notes

### Mechanism

The proxy delegates to Roar (OpenZeppelin upgradeable 5.0.0 ERC20 with Permit, Votes, Pausable, FlashMint, UUPS). permit (ERC20PermitUpgradeable lines 49-72) checks the deadline, recovers the signer with ECDSA.recover and reverts unless it equals owner, then calls _approve. delegateBySig (VotesUpgradeable lines 165-184) checks expiry, recovers the signer, consumes its nonce and delegates the signer's votes. Neither asks an account with code through ERC-1271. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so permit reverts for that owner and delegateBySig cannot act for it. approve (ERC20Upgradeable lines 155-159) and delegate (VotesUpgradeable lines 157-160) do the same acts for msg.sender with no signature. The pause flag guards only _update (transfers), not permit, approve or delegation, and is false at the block. The owner can upgrade the implementation through _authorizeUpgrade (onlyOwner).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the Roar sources contain no isValidSignature call; permit and delegateBySig use ECDSA.recover only.
- Ruled out: a lost right: approve and delegate do the same acts by direct call, so nothing is locked.
- Ruled out: a fixed gas amount: the recovery goes through Solidity's ecrecover, which forwards the gas it needs.
- Ruled out: the pause guard: paused() is false at the block, and the pause applies only to transfers.
- Ruled out: a signature another party relies on later: a permit or delegation takes effect at once, and the holder can change it directly at any time.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
