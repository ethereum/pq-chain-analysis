---
id: nexchaincoin-e0faf3d0-signed-shortcut-lost
format: 2
title: NEX holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: 'Only a way of signing is lost: a holder still approves and delegates by a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0faf3d0813245b27363a914831d4ba169db266a'
  name: NexchainCoin
  code: verified
  code_url: https://etherscan.io/address/0xe0faf3d0813245b27363a914831d4ba169db266a#code
  copies: 2
  family: 7d1904cceed7b1089bd1f092bace47e7
  upgradeable: 'no'
  admin: '0xaea94db5e5645bf7bbeb9e84e1ca18dcc34dd879'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell NEX holders to call approve and delegate directly once their accounts take real code; permit and delegateBySig
  stop.
evidence_level: source
checks:
- id: inherits
  source: '0xe0faf3d0813245b27363a914831d4ba169db266a'
  file: src/NexchainCoin.sol
  line: 19
  has: contract NexchainCoin is ERC20, ERC20Permit, ERC20Votes, Ownable {
  says: the token inherits OpenZeppelin's permit and votes
  for:
  - what
- id: permit
  source: '0xe0faf3d0813245b27363a914831d4ba169db266a'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to equal the owner, then approves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delsig
  source: '0xe0faf3d0813245b27363a914831d4ba169db266a'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 154
  - 161
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the ECDSA-recovered signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xe0faf3d0813245b27363a914831d4ba169db266a'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 126
  - 128
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0xe0faf3d0813245b27363a914831d4ba169db266a'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 135
  - 138
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xe0faf3d0813245b27363a914831d4ba169db266a'
  fn: totalSupply()(uint256)
  is: '2150000000000000000000000000'
  says: 2,150,000,000 NEX exist
  for:
  - what
  - whose
- id: ownerbal
  call: '0xe0faf3d0813245b27363a914831d4ba169db266a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaea94db5e5645bf7bbeb9e84e1ca18dcc34dd879'
  is: '2150000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - what
  - whose
- id: owner
  call: '0xe0faf3d0813245b27363a914831d4ba169db266a'
  fn: owner()(address)
  is: '0xaea94db5e5645bf7bbeb9e84e1ca18dcc34dd879'
  says: the token's owner
  for:
  - what
  - whose
- id: safe
  call: '0xaea94db5e5645bf7bbeb9e84e1ca18dcc34dd879'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-e0faf3d0, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NexchainCoin: permit and delegateBySig are ECDSA-only, approve and delegate stay open. The owner
    Safe holds the whole supply. PQ-19, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig are ECDSA-only; approve and delegate do the same by direct call; the owner Safe holds the whole supply, read at the block."
  claims: "b910a15ed9ddbb9ea12f44cdd8404a4c1801c2c33da2cad2088333370a48f390"
related: []
---

## What happens

The NEX token lets a holder approve a spender or delegate votes by an ECDSA signature, or by a direct call. A holder whose account takes real code loses the signed path only; an EIP-7702 delegation keeps working. Today the whole supply sits with the owner, a Safe.

## Evidence

- [permit](https://etherscan.io/address/0xe0faf3d0813245b27363a914831d4ba169db266a#code) recovers the signer with ECDSA and requires it to equal the owner; approve does the same by direct call.
- [delegateBySig](https://etherscan.io/address/0xe0faf3d0813245b27363a914831d4ba169db266a#code) delegates the recovered signer's votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

NexchainCoin (line 19) inherits OpenZeppelin ERC20Permit and ERC20Votes. permit (ERC20Permit.sol lines 44-67) recovers the signer with ECDSA.recover, which calls the ecrecover precompile with all gas, and reverts unless it equals owner; approve (ERC20.sol lines 126-130) sets the same allowance for the caller. delegateBySig (Votes.sol lines 143-162) recovers the signer and delegates its votes; delegate (lines 135-138) does the same for the caller. Under EIP-8151 a holder whose account has real code no longer recovers, so it loses permit and delegateBySig and keeps approve and delegate. At the block the owner is a Safe 1.4.1 (2 of 3) that holds all 2,150,000,000 NEX; a Safe never could sign permit by ECDSA.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: ERC20Permit, Votes and ECDSA have none (no isValidSignature in the sources).
- Ruled out: a fixed gas amount: Solidity ecrecover in ECDSA.sol line 148 forwards all gas.
- Ruled out: an owner-only path that depends on a signature: openBurn and finishBurn (lines 38-54) use no signature.
- Ruled out: copies: the dossier lists none for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
