---
id: wavaxsbuidl-01574ecc-signed-shortcut-lost
format: 2
title: wAvaxSBUIDL holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and it can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01574ecc86ae7a5252bbc6f469adbc8174997170'
  name: wAvaxSBUIDL
  code: verified
  code_url: https://etherscan.io/address/0x422f199360b9752c95ac44aaf0ced706d60a1f5c#code
  proxy_of: '0x422f199360b9752c95ac44aaf0ced706d60a1f5c'
  copies: 2
  family: 4da5f150801e9a7431809ba76bb60e00
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0x422f199360b9752c95ac44aaf0ced706d60a1f5c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x422f199360b9752c95ac44aaf0ced706d60a1f5c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit approves a spender over the holder's own tokens
  for:
  - evidence-1
  - whose
- id: approve
  source: '0x422f199360b9752c95ac44aaf0ced706d60a1f5c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 158
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x01574ecc86ae7a5252bbc6f469adbc8174997170'
  fn: totalSupply()(uint256)
  args: []
  is: 9240000000
  says: the token has 9,240,000,000 base units in supply at the block
  for:
  - what
- id: initialized
  storage: '0x01574ecc86ae7a5252bbc6f469adbc8174997170'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: 'the proxy''s Initializable slot is 1: the proxy was initialized'
  for:
  - notes
- id: decimals
  call: '0x01574ecc86ae7a5252bbc6f469adbc8174997170'
  fn: decimals()(uint8)
  args: []
  is: 6
  says: the token has 6 decimals, so the supply is 9,240 tokens
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-01574ecc, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: wAvaxSBUIDL (ERC-1967 proxy of 0x422f1993): permit accepts only ECDSA, with no ERC-1271 path, beside
    a direct approve that the pause does not block: PQ-19, INFORMATIONAL. Initialized at the block with 9,240 tokens
    in supply; holds 0 ETH. The row counts a second copy of this code that the dossier does not name (listed on
    the task). Refuter agreed; no corrections.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only (ERC20PermitUpgradeable.sol:66-71, no isValidSignature in source) beside approve (ERC20Upgradeable.sol:155-158); whenNotPaused guards only mint/burn; node read supply, decimals, init"
  claims: "698691dc0fe6fbca7a48a1822e23962f62bc2dc7e54e7bdbd698321a55aca3d3"
related: []
---

## What happens

wAvaxSBUIDL, a token with 9,240 tokens in supply, lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x422f199360b9752c95ac44aaf0ced706d60a1f5c#code) recovers the signer with ECDSA and approves only when it equals the owner.
- [approve](https://etherscan.io/address/0x422f199360b9752c95ac44aaf0ced706d60a1f5c#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to wAvaxSBUIDL, which inherits OpenZeppelin ERC20PermitUpgradeable. permit (lines 49-72) hashes the EIP-712 permit with the owner's nonce, calls ECDSA.recover, which calls the ecrecover precompile with all remaining gas (ECDSA.sol line 142), reverts unless the recovered address equals owner, then calls _approve(owner, spender, value). There is no ERC-1271 branch. approve (ERC20Upgradeable lines 155-159) sets the same allowance for msg.sender without a signature, so a holder whose account takes real code keeps the act. The proxy is initialized (Initializable slot is 1) and has 9,240 tokens (6 decimals) in supply at the block. mint and burn are MINTER_ROLE only and are not signed paths.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (ERC20PermitUpgradeable lines 49-72), and no file of the verified source calls isValidSignature.
- Ruled out: an unused address: the proxy's Initializable slot is 1 and totalSupply is 9,240,000,000 base units at the block.
- Ruled out: a break with nobody migrating: ECDSA.recover uses the ecrecover builtin, which forwards all remaining gas, so no gas amount is fixed in the code.
- Ruled out: a pause of the signed path: whenNotPaused guards only mint and burn (wAvaxSBUIDL lines 88 and 97); permit and approve have no pause guard.
- Ruled out: the other address that runs this code is not covered here; the dossier lists none, so it is left to its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
