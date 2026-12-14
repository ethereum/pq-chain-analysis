---
id: boredstrategy-138fd0f7-signed-shortcut-lost
format: 2
title: BOREDSTR holders whose accounts take real code would lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, only by moving its account to real code; no holder exists yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x138fd0f7ea827db52ad2aef0f48bcf290995c117'
  name: BoredStrategy
  code: verified
  code_url: https://etherscan.io/address/0x138fd0f7ea827db52ad2aef0f48bcf290995c117#code
  copies: 17
  family: ece38ab5d0716b56ca77f5a3cf03b9da
  upgradeable: 'no'
  admin: '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders, once tokens leave the contract, that permit stops when their account takes real code; a direct
  approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x138fd0f7ea827db52ad2aef0f48bcf290995c117'
  fn: name()(string)
  is: BoredStrategy
  says: the token's name is BoredStrategy
  for:
  - what
- id: symbol
  call: '0x138fd0f7ea827db52ad2aef0f48bcf290995c117'
  fn: symbol()(string)
  is: BOREDSTR
  says: the token's symbol is BOREDSTR
  for:
  - what
- id: supply
  call: '0x138fd0f7ea827db52ad2aef0f48bcf290995c117'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token's supply is 1,000,000,000 tokens
  for:
  - justification
  - what
- id: self-bal
  call: '0x138fd0f7ea827db52ad2aef0f48bcf290995c117'
  fn: balanceOf(address)(uint256)
  args:
  - '0x138fd0f7ea827db52ad2aef0f48bcf290995c117'
  is: 1000000000000000000000000000
  says: the contract itself holds the whole supply
  for:
  - justification
  - what
- id: mint
  source: '0x138fd0f7ea827db52ad2aef0f48bcf290995c117'
  file: BoredStrategy.sol
  line: 3662
  has: _mint(address(this), MAX_SUPPLY);
  says: the constructor mints the whole supply to the contract itself
  for:
  - what
- id: owner
  call: '0x138fd0f7ea827db52ad2aef0f48bcf290995c117'
  fn: owner()(address)
  is: '0x0b0ea894536Ebce7621C0c4ee73e6034529d74aB'
  says: the owner at the block
  for:
  - what
- id: owner-code
  code: '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
  is: delegation
  says: the owner is an account holding an EIP-7702 delegation, so it can still send transactions
  for:
  - what
- id: rescue
  source: '0x138fd0f7ea827db52ad2aef0f48bcf290995c117'
  file: BoredStrategy.sol
  lines:
  - 3692
  - 3695
  has: function rescueERC20(address token, uint256 amount, address to) external onlyOwner {
  says: the owner can transfer any token the contract holds, this token included
  for:
  - what
- id: rescue-sim
  call: '0x138fd0f7ea827db52ad2aef0f48bcf290995c117'
  fn: rescueERC20(address,uint256,address)()
  args:
  - '0x138fd0f7ea827db52ad2aef0f48bcf290995c117'
  - '1000000000000000000'
  - '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
  from: '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
  is: []
  says: a call by the owner moving 1 BOREDSTR out of the contract succeeds at the block
  for:
  - what
- id: permit-fn
  selector: '0x138fd0f7ea827db52ad2aef0f48bcf290995c117'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has permit
  for:
  - what
- id: approve-fn
  selector: '0x138fd0f7ea827db52ad2aef0f48bcf290995c117'
  fn: approve(address,uint256)
  says: the token has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0x138fd0f7ea827db52ad2aef0f48bcf290995c117'
  file: BoredStrategy.sol
  lines:
  - 2989
  - 3069
  has: function permit(
  says: permit is defined here, with no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: recover
  source: '0x138fd0f7ea827db52ad2aef0f48bcf290995c117'
  file: BoredStrategy.sol
  line: 3048
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x138fd0f7ea827db52ad2aef0f48bcf290995c117'
  file: BoredStrategy.sol
  line: 3054
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x138fd0f7ea827db52ad2aef0f48bcf290995c117'
  file: BoredStrategy.sol
  lines:
  - 2794
  - 2817
  has: function approve(address spender, uint256 amount)
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-ecdsa-lib
  bytecode: '0x138fd0f7ea827db52ad2aef0f48bcf290995c117'
  has: 45434453413a20696e76616c6964207369676e6174757265
  absent: true
  says: the ECDSA library's revert text is not in the runtime code
  for:
  - notes
- id: isvalid
  source: '0x138fd0f7ea827db52ad2aef0f48bcf290995c117'
  file: BoredStrategy.sol
  lines:
  - 4176
  - 4209
  has: Policy memory policy = orderPolicies[hash];
  says: the contract's own isValidSignature answers from its stored listing policies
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
- who: r-138fd0f7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BoredStrategy 0x138fd0f7 (Solady ERC20, verified, not upgradeable): permit calls the ecrecover
    precompile with all gas and reverts unless the result equals the holder; it has no ERC-1271 branch, and approve
    does the same act directly. At block 26438999 the contract holds its whole 1,000,000,000 BOREDSTR supply, so
    no other account holds any. Its owner 0x0b0ea894 is an account with an EIP-7702 delegation; a simulated rescueERC20
    call from the owner moving tokens out succeeds, so the owner can start it. The ECDSA library in the source is
    not compiled in. Rated INFORMATIONAL PQ-19 (signed-shortcut-lost), dormant: a holder whose account takes real
    code would lose permit and keep approve. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms ECDSA-only permit and direct approve; pinned reads confirm dormant distribution and a working owner rescue; no duplicate is listed."
  claims: "ef809d61fe3b11db20cbf54f18a934731002962b3c242b0e9e6f14c4eb191bba"
related: []
---

## What happens

The BoredStrategy (BOREDSTR) token lets a holder approve a spender by ECDSA-signed permit or a direct approve call. It is dormant: the contract holds its whole supply, and its owner can send tokens out. A holder whose account takes real code would lose permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x138fd0f7ea827db52ad2aef0f48bcf290995c117#code) calls the ecrecover precompile and reverts unless the result is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x138fd0f7ea827db52ad2aef0f48bcf290995c117#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

BoredStrategy is a Solady ERC20 with Ownable; its constructor mints the 1,000,000,000-token supply to the contract itself (line 3662), and at the block balanceOf(the contract) equals totalSupply, so no other account holds any. permit (lines 2989-3069) builds the EIP-712 digest and calls the ecrecover precompile with all gas (line 3048); the result must equal the holder (line 3054), else it reverts with InvalidPermit before the nonce and allowance are written. When the precompile returns nothing, the check compares the holder with the digest and reverts. approve (lines 2794-2817) sets the caller's own allowance with no signature. The owner, an account holding an EIP-7702 delegation, can move tokens out with rescueERC20 (line 3692, onlyOwner); an eth_call of rescueERC20(this token, 1e18, owner) from the owner succeeds at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has no such branch (lines 2989-3069). The contract's own isValidSignature answers for its Seaport listings, not for token holders.
- Ruled out: a second recovery: the ECDSA library in the source is not compiled in; its revert text is absent from the runtime code.
- Ruled out: a path closed for good: the owner can still move tokens out of the contract, as the simulated rescueERC20 call shows.
- Ruled out: a guard closing the signed path: between the entry of permit and the recovery there is only the deadline and a Permit2 spender rule (lines 2989-3048).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
