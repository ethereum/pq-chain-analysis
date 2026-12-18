---
id: usepools-main-v1-5-23c97d47-rotate-signer-before-migrating
format: 2
title: NFT pools stop if their oracle's account moves to real code before rotation
status: confirmed
severity: INFORMATIONAL
justification: Works until the oracle's account takes real code; the owner can approve a new oracle first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23c97d4791842e6cbe7ef62aae685aa48c52ff29'
  name: UsePools_main_V1_5
  code: verified
  code_url: https://etherscan.io/address/0x23c97d4791842e6cbe7ef62aae685aa48c52ff29#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9e8c3f4874de273f9ac9ddd278d4604d7652172f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve a new oracle key with setOracles before the current oracle's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x23c97d4791842e6cbe7ef62aae685aa48c52ff29'
  file: contracts/Signature.sol
  line: 37
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the oracle's signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x23c97d4791842e6cbe7ef62aae685aa48c52ff29'
  file: contracts/Validation.sol
  line: 288
  has: if (!oracles[signer]) revert INVALID_SIGNATURE();
  says: the recovered address must be an approved oracle
  for:
  - evidence-1
  - justification
  - what
- id: leave
  source: '0x23c97d4791842e6cbe7ef62aae685aa48c52ff29'
  file: contracts/UsePools_main.sol
  lines:
  - 172
  - 188
  has: _verifyOracleSignature(messageHash, oracleSignature);
  says: leavePool checks an oracle signature
  for:
  - what
- id: buy
  source: '0x23c97d4791842e6cbe7ef62aae685aa48c52ff29'
  file: contracts/UsePools_main.sol
  lines:
  - 274
  - 300
  has: _verifyOracleSignature(messageHash, oracleSignature);
  says: buyTargetPool checks an oracle signature
  for:
  - what
