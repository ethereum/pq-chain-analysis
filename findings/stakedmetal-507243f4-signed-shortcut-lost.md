---
id: stakedmetal-507243f4-signed-shortcut-lost
format: 2
title: StakedMetal holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x507243f439d65f64dfee799159431e3a7e85a9c4'
  name: StakedMetal
  code: verified
  code_url: https://etherscan.io/address/0x3f4ed0545b34dece0e30bab4b5a57b77091c2c3c#code
  proxy_of: '0x3f4ed0545b34dece0e30bab4b5a57b77091c2c3c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2bb4b7e6e83fa6b77d0143dad631843cb73dca02'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: inherits
  source: '0x3f4ed0545b34dece0e30bab4b5a57b77091c2c3c'
  file: contracts/precious-metals/StakedMetal.sol
  line: 20
  has: ERC20PermitUpgradeable
  says: StakedMetal inherits the permit function of ERC20PermitUpgradeable
  for:
  - what
- id: permit-body
  source: '0x3f4ed0545b34dece0e30bab4b5a57b77091c2c3c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3f4ed0545b34dece0e30bab4b5a57b77091c2c3c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3f4ed0545b34dece0e30bab4b5a57b77091c2c3c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set
  source: '0x3f4ed0545b34dece0e30bab4b5a57b77091c2c3c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve-body
  source: '0x3f4ed0545b34dece0e30bab4b5a57b77091c2c3c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 149
  - 152
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x3f4ed0545b34dece0e30bab4b5a57b77091c2c3c'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3f4ed0545b34dece0e30bab4b5a57b77091c2c3c'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: owner
  call: '0x507243f439d65f64dfee799159431e3a7e85a9c4'
  fn: owner()(address)
  is: '0x2bb4b7e6e83fa6b77d0143dad631843cb73dca02'
  says: the proxy is initialized and has an owner
  for:
  - what
- id: paused
  call: '0x507243f439d65f64dfee799159431e3a7e85a9c4'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - what
- id: supply
  call: '0x507243f439d65f64dfee799159431e3a7e85a9c4'
  fn: totalSupply()(uint256)
  is: 0
  says: the vault has no shares in issue at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-507243f4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StakedMetal proxy: OpenZeppelin permit is ECDSA only, beside approve for the caller; owner set,
    not paused, no shares at the block. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed.
    The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must match the holder, no ERC-1271 (recover, match, no-1271); approve direct (approve-body); not paused, no shares (paused, supply)"
  claims: "060d049aa221cf80bbbd6e967f0ffcd46f54abf4e95672b34ce26cc74f74ddcd"
related: []
---

## What happens

This StakedMetal vault lets a share holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At this block the vault is not paused and has no shares in issue.

## Evidence

- [permit](https://etherscan.io/address/0x3f4ed0545b34dece0e30bab4b5a57b77091c2c3c#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x3f4ed0545b34dece0e30bab4b5a57b77091c2c3c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy runs StakedMetal, which inherits ERC20PermitUpgradeable (StakedMetal.sol line 20). permit (ERC20PermitUpgradeable.sol lines 49-72) checks the deadline (line 58), uses the holder's nonce (line 62), recovers the signer with ECDSA.recover (line 66), reverts unless it equals the holder (line 67) and then sets the allowance (line 71). approve (ERC20Upgradeable.sol lines 149-152) sets the caller's own allowance with no signature. StakedMetal overrides neither function and does not gate them with whenNotPaused; its pause only stops deposits, yield, redeem requests and claims. Neither ERC-1271 selector is in the implementation's code, so nothing asks a holder's account. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; an EIP-7702 delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has no such branch (lines 49-72) and neither isValidSignature selector is in the implementation's code.
- Ruled out: another signed function: no other function in the verified source recovers a signature; ECDSA is reached only from permit.
- Ruled out: a stateful guard on permit: it checks only the signature's deadline and the holder's nonce, both set by the signer, and no pause flag.
- Ruled out: an unused address: the proxy is initialized with an owner and its implementation slot names the StakedMetal code; the implementation itself is not used alone.
- Ruled out: a rated issue: permit is checked in the same call that uses it and forwards all gas to the recovery, so nothing breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
