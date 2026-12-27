---
id: coretreasuryv4-348ed389-rotate-signer-before-migrating
format: 2
title: Treasury owner must hand over ownership before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the owner account takes real code; the owner can first move ownership to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x348ed38969318139a25ed37f0130b50ad853636a'
  name: CoreTreasuryV4
  code: verified
  code_url: https://etherscan.io/address/0x348ed38969318139a25ed37f0130b50ad853636a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x64f84bf05a7b0c75b3d015a411a7b46b670c1d9f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner account to real code.
evidence_level: source
checks:
- id: sess
  source: '0x348ed38969318139a25ed37f0130b50ad853636a'
  file: contracts/core-treasury/CoreTreasuryV4.sol
  lines:
  - 752
  - 753
  has: 'require(signer == owner(), "CoreTreasuryV4: invalid session key signature");'
  says: the session signature is recovered with ECDSA and must come from the owner
  for:
  - evidence-1
  - justification
  - what
- id: path
  source: '0x348ed38969318139a25ed37f0130b50ad853636a'
  file: contracts/core-treasury/CoreTreasuryV4.sol
  line: 339
  has: _validateSessionKey(nonce, expiration, sessionKeySig);
  says: withdrawForStrategy always checks the session signature
  for:
  - evidence-1
  - what
- id: asset
  call: '0x348ed38969318139a25ed37f0130b50ad853636a'
  fn: primaryAsset()(address)
  args: []
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the asset the treasury moves is USDT
  for:
  - what
- id: rotate
  source: '0x348ed38969318139a25ed37f0130b50ad853636a'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 69
  - 71
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to a new key by a direct call
  for:
  - action
  - justification
- id: owner
  call: '0x348ed38969318139a25ed37f0130b50ad853636a'
  fn: owner()(address)
  args: []
  is: '0x64f84bf05a7b0c75b3d015a411a7b46b670c1d9f'
  says: the owner whose signature is checked
  for:
  - action
  - justification
- id: ownercode
  code: '0x64f84bf05a7b0c75b3d015a411a7b46b670c1d9f'
  is: empty
  says: the owner account has no code at the block
  for:
  - justification
- id: ownernonce
  nonce: '0x64f84bf05a7b0c75b3d015a411a7b46b670c1d9f'
  min: 229
  says: the owner key has sent transactions and is live
  for:
  - justification
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x348ed38969318139a25ed37f0130b50ad853636a'
  is: '0'
  says: the treasury holds no USDT
  for:
  - what
- id: botnonce
  call: '0x348ed38969318139a25ed37f0130b50ad853636a'
  fn: sessionKeyNonces(address)(uint256)
  args:
  - '0xcb46adfc31e38bda36ff0da5dce2087843110183'
  is: '0'
  says: the authorized bot has not used a session signature
  for:
  - what
- id: bot
  call: '0x348ed38969318139a25ed37f0130b50ad853636a'
  fn: authorizedBot()(address)
  args: []
  is: '0xcb46adfc31e38bda36ff0da5dce2087843110183'
  says: the authorized bot
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-348ed389, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CoreTreasuryV4. The bot withdraws for a strategy only with a session signature that recovers to owner(),
    a key without code that can hand over ownership first. PQ-17, INFORMATIONAL. The refuter agrees. Refiled unchanged:
    the gate could not read its source before, which only Etherscan has.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: session signature must recover to owner(), checked by source; transferOwnership moves it to a new key first; no code at the owner, holds 0 USDT at the block."
  claims: "2aa877b32a6f2b97000c1d4ab2d52b97adcebfad6acf6d9b93647a95c754cbf9"
related: []
---

## What happens

This treasury lets its bot withdraw USDT for a strategy only with a session signature from the owner key, checked with ECDSA. If the owner account takes real code, strategy withdrawals stop; an EIP-7702 delegation keeps working. It holds no USDT, and its bot has not used a session signature yet.

## Evidence

- [_validateSessionKey](https://etherscan.io/address/0x348ed38969318139a25ed37f0130b50ad853636a#code) recovers the signature with ECDSA and requires it to be the owner's.

## Reviewer notes

### Mechanism

withdrawForStrategy (lines 322-392) is open to the authorized bot only and calls _validateSessionKey (line 339), which recovers an EIP-712 signature with ECDSA.recover and requires the signer to equal owner() (lines 752-753); _validateCooldownBypass does the same (lines 775-776). The owner is an Ownable owner, an account without code at the block, and transferOwnership (Ownable.sol, lines 69-72) lets it hand ownership to another key by a direct call. returnProfit and reportLoss need no signature; the five hard-coded multisig addresses act by msg.sender, not by signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: the source has no isValidSignature call; the check compares the recovered address only (lines 752-753).
- Ruled out: a direct path for strategy withdrawals without the owner's signature: withdrawForStrategy always calls _validateSessionKey (line 339). The multisig MIGRATION request (lines 671-678) moves the USDT balance out with 5 of 5 approvals by msg.sender, without signatures, so funds are not locked.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover forwards all gas to the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
