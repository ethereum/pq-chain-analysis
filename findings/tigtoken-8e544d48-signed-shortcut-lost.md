---
id: tigtoken-8e544d48-signed-shortcut-lost
format: 2
title: TIG holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e544d489c93652ce9f403419a686827eb86d643'
  name: TIGToken
  code: verified
  code_url: https://etherscan.io/address/0xd443be0e8755476d54b6db2742991975feb729b4#code
  proxy_of: '0xd443be0e8755476d54b6db2742991975feb729b4'
  copies: 2
  family: 746e83ac2106a8765683206747fbb8da
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell TIG holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: proxy-impl
  storage: '0x8e544d489c93652ce9f403419a686827eb86d643'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d443be0e8755476d54b6db2742991975feb729b4'
  says: the proxy runs TIGToken's code at 0xd443be0e…
  for:
  - evidence-1
  - what
- id: token-name
  source: '0xd443be0e8755476d54b6db2742991975feb729b4'
  file: src/TIGToken.sol
  line: 81
  has: __ERC20_init("TIGER ASSETS", "TIG");
  says: the token's name is TIGER ASSETS and its symbol TIG
  for:
  - what
- id: recover
  source: '0xd443be0e8755476d54b6db2742991975feb729b4'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-call
  source: '0xd443be0e8755476d54b6db2742991975feb729b4'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the precompile through Solidity's ecrecover, with no fixed gas
  for:
  - notes
- id: permit-match
  source: '0xd443be0e8755476d54b6db2742991975feb729b4'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 69
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xd443be0e8755476d54b6db2742991975feb729b4'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-guard
  source: '0xd443be0e8755476d54b6db2742991975feb729b4'
  file: src/TIGToken.sol
  lines:
  - 215
  - 224
  has: _requireNotPaused();
  says: every non-zero allowance, by permit or approve, requires the token not paused and neither party blacklisted
    or frozen
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xd443be0e8755476d54b6db2742991975feb729b4'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-shl
  bytecode: '0xd443be0e8755476d54b6db2742991975feb729b4'
  has: 0b135d3f
  absent: true
  says: the implementation's code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: paused
  call: '0x8e544d489c93652ce9f403419a686827eb86d643'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0x8e544d489c93652ce9f403419a686827eb86d643'
  fn: totalSupply()(uint256)
  is: '100000000110000000'
  says: 100,000,000,110 TIG (6 decimals) exist at the block
  for:
  - evidence-3
- id: pause-fns
  source: '0xd443be0e8755476d54b6db2742991975feb729b4'
  file: src/TIGToken.sol
  lines:
  - 131
  - 137
  has: function unpause() external onlyRole(PAUSER_ROLE) {
  says: accounts holding the pauser role can pause and unpause the token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8e544d48, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the TIG token proxy''s permit checks ECDSA
    only against the holder; approve does the same directly. Live: not paused at the block. The refuter agreed;
    the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and reverts unless signer == owner (ERC20PermitUpgradeable.sol:64-69); approve reaches the same _approve guards (TIGToken.sol:215-224); paused() false at the block"
  claims: "57f71546055932dcd200c2896c050bc103632aba3d664e4ce950930c915f5d5c"
related: []
---

## What happens

TIG lets a holder set an allowance by a signed permit, accepted only when the signer is the holder. A holder whose account takes real code loses permit; approve from that account still works, as does an EIP-7702 delegation. The token is not paused at the block: permit is live.

## Evidence

- [permit](https://etherscan.io/address/0xd443be0e8755476d54b6db2742991975feb729b4#code) recovers the signer with ECDSA, reverts unless it is the holder, and never asks ERC-1271.
- [approve](https://etherscan.io/address/0xd443be0e8755476d54b6db2742991975feb729b4#code) sets the caller's own allowance with no signature, under the same pause and restriction checks as permit.
- [paused()](https://etherscan.io/address/0x8e544d489c93652ce9f403419a686827eb86d643#readProxyContract) is false at the block, and 100,000,000,110 TIG are in supply.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy; its implementation slot points at TIGToken, an upgradeable ERC-20 with permit. permit checks the deadline, builds the EIP-712 hash with the holder's nonce, recovers the signer with ECDSA.recover and reverts unless it equals the holder named in the call, then calls _approve. TIGToken overrides _approve: for a non-zero value it requires the token not paused and neither holder nor spender blacklisted or frozen. approve calls the same _approve with the caller as holder, so a holder whose account takes real code keeps the same act by a direct call, under the same guards. Holders of the pauser role can pause and unpause; pausing stops permit and approve alike.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the implementation's code holds neither the ERC-1271 selector nor its shifted form, and permit calls only ECDSA.recover.
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover calls Solidity's ecrecover, which sets no gas amount.
- Ruled out: a dormant path: paused() is false at the block, and the restriction checks are per account and apply to approve too.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
