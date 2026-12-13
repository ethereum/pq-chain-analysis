---
id: ethybr-9d9535da-signed-shortcut-lost
format: 2
title: YBR permit and signed delegation stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves its account to real code loses permit and signed delegation but keeps approve
  and delegate.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d9535dae62f5f12ab83f1183dca1ead244b0db3'
  name: EthYBR
  project: yieldbricks
  code: verified
  code_url: https://etherscan.io/address/0x92de272b51cf8afd1230a938b93e86a41e76ca59#code
  proxy_of: '0x92de272b51cf8afd1230a938b93e86a41e76ca59'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc6d57f8e9854dbe6777999c75dfc5f3a32825766'
value:
  usd: 60
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell YBR holders whose accounts take real code to call approve and delegate directly instead of signing.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x9d9535dae62f5f12ab83f1183dca1ead244b0db3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000092de272b51cf8afd1230a938b93e86a41e76ca59'
  says: the proxy runs the verified EthYBR code
  for:
  - evidence-1
  - what
- id: token-name
  source: '0x92de272b51cf8afd1230a938b93e86a41e76ca59'
  file: contracts/ybr/EthYBR.sol
  line: 5
  has: '@title YieldBricks (YBR) Token'
  says: the verified source names the token YieldBricks (YBR)
  for:
  - project
  - what
- id: permit-check
  source: '0x92de272b51cf8afd1230a938b93e86a41e76ca59'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 71
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then approves
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: deleg-sig
  source: '0x92de272b51cf8afd1230a938b93e86a41e76ca59'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 176
  - 183
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the address recovered with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x92de272b51cf8afd1230a938b93e86a41e76ca59'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x92de272b51cf8afd1230a938b93e86a41e76ca59'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 159
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-body
  source: '0x92de272b51cf8afd1230a938b93e86a41e76ca59'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 157
  - 160
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x9d9535dae62f5f12ab83f1183dca1ead244b0db3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xc7dc9eb80d1cc41ce57360db8e9954b3c396cd56'
  is: true
  says: a holder can call approve on the proxy directly at the block
  for:
  - action
  - justification
- id: not-paused
  call: '0x9d9535dae62f5f12ab83f1183dca1ead244b0db3'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0x9d9535dae62f5f12ab83f1183dca1ead244b0db3'
  fn: totalSupply()(uint256)
  args: []
  is: '710000000000000000000000000'
  says: 710,000,000 YBR are held by holders of this token
  for:
  - whose
- id: erc1271-absent
  bytecode: '0x92de272b51cf8afd1230a938b93e86a41e76ca59'
  has: 1626ba7e
  absent: true
  says: the token code never asks a signer through ERC-1271
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9d9535da, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: YieldBricks (YBR) token proxy in use (implementation 0x92de272b, removed in batch 3 as not in
    use): permit and delegateBySig rely on ECDSA only, no ERC-1271; approve and delegate stay direct. A holder whose
    account takes real code loses only the signed paths. A migration notice: INFORMATIONAL PQ-19 (was LOW). Supply
    710 million, not paused. Project yieldbricks from the verified source''s title line. No corrections by the reader;
    refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover an ECDSA signer (ERC20PermitUpgradeable:66-71, VotesUpgradeable:176-183); approve and delegate act for msg.sender; checks ok, no 1626ba7e, no other card"
  claims: "080c902451010d20179a58b4b130e8357b0c342affc180968fb3476bc85c1d92"
related: []
---

## What happens

The YieldBricks (YBR) token lets a holder approve a spender by an ECDSA-signed permit, or delegate votes by signature, beside direct approve and delegate calls. A holder whose account takes real code loses both signed paths; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x92de272b51cf8afd1230a938b93e86a41e76ca59#code) recovers the signer with ECDSA and approves only if it equals the owner named in the call.
- [delegateBySig](https://etherscan.io/address/0x92de272b51cf8afd1230a938b93e86a41e76ca59#code) delegates the recovered signer's votes; delegate and approve do the same for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 implementation slot points to the verified EthYBR code (YBRBase plus OpenZeppelin ERC20PermitUpgradeable and ERC20VotesUpgradeable). permit (ERC20PermitUpgradeable lines 49-72) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover, reverts unless it equals the owner argument, then calls _approve. delegateBySig (VotesUpgradeable lines 165-184) recovers the signer, consumes its nonce and delegates the signer's votes. ECDSA.tryRecover calls ecrecover with all remaining gas (ECDSA.sol line 142), so nothing breaks at activation by itself. Under EIP-8151 a signer whose account has real code recovers to nothing, so permit reverts with ERC2612InvalidSigner and delegateBySig cannot delegate that holder's votes. approve (ERC20Upgradeable lines 155-159) and delegate (VotesUpgradeable lines 157-160) act for the caller with no signature and stay open. At the block the token is not paused, has an owner, and 710,000,000 YBR are in supply; pausing would not gate approvals anyway, since _approve does not pass through _update.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the implementation's bytecode, and permit compares the recovered address directly with the owner (checks erc1271-absent, permit-check).
- Ruled out: a fixed gas amount to the precompile: OpenZeppelin's ECDSA calls ecrecover through Solidity with all remaining gas (check ecrecover).
- Ruled out: a dormant token: paused() is false and totalSupply() is 710,000,000 YBR at the block (checks not-paused, supply).
- Ruled out: the implementation address 0x92de272b51cf8afd1230a938b93e86a41e76ca59 itself: it is not in use and was settled on its own row; this card covers the proxy that holds the supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
