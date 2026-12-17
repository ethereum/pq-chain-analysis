---
id: motoswappair-302c53b6-signed-shortcut-lost
format: 2
title: Permit recovers its signer with ecrecover; approve is declared
status: candidate
severity: INFORMATIONAL
justification: Permit sets an allowance from an ecrecover-recovered owner; approve sets it for the caller.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x302c53b6176f750e5547d775645dc8778524fcc1'
  name: MotoSwapPair
  code: verified
  code_url: https://etherscan.io/address/0xbe2c2c9c269a68812e17968569287b45dc9ce60d#code
  proxy_of: '0xbe2c2c9c269a68812e17968569287b45dc9ce60d'
  copies: 22
  family: '0x14044459af17bc4f0f5aa2f658cb692add77d1302c29fe2aebab005eea9d1162'
  upgradeable: 'yes'
  admin: '0x81c9cbc47d700da1777abd831d8da3f526dfae24'
value:
  usd: 4946
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: beacon-slot
  storage: '0x302c53b6176f750e5547d775645dc8778524fcc1'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x000000000000000000000000365e8991d29d79dc6b56df59858f25fee1601f70'
  says: the address holds a beacon at the EIP-1967 beacon slot
  for:
  - notes
- id: beacon-impl
  call: '0x365e8991d29d79dc6b56df59858f25fee1601f70'
  fn: implementation()(address)
  is: '0xbe2c2c9c269a68812e17968569287b45dc9ce60d'
  says: the beacon names the implementation whose source is read here
  for:
  - notes
- id: beacon-owner
  call: '0x365e8991d29d79dc6b56df59858f25fee1601f70'
  fn: owner()(address)
  is: '0x81c9cbc47d700da1777abd831d8da3f526dfae24'
  says: the beacon's owner
  for:
  - notes
- id: name-line
  source: '0xbe2c2c9c269a68812e17968569287b45dc9ce60d'
  file: src/dex/core/MotoSwapPair.sol
  says: the implementation's contract declaration
  has: contract MotoSwapPair is MotoSwapERC20
  line: 55
  for:
  - notes
