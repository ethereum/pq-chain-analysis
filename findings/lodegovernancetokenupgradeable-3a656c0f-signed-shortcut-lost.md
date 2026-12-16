---
id: lodegovernancetokenupgradeable-3a656c0f-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves its account to real code loses the signed calls; direct approve and delegate are
  declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a656c0f5c157a4710311694bbc8bb51a468446b'
  name: LodeGovernanceTokenUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x39bd164003ea4f7dea8744c7cc384da06c16fef5#code
  proxy_of: '0x39bd164003ea4f7dea8744c7cc384da06c16fef5'
  copies: 1
  upgradeable: 'yes'
  admin: '0x02d5f1552739fcae602fc7ee7824c4513fbd0a6d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x39bd164003ea4f7dea8744c7cc384da06c16fef5'
  file: contracts/LodeGovernanceTokenUpgradeable.sol
  says: the implementation's contract line
  has: contract LodeGovernanceTokenUpgradeable is
  line: 8
  for:
  - name
- id: impl-slot
  storage: '0x3a656c0f5c157a4710311694bbc8bb51a468446b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000039bd164003ea4f7dea8744c7cc384da06c16fef5'
  says: the EIP-1967 implementation slot holds the implementation address
  for:
  - proxy_of
  - upgradeable
- id: admin-slot
  storage: '0x3a656c0f5c157a4710311694bbc8bb51a468446b'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000002d5f1552739fcae602fc7ee7824c4513fbd0a6d'
  says: the EIP-1967 admin slot holds the admin address
  for:
  - admin
  - upgradeable
