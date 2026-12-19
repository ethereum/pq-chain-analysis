---
id: boredstrategy-0eacb86a-signed-shortcut-lost
format: 2
title: BoredStrategy holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way of approving, and only by moving its account to real code; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0eacb86a1309f8838e33406ff72479a0c0ef4150'
  name: BoredStrategy
  code: verified
  code_url: https://etherscan.io/address/0x0eacb86a1309f8838e33406ff72479a0c0ef4150#code
  copies: 2
  family: 1eac6f1925c194cc00dd991c09cfa48d
  upgradeable: 'no'
  admin: '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x0eacb86a1309f8838e33406ff72479a0c0ef4150'
  fn: symbol()(string)
  is: BOREDSTR
  says: the token's symbol is BOREDSTR
  for:
  - what
- id: permit-fn
  selector: '0x0eacb86a1309f8838e33406ff72479a0c0ef4150'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has permit
  for:
  - what
- id: approve-fn
  selector: '0x0eacb86a1309f8838e33406ff72479a0c0ef4150'
  fn: approve(address,uint256)
  says: the contract has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0x0eacb86a1309f8838e33406ff72479a0c0ef4150'
  file: BoredStrategy.sol
  lines:
  - 2989
  - 3069
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0eacb86a1309f8838e33406ff72479a0c0ef4150'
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
  source: '0x0eacb86a1309f8838e33406ff72479a0c0ef4150'
  file: BoredStrategy.sol
  line: 3054
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder, else permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x0eacb86a1309f8838e33406ff72479a0c0ef4150'
  file: BoredStrategy.sol
  lines:
  - 2794
  - 2816
  has: mstore(0x00, caller())
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x0eacb86a1309f8838e33406ff72479a0c0ef4150'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: own-1271
  source: '0x0eacb86a1309f8838e33406ff72479a0c0ef4150'
  file: BoredStrategy.sol
  lines:
  - 4180
  - 4196
  has: Policy memory policy = orderPolicies[hash];
  says: the contract's own isValidSignature answers from its listing policies
  for:
  - notes
- id: no-ecdsa-lib
  bytecode: '0x0eacb86a1309f8838e33406ff72479a0c0ef4150'
  has: 45434453413a
  absent: true
  says: the ECDSA library's revert text is not in the runtime code
  for:
  - notes
- id: sim-permit
  call: '0x0eacb86a1309f8838e33406ff72479a0c0ef4150'
  from: '0x000000000000000000000000000000000000bEEF'
  data: '0xd505accf000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cd540f447844b0ee03b4023ef79b1fea42ff14c62d148277853f1839ddebca5936e481a271ab333916d8e41902fe7e9c702c94fcefbc54a96c235a46f989c7173'
  is: 0x
  says: a permit signed by a fresh key for 0xfcad0b19 succeeds at the block
  for:
  - what
- id: supply
  call: '0x0eacb86a1309f8838e33406ff72479a0c0ef4150'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the supply is 1,000,000,000 tokens
  for:
  - evidence-3
  - what
- id: self-balance
  call: '0x0eacb86a1309f8838e33406ff72479a0c0ef4150'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0eacb86a1309f8838e33406ff72479a0c0ef4150'
  is: 1000000000000000000000000000
  says: the contract holds its whole supply
  for:
  - evidence-3
  - what
- id: mint
  source: '0x0eacb86a1309f8838e33406ff72479a0c0ef4150'
  file: BoredStrategy.sol
  line: 3662
  has: _mint(address(this), MAX_SUPPLY);
  says: the constructor mints the whole supply to the contract
  for:
  - what
- id: owner
  call: '0x0eacb86a1309f8838e33406ff72479a0c0ef4150'
  fn: owner()(address)
  is: '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
  says: the owner is 0x0b0ea894
  for:
  - what
- id: owner-live
  nonce: '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
  is: 380
  says: the owner has sent 380 transactions
  for:
  - what
- id: owner-code
  code: '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation
  for:
  - notes
