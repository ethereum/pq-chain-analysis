---
id: upstreamcollectivetoken-c5a6349a-signed-shortcut-lost
format: 2
title: Vault token holders whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: Permit checks only an ECDSA signature; a holder whose account takes real code must call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5a6349aedf573ee01c7bdf3d713496b5a45d056'
  name: UpstreamCollectiveToken
  code: verified
  code_url: https://etherscan.io/address/0xf404bbc42bb7536e7b838e966dd6372449494e57#code
  proxy_of: '0xf404bbc42bb7536e7b838e966dd6372449494e57'
  copies: 11
  family: fa2a7e01221b6af2ea7ca0e0db289efb
  upgradeable: 'yes'
  admin: '0x8a7e2f5522a2b88c304b6e55012e4de998b9e13e'
value:
  usd: 24741
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell holders whose accounts take real code to call approve directly before withdraw; permit will refuse
  their signatures.
evidence_level: source
checks:
- id: permit
  source: '0xf404bbc42bb7536e7b838e966dd6372449494e57'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit accepts only an ECDSA signature that recovers to the token owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xf404bbc42bb7536e7b838e966dd6372449494e57'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - justification
  - what
- id: withdraw-allow
  source: '0xf404bbc42bb7536e7b838e966dd6372449494e57'
  file: contracts/UpstreamCollectiveToken.sol
  lines:
  - 252
  - 254
  has: uint256 allowance = this.allowance(_msgSender(), address(this));
  says: withdraw needs the caller's allowance to the vault
  for:
  - action
  - evidence-2
  - what
- id: withdraw-share
  source: '0xf404bbc42bb7536e7b838e966dd6372449494e57'
  file: contracts/UpstreamCollectiveToken.sol
  lines:
  - 258
  - 267
  has: uint256 withdrawableEtherAmount = (tokenAmount * treasuryBalance) /
  says: withdraw pays the holder its share of the vault's ETH
  for:
  - evidence-2
  - what
  - whose
- id: withdraws-on
  call: '0xc5a6349aedf573ee01c7bdf3d713496b5a45d056'
  fn: enableWithdraws()(bool)
  is: true
  says: withdraws are enabled at the block
  for:
  - what
- id: not-paused
  call: '0xc5a6349aedf573ee01c7bdf3d713496b5a45d056'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc5a6349aedf573ee01c7bdf3d713496b5a45d056'
  is: '13582060771000000000'
  says: the vault holds about 13.58 ETH
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c5a6349a-s, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UpstreamCollectiveToken (verified): permit sets a vault-token allowance only on an ECDSA signature
    from the holder, with no ERC-1271 path, while approve and then withdraw (which pays the holder''s pro-rata ETH
    share) stay open; withdraws are enabled and the token is not paused, holding 13.58 ETH. A holder whose account
    takes real code loses only permit: a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL. The
    member signatures of isValidSignature are the address''s other row (rotate-signer), a different check. The refuter
    agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (draft-ERC20PermitUpgradeable.sol 71-72) needs ECDSA from owner; approve (ERC20Upgradeable 141) sets the same allowance withdraw (237-277) reads; withdraws on"
  claims: "1fc3d549c579b40f32f98f3ffff0fc020db9058f41d5ca484b7ded63081ba331"
related: []
---

## What happens

This vault token pays holders their share of its ETH on withdraw, which needs an allowance to the vault. Permit sets that allowance from an ECDSA signature. A holder whose account takes real code can no longer use it, but can still call approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf404bbc42bb7536e7b838e966dd6372449494e57#code) requires the ECDSA-recovered address to equal the token owner.
- [withdraw](https://etherscan.io/address/0xf404bbc42bb7536e7b838e966dd6372449494e57#code) needs an allowance to the vault and pays the holder's share of its ETH.

## Reviewer notes

### Mechanism

The proxy runs UpstreamCollectiveToken. permit (OpenZeppelin ERC20PermitUpgradeable, lines 66-74) recovers the signer with ECDSA and requires it to equal owner, then approves. withdraw (UpstreamCollectiveToken.sol lines 237-277) requires the caller's allowance to the vault itself, burns the tokens and sends the caller tokenAmount * balance / totalSupply in ETH by a call with all gas. approve (ERC20Upgradeable line 141) sets the same allowance from msg.sender with no signature. At the block withdraws are enabled and the token is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path in permit: none, it compares the ECDSA result with owner (lines 71-72).
- Ruled out: a lost exit: approve from the holder's own account gives the same allowance, so withdraw stays open.
- Ruled out: isValidSignature (lines 364-374) answers for the vault when any stored member's ECDSA signature recovers; the 30 recoveries in the public table recovered a member (0xa494876207ae80d8669dd347fe11fadae31c48e7, whose permit nonce is 0). That member set, which the owner edits, is the separate rotate-signer row of this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