- id: permit-fn
  source: '0x39bd164003ea4f7dea8744c7cc384da06c16fef5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  says: permit is declared here
  has: function permit(
  line: 47
  for:
  - evidence-1
- id: permit-body
  source: '0x39bd164003ea4f7dea8744c7cc384da06c16fef5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  says: the whole permit body recovers the signer with ECDSA
  has: ECDSAUpgradeable.recover(
  lines:
  - 47
  - 66
  for:
  - evidence-1
  - what
- id: permit-deadline
  source: '0x39bd164003ea4f7dea8744c7cc384da06c16fef5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  says: permit requires the deadline not passed
  has: require(block.timestamp <= deadline
  line: 56
  for:
  - notes
- id: permit-nonce
  source: '0x39bd164003ea4f7dea8744c7cc384da06c16fef5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  says: permit consumes the owner's nonce
  has: _useNonce(owner)
  line: 58
  for:
  - notes
- id: permit-match
  source: '0x39bd164003ea4f7dea8744c7cc384da06c16fef5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  says: permit requires the recovered address to equal the owner
  has: require(signer == owner
  line: 63
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x39bd164003ea4f7dea8744c7cc384da06c16fef5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  says: permit sets the owner's allowance
  has: _approve(owner, spender, value);
  line: 65
  for:
  - evidence-1
  - what
- id: approve-fn
  source: '0x39bd164003ea4f7dea8744c7cc384da06c16fef5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  says: approve is declared here
  has: function approve(
  line: 141
  for:
  - evidence-3
- id: approve-act
  source: '0x39bd164003ea4f7dea8744c7cc384da06c16fef5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  says: approve sets the allowance of the caller
  has: _approve(owner, spender, amount);
  line: 143
  for:
  - evidence-3
  - justification
  - what
- id: bysig-fn
  source: '0x39bd164003ea4f7dea8744c7cc384da06c16fef5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  says: delegateBySig is declared here
  has: function delegateBySig(
  line: 139
  for:
  - evidence-2
- id: bysig-body
  source: '0x39bd164003ea4f7dea8744c7cc384da06c16fef5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  says: the whole delegateBySig body recovers the signer with ECDSA
  has: ECDSAUpgradeable.recover(
  lines:
  - 139
  - 156
  for:
  - evidence-2
  - what
- id: bysig-expiry
  source: '0x39bd164003ea4f7dea8744c7cc384da06c16fef5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  says: delegateBySig requires the expiry not passed
  has: require(block.timestamp <= expiry
  line: 147
  for:
  - notes
- id: bysig-nonce
  source: '0x39bd164003ea4f7dea8744c7cc384da06c16fef5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  says: delegateBySig requires the signer's nonce
  has: nonce == _useNonce(signer)
  line: 154
  for:
  - notes
- id: bysig-act
  source: '0x39bd164003ea4f7dea8744c7cc384da06c16fef5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  says: delegateBySig delegates the recovered signer's votes
  has: _delegate(signer, delegatee);
  line: 155
  for:
  - evidence-2
  - justification
  - what
- id: delegate-fn
  source: '0x39bd164003ea4f7dea8744c7cc384da06c16fef5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  says: delegate is declared here
  has: function delegate(
  line: 132
  for:
  - evidence-3
- id: delegate-act
  source: '0x39bd164003ea4f7dea8744c7cc384da06c16fef5'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  says: delegate delegates the caller's votes
  has: _delegate(_msgSender(), delegatee);
  line: 133
  for:
  - evidence-3
  - justification
  - what
- id: no-1271
  bytecode: '0x39bd164003ea4f7dea8744c7cc384da06c16fef5'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x39bd164003ea4f7dea8744c7cc384da06c16fef5'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy isValidSignature selector
  for:
  - what
- id: supply
  call: '0x3a656c0f5c157a4710311694bbc8bb51a468446b'
  fn: totalSupply()(uint256)
  args: []
  is: '77000000000000000000000000'
  says: totalSupply() reads 77000000000000000000000000 through this address
  for:
  - what
- id: permit-valid
  call: '0x3a656c0f5c157a4710311694bbc8bb51a468446b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '99999999999'
  - 28
  - '0x87b4b71f26b100c22be3a3eae9bbc0d439b780cdeb86b18092ce11495814166a'
  - '0x4900abace05920f7a7a1e75a79d0bb2bd8b5d87d6b443a8f062c726b1480799f'
  is: ''
  says: permit with a valid signature by a throwaway key (nonce 0) passes at the block
  for:
  - what
- id: permit-changed
  call: '0x3a656c0f5c157a4710311694bbc8bb51a468446b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0x0000000000000000000000000000000000000002'
  - '2'
  - '99999999999'
  - 28
  - '0x87b4b71f26b100c22be3a3eae9bbc0d439b780cdeb86b18092ce11495814166a'
  - '0x4900abace05920f7a7a1e75a79d0bb2bd8b5d87d6b443a8f062c726b1480799f'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call with a changed value reverts at the owner comparison
  for:
  - notes
- id: permit-expired
  call: '0x3a656c0f5c157a4710311694bbc8bb51a468446b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '1'
  - 28
  - '0x87b4b71f26b100c22be3a3eae9bbc0d439b780cdeb86b18092ce11495814166a'
  - '0x4900abace05920f7a7a1e75a79d0bb2bd8b5d87d6b443a8f062c726b1480799f'
  reverts_with: 'ERC20Permit: expired deadline'
  says: a deadline in the past reverts
  for:
  - notes
- id: bysig-valid
  call: '0x3a656c0f5c157a4710311694bbc8bb51a468446b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000003'
  - '0'
  - '99999999999'
  - 28
  - '0xec918c8b476bb1c8e4fa41f811545a311f7970a09cf97fe4cf27461ee4ff6cf3'
  - '0x16281d51b68d378c026a632e0611d68c7200cefc9800a15e1b93c60f9c5d814d'
  is: ''
  says: delegateBySig with a valid signature by the same key (nonce 0) passes at the block
  for:
  - what
- id: bysig-changed
  call: '0x3a656c0f5c157a4710311694bbc8bb51a468446b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000003'
  - '1'
  - '99999999999'
  - 28
  - '0xec918c8b476bb1c8e4fa41f811545a311f7970a09cf97fe4cf27461ee4ff6cf3'
  - '0x16281d51b68d378c026a632e0611d68c7200cefc9800a15e1b93c60f9c5d814d'
  reverts_with: 'ERC20Votes: invalid nonce'
  says: the same call with another nonce reverts
  for:
  - notes
- id: bysig-expired
  call: '0x3a656c0f5c157a4710311694bbc8bb51a468446b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000003'
  - '0'
  - '1'
  - 28
  - '0xec918c8b476bb1c8e4fa41f811545a311f7970a09cf97fe4cf27461ee4ff6cf3'
  - '0x16281d51b68d378c026a632e0611d68c7200cefc9800a15e1b93c60f9c5d814d'
  reverts_with: 'ERC20Votes: signature expired'
  says: an expiry in the past reverts
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x3a656c0f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: 'agree: action is empty (allowed; optional wording: tell holders to use approve/delegate directly)'
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder who moves its account to real code loses the signed calls; direct
    approve and delegate are declared.; the refuter was agree, with these remarks the reader accepted as wording
    or stated limits: action is empty (allowed; optional wording: tell holders to use approve/delegate directly).'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (draft-ERC20PermitUpgradeable.sol:47-66) and delegateBySig (ERC20VotesUpgradeable.sol:139-156) recover via ECDSA; direct approve/delegate act for the caller; no 1271 selector."
  claims: "6c9eba597a62a339c562c990172bc4b1b1c689bac765de559ecd364da4794fa8"
related: []
---

## What happens

permit and delegateBySig recover an ECDSA signer and act for that holder; approve and delegate act for the caller. No ERC-1271 selector is in the code: a holder whose account takes real code loses the signed calls. totalSupply() reads 77000000000000000000000000; valid signed calls pass.

## Evidence

- [permit](https://etherscan.io/address/0x39bd164003ea4f7dea8744c7cc384da06c16fef5#code) recovers the signer with ECDSA and requires it to equal the owner before it sets the allowance.
- [delegateBySig](https://etherscan.io/address/0x39bd164003ea4f7dea8744c7cc384da06c16fef5#code) recovers the signer with ECDSA and delegates that signer's votes.
- [approve](https://etherscan.io/address/0x39bd164003ea4f7dea8744c7cc384da06c16fef5#code) and delegate act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (lines 47-66) and delegateBySig (lines 139-156) recover the signer with ECDSA; permit compares it with the owner (line 63) and delegateBySig delegates the recovered signer's votes (line 155). approve (line 143) and delegate (line 133) act for the caller. Guards: deadline (permit-deadline, permit-expired), nonce (permit-nonce, bysig-nonce, bysig-changed), expiry (bysig-expiry, bysig-expired); permit-valid and bysig-valid pass.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: no-1271 and no-1271-legacy show neither selector in the code, and permit-body and bysig-body hold no isValidSignature call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
