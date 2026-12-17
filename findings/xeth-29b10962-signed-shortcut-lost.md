---
id: xeth-29b10962-signed-shortcut-lost
format: 2
title: XETH permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A way of signing is lost for holders whose accounts take real code; approve by direct call remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29b109625ac15bc4577d0b70acb9e4e27f7c07e8'
  name: XETH
  code: verified
  code_url: https://etherscan.io/address/0x29b109625ac15bc4577d0b70acb9e4e27f7c07e8#code
  copies: 2
  family: a160fe87638b7c30747fc233fa5c78a2
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve by direct call, not permit, once their account takes real code.
evidence_level: source
checks:
- id: permit
  source: '0x29b109625ac15bc4577d0b70acb9e4e27f7c07e8'
  file: XETH.sol
  line: 2234
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer of the permit hash with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signercheck
  source: '0x29b109625ac15bc4577d0b70acb9e4e27f7c07e8'
  file: XETH.sol
  line: 2236
  has: signer != address(0) && signer == owner,
  says: permit requires the recovered address to equal the holder argument
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x29b109625ac15bc4577d0b70acb9e4e27f7c07e8'
  file: XETH.sol
  lines:
  - 2152
  - 2157
  has: _approve(msg.sender, guy, wad);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x29b109625ac15bc4577d0b70acb9e4e27f7c07e8'
  fn: name()(string)
  is: xlock.eth Wrapped Ether
  says: the token names itself xlock.eth Wrapped Ether
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x29b109625ac15bc4577d0b70acb9e4e27f7c07e8'
  is: 0
  says: the token holds no ETH at the block
  for:
  - what
- id: noproxy
  storage: '0x29b109625ac15bc4577d0b70acb9e4e27f7c07e8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: supply
  call: '0x29b109625ac15bc4577d0b70acb9e4e27f7c07e8'
  fn: totalSupply()(uint256)
  is: '10000000000033994702203040964933944'
  says: the recorded supply at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-29b109621, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: XETH: permit accepts only an ecrecover match to the holder (lines 2234-2238), no ERC-1271; direct
    approve sets the same allowance: PQ-19 INFORMATIONAL notice. Not a proxy, holds 0 ETH. Refuter agreed. No correction
    by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires a nonzero ecrecover result equal to owner, no ERC-1271 branch (XETH.sol:2234-2236); approve sets msg.sender's allowance (XETH.sol:2152-2157); 0 ETH read at the block"
  claims: "2c4df437cb061273073e9ab4c15a12d05a607581e868a912f39dc189bf49aba2"
related: []
---

## What happens

XETH, a wrapped ether token, lets a holder set a spender allowance by signed permit or by calling approve. Permit recovers the holder with ecrecover, which returns nothing once the holder's account takes real code (an EIP-7702 delegation still recovers). At the block it holds no ETH.

## Evidence

- [permit](https://etherscan.io/address/0x29b109625ac15bc4577d0b70acb9e4e27f7c07e8#code) recovers the signer with ecrecover and requires it to equal the holder argument.
- [approve](https://etherscan.io/address/0x29b109625ac15bc4577d0b70acb9e4e27f7c07e8#code) sets an allowance for the calling account with no signature.

## Reviewer notes

### Mechanism

XETH (xlock.eth Wrapped Ether) is a WETH-style token with permit, not a proxy and with no upgrade function. permit(owner, spender, value, deadline, v, r, s) checks the deadline, builds the EIP-712 domain from the name, version 1, chain id and this address, hashes the permit with nonces[owner]++, calls ecrecover and requires a nonzero result equal to the owner argument, then sets allowance[owner][spender]. There is no ERC-1271 branch, so once a holder's account takes real code permit reverts for it; an EIP-7702 delegation still recovers. approve(guy, wad) sets allowance[msg.sender][guy] with no signature, and transfer and withdraw act for msg.sender. At block 26,438,999 the address holds 0 ETH, totalSupply reads about 1e34 wei, and one account holds the default admin role.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for holders with real code: permit compares the recovered address with the owner argument and reverts otherwise; no isValidSignature call in the XETH contract.
- Ruled out: A second signed path: permit is the only function of XETH that takes v, r, s.
- Ruled out: Copies in use: the code-family tables list only this address for its code, and the EIP-1967 implementation slot here is empty.
- Ruled out: A failure without migration: permit works for accounts without real code; the dossier lists no replay that fails under EIP-8151 alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
