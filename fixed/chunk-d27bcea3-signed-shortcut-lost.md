---
id: chunk-d27bcea3-signed-shortcut-lost
format: 2
title: Chunk holders whose accounts take real code lose the signed permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its account to real code loses permit; approve still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd27bcea354ce2aad554ae64c8dbd950bdef0a9c4'
  name: Chunk
  code: verified
  code_url: https://etherscan.io/address/0xd27bcea354ce2aad554ae64c8dbd950bdef0a9c4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6b9defd1d1975e949c9e68acc9dc16bf13328e18'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders directly from the account, instead of signing a permit, once a holder's account takes real
  code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xd27bcea354ce2aad554ae64c8dbd950bdef0a9c4'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xd27bcea354ce2aad554ae64c8dbd950bdef0a9c4'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 60
  - 64
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered signer is the named holder, then sets that holder's allowance
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xd27bcea354ce2aad554ae64c8dbd950bdef0a9c4'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xd27bcea354ce2aad554ae64c8dbd950bdef0a9c4'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 99
  - 103
  has: _transfer(owner, to, value);
  says: balances belong to their holders, who move them themselves
  for:
  - whose
- id: supply
  call: '0xd27bcea354ce2aad554ae64c8dbd950bdef0a9c4'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000'
  says: the supply at the block is 1,000 CHUNK
  for:
  - what
- id: held
  call: '0xd27bcea354ce2aad554ae64c8dbd950bdef0a9c4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa3a7b6f88361f48403514059f1f16c8e78d60eec'
  is: '1000000000000000000000'
  says: one address holds the whole supply
  for:
  - what
  - whose
- id: holder-code
  code: '0xa3a7b6f88361f48403514059f1f16c8e78d60eec'
  is: contract
  bytes: 2092
  says: the address that holds the supply is a contract with real code
  for:
  - what
- id: mint
  source: '0xd27bcea354ce2aad554ae64c8dbd950bdef0a9c4'
  file: src/Chunk.sol
  lines:
  - 11
  - 13
  has: function mint(address to, uint256 amount) external onlyOwner {
  says: the owner can mint tokens to any address
  for:
  - what
- id: owner
  call: '0xd27bcea354ce2aad554ae64c8dbd950bdef0a9c4'
  fn: owner()(address)
  is: '0x6b9defd1d1975e949c9e68acc9dc16bf13328e18'
  says: the owner at the block
  for:
  - what
- id: owner-live
  nonce: '0x6b9defd1d1975e949c9e68acc9dc16bf13328e18'
  is: 17
  says: the owner is an account that has sent transactions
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
- who: r-d27bcea3, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Chunk, an ERC-20 token with an ECDSA-only permit. One contract holds the supply and a live owner
    can mint. PQ-19, INFORMATIONAL. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit takes only the holder's ECDSA signature, approve sets the same allowance directly, both cited: PQ-19, INFORMATIONAL. One contract holds the supply."
  claims: "609af6515203654a2a15c4c438cd6517b62dde2ee92b91565af198506e728394"
related: []
---

## What happens

Chunk is an ERC-20 token whose permit sets an allowance from the holder's ECDSA signature. A holder whose account takes real code loses permit; approve from the account still works, and an EIP-7702 delegation keeps permit. All 1,000 tokens sit in one contract, and the owner can still mint more.

## Evidence

- [permit](https://etherscan.io/address/0xd27bcea354ce2aad554ae64c8dbd950bdef0a9c4#code) recovers the holder's ECDSA signature and sets the allowance only when it matches the holder.
- [approve](https://etherscan.io/address/0xd27bcea354ce2aad554ae64c8dbd950bdef0a9c4#code) sets the same allowance for the calling account with no signature.

## Reviewer notes

### Mechanism

Chunk (src/Chunk.sol) is OpenZeppelin ERC20 + ERC20Permit + Ownable. permit (ERC20Permit.sol, lines 42-65) builds the EIP-712 hash with the owner's nonce, recovers the signer with ECDSA.recover (line 59), reverts unless it equals the named owner (line 60), then calls _approve(owner, spender, value) (line 64). There is no ERC-1271 branch. approve (ERC20.sol, lines 120-124) sets the same allowance for msg.sender with no signature, so the act stays open by a direct call. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. Under the amended text a vouch by the holder's own code restores permit too. State at block 26,438,999: totalSupply is 1,000 CHUNK, all held by 0xa3a7b6f88361f48403514059f1f16c8e78d60eec, an address with 2,092 bytes of real code; the owner 0x6b9defd1d1975e949c9e68acc9dc16bf13328e18 holds none, has no code and nonce 17, and its permit nonce is 0. The owner can mint to any address (Chunk.sol line 11), so new holders can appear.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit.sol lines 42-65), and approve covers the same act directly.
- Ruled out: a fixed gas amount: ECDSA.recover calls the ecrecover builtin, which forwards the available gas, so nothing breaks with nobody migrating.
- Ruled out: a closed path: the only holder at the block is a contract that cannot sign a permit today either, but the owner is a live account without code and can mint to new holders, so the path stays open.
- Ruled out: a rechecked signature: an allowance set by permit is spent at once and no signature is checked again later on chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
