---
id: bankrlaunchsettings-7fd2bd17-rotate-signer-before-migrating
format: 2
title: Launch settings' signed start prices stop if a price signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant (no price signer set); breaks only if a future signer's account takes real code, and the owner can replace it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7fd2bd17387e3da342db0952ba0b2f250114fda2"
  name: "BankrLaunchSettings"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7fd2bd17387e3da342db0952ba0b2f250114fda2#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Before setting a price signer, or before that signer's account takes real code, set a key that will stay an EOA or delegation.
evidence_level: source
checks:
- id: recover
  source: '0x7fd2bd17387e3da342db0952ba0b2f250114fda2'
  file: src/libraries/LaunchPricing.sol
  lines:
  - 190
  - 192
  has: if (err != ECDSA.RecoverError.NoError || rec != signer) revert S.InvalidPriceAttestation();
  says: a signed start price counts only if ECDSA recovers the stored price signer
  for:
  - what
  - evidence-1
- id: unset-closed
  source: '0x7fd2bd17387e3da342db0952ba0b2f250114fda2'
  file: src/libraries/LaunchPricing.sol
  line: 184
  has: if (q.mode != PricingMode.SIGNED || signer == address(0)) revert S.StartPriceUnavailable();
  says: with no price signer set, the signed mode refuses every launch
  for:
  - what
  - justification
  - evidence-2
- id: set-signer
  source: '0x7fd2bd17387e3da342db0952ba0b2f250114fda2'
  file: src/libraries/SettingsCold.sol
  lines:
  - 174
  - 176
  has: _s().priceSigner = signer;
  says: setPriceSigner writes the price signer
  for:
  - justification
  - action
  - evidence-2
- id: owner-only
  source: '0x7fd2bd17387e3da342db0952ba0b2f250114fda2'
  file: src/libraries/SettingsCold.sol
  line: 83
  has: if (msg.sender != Ownable(S(address(this)).factory()).owner()) revert S.NotOwner();
  says: only the launch factory's owner may call it
  for:
  - justification
  - evidence-2
- id: pricing
  call: '0x7fd2bd17387e3da342db0952ba0b2f250114fda2'
  fn: pricingConfig()(address,address,uint32)
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0'
  says: no price signer is set at the block
  for:
  - what
  - evidence-2
  - justification
- id: factory
  call: '0x7fd2bd17387e3da342db0952ba0b2f250114fda2'
  fn: factory()(address)
  is: '0x2f2fdede5b61d9b624462fb9e138913fd2620427'
  says: the factory whose owner configures the settings
  for:
  - evidence-2
- id: factory-owner
  call: '0x2f2fdede5b61d9b624462fb9e138913fd2620427'
  fn: owner()(address)
  is: '0xa73215e8226258e1a367c85a728ad346172d6530'
  says: the factory's owner, a plain account that can set a signer
  for:
  - evidence-2
  - action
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
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Second reading: SIGNED pricing reverts with a zero signer and the attestation is tryRecoverCalldata against the stored signer; pricingConfig() is (0,0,0) at the block, so the path is dormant."
  claims: "9f3580a16e8fba173f47c74056f4c6cfb913bb23ce8c28a3ef011abc98e72481"
related: []
---

## What happens

This contract holds the settings of a token launch suite. A launch priced in signed mode needs a start price signed
by its price signer, recovered with ECDSA. No signer is set at the block, so that path is dormant; once the owner
sets one, a signer with real code would stop such launches.

## Evidence

- [LaunchPricing](https://etherscan.io/address/0x7fd2bd17387e3da342db0952ba0b2f250114fda2#code) accepts a signed start price only if ECDSA recovers the price signer, and refuses all when none is set.
- [The settings](https://etherscan.io/address/0x7fd2bd17387e3da342db0952ba0b2f250114fda2#readContract) have no price signer; the factory's owner, a plain account, can set one.

## Reviewer notes

### Mechanism

BankrLaunchSettings delegatecalls its LaunchPricing library (0x0f8947cf) on its own storage. _price (lines 172-193)
takes a Chainlink feed in CHAINLINK mode; in SIGNED mode it requires a non-zero priceSigner (line 184) and recovers
the attestation with Solady's tryRecoverCalldata (lines 190-192). setPriceSigner forwards to SettingsCold
(lines 174-178), which only the factory's owner may call (line 83). At the block the signer is zero, so the signed
path is closed until the owner sets one; under EIP-8151 a signer whose account has real code would not be recovered.

### Checks

- eth_getCode at block 26,590,000: 14,111 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x7fd2bd17387e3da342db0952ba0b2f250114fda2: verified, name BankrLaunchSettings
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: pricingConfig() is (0, 0, 0); factory 0x2f2f...0427, owner 0xa732...6530 with no code and nonce 36; nothing priced held.
- The resolver library 0xbcfa0ca1 (row 128) is delegatecalled by this contract and is never used alone: no entry of its own.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #558, rows 127 and 128).
