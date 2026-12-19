---
id: ross-0bdad302-signed-shortcut-lost
format: 2
title: 'Ross token, zero supply: permit refuses holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: No supply today; permit stops only for holders whose accounts take real code, and approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bdad302d29bfff8db83c12a23b0546b75970157'
  name: Ross
  code: verified
  code_url: https://etherscan.io/address/0x0bdad302d29bfff8db83c12a23b0546b75970157#code
  copies: 2
  family: acc2caeb4d922382424db9db64d97726
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before minting, know that permit refuses holders whose accounts take real code; they must call approve themselves.
evidence_level: executed
checks:
- id: name
  call: '0x0bdad302d29bfff8db83c12a23b0546b75970157'
  fn: name()(string)
  is: Ross
  says: the token names itself Ross
  for:
  - what
- id: src-recover
  source: '0x0bdad302d29bfff8db83c12a23b0546b75970157'
  file: erc20.sol
  line: 141
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: src-require
  source: '0x0bdad302d29bfff8db83c12a23b0546b75970157'
  file: erc20.sol
  line: 143
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit requires a non-zero recovery equal to the owner
  for:
  - evidence-1
  - what
- id: src-approve
  source: '0x0bdad302d29bfff8db83c12a23b0546b75970157'
  file: erc20.sol
  lines:
  - 71
  - 72
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - what
- id: src-mint
  source: '0x0bdad302d29bfff8db83c12a23b0546b75970157'
  file: erc20.sol
  lines:
  - 207
  - 218
  has: require(msg.sender == ross, "NOT_ROSS");
  says: mint is open only to the ross account
  for:
  - evidence-2
  - what
- id: supply
  call: '0x0bdad302d29bfff8db83c12a23b0546b75970157'
  fn: totalSupply()(uint256)
  is: 0
  says: no Ross tokens exist
  for:
  - evidence-2
  - justification
  - what
- id: ross
  call: '0x0bdad302d29bfff8db83c12a23b0546b75970157'
  fn: ross()(address)
  is: '0x1c0aa8ccd568d90d61659f060d1bfb1e6f855a20'
  says: the ross account is 0x1c0a…5a20
  for:
  - action
  - evidence-2
  - what
- id: ross-code
  code: '0x1c0aa8ccd568d90d61659f060d1bfb1e6f855a20'
  is: delegation
  target: '0x612373d7003d694220f7800eeaf8e3924c0951d3'
  says: the ross account holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
- id: ross-nonce
  nonce: '0x1c0aa8ccd568d90d61659f060d1bfb1e6f855a20'
  is: 13744
  says: the ross account has sent 13,744 transactions
  for:
  - notes
- id: mint-ross
  call: '0x0bdad302d29bfff8db83c12a23b0546b75970157'
  fn: mint(address,uint256)()
  args:
  - '0x2c7536e3605d9c16a7a3d7b1898e529396a65c23'
  - 1
  from: '0x1c0aa8ccd568d90d61659f060d1bfb1e6f855a20'
  is: 0x
  says: a mint from the ross account succeeds at this block
  for:
  - action
  - evidence-2
  - what
- id: mint-other
  call: '0x0bdad302d29bfff8db83c12a23b0546b75970157'
  fn: mint(address,uint256)()
  args:
  - '0x2c7536e3605d9c16a7a3d7b1898e529396a65c23'
  - 1
  from: '0x2c7536e3605d9c16a7a3d7b1898e529396a65c23'
  reverts_with: NOT_ROSS
  says: a mint from another account reverts NOT_ROSS
  for:
  - evidence-2
  - what
- id: permit-ok
  call: '0x0bdad302d29bfff8db83c12a23b0546b75970157'
  data: '0xd505accf0000000000000000000000002c7536e3605d9c16a7a3d7b1898e529396a65c2300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cb4b43fddf729dd84d4bc6b63358259f6a027ba5d718501979c76cd7aa123176552c03dda2dd7505a1b8d99ce64e63b8d12da4278ecb4277cc452916387c40ff2'
  is: 0x
  says: 'a permit signed by a fresh ECDSA key for its own address succeeds: the permit path is open'
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0x0bdad302d29bfff8db83c12a23b0546b75970157'
  data: '0xd505accf0000000000000000000000002c7536e3605d9c16a7a3d7b1898e529396a65c2300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000002ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cb4b43fddf729dd84d4bc6b63358259f6a027ba5d718501979c76cd7aa123176552c03dda2dd7505a1b8d99ce64e63b8d12da4278ecb4277cc452916387c40ff2'
  reverts_with: INVALID_SIGNER
  says: the same signature over another amount recovers another address and reverts INVALID_SIGNER
  for:
  - evidence-1