- id: permit-head
  source: '0xbe2c2c9c269a68812e17968569287b45dc9ce60d'
  file: src/dex/core/MotoSwapERC20.sol
  says: permit is declared here
  has: function permit(address owner
  line: 84
  for:
  - what
- id: permit-body
  source: '0xbe2c2c9c269a68812e17968569287b45dc9ce60d'
  file: src/dex/core/MotoSwapERC20.sol
  says: the whole permit function recovers the signer with ecrecover
  has: ecrecover(digest, v, r, s)
  lines:
  - 84
  - 98
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xbe2c2c9c269a68812e17968569287b45dc9ce60d'
  file: src/dex/core/MotoSwapERC20.sol
  says: the recovered address is compared with the owner argument
  has: recoveredAddress == owner
  line: 96
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0xbe2c2c9c269a68812e17968569287b45dc9ce60d'
  file: src/dex/core/MotoSwapERC20.sol
  says: permit sets the allowance through _approve
  has: _approve(owner, spender, value);
  line: 97
  for:
  - justification
  - what
- id: deadline
  source: '0xbe2c2c9c269a68812e17968569287b45dc9ce60d'
  file: src/dex/core/MotoSwapERC20.sol
  says: permit requires a deadline not before the block time
  has: require(deadline >= block.timestamp
  line: 87
  for:
  - notes
- id: nonce
  source: '0xbe2c2c9c269a68812e17968569287b45dc9ce60d'
  file: src/dex/core/MotoSwapERC20.sol
  says: permit hashes and increments the owner's nonce
  has: nonces[owner]++
  line: 92
  for:
  - notes
- id: approve-head
  source: '0xbe2c2c9c269a68812e17968569287b45dc9ce60d'
  file: src/dex/core/MotoSwapERC20.sol
  says: approve is declared here
  has: function approve(address spender, uint256 value)
  line: 66
  for:
  - what
- id: approve-act
  source: '0xbe2c2c9c269a68812e17968569287b45dc9ce60d'
  file: src/dex/core/MotoSwapERC20.sol
  says: approve sets the allowance for the caller through _approve
  has: _approve(msg.sender, spender, value);
  line: 67
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0xbe2c2c9c269a68812e17968569287b45dc9ce60d'
  absent: true
  says: the implementation's runtime code does not contain the bytes 1626ba7e
  has: 1626ba7e
  for:
  - notes
- id: supply
  call: '0x302c53b6176f750e5547d775645dc8778524fcc1'
  fn: totalSupply()(uint256)
  is: 15167369908315029640454
  says: total supply of the pair token
  for:
  - what
- id: nonce-zero
  call: '0x302c53b6176f750e5547d775645dc8778524fcc1'
  fn: nonces(address)(uint256)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 0
  says: the throwaway owner's nonce is 0
  for:
  - what
- id: permit-ok
  call: '0x302c53b6176f750e5547d775645dc8778524fcc1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x2000000000000000000000000000000000000002'
  - 1000
  - 4000000000
  - 28
  - '0x062157f9d0b8467fb6e96c2510ca772c041d151628d70b8805f27b79e75f7326'
  - '0x468f9504d1b2b1767f246b1675a3b7a1255ea023edfb6d86ca22f7522e9dfca2'
  is: []
  says: permit returns for a signature of the throwaway owner over value 1000
  for:
  - what
- id: permit-bad
  call: '0x302c53b6176f750e5547d775645dc8778524fcc1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x2000000000000000000000000000000000000002'
  - 1001
  - 4000000000
  - 28
  - '0x062157f9d0b8467fb6e96c2510ca772c041d151628d70b8805f27b79e75f7326'
  - '0x468f9504d1b2b1767f246b1675a3b7a1255ea023edfb6d86ca22f7522e9dfca2'
  reverts_with: 'MotoSwap: INVALID_SIGNATURE'
  says: the same call with value 1001 reverts with the contract's message
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x302c53b6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit sets an allowance from an ecrecover-recovered owner; approve sets
    it for the caller. (candidate); the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit-body (lines 84-98) has ecrecover(digest, v, r, s) with no isValidSignature in the function, compare (line 96) the owner comparison, permit-act/approve-act the _approve lines, heads checked, no-1271 absent, permit-ok/permit-bad one-variable differential, supply read. Source has one ecrecover only, so no second signed function."
  claims: "ae2a2f588b02a415f27d73506e2424ef01cc05d3499d787b43ca1076467d8b5b"
- who: "skylenet:T-01a27cd3-f260-738e-8d14-f1bb26e16627, GLM"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One ecrecover only, in permit (lines 84-98) with the owner compare and _approve; no ERC-1271 bytes; the node re-ran supply and the signed permit differential OK."
  claims: "f7d5473071edb630db588f21515986dbacd4550f18f6d426dd4b3b896c40f27b"
related: []
---

## What happens

The pair's permit recovers the signer with ecrecover and compares the recovered address with the owner. Approve sets the allowance through _approve for the caller. A throwaway owner's valid permit returns; a changed value reverts. Total supply reads 15167369908315029640454.

## Evidence

- [permit](https://etherscan.io/address/0xbe2c2c9c269a68812e17968569287b45dc9ce60d#code) recovers the signer with ecrecover and compares it with the owner.

## Reviewer notes

### Mechanism

permit-body recovers the signer; compare matches it with the owner; permit-act sets the allowance. approve-act sets it for the caller. permit-ok and permit-bad show the call runs for a valid signature and reverts for a changed value; deadline and nonce show its guards. no-1271 reads the implementation's code. beacon-slot, beacon-impl and name-line tie the address to this source.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Whether the guard deadline is met is a caller input (see deadline), and the value held and its owners are not read (see questions).

### Questions

- Whose money is the value this pair holds: not read, so whose stays empty.
- The deadline is a caller input; no check reads which signatures real holders use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
