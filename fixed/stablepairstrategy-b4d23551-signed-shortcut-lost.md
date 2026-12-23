---
id: stablepairstrategy-b4d23551-signed-shortcut-lost
format: 2
title: Stable pair strategy shareholders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4d23551f93bc9aa8bc7cddb5aa19aa2c3ed490e'
  name: StablePairStrategy
  code: verified
  code_url: https://etherscan.io/address/0xdcd5e03a123dc27f295be773475c0b3c4f9427bb#code
  proxy_of: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  copies: 1
  upgradeable: 'yes'
  admin: '0x89c56bd7ed04a22d87f9532eee457afedc74a26f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders directly from any account that holds shares before moving that account to real code; permit
  stops working for it.
evidence_level: source
checks:
- id: proxy-code
  code: '0xb4d23551f93bc9aa8bc7cddb5aa19aa2c3ed490e'
  is: contract
  bytes: 82
  says: the address runs an 82-byte beacon-proxy stub, not the token code itself
  for:
  - notes
- id: beacon-impl
  call: '0xd1671a8a6b59873148db723ea3d3766324fd1bfa'
  fn: implementation()(address)
  is: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  says: the beacon names the verified implementation this proxy delegates to
  for:
  - what
- id: token-name
  call: '0xb4d23551f93bc9aa8bc7cddb5aa19aa2c3ed490e'
  fn: name()(string)
  is: Stable Pair Strategy
  says: the share token's name is live at this address
  for:
  - what
- id: symbol
  call: '0xb4d23551f93bc9aa8bc7cddb5aa19aa2c3ed490e'
  fn: symbol()(string)
  is: SPS
  says: the share token's symbol is SPS
  for:
  - what
- id: permit-fn
  selector: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs here has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  fn: approve(address,uint256)
  says: the code that runs here has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: recover
  source: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the holder's signature with the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner))
  says: the recovered address must equal the holder, or permit reverts
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 210
  has: mstore(0x00, caller())
  says: approve writes the caller's own allowance; it asks no signature
  for:
  - action
  - evidence-2
- id: permit-live
  call: '0xb4d23551f93bc9aa8bc7cddb5aa19aa2c3ed490e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x89c56bd7ed04a22d87f9532eee457afedc74a26f'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xddafbaef'
  says: the signed path is live here and ends at the comparison of the recovered address with the holder
  for:
  - justification
  - what
- id: approve-live
  call: '0xb4d23551f93bc9aa8bc7cddb5aa19aa2c3ed490e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x89c56bd7ed04a22d87f9532eee457afedc74a26f'
  is: true
  says: 'the direct path is open: a holder''s approve call succeeds without a signature'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xb4d23551f93bc9aa8bc7cddb5aa19aa2c3ed490e'
  fn: totalSupply()(uint256)
  is: 4496373844
  says: the strategy has issued shares at this address
  for:
  - what
- id: admin-holding
  call: '0xb4d23551f93bc9aa8bc7cddb5aa19aa2c3ed490e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89c56bd7ed04a22d87f9532eee457afedc74a26f'
  is: 328530163
  says: the account that owns the manager holds part of the issued shares
  for:
  - notes
- id: admin-delegated
  code: '0x89c56bd7ed04a22d87f9532eee457afedc74a26f'
  is: delegation
  target: '0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d'
  says: the account that owns the manager is an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - notes
- id: owner-live
  call: '0xb4d23551f93bc9aa8bc7cddb5aa19aa2c3ed490e'
  fn: owner()(address)
  is: '0xd1671a8a6b59873148db723ea3d3766324fd1bfa'
  says: 'the proxy is initialized: its owner is the strategy manager'
  for:
  - notes
- id: router-live
  call: '0xb4d23551f93bc9aa8bc7cddb5aa19aa2c3ed490e'
  fn: router()(address)
  is: '0x50d638bb9a492b43a8ce972ae49097fcc7b4d2ef'
  says: the strategy's operations are authorized through a live router
  for:
  - notes
- id: initial-deposit
  tx: '0xd7e78326048cfd0aba0f96ec8169078c61b91d8b35eef0a2b354d5ba06b333e4'
  to: '0x50d638bb9a492b43a8ce972ae49097fcc7b4d2ef'
  ok: true
  says: the transaction that opened the strategy went through the router and succeeded
  for:
  - notes
