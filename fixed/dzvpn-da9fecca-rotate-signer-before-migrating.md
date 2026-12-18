---
id: dzvpn-da9fecca-rotate-signer-before-migrating
format: 2
title: DZVPN reward claims stop if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims break only if the owner moves its account to real code; it can hand ownership to another key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda9feccac80f76cd355060722eedcdf3d94abd64'
  name: DZVPN
  code: verified
  code_url: https://etherscan.io/address/0xda9feccac80f76cd355060722eedcdf3d94abd64#code
  copies: 1
  upgradeable: 'no'
  admin: '0x58c05803d25e7b86732dc0b15904a40ba1e743f1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a key that keeps signing, with the reward tokens, before moving the owner account
  to real code.
evidence_level: source
checks:
- id: verify
  source: '0xda9feccac80f76cd355060722eedcdf3d94abd64'
  file: DZVPN.sol
  lines:
  - 3238
  - 3242
  has: return ECDSA.recover(ethSignedMessage, signature) == owner();
  says: a claim's signature is recovered with ECDSA and must equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xda9feccac80f76cd355060722eedcdf3d94abd64'
  file: DZVPN.sol
  line: 996
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with no ERC-1271 fallback
  for:
  - what
- id: reward
  source: '0xda9feccac80f76cd355060722eedcdf3d94abd64'
  file: DZVPN.sol
  lines:
  - 3244
  - 3249
  has: _transfer(owner(), msg.sender, amount);
  says: claimReward pays tokens from the owner's balance to the caller after verifySignature
  for:
  - what
- id: reserve
  source: '0xda9feccac80f76cd355060722eedcdf3d94abd64'
  file: DZVPN.sol
  line: 3247
  has: require(balanceOf(owner()) >= amount, "Not enough tokens in the reserve");
  says: the reward reserve is the current owner's token balance
  for:
  - action
- id: eth
  source: '0xda9feccac80f76cd355060722eedcdf3d94abd64'
  file: DZVPN.sol
  lines:
  - 3251
  - 3256
  has: payable(msg.sender).transfer(amount);
  says: claimETH pays ETH from the contract to the caller after verifySignature
  for:
  - what
- id: rotate
  source: '0xda9feccac80f76cd355060722eedcdf3d94abd64'
  file: DZVPN.sol
  lines:
  - 749
  - 754
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and with it the signing role, to another address
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xda9feccac80f76cd355060722eedcdf3d94abd64'
  fn: owner()(address)
  is: '0x58c05803d25e7b86732dc0b15904a40ba1e743f1'
  says: the owner, the only signer, at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x58c05803d25e7b86732dc0b15904a40ba1e743f1'
  is: empty
  says: the owner account has no code at the block, so it signs today
  for:
  - evidence-2
  - justification
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xda9feccac80f76cd355060722eedcdf3d94abd64'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - what
- id: supply
  call: '0xda9feccac80f76cd355060722eedcdf3d94abd64'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token supply at the block
  for:
  - what
- id: owner-bal
  call: '0xda9feccac80f76cd355060722eedcdf3d94abd64'
  fn: balanceOf(address)(uint256)
  args:
  - '0x58c05803d25e7b86732dc0b15904a40ba1e743f1'
  is: '1000000000000000000000000000'
  says: the owner holds the whole supply at the block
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
- who: r-da9fecca, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DZVPN token: claimReward and claimETH pay only on an ECDSA signature recovered to owner(), no
    ERC-1271 path, no fixed gas. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if the owner''s
    account takes real code, and the owner, a live account without code, can hand the role over with transferOwnership
    first. Rewards come from the owner''s balance, which is the whole supply; the contract holds no ETH. The refuter
    agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature (DZVPN.sol:3238-3242) compares ECDSA.recover with owner(), no ERC-1271 path; transferOwnership (749-754) rotates it; owner EOA, 0 ETH, owner holds supply on node"
  claims: "1f63c3035880279969a1c678dffc17545af729c3b47a6aaa1e4b357bfaef67e9"
related: []
---

## What happens

DZVPN pays token and ETH rewards to users who show an ECDSA signature from its owner. If the owner account takes real code, both claims fail; an EIP-7702 delegation keeps working. At the block the contract holds no ETH and the owner holds the whole token supply.

## Evidence

- [verifySignature](https://etherscan.io/address/0xda9feccac80f76cd355060722eedcdf3d94abd64#code) accepts a claim only when the recovered signer equals owner().
- [transferOwnership](https://etherscan.io/address/0xda9feccac80f76cd355060722eedcdf3d94abd64#code) lets the owner, an account without code at the block, hand the signing role to another address.

## Reviewer notes

### Mechanism

claimReward and claimETH (lines 3244-3256) call verifySignature (lines 3238-3242), which hashes (user, amount) as an Ethereum signed message, recovers the signer with OpenZeppelin ECDSA (ecrecover at line 996) and compares it with owner(). claimReward then moves tokens from owner()'s own balance to the caller (lines 3247-3248); claimETH sends ETH from the contract with a 2,300-gas transfer (line 3255). The owner is the only signer and is replaced by transferOwnership (lines 749-754, onlyOwner). The owner at the block is 0x58c05803d25e7b86732dc0b15904a40ba1e743f1, an account without code and with 49 transactions sent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an owner with code: verifySignature has none (lines 3238-3242).
- Ruled out: a rated voucher finding: the owner can already take back what a signed claim relies on without migrating, since claimReward pays from the owner's own balance, which the owner can move away, and the owner can sign a claimETH to itself.
- Ruled out: a direct path: the owner can still send reward tokens with an ERC-20 transfer, but ETH held by the contract leaves only through claimETH; the contract holds no ETH at the block.
- Ruled out: a lock after an unprepared migration: transferOwnership needs no signature, so an owner account with real code that can make calls can still hand ownership to a signing key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
