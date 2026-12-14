---
id: boredstrategy-0b291dd6-signed-shortcut-lost
format: 2
title: BoredStrategy permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder moves to real code; approve still works by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b291dd62c58dcaa04358057da30d2bc067d679d'
  name: BoredStrategy
  code: verified
  code_url: https://etherscan.io/address/0x0b291dd62c58dcaa04358057da30d2bc067d679d#code
  copies: 2
  family: bdfb2072e775e66bda78f94339df4163
  admin: '0xcf097b9f91a6051e7f9f01cb9a571f42041ba08f'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to use approve, since permit will refuse their signatures.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x0b291dd62c58dcaa04358057da30d2bc067d679d'
  file: BoredStrategy.sol
  line: 3048
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x0b291dd62c58dcaa04358057da30d2bc067d679d'
  file: BoredStrategy.sol
  line: 3054
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sel
  selector: '0x0b291dd62c58dcaa04358057da30d2bc067d679d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - what
- id: approve
  source: '0x0b291dd62c58dcaa04358057da30d2bc067d679d'
  file: BoredStrategy.sol
  lines:
  - 2808
  - 2811
  has: mstore(0x00, caller())
  says: approve writes the allowance of the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x0b291dd62c58dcaa04358057da30d2bc067d679d'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply is 1e27
  for:
  - what
  - whose
- id: selfbal
  call: '0x0b291dd62c58dcaa04358057da30d2bc067d679d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0b291dd62c58dcaa04358057da30d2bc067d679d'
  is: '1000000000000000000000000000'
  says: the contract's own balance of its token is 1e27
  for:
  - what
  - whose
- id: hook
  call: '0x0b291dd62c58dcaa04358057da30d2bc067d679d'
  fn: hookAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: hookAddress is the zero address
  for:
  - what
- id: load
  source: '0x0b291dd62c58dcaa04358057da30d2bc067d679d'
  file: BoredStrategy.sol
  lines:
  - 3678
  - 3682
  has: function loadLiquidity(address _hook) external payable onlyOwner {
  says: loadLiquidity is owner-only, sets hookAddress and calls _loadLiquidity
  for:
  - what
- id: rescue
  source: '0x0b291dd62c58dcaa04358057da30d2bc067d679d'
  file: BoredStrategy.sol
  lines:
  - 3692
  - 3695
  has: function rescueERC20(address token, uint256 amount, address to) external onlyOwner {
  says: the owner can transfer any token the contract holds to any address
  for:
  - what
  - whose
- id: owner
  call: '0x0b291dd62c58dcaa04358057da30d2bc067d679d'
  fn: owner()(address)
  is: '0xcf097b9f91a6051e7f9f01cb9a571f42041ba08f'
  says: owner() returns 0xcf097b9f91a6051e7f9f01cb9a571f42041ba08f
  for:
  - what
  - whose
- id: owner-nonce
  nonce: '0xcf097b9f91a6051e7f9f01cb9a571f42041ba08f'
  min: 234
  says: the owner account has sent at least 234 transactions
  for:
  - what
- id: owner-eoa
  code: '0xcf097b9f91a6051e7f9f01cb9a571f42041ba08f'
  is: empty
  says: the owner address has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0b291dd6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: BoredStrategy permit is ECDSA-only, approve open; dormant (contract
    holds its supply); whose operator. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "19624fb38ce82b8417e61add403c8a09c42ee58841040201d08f09620f7df74e"
related: []
---

## What happens

BoredStrategy's permit sets a holder's allowance from an ECDSA signature; approve does the same by a direct call. A holder whose account takes real code loses permit only; an EIP-7702 delegation still works. Dormant: the contract still holds the whole supply, which its owner can release.

## Evidence

- [permit](https://etherscan.io/address/0x0b291dd62c58dcaa04358057da30d2bc067d679d#code) recovers the signer with ecrecover and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0x0b291dd62c58dcaa04358057da30d2bc067d679d#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (BoredStrategy.sol, lines 2989-3064, Solady ERC20) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 3048) and reverts with InvalidPermit unless the returned address equals the owner argument (line 3054); it has no ERC-1271 branch. Under EIP-8151 a holder whose account has real code recovers nothing, so its permits revert; approve (lines 2794-2817) writes the allowance of msg.sender with no signature, so the same act stays open. At the block balanceOf(this) equals totalSupply (1e27): the constructor minted the whole supply to the contract and loadLiquidity (owner only, lines 3678-3682), which would put 1B tokens into a Uniswap v4 pool (line 4133), has not run (hookAddress is zero). The owner, an account without code that has sent transactions (nonce 234), can still call loadLiquidity or rescueERC20 on the contract's own token.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 2989-3064). The contract's own isValidSignature (line 4176) answers for the contract as a Seaport offerer, not for holders.
- Ruled out: the ECDSA library's tryRecover (line 1163) is only called from inside that library; no BoredStrategy function uses it.
- Ruled out: a failure with nobody migrating: the recovery forwards gas() (line 3048), so no fixed gas amount breaks under EIP-8151.
- Ruled out: one more address runs this code (the study's family count); the dossier names no copy, so its state was not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
