---
id: contract-fc85db89-signed-shortcut-lost
format: 2
title: magETH permits stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc85db895e070017ab9c84cb65b911d56b729ee9'
  code: bytecode
  code_url: https://etherscan.io/address/0xfc85db895e070017ab9c84cb65b911d56b729ee9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Holders whose accounts take real code approve with a direct call instead of a permit signature.
evidence_level: bytecode
checks:
- id: name
  call: '0xfc85db895e070017ab9c84cb65b911d56b729ee9'
  fn: name()(string)
  is: Magnum ETH
  says: the share token reports its name as Magnum ETH
  for:
  - what
- id: symbol
  call: '0xfc85db895e070017ab9c84cb65b911d56b729ee9'
  fn: symbol()(string)
  is: magETH
  says: the share token reports its symbol as magETH
  for:
  - what
- id: supply
  call: '0xfc85db895e070017ab9c84cb65b911d56b729ee9'
  fn: totalSupply()(uint256)
  is: '501063434467125097'
  says: 501063434467125097 base units of shares exist at the block
  for:
  - what
- id: holder-bal
  call: '0xfc85db895e070017ab9c84cb65b911d56b729ee9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd692a8b22adee210234a7fb00510e300411a8b93'
  is: '500128298269370953'
  says: one holder holds 500128298269370953 base units of shares
  for:
  - what
- id: permit-ok
  call: '0xfc85db895e070017ab9c84cb65b911d56b729ee9'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b24b0ee43c8a53bd70d56c053c77f12c7112502621419fb9f025e5625acf49f2246866ed88140b2d90d7b7bc363de51d97a2a0966c21cf47c5c15bafe618557ed'
  is: 0x
  says: a permit signed with ECDSA by the holder it names succeeds at the block
  for:
  - evidence-2
  - what
- id: foreign-sig
  call: '0xfc85db895e070017ab9c84cb65b911d56b729ee9'
  data: '0xd505accf000000000000000000000000d692a8b22adee210234a7fb00510e300411a8b93000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b24b0ee43c8a53bd70d56c053c77f12c7112502621419fb9f025e5625acf49f2246866ed88140b2d90d7b7bc363de51d97a2a0966c21cf47c5c15bafe618557ed'
  reverts_with: INVALID_SIGNER
  says: a permit for a holder with another key's signature reverts INVALID_SIGNER
  for:
  - evidence-1
  - what
- id: stub-1271
  call: '0xfc85db895e070017ab9c84cb65b911d56b729ee9'
  data: '0xd505accf000000000000000000000000d692a8b22adee210234a7fb00510e300411a8b93000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b24b0ee43c8a53bd70d56c053c77f12c7112502621419fb9f025e5625acf49f2246866ed88140b2d90d7b7bc363de51d97a2a0966c21cf47c5c15bafe618557ed'
  override:
    '0xd692a8b22adee210234a7fb00510e300411a8b93':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: INVALID_SIGNER
  says: a holder whose code answers ERC-1271 with the magic value is still refused
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xfc85db895e070017ab9c84cb65b911d56b729ee9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: gas-all
  bytecode: '0xfc85db895e070017ab9c84cb65b911d56b729ee9'
  has: 855afa15801561354b57
  says: the recovery staticcall passes all remaining gas (GAS before STATICCALL)
  for:
  - notes
- id: approve
  call: '0xfc85db895e070017ab9c84cb65b911d56b729ee9'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8'
  from: '0xd692a8b22adee210234a7fb00510e300411a8b93'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: approve called by a holder sets its allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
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
- who: r-fc85db89, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, live path with no pause, direct approve remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok, foreign-sig and stub-1271 show an ECDSA-only permit that is live at the block with no ERC-1271 path; approve from a holder returns true, so the direct act remains"
  claims: "16ef4711425efba6954542eca8f99431ae1b9873c3f5b551ce6e0c1c0a68c46e"
related: []
---

## What happens

The Magnum ETH vault share (magETH) has a permit: a holder approves a spender with an ECDSA signature. Holders hold 501063434467125097 base units at the block and a valid permit succeeds: the path is live. A holder whose account takes real code can no longer sign one; it can still call approve.

## Evidence

- [permit](https://etherscan.io/address/0xfc85db895e070017ab9c84cb65b911d56b729ee9#code) reverts INVALID_SIGNER unless the recovered signer is the holder, even when the holder's code answers ERC-1271.
- [At the block](https://etherscan.io/address/0xfc85db895e070017ab9c84cb65b911d56b729ee9#code) a permit signed by its holder succeeds, and approve called by a holder returns true.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) recovers a signature over the holder, spender, value, nonce and deadline and reverts INVALID_SIGNER unless the recovered address is the holder named in the call; a valid signature from a fresh key succeeds at the block. The recovery is a staticcall that forwards all remaining gas. A holder whose code answers every ERC-1271 query with the magic value is still refused, and the code has no isValidSignature selector. approve sets the caller's allowance without a signature. The share supply is 501063434467125097 base units; one holder holds 500128298269370953.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: a stub holder that answers ERC-1271 is refused, and no isValidSignature selector is in the code.
- Ruled out: a fixed gas amount for the recovery: the staticcall passes all remaining gas.
- Ruled out: a dormant path: shares are held at the block and a valid permit succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
