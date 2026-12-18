---
id: protocolstaking-1090a95e-signed-shortcut-lost
format: 2
title: 'Zama KMS staking: signed vote delegation stops for accounts with real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Only a signed shortcut is lost: a staker whose account takes real code can still delegate by a direct
  call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1090a95e053f2b60d010d380d472a2c8a31cbb9f'
  name: ProtocolStaking
  project: zama
  code: verified
  code_url: https://etherscan.io/address/0x9f72ce4cbd7a85503ad5f8008d1d4e9b236d04e6#code
  proxy_of: '0x9f72ce4cbd7a85503ad5f8008d1d4e9b236d04e6'
  copies: 13
  family: 01d8942a8206d71fb6c0f175b80f78f9
  upgradeable: 'yes'
  admin: '0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell stakers to delegate their votes with a direct delegate call once their accounts take real code.
evidence_level: source
checks:
- id: bysig
  source: '0x9f72ce4cbd7a85503ad5f8008d1d4e9b236d04e6'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 166
  - 185
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the recovered signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x9f72ce4cbd7a85503ad5f8008d1d4e9b236d04e6'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 177
  has: address signer = ECDSA.recover(
  says: the signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x9f72ce4cbd7a85503ad5f8008d1d4e9b236d04e6'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 158
  - 161
  has: _delegate(account, delegatee);
  says: delegate() delegates the caller's votes with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stake
  source: '0x9f72ce4cbd7a85503ad5f8008d1d4e9b236d04e6'
  file: contracts/ProtocolStaking.sol
  lines:
  - 153
  - 155
  has: _mint(msg.sender, amount);
  says: stake() mints voting tokens to the staker for the tokens it deposits
  for:
  - what
  - whose
- id: token
  call: '0x1090a95e053f2b60d010d380d472a2c8a31cbb9f'
  fn: stakingToken()(address)
  is: '0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3'
  says: the staked token is 0xa12c…f4f3
  for:
  - what
- id: zama
  call: '0xa12cc123ba206d4031d1c7f6223d1c2ec249f4f3'
  fn: symbol()(string)
  is: ZAMA
  says: the staked token's symbol is ZAMA
  for:
  - what
- id: supply
  call: '0x1090a95e053f2b60d010d380d472a2c8a31cbb9f'
  fn: totalSupply()(uint256)
  is: '0'
  says: no staked tokens exist at the block
  for:
  - evidence-2
  - what
- id: team
  source: '0x9f72ce4cbd7a85503ad5f8008d1d4e9b236d04e6'
  file: contracts/ProtocolStaking.sol
  line: 24
  has: '@custom:security-contact security@zama.ai'
  says: the verified source names Zama as the team
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1090a95e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ProtocolStaking proxy, ProtocolStakingKMS (verified): delegateBySig accepts only ECDSA, and delegate()
    stays a direct call; there is no permit (the row was wrong there). Re-rated from LOW to INFORMATIONAL PQ-19.
    Nothing staked at the block (supply 0), staking open. Project zama from the source''s security contact. Refuter
    agreed; no correction by the reader.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers the signer with ECDSA only (VotesUpgradeable.sol:177) and delegate() (158-161) does the same act directly; totalSupply 0 and ZAMA token read on node"
  claims: "5fe872a127eccc072a5a31d5f29440c5aa38b32878230312cea31740497a5388"
related: []
---

## What happens

Zama's KMS staking contract lets a staker delegate the votes of its staked ZAMA by a direct call or by an ECDSA-signed message. A staker whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. Nothing is staked at this block.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x9f72ce4cbd7a85503ad5f8008d1d4e9b236d04e6#code) recovers the signer with ECDSA and delegates its votes; delegate() does the same for the caller.
- The [contract](https://etherscan.io/address/0x1090a95e053f2b60d010d380d472a2c8a31cbb9f) has a total supply of zero staked tokens.

## Reviewer notes

### Mechanism

The proxy runs ProtocolStaking (ERC20VotesUpgradeable, UUPS). stake() (lines 153-158) mints non-transferable stZAMA-KMS to the caller for ZAMA it deposits; _update blocks transfers. Votes come from OpenZeppelin VotesUpgradeable: delegateBySig (lines 166-185) recovers the signer of an EIP-712 Delegation message with ECDSA.recover, uses its nonce and calls _delegate(signer, delegatee). delegate() (lines 158-161) calls _delegate(msg.sender, delegatee) with no signature. Under EIP-8151 a staker whose account has real code no longer recovers, so only the signed path is lost. The contract has no permit (ERC20Permit is not inherited), so the earlier note that permit is affected is wrong. At block 26,438,999 totalSupply() is 0, the proxy holds no ZAMA, stakingToken() is the ZAMA token and defaultAdmin() is a contract that can upgrade it (_authorizeUpgrade needs DEFAULT_ADMIN_ROLE).

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path: delegateBySig calls ECDSA.recover only (VotesUpgradeable lines 177-182).
- Ruled out: permit: the contract does not inherit ERC20Permit; the only recovery is delegateBySig.
- Ruled out: a rated issue: ECDSA.recover forwards all gas to the precompile, and no signature here is held by another party and checked later.
- Ruled out: the row's 13 copies: this card covers this address only; the others are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
