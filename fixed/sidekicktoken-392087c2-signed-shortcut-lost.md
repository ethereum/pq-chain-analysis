---
id: sidekicktoken-392087c2-signed-shortcut-lost
format: 2
title: 'Sidekick token: permit stops for holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only the signed approval; a holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x392087c20bcbe40fc430c03afca448d7586f3b2d'
  name: SidekickToken
  code: verified
  code_url: https://etherscan.io/address/0x040e6cc02712f38a8eb743cb65d942d498193d7e#code
  proxy_of: '0x040e6cc02712f38a8eb743cb65d942d498193d7e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x38cadddc9e4bb570740e22ef2735be1f3d01266c'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve by direct call, not permit, before their account takes real code.
evidence_level: source
checks:
- id: name
  call: '0x392087c20bcbe40fc430c03afca448d7586f3b2d'
  fn: name()(string)
  is: Sidekick
  says: the token at this address is named Sidekick
  for:
  - what
- id: symbol
  call: '0x392087c20bcbe40fc430c03afca448d7586f3b2d'
  fn: symbol()(string)
  is: K
  says: its symbol is K
  for:
  - what
- id: supply
  call: '0x392087c20bcbe40fc430c03afca448d7586f3b2d'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the proxy is initialized with a supply of 1e27 base units
  for:
  - whose
- id: permit-ecdsa
  source: '0x040e6cc02712f38a8eb743cb65d942d498193d7e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 68
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the holder
  for:
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0x040e6cc02712f38a8eb743cb65d942d498193d7e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 58
  - 62
  has: if (block.timestamp > deadline) {
  says: permit's guards before the recovery are the caller's deadline and the holder's nonce
  for:
  - what
- id: ecrecover
  source: '0x040e6cc02712f38a8eb743cb65d942d498193d7e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x040e6cc02712f38a8eb743cb65d942d498193d7e'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x040e6cc02712f38a8eb743cb65d942d498193d7e'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-probe
  call: '0x392087c20bcbe40fc430c03afca448d7586f3b2d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '0'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: '0x4b800e4600000000000000000000000000cc8a06469d95cb3c32f0f8a54848d80ba19cc10000000000000000000000000000000000000000000000000000000000000001'
  says: 'permit through the proxy reaches the signer check: it recovers an address and rejects it as not the holder'
  for:
  - what
- id: approve-src
  source: '0x040e6cc02712f38a8eb743cb65d942d498193d7e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 159
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0x392087c20bcbe40fc430c03afca448d7586f3b2d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0'
  from: '0x0000000000000000000000000000000000000002'
  is: 'true'
  says: a direct approve succeeds through the proxy at the block
  for:
  - action
  - evidence-2
  - justification
- id: admin-balance
  call: '0x392087c20bcbe40fc430c03afca448d7586f3b2d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x96080a8f405c77cf1fe02d1d5f95be6d83e490ec'
  is: '1000000000000000000000000000'
  says: the default admin holds the whole supply at the block
  for:
  - whose
- id: default-admin
  call: '0x392087c20bcbe40fc430c03afca448d7586f3b2d'
  fn: defaultAdmin()(address)
  is: '0x96080a8f405c77cf1fe02d1d5f95be6d83e490ec'
  says: that address is the token's default admin
  for:
  - whose
- id: admin-eoa
  code: '0x96080a8f405c77cf1fe02d1d5f95be6d83e490ec'
  is: empty
  says: the default admin is an account with no code at the block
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
- who: r-392087c2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the whole supply (1e27) is held by the token''s defaultAdmin EOA 0x96080a8f; no user holds
    any at the block, so value.whose should be operator, not users (the card was edited after this answer)'
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Sidekick (K) token proxy (OpenZeppelin 5.0 ERC20PermitUpgradeable): permit uses ECDSA.recover
    only, no ERC-1271; direct approve works; live (no pause, only deadline and nonce guard permit). The default
    admin EOA 0x96080a8f… holds the whole 1e27 supply, so whose is operator. PQ-19, INFORMATIONAL (re-rated from
    LOW), confirmed. Correction: the refuter objected that whose was users; the reader agreed and the author changed
    it to operator with checks.'
- who: "reader-64"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA only, with no ERC-1271 selector (ERC20PermitUpgradeable.sol:66-68), the probe at the block reaches the signer check, and direct approve succeeds"
  claims: "e81f94f7482606eed29bdcff3445c2df802bda26e4e0a37c557286b101cbbce8"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: the permit probe reaches the ECDSA signer check through the proxy, approve succeeds directly, and the default admin holds the whole supply (whose operator)"
  claims: "e81f94f7482606eed29bdcff3445c2df802bda26e4e0a37c557286b101cbbce8"
related: []
---

## What happens

The Sidekick (K) token lets a holder approve a spender by an ECDSA signature (permit) or by a direct call. Permit is open at the block: it reaches the signer check. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x040e6cc02712f38a8eb743cb65d942d498193d7e#code) recovers the signer with ECDSA and reverts unless it equals the holder; the holder's account is never asked.
- [approve](https://etherscan.io/address/0x040e6cc02712f38a8eb743cb65d942d498193d7e#code) sets the same allowance for the caller by a direct call, with no signature.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy whose EIP-1967 implementation slot points to SidekickToken (verified), an OpenZeppelin 5.0 upgradeable ERC20 with permit and AccessControlDefaultAdminRules. The proxy is initialized: name Sidekick, symbol K, supply 1,000,000,000 tokens, all held at the block by its default admin, an account with no code, so no other holder has any yet. permit (ERC20PermitUpgradeable, lines 49-72) checks only the deadline (chosen by the caller) and the holder's nonce, recovers the signer with ECDSA.recover (ECDSA.sol line 142, the ecrecover precompile) and reverts with ERC2612InvalidSigner unless it equals the holder. There is no pause and no other guard on the path, so it is live at the block: a probe with a far deadline reaches the signer comparison. There is no ERC-1271 branch: neither isValidSignature selector is in the implementation's code. approve (ERC20Upgradeable lines 155-159) sets the caller's allowance without a signature and succeeds by a direct call at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the implementation's code, and permit calls ECDSA.recover only.
- Ruled out: a closed or dormant path: the token has no pause, permit's only guards are the caller's deadline and the holder's nonce, and the permit probe at the block reaches the signer comparison.
- Ruled out: an unused address: the proxy is initialized (name Sidekick, supply 1e27 base units, all held by the default admin); its implementation's own row was removed as not in use.
- Ruled out: a fixed gas amount for the recovery: the recovery is Solidity's ecrecover builtin, which forwards all gas.
- Ruled out: a missing direct path: approve succeeds by a direct call at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
