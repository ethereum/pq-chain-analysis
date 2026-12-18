---
id: darksuperbunnies-32895105-signed-shortcut-lost
format: 2
title: DarkSuperBunnies holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay path breaks, and only for a holder whose account takes real code; direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32895105b3a65da694c63a3f5f7347d5ebf07f07'
  name: DarkSuperBunnies
  code: verified
  code_url: https://etherscan.io/address/0x32895105b3a65da694c63a3f5f7347d5ebf07f07#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd40135df587ab99282a52b17f5d73269e650942f'
value:
  usd: 105
  basis: held
activity:
  txs_90d: 86
impact: liveness
action: Call the token directly from the holder's own account instead of signing relayed calls once it takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x32895105b3a65da694c63a3f5f7347d5ebf07f07'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 103
  has: ecrecover(
  says: the relayed call is accepted only when ecrecover returns the named user
  for:
  - evidence-1
  - justification
  - what
- id: selfcall
  source: '0x32895105b3a65da694c63a3f5f7347d5ebf07f07'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 60
  - 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract calls itself with the user's address appended
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x32895105b3a65da694c63a3f5f7347d5ebf07f07'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 10
  - 21
  has: sender = payable(msg.sender);
  says: outside a self-call the sender is the direct caller, so each function also works by a direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x32895105b3a65da694c63a3f5f7347d5ebf07f07'
  fn: totalSupply()(uint256)
  is: '4382'
  says: 4382 tokens exist at the block
  for:
  - notes
- id: owner
  call: '0x32895105b3a65da694c63a3f5f7347d5ebf07f07'
  fn: owner()(address)
  is: '0xd40135df587ab99282a52b17f5d73269e650942f'
  says: the owner is set
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-32895105-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: executeMetaTransaction (NativeMetaTransaction.sol, lines 32-66) builds a typed hash of the user''s
    nonce, address and calldata, requires that ecrecover of the given r, s, v equals userAddress (verify, lines
    88-104), bumps the nonce and calls address(this) with the calldata and userAddress appended. _msgSender (ERC721Tradable.sol,
    line 123) reads that appended address when the caller is the contract itself, else msg.sender (ContentMixin.sol,
    lines 10-21). So every relayed function is the same function the holder can call directly from its own account.
    INFORMATIONAL PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The source checks show that executeMetaTransaction accepts only an ecrecover match with the named user and self-calls with that user appended, and that _msgSender falls back to msg.sender, so direct calls stay open. That is PQ-19, a migration notice, INFORMATIONAL with liveness impact, as the rules say."
  claims: "058aa74cacec249fb813d38457ea83fcb8f24df05e9643ba038c593cd950d31a"
related: []
---

## What happens

This NFT contract runs a call that a holder signed and a relayer sends, acting as that holder. A holder whose account takes real code can no longer sign such calls; an EIP-7702 delegation keeps working, and the holder can still call every function directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x32895105b3a65da694c63a3f5f7347d5ebf07f07#code) accepts the call only if ecrecover returns the named user, then calls itself as that user.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 32-66) builds a typed hash of the user's nonce, address and calldata, requires that ecrecover of the given r, s, v equals userAddress (verify, lines 88-104), bumps the nonce and calls address(this) with the calldata and userAddress appended. _msgSender (ERC721Tradable.sol, line 123) reads that appended address when the caller is the contract itself, else msg.sender (ContentMixin.sol, lines 10-21). So every relayed function is the same function the holder can call directly from its own account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verify compares the ecrecover result only (lines 96-103)
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas
- Ruled out: a dead contract: totalSupply is 4382 and the owner is set at the block

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
