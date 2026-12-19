---
id: allunity-0297b579-signed-shortcut-lost
format: 2
title: AllUnity SEKAU holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder whose account moves to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0297b579b0cb603b5ee814eb7322b960d3ae7a66'
  name: AllUnity
  project: allunity
  label: 'AllUnity SEKAU: SEKAU Token'
  code: verified
  code_url: https://etherscan.io/address/0x66829da7db80fc33b8a2a90ab3ae67e24f8a29ce#code
  proxy_of: '0x66829da7db80fc33b8a2a90ab3ae67e24f8a29ce'
  copies: 10
  family: 0973322d2e7ceccd7712b27353b31e1c
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly, not sign a permit, once their accounts take real code.
evidence_level: source
checks:
- id: impl
  storage: '0x0297b579b0cb603b5ee814eb7322b960d3ae7a66'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x66829da7db80fc33b8a2a90ab3ae67e24f8a29ce'
  says: the proxy runs the AllUnity implementation at the block
  for:
  - what
- id: permit-fn
  selector: '0x66829da7db80fc33b8a2a90ab3ae67e24f8a29ce'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x66829da7db80fc33b8a2a90ab3ae67e24f8a29ce'
  fn: approve(address,uint256)
  says: the implementation has a direct approve function
  for:
  - what
- id: recover
  source: '0x66829da7db80fc33b8a2a90ab3ae67e24f8a29ce'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: owner-match
  source: '0x66829da7db80fc33b8a2a90ab3ae67e24f8a29ce'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 65
  - 67
  has: if (signer != owner)
  says: permit requires the recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x66829da7db80fc33b8a2a90ab3ae67e24f8a29ce'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 147
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: builtin
  source: '0x66829da7db80fc33b8a2a90ab3ae67e24f8a29ce'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with all remaining gas
  for:
  - notes
- id: no-1271
  bytecode: '0x66829da7db80fc33b8a2a90ab3ae67e24f8a29ce'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x66829da7db80fc33b8a2a90ab3ae67e24f8a29ce'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - notes
- id: supply-zero
  call: '0x0297b579b0cb603b5ee814eb7322b960d3ae7a66'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at the block, so no holder can be affected
  for:
  - evidence-3
  - what
- id: not-paused
  call: '0x0297b579b0cb603b5ee814eb7322b960d3ae7a66'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: name-set
  call: '0x0297b579b0cb603b5ee814eb7322b960d3ae7a66'
  fn: name()(string)
  is: AllUnity SEK
  says: the token is initialized at the block
  for:
  - notes
- id: init-grants
  source: '0x66829da7db80fc33b8a2a90ab3ae67e24f8a29ce'
  file: contracts/AllUnity.sol
  lines:
  - 56
  - 62
  has: _grantRole(MINTER_ROLE, _minterAddress);
  says: initialize requires a non-zero minter and grants it the minter role
  for:
  - notes
- id: multicall-nosig
  source: '0x66829da7db80fc33b8a2a90ab3ae67e24f8a29ce'
  file: '@openzeppelin/contracts-upgradeable/utils/MulticallUpgradeable.sol'
  line: 32
  has: function multicall(bytes[] calldata data) external
  says: multicall takes only a list of calls, no signature
  for:
  - notes
- id: permit-bad
  call: '0x0297b579b0cb603b5ee814eb7322b960d3ae7a66'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x1111111111111111111111111111111111111111'
  - '1'
  - '9999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts: true
  says: 'permit at the block reverts on a bad signature: the signed path is live and checks it'
  for:
  - notes
