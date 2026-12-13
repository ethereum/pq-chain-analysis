---
id: roycoseniortranche-c9eff5e4-signed-shortcut-lost
format: 2
title: Royco Senior Staked MXN holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only permit stops for holders whose accounts take real code; a direct approve still sets the allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9eff5e4f9bee10c9935cfb819427823cdf77597'
  name: RoycoSeniorTranche
  project: royco
  code: verified
  code_url: https://etherscan.io/address/0xb2bb2bb446c6082cbb02fe52f2f6ffe8c9f788d4#code
  proxy_of: '0xb2bb2bb446c6082cbb02fe52f2f6ffe8c9f788d4'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call instead of a signed permit once your account takes real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xb2bb2bb446c6082cbb02fe52f2f6ffe8c9f788d4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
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
- id: ecrecover
  source: '0xb2bb2bb446c6082cbb02fe52f2f6ffe8c9f788d4'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve
  source: '0xb2bb2bb446c6082cbb02fe52f2f6ffe8c9f788d4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - justification
  - what
- id: royco
  source: '0xb2bb2bb446c6082cbb02fe52f2f6ffe8c9f788d4'
  file: src/tranches/RoycoSeniorTranche.sol
  line: 10
  has: Senior tranche implementation for Royco markets
  says: the verified source names Royco as the protocol
  for:
  - project
  - what
- id: name
  call: '0xc9eff5e4f9bee10c9935cfb819427823cdf77597'
  fn: name()(string)
  is: Senior Staked MXN
  says: the proxy's token is named Senior Staked MXN
  for:
  - what
- id: supply
  call: '0xc9eff5e4f9bee10c9935cfb819427823cdf77597'
  fn: totalSupply()(uint256)
  is: '1591458805810384625'
  says: 'the token has holders: its supply is about 1.59 tokens'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c9eff5e4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Royco Senior Staked MXN proxy (RoycoSeniorTranche at 0xb2bb2bb4): permit accepts only an ECDSA signature
    from the owner, no ERC-1271; approve stays open, not paused. INFORMATIONAL PQ-19, project royco from the source.
    Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover/ecrecover and requires signer == owner (ERC20PermitUpgradeable.sol:64-66, not overridden); approve (ERC20Upgradeable.sol:143-146) stays as direct path"
  claims: "ad8e288b5bfcd08856f1cb1d3c4e1861e2839e25b6985893e07c7d24f088da03"
related: []
---

## What happens

This Royco tranche token, Senior Staked MXN, lets a holder set an allowance with a permit signed in ECDSA. A holder whose account takes real code can no longer use permit; a direct approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xb2bb2bb446c6082cbb02fe52f2f6ffe8c9f788d4#code) recovers the signer with ECDSA and requires it to equal the owner; there is no ERC-1271 path.

## Reviewer notes

### Mechanism

The proxy runs RoycoSeniorTranche, which inherits OpenZeppelin ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol, lines 47-70) hashes the EIP-712 struct, calls ECDSA.recover (ECDSA.sol line 190, the ecrecover precompile) and reverts with ERC2612InvalidSigner unless the recovered address equals owner, then calls _approve. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts for it. ERC20Upgradeable.approve (lines 143-147) sets the same allowance for msg.sender without a signature. Neither permit nor approve is gated by the pause; transfers are. At block 26,438,999 the token is not paused and has a supply of about 1.59 tokens; upgrades go through the AccessManager authority 0x7cc6fb28ec7b5e7afc3cb3986141797ffc27253c (restricted _authorizeUpgrade).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (ERC20PermitUpgradeable.sol, lines 47-70), and no isValidSignature appears in the verified source.
- Ruled out: a gas amount fixed in code: ECDSA.recover calls the precompile through a Solidity ecrecover, which forwards all gas.
- Ruled out: the address not in use: the proxy is initialized (name Senior Staked MXN, totalSupply about 1.59e18) and not paused at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
