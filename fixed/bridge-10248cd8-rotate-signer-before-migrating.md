---
id: bridge-10248cd8-rotate-signer-before-migrating
format: 2
title: Bridge stops releasing deposits if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can hand ownership to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10248cd8ced4341af27695f7d5fc7b66371a43f6'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0x10248cd8ced4341af27695f7d5fc7b66371a43f6#code
  copies: 4
  family: 8a9fef601dc2755a18a9001d518993be
  upgradeable: 'no'
  admin: '0x012116f5156da0adc1b677d6bd4563e041627ba0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: release
  source: '0x10248cd8ced4341af27695f7d5fc7b66371a43f6'
  file: contracts/Bridge.sol
  lines:
  - 64
  - 68
  has: require(signedByOwner(hash, signature), "invalid signature");
  says: release requires the owner's signature before it transfers the tokens
  for:
  - evidence-1
  - what
- id: recover
  source: '0x10248cd8ced4341af27695f7d5fc7b66371a43f6'
  file: contracts/Bridge.sol
  line: 76
  has: return hash.recover(signature) == owner();
  says: the signature is recovered with ECDSA and compared with the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x10248cd8ced4341af27695f7d5fc7b66371a43f6'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  lines:
  - 64
  - 65
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: recover reverts when ecrecover returns nothing
  for:
  - what
- id: transfer
  source: '0x10248cd8ced4341af27695f7d5fc7b66371a43f6'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 63
  - 67
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can install a new owner by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x10248cd8ced4341af27695f7d5fc7b66371a43f6'
  fn: owner()(address)
  is: '0x012116f5156da0adc1b677d6bd4563e041627ba0'
  says: the owner whose key signs releases
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x012116f5156da0adc1b677d6bd4563e041627ba0'
  is: empty
  says: the owner has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x012116f5156da0adc1b677d6bd4563e041627ba0'
  is: 6
  says: the owner has sent six transactions
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x10248cd8ced4341af27695f7d5fc7b66371a43f6'
  is: 0
  says: the bridge holds no ETH
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x10248cd8ced4341af27695f7d5fc7b66371a43f6'
  is: 0
  says: the bridge holds no WETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-10248cd8-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The bridge releases deposits only against its owner''s ECDSA signature, which the caller supplies;
    if the owner''s account takes real code, releases revert until it hands ownership on. Re-rated from LOW to INFORMATIONAL
    PQ-17. The card verifier asked whether signatures given out earlier make this a held-signature (PQ-15) case;
    the owner can already void them by handing ownership on (the signature then recovers to the old owner), so migrating
    adds nothing and it stays a notice; the card now says so.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source matches every cited line: release/releaseWETH are the only exits, gated by signedByOwner (ecrecover vs owner(), no 1271), owner is a codeless EOA and can call transferOwnership first; it holds no ETH, WETH or major stablecoins at the block, so INFORMATIONAL PQ-17 with liveness impact fits the rules."
  claims: "c31f57c31b3796f7b0ccefeb3943ad1d3df19ac0ef6e78d9b6542251a6f5602a"
related: []
---

## What happens

This bridge sends deposited tokens or ETH only against its owner's signature, which the caller supplies. If the owner's account takes real code, releases revert until it hands ownership on; an EIP-7702 delegation keeps working. The owner can already void signatures it gave by handing ownership on.

## Evidence

- [release](https://etherscan.io/address/0x10248cd8ced4341af27695f7d5fc7b66371a43f6#code) requires the signature to recover to owner() before it transfers the tokens.
- The [owner](https://etherscan.io/address/0x012116f5156da0adc1b677d6bd4563e041627ba0) is an account without code that has sent transactions; transferOwnership lets it name a new owner.

## Reviewer notes

### Mechanism

release (Bridge.sol, lines 55-69) marks the foreign transaction id used, hashes token, caller, amount, id and the bridge, and requires signedByOwner; releaseWETH (lines 43-53) goes through release, then unwraps and sends ETH. signedByOwner (lines 71-77) compares hash.recover(signature) with owner(). OpenZeppelin's recover reverts when ecrecover returns zero (ECDSA.sol, lines 64-65), which is what EIP-8151 gives for an owner whose account has real code. The owner is a plain account at the block (no code, nonce 6). Ownable's transferOwnership (lines 63-67) is a direct call by the owner, so it still works from an account with code and installs a new signing key. A signature the owner gave out earlier stops recovering to owner() once ownership moves, so the owner can already void held signatures without migrating: held signatures add nothing to the notice (not PQ-15).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: signedByOwner has none (Bridge.sol, lines 71-77).
- Ruled out: a direct release by the owner without a signature: no function moves tokens out except release and releaseWETH, both behind signedByOwner.
- Ruled out: a fixed gas amount for the recovery: recover calls ecrecover as a Solidity builtin, with all gas (ECDSA.sol, line 64).
- Ruled out: a signature held by another party and checked later: the signature is issued for the caller who uses it in the same call to release.
- Ruled out: unused code: the bridge is not a proxy and is used through its own owner, read at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