- id: load-fn
  source: '0x0eacb86a1309f8838e33406ff72479a0c0ef4150'
  file: BoredStrategy.sol
  lines:
  - 3678
  - 3682
  has: _loadLiquidity(_hook);
  says: the owner's loadLiquidity seeds the pool with the supply
  for:
  - what
- id: rescue-fn
  source: '0x0eacb86a1309f8838e33406ff72479a0c0ef4150'
  file: BoredStrategy.sol
  lines:
  - 3692
  - 3695
  has: SafeTransferLib.safeTransfer(token, to, amount);
  says: the owner's rescueERC20 sends any token the contract holds
  for:
  - what
- id: sim-rescue
  call: '0x0eacb86a1309f8838e33406ff72479a0c0ef4150'
  from: '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
  data: '0x77662ffc0000000000000000000000000eacb86a1309f8838e33406ff72479a0c0ef415000000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000beef'
  is: 0x
  says: the owner can send the contract's own tokens out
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
- who: r-0eacb86a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BoredStrategy (BOREDSTR) at 0x0eacb86a is a standalone token built on Solady ERC20, with no proxy
    and no upgrade path. permit calls ecrecover with all gas and reverts unless the result is the holder. It has
    no ERC-1271 branch, so a holder whose account takes real code loses permit. A direct approve still works, and
    an EIP-7702 delegation keeps working. At block 26438999 the contract holds all 1e9 tokens of its own supply.
    The owner is 0x0b0ea894, an account with an EIP-7702 delegation and nonce 380. It can release the tokens with
    loadLiquidity or rescueERC20; a simulated rescueERC20 from the owner succeeds. A permit signed by a fresh key
    also succeeds in simulation. The token is dormant but can be started. The contract''s own isValidSignature serves
    its Seaport listings and never checks a holder. Rated INFORMATIONAL, PQ-19 permit notice. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms PQ-19: permit requires recovered holder and approve survives; pinned checks confirm live permit, full self-held supply and owner rescue; no duplicate exists."
  claims: "a8010249913530300d9f24a5947c2300d126a0c7951c8636b4211df97fd02c35"
related: []
---

## What happens

The BoredStrategy token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The contract still holds its whole supply; its owner can release it.

## Evidence

- [permit](https://etherscan.io/address/0x0eacb86a1309f8838e33406ff72479a0c0ef4150#code) calls the ecrecover precompile and reverts unless the result is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x0eacb86a1309f8838e33406ff72479a0c0ef4150#code) sets the caller's own allowance without a signature.
- [BoredStrategy](https://etherscan.io/address/0x0eacb86a1309f8838e33406ff72479a0c0ef4150) holds all 1,000,000,000 BOREDSTR of its supply at block 26,438,999.

## Reviewer notes

### Mechanism

BoredStrategy is a standalone token (no proxy) built on Solady's ERC20. The constructor mints the whole 1,000,000,000 supply to the contract itself (line 3662). permit (lines 2989-3069) builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 3048) and reverts with InvalidPermit unless the result equals the holder (line 3054), before the nonce and allowance are written. When the precompile returns nothing, the check compares the holder with the digest and reverts. approve (line 2794) sets the caller's own allowance with no signature. The contract's own isValidSignature (line 4180) answers for Seaport listings it approved; it never asks a token holder. At the block the contract holds its whole supply, so no other account holds BOREDSTR yet. The owner, an account with a delegation that has sent 380 transactions, can call loadLiquidity (line 3678), which seeds a Uniswap v4 pool with the supply, or rescueERC20 (line 3692), which can send the contract's own tokens to any address; a simulated rescueERC20 from the owner succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has no such branch (lines 2989-3069), and the legacy isValidSignature selector is not in the code; the final selector there is the contract's own answer for Seaport listings.
- Ruled out: another signed function: the ECDSA library in the source is never compiled in (its revert text is absent from the runtime code), so permit is the only recovery.
- Ruled out: a closed path: a correctly signed permit by a fresh key succeeds at the block; between the entry of permit and the recovery there is only the deadline and a Permit2 spender rule.
- Ruled out: a dead owner: owner() is an account with an EIP-7702 delegation that has sent 380 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
