---
id: sorbettofragola-c86ca5ab-signed-shortcut-lost
format: 2
title: Popsicle USDC/USDT vault permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed route stops for such a holder; approve still works, and the total supply is 0.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc86ca5ab7f6c06c431383b6a8c9a7047b8fba6c3'
  name: SorbettoFragola
  project: popsicle-finance
  code: verified
  code_url: https://etherscan.io/address/0xc86ca5ab7f6c06c431383b6a8c9a7047b8fba6c3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve from your own account instead of permit once your account takes real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: ctor
  source: '0xc86ca5ab7f6c06c431383b6a8c9a7047b8fba6c3'
  file: SorbettoFragola.sol
  line: 2405
  has: ERC20("Popsicle LP V3 USDC/USDT", "PLP") ERC20Permit("Popsicle LP V3 USDC/USDT")
  says: the share token PLP inherits the permit extension and its name names Popsicle
  for:
  - project
  - what
- id: recover
  source: '0xc86ca5ab7f6c06c431383b6a8c9a7047b8fba6c3'
  file: SorbettoFragola.sol
  lines:
  - 1712
  - 1713
  has: address signer = ECDSA.recover(hash, v, r, s); require(signer == owner, "IS");
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xc86ca5ab7f6c06c431383b6a8c9a7047b8fba6c3'
  file: SorbettoFragola.sol
  lines:
  - 1166
  - 1167
  has: address signer = ecrecover(hash, v, r, s); require(signer != address(0), "IS");
  says: the library requires the recovered signer to be non-zero, so an empty recovery reverts
  for:
  - what
- id: setallowance
  source: '0xc86ca5ab7f6c06c431383b6a8c9a7047b8fba6c3'
  file: SorbettoFragola.sol
  line: 1715
  has: _approve(owner, spender, value);
  says: permit sets the allowance for the owner it names
  for:
  - evidence-1
  - what
- id: valid
  call: '0xc86ca5ab7f6c06c431383b6a8c9a7047b8fba6c3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x01A6a550a3f80B08f7962C4eDdFf546B62F3B7cC'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '28'
  - '0x49c0bbe8fc74cfba57bdac0511cc490a7960ccde72efd1bcfc11afd532744339'
  - '0x453ec520eb836ca0722a7ec0e00a1a542492a5808ff5be89fd76576b1f08ce71'
  is: []
  says: permit runs without reverting for a signature made by the owner's key
  for:
  - evidence-1
  - what
- id: wrong
  call: '0xc86ca5ab7f6c06c431383b6a8c9a7047b8fba6c3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000001234'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '28'
  - '0x49c0bbe8fc74cfba57bdac0511cc490a7960ccde72efd1bcfc11afd532744339'
  - '0x453ec520eb836ca0722a7ec0e00a1a542492a5808ff5be89fd76576b1f08ce71'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000024953000000000000000000000000000000000000000000000000000000000000'
  says: the same signature with another owner reverts with IS
  for:
  - evidence-1
  - evidence-2
- id: stub
  call: '0xc86ca5ab7f6c06c431383b6a8c9a7047b8fba6c3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000001234'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '28'
  - '0x49c0bbe8fc74cfba57bdac0511cc490a7960ccde72efd1bcfc11afd532744339'
  - '0x453ec520eb836ca0722a7ec0e00a1a542492a5808ff5be89fd76576b1f08ce71'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000024953000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x0000000000000000000000000000000000001234':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call with ERC-1271-answering code at the owner reverts with IS too
  for:
  - evidence-2
  - what
- id: stubok
  call: '0x0000000000000000000000000000000000001234'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  override:
    '0x0000000000000000000000000000000000001234':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e'
  says: the stub code does answer the ERC-1271 magic value
  for:
  - evidence-2
  - what
- id: approve
  call: '0xc86ca5ab7f6c06c431383b6a8c9a7047b8fba6c3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x01A6a550a3f80B08f7962C4eDdFf546B62F3B7cC'
  is: 'true'
  says: approve succeeds when called from the holder's own account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xc86ca5ab7f6c06c431383b6a8c9a7047b8fba6c3'
  fn: totalSupply()(uint256)
  is: '0'
  says: the total supply is 0 at the block
  for:
  - justification
  - what
- id: position
  call: '0xc86ca5ab7f6c06c431383b6a8c9a7047b8fba6c3'
  fn: position()(uint128,uint256,uint256,uint128,uint128)
  is:
  - '0'
  - '2908776970236027820059582184735140249'
  - '158973285975066553648788983150665549532'
  - '0'
  - '0'
  says: the vault holds no Uniswap position at the block
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc86ca5ab7f6c06c431383b6a8c9a7047b8fba6c3'
  is: '0'
  says: the vault holds no USDC at the block
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc86ca5ab7f6c06c431383b6a8c9a7047b8fba6c3'
  is: '0'
  says: the vault holds no USDT at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change still recovers an account whose code is an EIP-7702 delegation
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c86ca5ab, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — differential stub runs prove the owner''s code is never asked (permit
    reverts IS with and without ERC-1271-answering stub); vault dormant: supply 0, no USDC/USDT/ETH; project popsicle-finance
    from the constructor line.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 13 checks re-ran clean at the block, including the differential stub runs (permit reverts identically with and without ERC-1271-answering code at the owner, and the stub itself is proven to answer the magic), approve working, and the dormant state (supply 0, no USDC/USDT/ETH); the project claim carries the constructor check."
  claims: "36f5418f6659f82aa6b21518e777dd1319ce92e6733fc747b66dd80b2c2dec48"
related: []
---

## What happens

The vault's share token (PLP) sets an allowance by signature (permit) or by a direct call (approve). A holder whose account takes real code loses permit, which does not ask the owner's contract; approve still works. The total supply is 0 at the block, so the signed route is dormant.

## Evidence

- [Permit](https://etherscan.io/address/0xc86ca5ab7f6c06c431383b6a8c9a7047b8fba6c3#code) recovers with ECDSA and requires the signer to equal the owner; approve sets the same allowance from the caller.
- With [code](https://etherscan.io/address/0xc86ca5ab7f6c06c431383b6a8c9a7047b8fba6c3#code) answering ERC-1271 at the owner, the same permit reverts identically: the owner's contract is not asked.

## Reviewer notes

### Mechanism

permit (SorbettoFragola.sol lines 1695-1716) hashes the EIP-712 permit struct with the token's domain separator, recovers with ECDSA and requires the recovered address to equal the owner argument (lines 1712-1713), then sets the named owner's allowance (line 1715). ECDSA.recover (lines 1166-1167) reverts when the precompile returns no signer, so under the change an owner whose account holds real code cannot pass; an account holding an EIP-7702 delegation still recovers. approve (lines 1490-1493) sets the caller's allowance with no signature and keeps working after that move. The vault deposits into a Uniswap V3 pool and mints PLP to depositors (line 2457); at the block it holds no position, no USDC or USDT, and no supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the stub call reverts with the same reason as the wrong-owner call, and stubok shows the stub answers ERC-1271.
- Ruled out: a second recovery in the code: the verified source has one recovery call site (permit's) and the study's scan found one call to the precompile in this code.
- Ruled out: a real transaction to replay: the study's two-week trace window holds no call to this address, so no replay exercises the recovery here.
- Ruled out: a closed path: the total supply is 0; the routes that mint were not exercised, so the signed route is not called closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