- id: permit-zero
  call: '0x0bdad302d29bfff8db83c12a23b0546b75970157'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001eb4b43fddf729dd84d4bc6b63358259f6a027ba5d718501979c76cd7aa123176552c03dda2dd7505a1b8d99ce64e63b8d12da4278ecb4277cc452916387c40ff2'
  reverts_with: INVALID_SIGNER
  says: a signature that recovers zero reverts INVALID_SIGNER even for owner zero
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-1271
  call: '0x0bdad302d29bfff8db83c12a23b0546b75970157'
  data: '0xd505accf0000000000000000000000002c7536e3605d9c16a7a3d7b1898e529396a65c2300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000002ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cb4b43fddf729dd84d4bc6b63358259f6a027ba5d718501979c76cd7aa123176552c03dda2dd7505a1b8d99ce64e63b8d12da4278ecb4277cc452916387c40ff2'
  override:
    '0x2c7536e3605d9c16a7a3d7b1898e529396a65c23':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: INVALID_SIGNER
  says: with code at the owner that answers ERC-1271's magic value to anything, a wrong signature still reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x0bdad302d29bfff8db83c12a23b0546b75970157'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: approve
  call: '0x0bdad302d29bfff8db83c12a23b0546b75970157'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x2c7536e3605d9c16a7a3d7b1898e529396a65c23'
  is: true
  says: approve from the holder's own account succeeds without a signature
  for:
  - action
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0bdad302d29bfff8db83c12a23b0546b75970157'
  is: 0
  says: the token contract holds no ETH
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
- who: r-0bdad302, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ross (0x0bdad302) is a Solmate ERC20 with permit. permit calls ecrecover and reverts INVALID_SIGNER
    unless the result is non-zero and equals the owner. It never asks ERC-1271, so a zero recovery under EIP-8151
    reverts. approve still sets the same allowance with no signature. At block 26438999 totalSupply is 0 and the
    contract holds no ETH. mint is onlyRoss. ross() is 0x1c0a…5a20, an account with an EIP-7702 delegation and nonce
    13744, and a simulated mint from it succeeds, so the token is dormant and can restart. ross can hand the role
    over with newRoss. Rating: INFORMATIONAL migration notice, PQ-19 signed-shortcut-lost, whose null. Not upgradeable.
    The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit and approve code plus pinned checks establish PQ-19: permit is open, zero recovery fails, direct approval survives, supply is zero and mint remains available; no duplicate exists."
  claims: "c79c8511d47093248a528c21200cdb1e1dc9a2be407f321831146810f8f60849"
related: []
---

## What happens

Ross is a token whose holders approve a spender by ECDSA permit or by approve; permit asks no ERC-1271. It has no supply; its ross account can mint at any time. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x0bdad302d29bfff8db83c12a23b0546b75970157#code) reverts INVALID_SIGNER unless the recovered address is non-zero and equals the owner; it asks no ERC-1271.
- [mint](https://etherscan.io/address/0x0bdad302d29bfff8db83c12a23b0546b75970157#code) is open only to the stored ross account 0x1c0a…5a20, which has an EIP-7702 delegation; totalSupply is zero.

## Reviewer notes

### Mechanism

permit(owner, spender, value, deadline, v, r, s) requires the deadline not passed, builds the EIP-712 digest from DOMAIN_SEPARATOR, the permit typehash and the owner's nonce (incremented), calls ecrecover, and requires the result to be non-zero and equal to owner, else it reverts INVALID_SIGNER; then it sets allowance[owner][spender]. A zero recovery, which EIP-8151 returns for an owner whose account has real code, therefore reverts. No isValidSignature call is on the path. approve(spender, amount) sets the same allowance for msg.sender with no signature. mint is gated by onlyRoss (msg.sender == ross); newRoss lets ross hand the role to another address. State at block 26,438,999: totalSupply is 0, ross is 0x1c0aa8ccd568d90d61659f060d1bfb1e6f855a20, an account with an EIP-7702 delegation to 0x612373d7003d694220f7800eeaf8e3924c0951d3 and nonce 13,744, and a mint from it succeeds in a simulation. The contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the code holds no isValidSignature selector, and a simulation with code at the owner that answers the magic value to anything still reverts INVALID_SIGNER.
- Ruled out: a zero recovery accepted as owner zero: a permit for owner zero with an invalid v reverts INVALID_SIGNER.
- Ruled out: a path closed for good: supply is zero, but the ross account can mint, and a mint from it succeeds in a simulation at this block.
- Ruled out: a rated issue: the code makes a plain ecrecover call with all gas, and permit's success sets an allowance that the holder can also set by approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
