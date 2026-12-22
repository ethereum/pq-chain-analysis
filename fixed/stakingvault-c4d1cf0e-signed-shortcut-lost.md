---
id: stakingvault-c4d1cf0e-signed-shortcut-lost
format: 2
title: Stakers whose accounts take real code lose delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: Only signed delegation breaks, after a staker moves to real code; a direct delegate call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4d1cf0e0ce8421e89c203acc237894704058ebf'
  name: StakingVault
  code: verified
  code_url: https://etherscan.io/address/0xf06dafa3032c9419650e865bcc7444fbba1b1641#code
  proxy_of: '0xf06dafa3032c9419650e865bcc7444fbba1b1641'
  copies: 2
  family: 749a981f064dd3a92347dc4c470de6f6
  upgradeable: 'yes'
  admin: '0xd95a92469ab160385bc62161962a6a421fa86dec'
value:
  usd: 39709
  whose: users
  basis: held
activity:
  txs_90d: 553
impact: liveness
action: Tell stakers to delegate their votes with a direct delegate call once their accounts take real code.
evidence_level: source
checks:
- id: bysig
  selector: '0xf06dafa3032c9419650e865bcc7444fbba1b1641'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code the proxy runs has delegateBySig
  for:
  - justification
  - what
- id: recover
  source: '0xf06dafa3032c9419650e865bcc7444fbba1b1641'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 177
  - 184
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - evidence-1
  - what
- id: direct
  source: '0xf06dafa3032c9419650e865bcc7444fbba1b1641'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 158
  - 160
  has: _delegate(account, delegatee);
  says: delegate lets the caller delegate its own votes with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xf06dafa3032c9419650e865bcc7444fbba1b1641'
  file: src/StakingVault.sol
  lines:
  - 417
  - 423
  has: pendingWithdrawals[msg.sender][_token]
  says: what the vault pays out is credited to stakers and withdrawn by them
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c4d1cf0e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Olympus-family StakingVault proxy (verified implementation 0xf06dafa3): delegateBySig (VotesUpgradeable
    177-184) recovers the staker with ECDSA.recover and delegates its votes; delegate (158-160) stays open as a
    direct call, and no ERC-1271 path exists. A staker whose account takes real code loses only signed delegation:
    a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL. The 21.86 ETH held is the stakers''
    reward pool (pendingWithdrawals). startStakeWithPermit relies on the token''s own permit, which is that token''s
    row. The refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (VotesUpgradeable.sol:166-185) recovers the signer with ECDSA.recover and delegates its votes; delegate (158-160) does the same for the caller; StakingVault overrides neither"
  claims: "ea9d768e721f374517152ffcaff1fa6e3c5bc288a11294bdde397751be4b4435"
related: []
---

## What happens

This staking vault gives stakers voting power and lets them delegate it with an ECDSA signature that anyone can submit. A staker whose account takes real code can no longer delegate by signature; a direct delegate call still works, and an EIP-7702 delegation keeps signing.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xf06dafa3032c9419650e865bcc7444fbba1b1641#code) recovers the signer with ECDSA and delegates its votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

The proxy runs StakingVault, which inherits OpenZeppelin VotesUpgradeable. delegateBySig recovers the signer of an EIP-712 delegation with ECDSA.recover, uses its nonce and calls _delegate(signer, delegatee). delegate(delegatee) does the same for msg.sender with no signature. Voting units are the staker's shares (_getVotingUnits).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: delegateBySig has none (VotesUpgradeable lines 166-185).
- Ruled out: startStakeWithPermit calls the OLY token's permit, whose signature check runs in the token contract, not here; that belongs to the token's own row. The same stake stays open with approve and startStake.
- Ruled out: no other recovery in the vault's own source: the scanner counts one ecrecover in the implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
