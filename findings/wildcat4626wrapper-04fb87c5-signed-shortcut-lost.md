---
id: wildcat4626wrapper-04fb87c5-signed-shortcut-lost
format: 2
title: v-GPrimeUSDC holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04fb87c5f56ec2e9ccbfd69c695a5c7250cb8289'
  name: Wildcat4626Wrapper
  code: verified
  code_url: https://etherscan.io/address/0x04fb87c5f56ec2e9ccbfd69c695a5c7250cb8289#code
  copies: 15
  family: 8081c3254eb4780032828257e289be0b
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x04fb87c5f56ec2e9ccbfd69c695a5c7250cb8289'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x04fb87c5f56ec2e9ccbfd69c695a5c7250cb8289'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x04fb87c5f56ec2e9ccbfd69c695a5c7250cb8289'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x04fb87c5f56ec2e9ccbfd69c695a5c7250cb8289'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: recover
  source: '0x04fb87c5f56ec2e9ccbfd69c695a5c7250cb8289'
  file: lib/solady/src/tokens/ERC20.sol
  line: 351
  has: let t := staticcall(gas(), 1, 0, 0x80, 0x20, 0x20)
  says: permit recovers the signer through the ecrecover precompile with all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x04fb87c5f56ec2e9ccbfd69c695a5c7250cb8289'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 357
  - 358
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address is the holder named
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x04fb87c5f56ec2e9ccbfd69c695a5c7250cb8289'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 172
  - 178
  has: mstore(0x00, caller())
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-body
  source: '0x04fb87c5f56ec2e9ccbfd69c695a5c7250cb8289'
  file: src/vault/Wildcat4626Wrapper.sol
  lines:
  - 232
  - 238
  has: _mint(receiver, shares);
  says: shares are minted to depositors for the market tokens they put in
  for:
  - whose
- id: supply
  call: '0x04fb87c5f56ec2e9ccbfd69c695a5c7250cb8289'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at this address at the block
  for:
  - what
- id: symbol
  call: '0x04fb87c5f56ec2e9ccbfd69c695a5c7250cb8289'
  fn: symbol()(string)
  is: v-GPrimeUSDC
  says: the token's symbol is v-GPrimeUSDC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-04fb87c5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wildcat4626Wrapper v-GPrimeUSDC (Solady ERC20): permit recovers only the holder, approve stays open;
    INFORMATIONAL PQ-19. No shares at the block, deposits open. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solady permit recovers with ecrecover and reverts unless the holder (ERC20.sol 351-358); approve sets the caller's allowance with no signature (172-178)"
  claims: "244083bd1651afb07c10ea699aced3364c4cfb6817f7b9e506de4d2b08b1caa0"
related: []
---

## What happens

This v-GPrimeUSDC vault share token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. No shares exist at this address yet. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x04fb87c5f56ec2e9ccbfd69c695a5c7250cb8289#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x04fb87c5f56ec2e9ccbfd69c695a5c7250cb8289#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The wrapper inherits Solady's ERC20 permit (lib/solady/src/tokens/ERC20.sol, line 303). It builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 351) and reverts with InvalidPermit unless the returned address equals the named owner (line 357); when the precompile returns nothing, the digest itself is compared and the permit reverts. approve (line 172) writes the caller's own allowance. withdraw and redeem spend that allowance for a caller other than the owner. Under EIP-8151 the recovery returns nothing for an account with real code, so its permits are refused; a delegated account still recovers. At the block the token has no supply and the wrapper holds none of the market token; deposits stay open up to the market's cap (maxDeposit returns 1e13).

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code, and permit has no code-size branch.
- Ruled out: another signed function: the wrapper source and its libraries recover a signature only in permit.
- Ruled out: a fixed gas amount: the precompile is called with gas(), so the higher recovery price breaks nothing by itself; the family's one replay (on a copy at 0xf65460b8..., not this address) succeeds under EIP-8151.
- Ruled out: an unused implementation: this address is a standalone contract with its own state (symbol v-GPrimeUSDC, maxDeposit 1e13); it has no shares yet, and the card says so.
- Ruled out: the explorer label 'Wildcat: v-wmtUSDT Token' does not match the symbol read on chain (v-GPrimeUSDC), so no label is used; no project slug is set because no team page or on-chain record was checked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
