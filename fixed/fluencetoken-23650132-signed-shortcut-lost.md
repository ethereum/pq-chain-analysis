---
id: fluencetoken-23650132-signed-shortcut-lost
format: 2
title: Fluence FLT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve and delegate directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x236501327e701692a281934230af0b6be8df3353'
  name: FluenceToken
  code: verified
  code_url: https://etherscan.io/address/0xbdb50eff425fb2b1b67fea21b8420eeb6d99ccc0#code
  proxy_of: '0xbdb50eff425fb2b1b67fea21b8420eeb6d99ccc0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7f629403fdcc02ad83aa5debd1d4b1548982afac'
value:
  usd: 3787
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell FLT holders whose accounts will take real code to call approve and delegate directly instead of signing.
evidence_level: source
checks:
- id: proxy-impl
  storage: '0x236501327e701692a281934230af0b6be8df3353'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bdb50eff425fb2b1b67fea21b8420eeb6d99ccc0'
  says: the FLT proxy runs FluenceToken 0xbdb50eff...ccc0 as its implementation
  for:
  - evidence-1
  - what
- id: proxy-name
  call: '0x236501327e701692a281934230af0b6be8df3353'
  fn: name()(string)
  is: Fluence
  says: the token is named Fluence
  for:
  - what
- id: supply
  call: '0x236501327e701692a281934230af0b6be8df3353'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 FLT are in supply
  for:
  - what
  - whose
- id: owner-bal
  call: '0x236501327e701692a281934230af0b6be8df3353'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7f629403fdcc02ad83aa5debd1d4b1548982afac'
  is: '349498442455940870226627328'
  says: the owner holds 349,498,442.46 FLT, about 35 percent; others hold the rest
  for:
  - whose
- id: pool
  call: '0x236501327e701692a281934230af0b6be8df3353'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: '19287142771190367341280673'
  says: the Uniswap v4 PoolManager holds 19,287,142.77 FLT for its liquidity providers
  for:
  - whose
- id: inherit
  source: '0xbdb50eff425fb2b1b67fea21b8420eeb6d99ccc0'
  file: contracts/FluenceToken.sol
  lines:
  - 12
  - 18
  has: ERC20PermitUpgradeable, ERC20VotesUpgradeable,
  says: FluenceToken brings permit and signed vote delegation
  for:
  - what
- id: ecdsa
  source: '0xbdb50eff425fb2b1b67fea21b8420eeb6d99ccc0'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xbdb50eff425fb2b1b67fea21b8420eeb6d99ccc0'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 67
  - 69
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the owner named in the call
  for:
  - justification
  - what
- id: ecrecover
  source: '0xbdb50eff425fb2b1b67fea21b8420eeb6d99ccc0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with no fixed gas amount
  for:
  - evidence-1
- id: bysig
  source: '0xbdb50eff425fb2b1b67fea21b8420eeb6d99ccc0'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 176
  - 183
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of whoever signed, recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0xbdb50eff425fb2b1b67fea21b8420eeb6d99ccc0'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 157
  - 160
  has: address account = _msgSender(); _delegate(account, delegatee);
  says: delegate lets a holder delegate its own votes by a direct call
  for:
  - action
  - justification
  - what
- id: approve
  source: '0xbdb50eff425fb2b1b67fea21b8420eeb6d99ccc0'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 159
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - justification
  - what
- id: approve-call
  call: '0x236501327e701692a281934230af0b6be8df3353'
  data: '0x095ea7b300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a plain address approves a spender on FLT by a direct call
  for:
  - action
  - evidence-2
  - what
- id: permit-revert
  call: '0x236501327e701692a281934230af0b6be8df3353'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: '0x4b800e46'
  says: a permit whose signature recovers another address reverts with ERC2612InvalidSigner
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xbdb50eff425fb2b1b67fea21b8420eeb6d99ccc0'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xbdb50eff425fb2b1b67fea21b8420eeb6d99ccc0'
  has: 20c13b0b
  absent: true
  says: the implementation's code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-23650132, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (Fluence FLT proxy of the removed FluenceToken implementation 0xbdb5...ccc0):
    permit and delegateBySig ECDSA only, no ERC-1271, beside approve and delegate; 1B FLT held by the owner Safe,
    pools and other holders (users). INFORMATIONAL PQ-19, liveness. Refuter agreed with no objection.'
related: []
---

## What happens

The Fluence (FLT) token, 1,000,000,000 FLT in supply, accepts permit and delegateBySig only on the holder's ECDSA signature. A holder whose account takes real code loses both; approve and delegate stay open to it, and an EIP-7702 delegation keeps working.

## Evidence

- [FluenceToken](https://etherscan.io/address/0xbdb50eff425fb2b1b67fea21b8420eeb6d99ccc0#code), run by the proxy, recovers permit and delegateBySig signatures with ECDSA; no ERC-1271 branch.
- [The token](https://etherscan.io/address/0x236501327e701692a281934230af0b6be8df3353#code) takes approve from any holder with no signature and rejects a permit whose signer is not the owner.

## Reviewer notes

### Mechanism

The ERC1967 proxy runs FluenceToken 0xbdb50eff425fb2b1b67fea21b8420eeb6d99ccc0 (implementation slot), a UUPS token whose upgrade is owner-only. FluenceToken inherits OpenZeppelin 5 ERC20PermitUpgradeable and ERC20VotesUpgradeable (FluenceToken.sol lines 12-18). permit (ERC20PermitUpgradeable lines 49-72) recovers the EIP-712 digest with ECDSA.recover, which calls the precompile with no fixed gas amount, and reverts with ERC2612InvalidSigner unless the result is the owner named in the call. delegateBySig (VotesUpgradeable lines 165-184) delegates the votes of whoever signed. approve (ERC20Upgradeable lines 155-159) and delegate (VotesUpgradeable lines 157-160) do the same acts for the caller with no signature. Under EIP-8151 a holder whose account has real code recovers to nothing, so its permits and signed delegations fail; it keeps approve and delegate, and an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and permit calls ECDSA.recover only.
- Ruled out: A stored-key or own-funds reading: the recovered address must be the owner named in the permit, or is the delegator itself, and that holder can approve or delegate directly, so this is the signed-shortcut notice.
- Ruled out: A failure with nobody migrating: the recovery gets no fixed gas amount; the dossier lists no replay for this address.
- Ruled out: An unused address: 1,000,000,000 FLT are in supply; the owner holds 349,498,442.46 FLT and the Uniswap v4 PoolManager 19,287,142.77 FLT, and Transfer logs in blocks 26,437,000-26,438,999 show 33 transfers.
- Ruled out: The implementation 0xbdb50eff425fb2b1b67fea21b8420eeb6d99ccc0 is not used on its own (removed in this review); this proxy is the family's only address in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