- id: impl-unset
  call: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  fn: totalSupply()(uint256)
  is: 0
  says: the implementation holds no shares of its own; the live state is the proxy's
  for:
  - notes
- id: impl-owner
  call: '0xdcd5e03a123dc27f295be773475c0b3c4f9427bb'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation is uninitialized at its own address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b4d23551, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A live beacon proxy to StablePairStrategy (same verified implementation 0xdcd5e03a via beacon 0xd1671a8a
    as its sibling 0x69891000) issues a solady ERC20 share token whose permit recovers with a raw ecrecover and
    requires equality with the holder (ERC20.sol 448/454, InvalidPermit 0xddafbaef reproduced live), no ERC-1271
    anywhere, direct approve working; the address holds 0 and shareholders lose only the signed approval path, so
    the PQ-19 migration notice at INFORMATIONAL stands. Fix: shareholders who move their accounts to real code set
    allowances with direct approve. Refuter agreed (16 checks re-run at the block).'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at block 26438999: the 82-byte beacon proxy's beacon names the strategy manager whose implementation() returns the verified StablePairStrategy, a solady ERC20 whose permit recovers with the ecrecover precompile and requires the recovered address to equal the permit's owner (lines 448/454, InvalidPermit otherwise), neither ERC-1271 selector is in the runtime code, and approve writes the caller's own allowance with no signature and succeeded live at this address. The strategy has issued 4,496,373,844 share units, so both paths are reachable today; nothing fails with nobody migrating. PQ-19 migration notice at INFORMATIONAL follows."
  claims: "5e1cf282d2923778f1e09eaa8bb896f72593d38b0d5d9dca02b0061e99c58777"
related: []
---

## What happens

The share token lets a holder approve a spender by a signed permit or by a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The strategy has issued shares, so holders can reach both paths today.

## Evidence

- [permit](https://etherscan.io/address/0xdcd5e03a123dc27f295be773475c0b3c4f9427bb#code) recovers the holder's signature and requires the signer to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xdcd5e03a123dc27f295be773475c0b3c4f9427bb#code) sets the caller's own allowance without a signature, and the call succeeds at this address.

## Reviewer notes

### Mechanism

The proxy is a beacon proxy: its beacon slot names 0xd1671a8a, the strategy manager, whose implementation() returns the verified StablePairStrategy 0xdcd5e03a, a solady ERC20 ('Stable Pair Strategy', SPS) beside the strategy logic. permit (lib/solady/src/tokens/ERC20.sol, line 389) builds the EIP-712 digest, recovers the signature with the ecrecover precompile (line 448) and requires the recovered address to equal the permit's owner, the holder (line 454), else it reverts InvalidPermit; it spends the nonce and sets the allowance in the same call. Nothing in the code asks the holder's account: neither ERC-1271 selector is in the runtime code. approve (line 186) writes the caller's own allowance with no signature. At the block the proxy is initialized and live: its owner is the manager, its operations run through the router 0x50d638bb9a492b43a8ce972ae49097fcc7b4d2ef, and 4,496,373,844 base units of shares exist; the account that owns the manager holds 328,530,163 of them and is itself an EIP-7702 delegation, which EIP-8151 still recovers. The shares were opened through the router in transaction 0xd7e78326048cfd0aba0f96ec8169078c61b91d8b35eef0a2b354d5ba06b333e4. No function in the verified source recovers a signature except permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-test path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code, and permit's source has no such branch.
- Ruled out: Another signed function left out of this card: no function in the verified source recovers a signature except permit's ecrecover call.
- Ruled out: An uninitialized or unused address: the proxy is initialized and live (owner, router, tranche state, a supply of 4,496,373,844 base units); the implementation 0xdcd5e03a itself has no owner and no supply and serves proxies.
- Ruled out: A closed signed path: a call of permit at the block reaches the signature comparison and reverts InvalidPermit there; its only guards read the caller's inputs (the deadline and the Permit2 branch), so nothing stored can shut it.
- Ruled out: A rated finding instead of a notice: permit checks the signature and spends it in the same call, and the same act stays open by a direct approve call, so nothing locks and no signature is rechecked later.
- Ruled out: A fixed gas amount in the signed path: permit forwards all gas to the precompile, so no constant below the new price stands in the code.
- Ruled out: A holder already locked out: the account that owns the manager holds shares and its code is a 23-byte EIP-7702 delegation, which EIP-8151 still recovers.
- Ruled out: Copies of this code: the study's tables list none for this address; this card covers this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