- id: rotate
  source: '0x23c97d4791842e6cbe7ef62aae685aa48c52ff29'
  file: contracts/UsePools_main.sol
  lines:
  - 632
  - 638
  has: function setOracles(address oracle, bool isApproved) public onlyOwner {
  says: the owner approves or removes oracles
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x23c97d4791842e6cbe7ef62aae685aa48c52ff29'
  fn: owner()(address)
  is: '0x9e8c3f4874de273f9ac9ddd278d4604d7652172f'
  says: the owner that can call setOracles
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  code: '0x9e8c3f4874de273f9ac9ddd278d4604d7652172f'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x9e8c3f4874de273f9ac9ddd278d4604d7652172f'
  is: 29
  says: the owner has sent 29 transactions
  for:
  - notes
- id: oracle
  call: '0x23c97d4791842e6cbe7ef62aae685aa48c52ff29'
  fn: getOracle(address)(bool)
  args:
  - '0xc91e0abbb83cf02cf6a3328564cc9b1f719dab36'
  is: true
  says: 0xc91e...ab36 is an approved oracle at the block
  for:
  - what
- id: oraclecode
  code: '0xc91e0abbb83cf02cf6a3328564cc9b1f719dab36'
  is: empty
  says: the oracle's account has no code today
  for:
  - what
- id: oldoracle
  call: '0x23c97d4791842e6cbe7ef62aae685aa48c52ff29'
  fn: getOracle(address)(bool)
  args:
  - '0x3f535800749772c48a34c5f9c9b0ab0df272916a'
  is: false
  says: the earlier oracle is no longer approved
  for:
  - notes
- id: settx
  tx: '0x2f4392463563373aa0f00ea87d67d9bc95b6ba254e333d9302fe13153f231234'
  to: '0x23c97d4791842e6cbe7ef62aae685aa48c52ff29'
  ok: true
  says: the owner's setOracles call that approved 0xc91e...ab36
  for:
  - evidence-2
  - what
- id: removetx
  tx: '0xdd0f6af423431c11a3c48380e22d2eba23874f506f4e9c6ac6d0315e0e2cc1bd'
  to: '0x23c97d4791842e6cbe7ef62aae685aa48c52ff29'
  ok: true
  says: the owner's setOracles call that removed the earlier oracle
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x23c97d4791842e6cbe7ef62aae685aa48c52ff29'
  is: 101000000000000
  says: the contract holds 0.000101 ETH
  for:
  - whose
- id: pool31
  call: '0x23c97d4791842e6cbe7ef62aae685aa48c52ff29'
  fn: userContributions(address,uint256)(uint256)
  args:
  - '0x4d6edb2f7ed44f45985fac1f60488d19055ca460'
  - 31
  is: 101000000000000
  says: that ETH is a member's contribution to open pool 31
  for:
  - whose
- id: accept
  source: '0x23c97d4791842e6cbe7ef62aae685aa48c52ff29'
  file: contracts/UsePools_main.sol
  lines:
  - 405
  - 418
  has: _verifyOracleSignature(messageHash, oracleSignature);
  says: acceptOffer checks an oracle signature
  for:
  - what
- id: reset
  source: '0x23c97d4791842e6cbe7ef62aae685aa48c52ff29'
  file: contracts/UsePools_main.sol
  lines:
  - 559
  - 569
  has: _verifyOracleSignature(messageHash, oracleSignature);
  says: resetPool checks an oracle signature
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
- who: r-23c97d47, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees; one approved oracle confirmed from the owner''s 29 transactions; a migration
    notice is INFORMATIONAL'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed entry points call _verifyOracleSignature (Validation.sol 288) gated by oracles[], written only by onlyOwner setOracles (UsePools_main.sol 632); c91e oracle approved and codeless; owner an EOA."
  claims: "ebca97369c08f4a4fbf7575710fe68dc9c8dc53a301a6d755cf5ced15cb4dd22"
related: []
---

## What happens

To buy an NFT for a pool, accept an offer, reset a pool or leave one, this contract requires an ECDSA signature from an approved oracle. One oracle is approved, and the owner can replace it. If that oracle's account moves to real code first, these actions stop; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x23c97d4791842e6cbe7ef62aae685aa48c52ff29#code) recovers the signer with ecrecover and rejects it unless it is an approved oracle.
- The [owner](https://etherscan.io/address/0x9e8c3f4874de273f9ac9ddd278d4604d7652172f) approves oracles with setOracles, as in [this rotation](https://etherscan.io/tx/0x2f4392463563373aa0f00ea87d67d9bc95b6ba254e333d9302fe13153f231234).

## Reviewer notes

### Mechanism

Every signed entry point (leavePool, allowOffer, buyTargetPool, setTargetBought, acceptOffer, listOpenSea, forcePoolIsSolded, cancelOrder, resetPool, setNewCollection) calls _verifyOracleSignature (Validation.sol 284-295): it hashes the message with the eth_sign prefix, recovers the signer with ecrecover (Signature.sol 37), reverts unless oracles[signer] is true (line 288), then marks the hash used. setOracles (UsePools_main.sol 632-638, onlyOwner) writes the oracles mapping; nothing else writes it. Leaving an active pool (leavePool) needs an oracle signature, so ETH contributed to an open pool leaves only with one; at the block the address holds 0.000101 ETH, the contribution of the one member of pool 31.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size path for an oracle with code: _verifyOracleSignature has none (Validation.sol 284-295).
- Ruled out: A closed path: the old oracle 0x3f53...916a, which signed setTargetBought for pool 33 in tx 0x029089b3... (block 23,138,312), was removed in tx 0xdd0f6af4... (block 24,919,977), but 0xc91e...ab36 was approved 21 blocks earlier (tx 0x2f439246...) and is approved at the block. The owner's 29 transactions were enumerated by nonce bisection; only nonces 4, 24 and 25 called this address, all setOracles.
- Ruled out: The owner 0x9e8c...172f deployed the contract (nonce 2) and is an EOA with no code and nonce 29 at the block, so it can still call setOracles; the oracle 0xc91e...ab36 has no code and has never sent a transaction (presumed live).
- Ruled out: No copies of this code in copies_at_block.tsv.gz or runs.tsv.gz; the escrow clones it deploys answer ERC-1271 by asking this contract's getOracle, so they depend on the same oracle; they are their own addresses and are not judged here.
- Ruled out: Nothing fails under EIP-8151 with nobody migrating: no fixed gas is given to the recovery (Solidity ecrecover forwards all gas).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
