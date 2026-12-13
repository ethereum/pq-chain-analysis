---
id: umeth-7b6b5fdd-signed-shortcut-lost
format: 2
title: UMETH holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b6b5fdddb429d84e3e026d8e5d352e86ebf1209'
  name: UMETH
  code: verified
  code_url: https://etherscan.io/address/0xc02e03fb5eb8227c946a77c55d9b66eff383becf#code
  proxy_of: '0xc02e03fb5eb8227c946a77c55d9b66eff383becf'
  copies: 4
  family: 5894dbde23b513bbc6a77b5fd0c8b0a5
  upgradeable: 'yes'
  admin: '0xb5930682007e1536ca6c53cd05fed06aa4359c09'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly, not sign a permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xc02e03fb5eb8227c946a77c55d9b66eff383becf'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0xc02e03fb5eb8227c946a77c55d9b66eff383becf'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xc02e03fb5eb8227c946a77c55d9b66eff383becf'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-oz56
  bytecode: '0xc02e03fb5eb8227c946a77c55d9b66eff383becf'
  has: 0b135d3f
  absent: true
  says: the implementation has no shifted ERC-1271 selector either
  for:
  - evidence-1
  - what
- id: name
  call: '0x7b6b5fdddb429d84e3e026d8e5d352e86ebf1209'
  fn: symbol()(string)
  args: []
  is: UMETH
  says: the proxy's token symbol is UMETH
  for:
  - what
- id: supply
  call: '0x7b6b5fdddb429d84e3e026d8e5d352e86ebf1209'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no UMETH exists at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7b6b5fdd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UMETH proxy (implementation verified): permit takes the signer only from ecrecover and reverts
    unless it is the owner; no ERC-1271 selector in either form; no fixed gas; approve stays open to non-blacklisted
    holders. Not paused, totalSupply 0 at the block, owner a 3-of-4 Safe. Migration notice under PQ-19, INFORMATIONAL
    (re-rated from the study''s LOW). The refuter agreed on every part. Three other copies of the code were not
    reviewed here.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20PermitUpgradeable.sol:64-66 recovers with ECDSA and requires owner; approve (ERC20Upgradeable 143-145) works directly; no 1271 selectors in impl; supply 0, not paused."
  claims: "bfd0adb1f4fe9fa8bb8fecbc5d139ae02885042dc90f96162b8d8d9b1a0b2b21"
related: []
---

## What happens

UMETH is a token whose permit sets an allowance when the holder signs it with ECDSA. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve still works. No UMETH has been minted yet.

## Evidence

- [permit](https://etherscan.io/address/0xc02e03fb5eb8227c946a77c55d9b66eff383becf#code) recovers the signer with ECDSA and requires it to equal the owner; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0xc02e03fb5eb8227c946a77c55d9b66eff383becf#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to UMETH (implementation 0xc02e03fb…becf). permit (ERC20PermitUpgradeable, lines 47-70) builds the EIP-712 hash, calls ECDSA.recover(hash, v, r, s) and reverts unless the recovered address equals owner, then calls _approve. Under EIP-8151 recovery returns nothing for an owner whose account has real code, so its permit reverts. approve (ERC20Upgradeable, lines 143-145) sets the allowance of msg.sender without a signature, so the same act stays open. UMETH's own blacklist and pause guards apply to approve and permit alike. At the block totalSupply and getTotalMint are 0, the contract is not paused, and the owner (also the upgrade authority via _authorizeUpgrade) is a Safe.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: the implementation's code has neither 0x1626ba7e nor its shifted form 0x0b135d3f.
- Ruled out: a rated issue: OpenZeppelin ECDSA forwards all gas to the precompile, and no replay of this family is listed.
- Ruled out: an unused implementation: this address is the initialized proxy (owner set, name UMX Staked ETH); the other 3 copies of the code are not reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
