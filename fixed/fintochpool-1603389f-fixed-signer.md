---
id: fintochpool-1603389f-fixed-signer
format: 2
title: Fintoch pool owners cannot be replaced if one moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner's account takes real code; the owner list is fixed at deployment.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1603389febe71629b5e51dc1b1f983c9b7bd37e1'
  name: FintochPool
  code: verified
  code_url: https://etherscan.io/address/0x1603389febe71629b5e51dc1b1f983c9b7bd37e1#code
  copies: 38
  family: c53c105b473a63e99da0bb20b3ae528c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Move the pool's funds out with spend and spendERC20 before any owner moves its account to real code; owners
  cannot be replaced.
evidence_level: source
checks:
- id: recover
  source: '0x1603389febe71629b5e51dc1b1f983c9b7bd37e1'
  file: protocol/pool/FintochPool.sol
  line: 281
  has: addrs[i] = ecrecover(message, vs[i] + 27, rs[i], ss[i]);
  says: each owner signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: distinct
  source: '0x1603389febe71629b5e51dc1b1f983c9b7bd37e1'
  file: protocol/pool/FintochPool.sol
  lines:
  - 302
  - 309
  has: if (!isOwner[addrs[i]]) {
  says: every recovered address must be a listed owner
  for:
  - evidence-1
  - what
- id: spend
  source: '0x1603389febe71629b5e51dc1b1f983c9b7bd37e1'
  file: protocol/pool/FintochPool.sol
  lines:
  - 179
  - 184
  has: require(_validSignature(address(0x0), destination, value, vs, rs, ss), "invalid signatures");
  says: spend pays ETH out only with the owners' signatures
  for:
  - action
  - what
- id: fixed
  source: '0x1603389febe71629b5e51dc1b1f983c9b7bd37e1'
  file: protocol/pool/FintochPool.sol
  lines:
  - 82
  - 90
  has: owners = _owners;
  says: the owners are set in the constructor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: renounce
  source: '0x1603389febe71629b5e51dc1b1f983c9b7bd37e1'
  file: protocol/pool/FintochPool.sol
  lines:
  - 100
  - 114
  has: delete owners;
  says: renounceOwnership only removes every owner
  for:
  - evidence-2
- id: owners
  call: '0x1603389febe71629b5e51dc1b1f983c9b7bd37e1'
  fn: getOwners()(address[])
  is:
  - '0x33ddf980d958de76399396413d53abd8da27839e'
  - '0xd4d48a5637cc8dc428b1645114da35110456e2f9'
  - '0x3513990dcacf4ada5abf3a64e56231b6bd7b1282'
  says: three owners are set
  for:
  - justification
  - what
- id: required
  call: '0x1603389febe71629b5e51dc1b1f983c9b7bd37e1'
  fn: getRequired()(uint256)
  is: '2'
  says: two signatures are needed
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1603389febe71629b5e51dc1b1f983c9b7bd37e1'
  is: '0'
  says: the pool holds no ETH
  for:
  - what
- id: matic
  call: '0x7d1afa7b718fb893db30a3abc0cfc608aacfebb0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1603389febe71629b5e51dc1b1f983c9b7bd37e1'
  is: '0'
  says: the pool holds none of its source token
  for:
  - what
- id: supply
  call: '0x1603389febe71629b5e51dc1b1f983c9b7bd37e1'
  fn: totalSupply()(uint256)
  is: '0'
  says: no pool tokens are outstanding
  for:
  - what
- id: spend-erc20
  source: '0x1603389febe71629b5e51dc1b1f983c9b7bd37e1'
  file: protocol/pool/FintochPool.sol
  lines:
  - 195
  - 199
  has: require(_validSignature(erc20contract, destination, value, vs, rs, ss), "invalid signatures");
  says: spendERC20 moves tokens only with the owners' signatures
  for:
  - action
  - what
- id: redemption
  source: '0x1603389febe71629b5e51dc1b1f983c9b7bd37e1'
  file: protocol/pool/FintochPool.sol
  lines:
  - 210
  - 214
  has: _burn(msg.sender, value);
  says: redemption pays a pool-token holder against its own tokens, with no owner signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-1603389f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: redemption pays ETH/MATIC to pool-token holders without owner signatures; say owner-signed
    spends need two of three owners; action: the pool''s token (MATIC) leaves via spendERC20, not spend; name both
    (the card was edited after this answer)'
- who: reader-20, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: FintochPool: owner spends of ETH and tokens need 2 of 3 ECDSA owners fixed in the constructor (only
    renounceOwnership changes them, by removing all), so the owners cannot be rotated: moved from rotate-signer-before-migrating
    to fixed-signer, INFORMATIONAL PQ-17. The refuter''s two objections are corrected: What happens now says token
    holders redeem without the owners (redemption, lines 210-214), and the action names spendERC20 beside spend
    (lines 195-199). Holds nothing; no pool tokens issued.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: spend/spendERC20 need 2 of 3 owners via ecrecover (FintochPool.sol:281,302); owners set only in constructor (82-90), renounceOwnership only clears them"
  claims: "e67cb8b5d5942cf5c4c4011d5a125662356c4107b30df4c82b1df4f52bf2ef0f"
related: []
---

## What happens

Fintoch's pool spends its ETH and tokens only with two of its three owners' ECDSA signatures; token holders redeem without them. An owner whose account takes real code stops counting, and no function replaces an owner. It holds nothing and has issued no pool tokens.

## Evidence

- [_validMsgSignature](https://etherscan.io/address/0x1603389febe71629b5e51dc1b1f983c9b7bd37e1#code) recovers each signature with ecrecover and accepts only distinct listed owners.
- [The constructor](https://etherscan.io/address/0x1603389febe71629b5e51dc1b1f983c9b7bd37e1#code) sets the owners and the count of signatures needed; only renounceOwnership changes them, by removing all.

## Reviewer notes

### Mechanism

spend, spendERC20 and setAllowInternalCall (FintochPool.sol 167-204) call _validSignature, which hashes the request with spendNonce and calls _validMsgSignature (268-285): ecrecover per signature, at least `required` signatures, and _distinctOwners (302-318) requires each recovered address to be in isOwner. owners and isOwner are set only in the constructor (82-90); required is immutable. renounceOwnership (100-114), signed by the owners, deletes every owner. At the block: three owners, required 2, spendNonce 0, no ETH, no MATIC (SRC_TOKEN), totalSupply 0. redemption and mint need no owner signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 38 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: _validMsgSignature has none (268-285).
- Ruled out: a setter to replace owners: none; only renounceOwnership, which removes all (100-114).
- Ruled out: owner keys already with code: the three owners have no code and nonce 0 at the block.
- Ruled out: row filed as rotate-signer-before-migrating: the owner list cannot be rotated, so the root issue is fixed-signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