- id: team
  source: '0x66829da7db80fc33b8a2a90ab3ae67e24f8a29ce'
  file: contracts/AllUnity.sol
  lines:
  - 15
  - 16
  has: security@allunity.com contract AllUnity is
  says: the verified source names the team AllUnity and its security contact
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0297b579, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AllUnity SEKAU token (verified source through the EIP-1967 proxy; implementation 0x66829da7):
    the only signed path is a plain OZ EIP-2612 permit (ERC20PermitUpgradeable.sol 63-67, recover then signer !=
    owner revert) beside the direct approve, which the refuter exercised live (approve from a fresh address returns
    true) — the PQ-19 shape, with no ERC-1271 selector in the 13,847-byte deployed code, so a holder whose account
    takes real code loses the permit shortcut while approve and EIP-7702 delegations keep working. Re-rated LOW
    to INFORMATIONAL: PQ-19 migration notice, and no holder exists yet (totalSupply 0 at the block; the dossier''s
    own 90-day read shows 0 calls) — stated on the card. Role holders are event-log-only and the card claims nothing
    about them. One of 10 same-code addresses (family 0973322d); the card reads this address''s state alone. Author
    and refuter agree (14 re-run checks); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and reverts unless the signer equals the owner (lines 64-67), approve needs no signature, no ERC-1271 fallback exists, no other card covers this address."
  claims: "04d755571b8c3c5725232ab9b974bf4b0d424ff123daa6c432b0cd7b4c98c43d"
related: []
---

## What happens

This token lets a holder approve a spender through an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve still works. No token exists at the block, so no holder is affected yet.

## Evidence

- [permit](https://etherscan.io/address/0x66829da7db80fc33b8a2a90ab3ae67e24f8a29ce#code) requires the ECDSA-recovered signer to equal the owner, then sets that owner's allowance.
- [approve](https://etherscan.io/address/0x66829da7db80fc33b8a2a90ab3ae67e24f8a29ce#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/address/0x0297b579b0cb603b5ee814eb7322b960d3ae7a66#readContract) has no supply at the block: no holder exists yet.

## Reviewer notes

### Mechanism

Proxy 0x0297b579b0cb603b5ee814eb7322b960d3ae7a66 (EIP-1967 slot -> AllUnity 0x66829da7db80fc33b8a2a90ab3ae67e24f8a29ce) runs OpenZeppelin ERC20Permit. permit (ERC20PermitUpgradeable.sol lines 54-70) checks the deadline, hashes the permit struct with the EIP-712 domain and the owner's stored nonce, recovers with ECDSA.recover (line 64) and reverts unless the recovered signer equals the owner argument (lines 65-67), then sets that owner's allowance (line 69). ECDSA.tryRecover calls the ecrecover precompile with all remaining gas (ECDSA.sol line 148), so no fixed gas amount fails here. approve (ERC20Upgradeable.sol lines 143-147) sets the caller's own allowance with no signature, so the act stays open to a migrated holder. Neither ERC-1271 selector is in the implementation's runtime code, and permit is the only signature the implementation checks: the token's own source has none, multicall (MulticallUpgradeable.sol line 32) takes only a list of calls, and the ERC-1363 helpers check none. At block 26,438,999 the token is initialized (name "AllUnity SEK", symbol SEKAU, version 1.0.0, 6 decimals) but totalSupply is 0 and it is not paused, so no holder exists; initialize required a non-zero minter and granted it the minter role (AllUnity.sol lines 56-62), so the supply can still grow. 10 addresses run this code; this card reads this address alone.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit compares only the ECDSA recovery with the owner (ERC20PermitUpgradeable.sol lines 64-67), and neither isValidSignature selector is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: the ECDSA library calls the ecrecover precompile with all remaining gas (ECDSA.sol line 148), so nothing fails under the change before a holder migrates.
- Ruled out: a signature rechecked later on chain: permit checks and spends the signature in the same call that sets the allowance, so this is a notice, not a rated finding.
- Ruled out: another signed path: the only signature the implementation verifies is permit's; the token's own source has none, multicall takes only a list of calls, and the ERC-1363 helpers check no signature.
- Ruled out: a closed path: the token is not paused at the block and nothing disables permit; its supply is zero, so no holder exists yet, but initialize granted the minter role to a non-zero address, so the supply can still grow.
- Ruled out: an unused implementation: this address is the proxy itself, initialized with a name, symbol and version at the block, not implementation code waiting behind a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
