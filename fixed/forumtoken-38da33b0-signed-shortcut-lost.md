---
id: forumtoken-38da33b0-signed-shortcut-lost
format: 2
title: FORUM holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals and delegations stop for holders that move to real code; approve and delegate
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38da33b00be20a2ef2400b008f2a60233ee2eb6b'
  name: ForumToken
  code: verified
  code_url: https://etherscan.io/address/0x38da33b00be20a2ef2400b008f2a60233ee2eb6b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1f53fa347d03b1e1c2f064ed6b8b6d437f7a9de5'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 155
impact: liveness
action: Tell holders to use approve and delegate directly once their accounts take real code; permit and delegateBySig
  stop.
evidence_level: source
checks:
- id: permit
  source: '0x38da33b00be20a2ef2400b008f2a60233ee2eb6b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 62
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x38da33b00be20a2ef2400b008f2a60233ee2eb6b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: delegatebysig
  source: '0x38da33b00be20a2ef2400b008f2a60233ee2eb6b'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 154
  - 161
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the address ECDSA recovers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x38da33b00be20a2ef2400b008f2a60233ee2eb6b'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0x38da33b00be20a2ef2400b008f2a60233ee2eb6b'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 136
  - 139
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x38da33b00be20a2ef2400b008f2a60233ee2eb6b'
  fn: paused()(bool)
  is: true
  says: the token is paused at the block
  for:
  - what
- id: pause-rule
  source: '0x38da33b00be20a2ef2400b008f2a60233ee2eb6b'
  file: contracts/token/ForumToken.sol
  lines:
  - 94
  - 99
  has: '!transferAgent[from]'
  says: while paused, transfers revert unless the sender is a transfer agent (mint and burn excepted)
  for:
  - what
- id: supply
  call: '0x38da33b00be20a2ef2400b008f2a60233ee2eb6b'
  fn: totalSupply()(uint256)
  is: '420000000000000000000000000'
  says: 420,000,000 FORUM exist at the block
  for:
  - whose
- id: treasury
  call: '0x38da33b00be20a2ef2400b008f2a60233ee2eb6b'
  fn: treasury()(address)
  is: '0x1f53fa347d03b1e1c2f064ed6b8b6d437f7a9de5'
  says: the treasury is 0x1f53…9de5, also the default admin
  for:
  - whose
- id: treasury-balance
  call: '0x38da33b00be20a2ef2400b008f2a60233ee2eb6b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1f53fa347d03b1e1c2f064ed6b8b6d437f7a9de5'
  is: '417606200000000000000000000'
  says: the treasury holds 417,606,200 FORUM; other holders hold the rest
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-38da33b0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ForumToken (OZ 5 ERC20Permit and ERC20Votes): permit and delegateBySig recover only the holder; approve
    and delegate stay open; INFORMATIONAL PQ-19. Paused for transfers at the block. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA.recover (ERC20Permit 59, Votes 154-161, ecrecover at ECDSA 148); approve and delegate act for the caller with no signature"
  claims: "ef72e41fbd2c7be900b480556cc6f168005edc0ead249280030648f192ea8a09"
related: []
---

## What happens

FORUM lets a holder approve by permit and delegate votes by signature, both checked by ECDSA alone. A holder whose account takes real code loses both; direct approve and delegate still work, and an EIP-7702 delegation keeps signing. Transfers are paused except for transfer agents.

## Evidence

- [permit](https://etherscan.io/address/0x38da33b00be20a2ef2400b008f2a60233ee2eb6b#code) requires the ECDSA-recovered signer to equal the owner; approve needs no signature.
- [delegateBySig](https://etherscan.io/address/0x38da33b00be20a2ef2400b008f2a60233ee2eb6b#code) delegates for whoever ECDSA recovers; delegate does the same for the caller.

## Reviewer notes

### Mechanism

ForumToken inherits OpenZeppelin 5 ERC20Permit and ERC20Votes. permit (ERC20Permit.sol lines 42-66) uses the owner's nonce, recovers the EIP-712 hash with ECDSA.recover, which calls the ecrecover precompile (ECDSA.sol line 148), reverts unless the signer equals owner, then _approve(owner, spender, value). delegateBySig (Votes.sol lines 143-161) recovers the signer the same way, checks its nonce and delegates the signer's votes. Neither asks a signer with code through ERC-1271. The direct paths approve (ERC20.sol lines 120-124) and delegate (Votes.sol lines 136-139) act for msg.sender with no signature. ForumToken.sol overrides only _update (pause gate for transfers from non-agents, lines 89-102), _maxSupply and nonces; it does not touch permit or delegation, and the pause does not gate approvals or delegation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: permit and delegateBySig call ECDSA.recover only (ERC20Permit.sol line 59, Votes.sol line 154).
- Ruled out: a rated issue: nothing here checks a signature another party already holds; a permit and a delegation signature act at once on submission, and no fixed gas amount is given to the precompile (OpenZeppelin ECDSA calls ecrecover with all gas).
- Ruled out: a proxy or upgrade: the tool reads upgradeable no and no proxy; the contract is ForumToken at this address itself, totalSupply 420,000,000 FORUM, minting not finalized.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
