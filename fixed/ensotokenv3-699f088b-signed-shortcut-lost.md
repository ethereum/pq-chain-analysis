---
id: ensotokenv3-699f088b-signed-shortcut-lost
format: 2
title: ENSO holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed path; approve and delegate still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x699f088b5dddcafb7c4824db5b10b57b37cb0c66'
  name: EnsoTokenV3
  project: enso
  code: verified
  code_url: https://etherscan.io/address/0xffa7969ee380988837f5f87f9a59cf27689c5d79#code
  proxy_of: '0xffa7969ee380988837f5f87f9a59cf27689c5d79'
  copies: 1
  upgradeable: 'yes'
  admin: '0x715b1ddf5d6da6846eadb72d3d6f9d93148d0bb0'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their accounts take real code; they can call approve
  and delegate directly.
evidence_level: source
checks:
- id: permit
  source: '0xffa7969ee380988837f5f87f9a59cf27689c5d79'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.3.0/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the approval with ECDSA
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: owner-match
  source: '0xffa7969ee380988837f5f87f9a59cf27689c5d79'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.3.0/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the token owner
  for:
  - evidence-1
- id: delegatebysig
  source: '0xffa7969ee380988837f5f87f9a59cf27689c5d79'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.3.0/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 177
  - 185
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xffa7969ee380988837f5f87f9a59cf27689c5d79'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.3.0/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 149
  - 153
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by direct call, without a signature
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0xffa7969ee380988837f5f87f9a59cf27689c5d79'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.3.0/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 158
  - 161
  has: _delegate(account, delegatee);
  says: delegate moves the caller's votes by direct call, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x699f088b5dddcafb7c4824db5b10b57b37cb0c66'
  fn: totalSupply()(uint256)
  is: '105286268939999999981823923'
  says: the token has a supply held by its holders
  for:
  - whose
- id: team
  source: '0xffa7969ee380988837f5f87f9a59cf27689c5d79'
  file: src/upgradeable/MinterUpgradeable.sol
  line: 8
  has: enso.storage.Minter
  says: the verified source names Enso in its storage namespace
  for:
  - project
- id: name
  call: '0x699f088b5dddcafb7c4824db5b10b57b37cb0c66'
  fn: name()(string)
  is: Enso
  says: the token's name on chain is Enso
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
- who: r-699f088b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The ENSO token proxy (verified EnsoTokenV3): permit and delegateBySig accept only an ECDSA signature,
    with no ERC-1271 path; approve and delegate stay open by direct call. A PQ-19 migration notice, INFORMATIONAL
    (added at LOW as the proxy running a removed implementation). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:66-67) and delegateBySig (VotesUpgradeable.sol:177-185) use only ECDSA.recover, no ERC-1271; approve and delegate take msg.sender; EnsoTokenV3 overrides neither"
  claims: "8c18a900c08935dbdbd583250549500f917fab1a735282879612a1437a83ff76"
related: []
---

## What happens

The ENSO token lets a holder approve a spender with permit, or delegate votes with delegateBySig, by an ECDSA signature. A holder whose account takes real code loses both; approve and delegate by direct call keep working, and an EIP-7702 delegation still signs.

## Evidence

- [permit](https://etherscan.io/address/0xffa7969ee380988837f5f87f9a59cf27689c5d79#code) recovers the signer with ECDSA and requires it to be the owner; no ERC-1271 path.
- [delegateBySig](https://etherscan.io/address/0xffa7969ee380988837f5f87f9a59cf27689c5d79#code) recovers the signer with ECDSA and delegates its votes; delegate does the same by direct call.

## Reviewer notes

### Mechanism

The proxy delegates to EnsoTokenV3 (ERC20PermitUpgradeable, ERC20VotesUpgradeable, OpenZeppelin 5.3.0). permit (ERC20PermitUpgradeable lines 49-72) hashes the EIP-712 struct, recovers with ECDSA.recover and reverts unless the signer equals owner, then calls _approve. delegateBySig (VotesUpgradeable lines 166-185) recovers the signer with ECDSA.recover, consumes its nonce and delegates its votes. Neither has an ERC-1271 branch. Under EIP-8151 a holder whose account has real code no longer recovers, so both signed paths stop for it; approve (ERC20Upgradeable lines 149-153) and delegate (VotesUpgradeable lines 158-161) take msg.sender and need no signature. The owner can upgrade the implementation (_authorizeUpgrade onlyOwner, EnsoTokenV3 line 69).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path: approve and delegate do the same acts for msg.sender without a signature, so nothing is locked.
- Ruled out: a signature another party already acted on: a permit or delegation signature is used once when submitted and not rechecked later.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover calls the precompile through Solidity ecrecover, which forwards all gas.
- Ruled out: the address holds nothing itself ($0 at the block); the holders' tokens are at stake only as lost gasless approvals, nothing is locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
