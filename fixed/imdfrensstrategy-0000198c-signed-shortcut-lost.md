---
id: imdfrensstrategy-0000198c-signed-shortcut-lost
format: 2
title: IMD6900 holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000198c940d8cd70cb9acec5e3af8216ac57d2f'
  name: IMDFrensStrategy
  code: verified
  code_url: https://etherscan.io/address/0xc1fb22eae876ab8df30208caeeffd76f014424e8#code
  proxy_of: '0xc1fb22eae876ab8df30208caeeffd76f014424e8'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbd3ed9f4abd9946ca6f59c8f13a3ebebde1ea29d'
value:
  usd: 316
  basis: held
activity: {}
impact: liveness
action: Tell IMD6900 holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: name
  call: '0x0000198c940d8cd70cb9acec5e3af8216ac57d2f'
  fn: name()(string)
  is: Identity.MD 6900
  says: the token's name is Identity.MD 6900
  for:
  - what
- id: symbol
  call: '0x0000198c940d8cd70cb9acec5e3af8216ac57d2f'
  fn: symbol()(string)
  is: IMD6900
  says: the token's symbol is IMD6900
  for:
  - what
- id: supply
  call: '0x0000198c940d8cd70cb9acec5e3af8216ac57d2f'
  fn: totalSupply()(uint256)
  is: '993119340219696232098171380'
  says: 993,119,340.22 IMD6900 are in supply (18 decimals)
  for:
  - what
- id: impl
  storage: '0x0000198c940d8cd70cb9acec5e3af8216ac57d2f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c1fb22eae876ab8df30208caeeffd76f014424e8'
  says: the proxy runs IMDFrensStrategy 0xc1fb...24e8
  for:
  - evidence-1
  - what
- id: erc20
  source: '0xc1fb22eae876ab8df30208caeeffd76f014424e8'
  file: src/strategies/BaseStrategy.sol
  line: 4
  has: import {ERC20} from "solady/tokens/ERC20.sol";
  says: the strategy's token is Solady's ERC20, permit included
  for:
  - what
- id: permit
  source: '0xc1fb22eae876ab8df30208caeeffd76f014424e8'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 457
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner named
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xc1fb22eae876ab8df30208caeeffd76f014424e8'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc1fb22eae876ab8df30208caeeffd76f014424e8'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 198
  - 203
  has: sstore(keccak256(0x0c, 0x34), amount)
  says: approve stores the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0xc1fb22eae876ab8df30208caeeffd76f014424e8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed implementation
  for:
  - what
- id: sel-approve
  selector: '0xc1fb22eae876ab8df30208caeeffd76f014424e8'
  fn: approve(address,uint256)
  says: approve is in the deployed implementation
  for:
  - evidence-2
- id: hold-1
  call: '0x0000198c940d8cd70cb9acec5e3af8216ac57d2f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7bd529f061099f195231f374360522cd100003ed'
  is: '17858341084421387546920996'
  says: 0x7bd5...03ed holds 17,858,341.08 IMD6900
  for:
  - evidence-3
- id: code-1
  code: '0x7bd529f061099f195231f374360522cd100003ed'
  is: empty
  says: 'that holder has no code: a key holder that can still sign'
  for:
  - evidence-3
- id: hold-2
  call: '0x0000198c940d8cd70cb9acec5e3af8216ac57d2f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4783a3a5431dc05ce5e2445301d3d457b84e0be5'
  is: '16561755165947303408873597'
  says: 0x4783...0be5 holds 16,561,755.17 IMD6900
  for:
  - evidence-3
- id: code-2
  code: '0x4783a3a5431dc05ce5e2445301d3d457b84e0be5'
  is: empty
  says: 'that holder has no code: a key holder that can still sign'
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0000198c-p, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Row added in this review (IMD6900 token''s own Solady permit): ECDSA only, must equal the named
    owner, no ERC-1271; approve needs no signature; 993M IMD6900 held. INFORMATIONAL PQ-19, liveness; the co-signer
    issue stays on its signer-upgrade-only card. Refuter agreed.'
related: []
---

## What happens

The Identity.MD 6900 token lets holders grant an allowance by an ECDSA-signed permit or by calling approve (993,119,340 IMD6900 in supply). A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xc1fb22eae876ab8df30208caeeffd76f014424e8#code) calls ecrecover and reverts unless the result equals the owner named in the call; it never asks the owner's code.
- [approve](https://etherscan.io/address/0xc1fb22eae876ab8df30208caeeffd76f014424e8#code) sets the caller's own allowance with no signature.
- Holders such as [0x7bd5...03ed](https://etherscan.io/address/0x7bd529f061099f195231f374360522cd100003ed) (17,858,341 IMD6900) have no code today: they can still sign.

## Reviewer notes

### Mechanism

The proxy (ERC-1967, owner the timelock 0xbd3e...a29d) runs IMDFrensStrategy 0xc1fb...24e8 (VERSION 6), whose BaseStrategy is a Solady ERC20. permit (Solady ERC20.sol lines 389-460) checks the deadline, builds the EIP-712 hash with the owner's nonce, calls the ecrecover precompile with staticcall(gas(), 1, ...) (line 448, no fixed gas amount) and reverts with InvalidPermit unless the result equals owner (lines 454-457), then sets the allowance. approve (lines 186-208) stores the caller's own allowance with no signature. Neither the strategy nor its parents override permit. Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. Transfers between holders are limited to the pool manager under the hook's allowance and to listed distributors (BaseStrategy lines 398-448), which is today's design, not an EIP-8151 effect.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit compares the precompile's result with owner only (lines 448-457); the contract's own isValidSignature (IMDSeatStrategy.sol 381-390) answers for the strategy as a signer of worker authorisations, never for a holder.
- Ruled out: a break with nobody migrating: the recovery is a staticcall with gas(), no fixed gas amount; no replays are listed for this code.
- Ruled out: Permit2: allowance reports an infinite allowance for Permit2 (ERC20.sol line 172), so a holder needs neither approve nor permit for it; Permit2's own signatures are checked in another contract.
- Ruled out: the co-signer check in release: covered by this address's signer-upgrade-only card; this card covers only the holders' permit.
- Ruled out: a locked balance: a holder with real code keeps approve, burn and the trading routes it has today.
- Ruled out: the held value as the exposure: the $316 the tool counts is the strategy's own ETH; holders' money is the IMD6900 supply, which is not priced.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
