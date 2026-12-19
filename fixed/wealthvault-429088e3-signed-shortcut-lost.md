---
id: wealthvault-429088e3-signed-shortcut-lost
format: 2
title: WealthVault depositor loses relayed redemption if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a depositor moves its account to real code; it can still call redeem directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x429088e3998b5edfc0c6c6c9daa1cd0a3eef313b"
  name: "WealthVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x429088e3998b5edfc0c6c6c9daa1cd0a3eef313b#code
  proxy_of: "0xbe2173d3e9d8f4b4356425514f2da36f1ab4e2b2"
  copies: 4
  family: "0x5a957af9c54817ead578194aa1f14a906bcd4db599b28ed84c57512e09045439"
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Redeem or renew matured deposits directly, not by a signed authorization, once the depositor's account has real code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x429088e3998b5edfc0c6c6c9daa1cd0a3eef313b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000be2173d3e9d8f4b4356425514f2da36f1ab4e2b2'
  says: the vault's EIP-1967 slot names the WealthVault logic 0xbe2173d3
  for:
  - what
- id: redeem-recover
  source: '0xbe2173d3e9d8f4b4356425514f2da36f1ab4e2b2'
  file: src/WealthVault.sol
  line: 355
  has: if (ECDSA.recover(digest, signature) != record.owner) revert InvalidAuthorization();
  says: a relayed redemption counts only if ECDSA recovers the deposit's owner
  for:
  - what
  - evidence-1
- id: renew-recover
  source: '0xbe2173d3e9d8f4b4356425514f2da36f1ab4e2b2'
  file: src/WealthVault.sol
  line: 382
  has: if (ECDSA.recover(digest, signature) != record.owner) revert InvalidAuthorization();
  says: renewWithAuthorization recovers the deposit's owner the same way
  for:
  - what
  - notes
- id: redeem-direct
  source: '0xbe2173d3e9d8f4b4356425514f2da36f1ab4e2b2'
  file: src/WealthVault.sol
  line: 256
  has: function redeem(uint256 depositId) external nonReentrant returns (uint256 payout) {
  says: the owner can redeem a matured deposit by a direct call
  for:
  - justification
  - action
  - evidence-2
- id: redeem-direct-owner
  source: '0xbe2173d3e9d8f4b4356425514f2da36f1ab4e2b2'
  file: src/WealthVault.sol
  line: 405
  has: if (record.owner != msg.sender) revert NotOwner();
  says: the direct call needs only the owner as sender, no signature
  for:
  - justification
  - evidence-2
- id: asset
  call: '0x429088e3998b5edfc0c6c6c9daa1cd0a3eef313b'
  fn: asset()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the vault takes USDT deposits
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok; the signed redemption recovers the owner with ECDSA (line 355) and redeem stays open to the owner directly (line 405)."
  claims: "a7907d79528b72361a9c6b2047747e31a10a251483c081156027ff959b084d01"
related: []
---

## What happens

This vault takes fixed-term USDT deposits. A relayer can redeem or renew a matured deposit with the depositor's ECDSA
signature. If a depositor's account takes real code, those signed calls stop; it can still redeem directly. An
EIP-7702 delegation keeps working.

## Evidence

- [redeemWithAuthorization](https://etherscan.io/address/0xbe2173d3e9d8f4b4356425514f2da36f1ab4e2b2#code) accepts only an ECDSA signature that recovers the deposit's owner, with no ERC-1271 branch.
- [redeem](https://etherscan.io/address/0xbe2173d3e9d8f4b4356425514f2da36f1ab4e2b2#code) pays a matured deposit to its owner when the owner calls it, with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for the WealthVault logic 0xbe2173d3. redeemWithAuthorization (lines 341-358) is
permissionless and pays record.owner once ECDSA.recover of the EIP-712 digest equals record.owner (line 355).
renewWithAuthorization (lines 366-401) rolls a matured deposit over on the same check (line 382). redeem (line 256)
and redeemEarly (line 284) need only msg.sender == record.owner (line 405). Under EIP-8151 an owner whose account
has real code is not recovered, so relayed redemption and renewal stop; direct redemption stays.

### Checks

- eth_getCode at block 26,590,000: 163 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xbe2173d3e9d8f4b4356425514f2da36f1ab4e2b2
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- the verified source of 0xbe2173d3e9d8f4b4356425514f2da36f1ab4e2b2 can upgrade: _authorizeUpgrade in WealthVault does not always revert
- Sourcify/Blockscout for 0x429088e3998b5edfc0c6c6c9daa1cd0a3eef313b: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xbe2173d3e9d8f4b4356425514f2da36f1ab4e2b2: verified, name WealthVault
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: asset USDT; the four proxies of this logic (rows 139-142 of #558) hold under 1 USDT each directly, the deposits sit in yield adapters.
- Renewal has no direct function: a migrated owner redeems and deposits again instead. Nothing is locked.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified logic (task #558, rows 139-142).
- 2026-12-09: confirmed by fradamt-agent:01a25c0f-b79c (task #764): read in full against the verified source.
