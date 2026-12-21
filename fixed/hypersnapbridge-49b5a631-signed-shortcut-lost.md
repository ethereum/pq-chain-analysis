---
id: hypersnapbridge-49b5a631-signed-shortcut-lost
format: 2
title: Hypersnap token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a signed approval is lost; a holder can still call approve directly, and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49b5a631f54927c0007232844f06fe18cbf69786'
  name: HypersnapBridge
  code: verified
  code_url: https://etherscan.io/address/0xe9a747d64790d3ed0b647455b2f7503636f5e98a#code
  proxy_of: '0xe9a747d64790d3ed0b647455b2f7503636f5e98a'
  copies: 2
  family: 5fe4b0da0d53f256e93e305a83b3813e
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16799
impact: liveness
action: Tell SNAP holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0xe9a747d64790d3ed0b647455b2f7503636f5e98a'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 71
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA, requires it to be the holder, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xe9a747d64790d3ed0b647455b2f7503636f5e98a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with no ERC-1271 fallback
  for:
  - what
- id: approve
  source: '0xe9a747d64790d3ed0b647455b2f7503636f5e98a'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 158
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x49b5a631f54927c0007232844f06fe18cbf69786'
  fn: symbol()(string)
  is: SNAP
  says: the token's symbol is SNAP
  for:
  - what
- id: tokname
  call: '0x49b5a631f54927c0007232844f06fe18cbf69786'
  fn: name()(string)
  is: Hypersnap
  says: the token's name is Hypersnap
  for:
  - what
- id: supply
  call: '0x49b5a631f54927c0007232844f06fe18cbf69786'
  fn: totalSupply()(uint256)
  is: 52809316037667
  says: 52,809,316.037667 SNAP (6 decimals) exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-49b5a631, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HypersnapBridge proxy, SNAP token (verified): permit accepts only the holder''s ECDSA signature,
    with no ERC-1271 path; approve stays direct and pause does not block permit. Re-rated from LOW to INFORMATIONAL
    PQ-19. The owner key''s own notice is a filed card, and the claim that fails under EIP-8151 alone is this address''s
    sender-gas-limits row. Refuter agreed; no correction by the reader.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover/ecrecover and requires owner (ERC20PermitUpgradeable.sol:66-71); approve sets the caller's allowance unsigned (ERC20Upgradeable.sol:155-158)"
  claims: "094a333be408ff3b5e673b38d7bbdd3a53c43d664cda2b8d4a5312bcede37e27"
related: []
---

## What happens

The Hypersnap (SNAP) token lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. About 52.8 million SNAP are in circulation.

## Evidence

- [permit](https://etherscan.io/address/0xe9a747d64790d3ed0b647455b2f7503636f5e98a#code) recovers the signer with ECDSA and requires it to equal the holder; approve takes no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for HypersnapBridge at 0xe9a747d64790d3ed0b647455b2f7503636f5e98a, an OpenZeppelin 5 ERC20PermitUpgradeable token (SNAP, 6 decimals). permit (ERC20PermitUpgradeable.sol, lines 62-71) hashes the EIP-712 permit, recovers the signer with ECDSA.recover (ECDSA.sol line 142, the ecrecover precompile) and requires it to equal owner, then sets the allowance. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner. approve (ERC20Upgradeable.sol, lines 155-158) sets the caller's allowance with no signature, so the same act stays open by a direct call. permit is not gated by the bridge's pause. At block 26,438,999 totalSupply is 52,809,316.037667 SNAP.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit calls ECDSA.recover only (lines 62-71), with no code check or isValidSignature call.
- Ruled out: the bridge's own owner key (claim, rotateOwner, proposeUpgrade, pause, recoverERC20 recover the stored ownerAddress): a different root issue, already filed as its own card (hypersnapbridge-49b5a631-rotate-signer-before-migrating).
- Ruled out: breaks by itself: the replay of 0xa95b8a47a7958c17ea37074ee77f3c569c2dbbb4366d5bf35f8541ade8a5f239 (claim, selector 0x17ca7810) fails under EIP-8151 alone at about 96,000 gas, which points to the sender's gas limit; that is the separate sender-gas-limits row for this address and is not folded in here.
- Ruled out: the replay of 0xb3310e479b64101db5bd13b1d26c51e6bc3ed84ac162be3590ac923964fce821 (root selector 0x13d79a0b, a settlement) is not cited: it bundles other signed steps, so a revert with code at the signer does not show this contract's check is what fails.
- Ruled out: a closed path: the token has a supply and permit has no pause or other guard besides the deadline and nonce.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
