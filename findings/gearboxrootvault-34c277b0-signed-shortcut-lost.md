---
id: gearboxrootvault-34c277b0-signed-shortcut-lost
format: 2
title: Mellow LP token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only the gasless approval is lost; holders still approve by a direct call and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34c277b0c690936168cf436b904b2242a11e7eea'
  name: GearboxRootVault
  project: mellow
  code: verified
  code_url: https://etherscan.io/address/0x8f22602d6db68b576784a560b42eff9b32bfd16e#code
  proxy_of: '0x8f22602d6db68b576784a560b42eff9b32bfd16e'
  copies: 7
  family: 78ac9704cfa09a16926119e909aa64cd
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to use approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8f22602d6db68b576784a560b42eff9b32bfd16e'
  file: src/utils/ERC20Token.sol
  line: 94
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: owner-eq
  source: '0x8f22602d6db68b576784a560b42eff9b32bfd16e'
  file: src/utils/ERC20Token.sol
  line: 95
  has: recoveredAddress != address(0) && recoveredAddress == owner
  says: the recovered address must equal the named owner, with no other branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x8f22602d6db68b576784a560b42eff9b32bfd16e'
  file: src/utils/ERC20Token.sol
  lines:
  - 34
  - 35
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: closed
  call: '0x34c277b0c690936168cf436b904b2242a11e7eea'
  fn: isClosed()(bool)
  is: true
  says: the vault is shut down at the block
  for:
  - what
- id: supply
  call: '0x34c277b0c690936168cf436b904b2242a11e7eea'
  fn: totalSupply()(uint256)
  is: 10000000000000000
  says: the LP supply is 1e16
  for:
  - what
- id: zerobal
  call: '0x34c277b0c690936168cf436b904b2242a11e7eea'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 10000000000000000
  says: the whole LP supply sits at address(0), so no user holds LP tokens
  for:
  - what
- id: mint0
  source: '0x8f22602d6db68b576784a560b42eff9b32bfd16e'
  file: src/vaults/GearboxRootVault.sol
  line: 180
  has: _mint(address(0), lpAmount);
  says: the first deposit mints its LP tokens to address(0)
  for:
  - what
- id: reopen
  source: '0x8f22602d6db68b576784a560b42eff9b32bfd16e'
  file: src/vaults/GearboxRootVault.sol
  lines:
  - 326
  - 329
  has: isClosed = false;
  says: reopen clears the closed flag
  for:
  - what
- id: whoreopen
  source: '0x8f22602d6db68b576784a560b42eff9b32bfd16e'
  file: src/vaults/GearboxRootVault.sol
  lines:
  - 337
  - 341
  has: (internalParams.registry.ownerOf(nft_) == msg.sender)
  says: a protocol admin, the approved address or the vault NFT's owner may call reopen
  for:
  - what
- id: owner
  call: '0xfd23f971696576331fcf96f80a20b4d3b31ca5b2'
  fn: ownerOf(uint256)(address)
  args:
  - 252
  is: '0x1eb0d48bf31caf9dbe1ad2e35b3755fdf2898068'
  says: the vault NFT 252 is owned by this Safe
  for:
  - what
- id: safe
  call: '0x1eb0d48bf31caf9dbe1ad2e35b3755fdf2898068'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a live Safe with threshold 2
  for:
  - what
- id: permittx
  tx: '0x03aa9cf63c28d78764b7011bf0a881b768aa133e9c8d4edb5e0d696b3a20f444'
  to: '0x34c277b0c690936168cf436b904b2242a11e7eea'
  ok: true
  says: a holder called permit at this address and it succeeded
  for:
  - evidence-2
- id: mellow
  source: '0x8f22602d6db68b576784a560b42eff9b32bfd16e'
  file: src/vaults/GearboxRootVault.sol
  line: 109
  has: 'Mellow Lp Token '
  says: the verified source names the token a Mellow LP token
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-34c277b0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or delegateBySig with no ERC-1271 path, direct
    approve or delegate open; the refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "4516ed06916a30c0ac866d67cff2d2d53a99af459f138597e5b76ae98cfe4362"
related: []
---

## What happens

This Mellow vault's LP token takes an ECDSA permit from the holder; a direct approve sets the same allowance. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. It is dormant: the vault is closed, no user holds its LP token, and its owner Safe can reopen it.

## Evidence

- [permit](https://etherscan.io/address/0x8f22602d6db68b576784a560b42eff9b32bfd16e#code) recovers the signer with ecrecover and requires it to equal the owner; approve needs no signature.
- [A holder's permit](https://etherscan.io/tx/0x03aa9cf63c28d78764b7011bf0a881b768aa133e9c8d4edb5e0d696b3a20f444) used the signed path at this address.

## Reviewer notes

### Mechanism

The address is a minimal clone of GearboxRootVault (0x8f22...d16e), which inherits ERC20Token. ERC20Token.permit (lines 74-100) builds the EIP-712 digest, recovers it with ecrecover (line 94) and requires the result to equal the named owner (line 95) before setting the allowance. There is no ERC-1271 branch. approve (lines 34-38) sets the same allowance for msg.sender without a signature. The vault is shut down (isClosed true). Its LP supply is 1e16, all held by address(0): the first deposit mints to address(0) (line 180), so no user holds LP tokens at the block. reopen (lines 326-329) clears isClosed for a caller that is a protocol admin, the approved address or the owner of vault NFT 252 (lines 337-341); the NFT owner is a 2-of-3 Safe with nonce 147.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (lines 74-100); CommonLibrary.recoverSigner is never called (only one ecrecover in the compiled code per the scan).
- Ruled out: unused implementation: this address is an initialized clone with its own state (name Mellow Lp Token 252, totalSupply 1e16).
- Ruled out: path closed for good: reopen can still be called by the NFT owner Safe, the approved address or the protocol admin, so the path is dormant, not closed.
- Ruled out: a rated issue: the code forwards all gas to ecrecover, and no replay of this address fails under EIP-8151 alone (none listed).

### Questions

- Whose money: the root vault holds no USDC itself and no user holds its LP token at the block; value sits in subvault NFTs 250 and 251. Whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
