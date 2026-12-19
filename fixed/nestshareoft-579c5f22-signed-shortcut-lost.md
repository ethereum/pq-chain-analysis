---
id: nestshareoft-579c5f22-signed-shortcut-lost
format: 2
title: nJUSD permit stops for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only an account that moves to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x579c5f22bd274a54b3df17d5f372733feb5c6fab'
  name: NestShareOFT
  project: plumenetwork
  code: verified
  code_url: https://etherscan.io/address/0xcbd5eb27176db6b261196ed3431a612e0b5a82f6#code
  proxy_of: '0xcbd5eb27176db6b261196ed3431a612e0b5a82f6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x77abef382b7ddc772f3ddfc6cbb6933feb9c954c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell nJUSD holders whose accounts will take real code to call approve directly; permit stops for them.
evidence_level: source
checks:
- id: impl
  storage: '0x579c5f22bd274a54b3df17d5f372733feb5c6fab'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000cbd5eb27176db6b261196ed3431a612e0b5a82f6'
  says: the proxy runs the NestShareOFT code at 0xcbd5eb27
  for:
  - evidence-3
  - what
- id: name
  call: '0x579c5f22bd274a54b3df17d5f372733feb5c6fab'
  fn: name()(string)
  is: Plume JUSD Credit Vault
  says: the token's name is Plume JUSD Credit Vault
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x579c5f22bd274a54b3df17d5f372733feb5c6fab'
  fn: symbol()(string)
  is: nJUSD
  says: the token's symbol is nJUSD
  for:
  - evidence-3
- id: decimals
  call: '0x579c5f22bd274a54b3df17d5f372733feb5c6fab'
  fn: decimals()(uint8)
  is: '6'
  says: the token has 6 decimals
  for:
  - evidence-3
- id: supply
  call: '0x579c5f22bd274a54b3df17d5f372733feb5c6fab'
  fn: totalSupply()(uint256)
  is: '10000000000'
  says: 10,000 nJUSD (10^10 units of 6 decimals) are in supply
  for:
  - evidence-3
- id: supply-today
  call: '0x579c5f22bd274a54b3df17d5f372733feb5c6fab'
  fn: totalSupply()(uint256)
  is: '10000000000'
  at: 26538999
  says: the supply is the same at block 26,538,999
  for:
  - evidence-3
- id: permit
  source: '0xcbd5eb27176db6b261196ed3431a612e0b5a82f6'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and has no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xcbd5eb27176db6b261196ed3431a612e0b5a82f6'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: a permit whose recovered signer is the owner sets the owner's allowance
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xcbd5eb27176db6b261196ed3431a612e0b5a82f6'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: approve
  source: '0xcbd5eb27176db6b261196ed3431a612e0b5a82f6'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x579c5f22bd274a54b3df17d5f372733feb5c6fab'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: a plain address can call approve directly at the block
  for:
  - evidence-2
  - justification
  - what
- id: permit-selector
  bytecode: '0xcbd5eb27176db6b261196ed3431a612e0b5a82f6'
  has: d505accf
  says: the deployed implementation has the permit selector
  for:
  - notes
- id: signer-unset
  call: '0x579c5f22bd274a54b3df17d5f372733feb5c6fab'
  fn: strategistSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the strategist signer for isValidSignature is unset at the block
  for:
  - notes
- id: team
  source: '0xcbd5eb27176db6b261196ed3431a612e0b5a82f6'
  file: contracts/NestShareOFT.sol
  line: 30
  has: '@author plumenetwork'
  says: 'the verified source names the team: @author plumenetwork'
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
- who: r-579c5f22, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: nJUSD permit stops for accounts that take real code. The nJUSD share token of Plume''s JUSD credit
    vault lets an account set an allowance with an ECDSA permit that anyone can submit. An account that takes real
    code loses permit; an EIP-7702 delegation keeps it, and approve keeps working. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost),
    impact liveness, whose None. Refuter: agree.'
- who: "reader-27"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover (ERC20PermitUpgradeable.sol:64), no ERC-1271; direct approve survives as the card says (PQ-19); distinct issue from the signer card."
  claims: "3297040f3473ea25d3683fb2068014c6351a332502a6e96bd788529cf7e4e1d3"
related: [nestshareoft-579c5f22-rotate-signer-before-migrating]
---

## What happens

The nJUSD share token of Plume's JUSD credit vault lets an account set an allowance with an ECDSA permit that anyone can submit. An account that takes real code loses permit; an EIP-7702 delegation keeps it, and approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xcbd5eb27176db6b261196ed3431a612e0b5a82f6#code) approves only if the ECDSA-recovered address is the owner.
- [approve](https://etherscan.io/address/0xcbd5eb27176db6b261196ed3431a612e0b5a82f6#code) sets the caller's allowance and needs no signature.
- [nJUSD](https://etherscan.io/address/0x579c5f22bd274a54b3df17d5f372733feb5c6fab#code) runs this code, with 10,000 nJUSD in supply.

## Reviewer notes

### Mechanism

The proxy 0x579c5f22 (EIP-1967 slot -> NestShareOFT 0xcbd5eb27, admin 0x77abef38) runs OpenZeppelin ERC20PermitUpgradeable.permit: it requires an unexpired deadline, builds the EIP-712 digest with the owner's nonce, recovers with ECDSA.recover (line 64) and reverts unless signer == owner, then _approve (line 69). ECDSA.recover calls the ecrecover precompile (ECDSA.sol line 148) with no fixed gas, so under EIP-8151 an owner whose account has real code gets no recovered address and permit reverts; an EIP-7702 delegation still recovers. permit has no ERC-1271 branch. approve (ERC20Upgradeable lines 143-146) uses msg.sender, so the same act stays open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: isValidSignature (strategist signer, whitelisted callers) is a separate path: strategistSigner() is zero at the block, so it answers 0xffffffff to everyone; it is judged on the rotate-signer row of this proxy.
- Ruled out: The implementation 0xcbd5eb27 has name() empty at the block: it is not initialized and only this proxy uses it (its own row).
- Ruled out: No fixed gas amount is given to ecrecover: ECDSA.recover forwards all gas, so no PQ-14 issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
