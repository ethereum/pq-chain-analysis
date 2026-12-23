---
id: contract-7ed67981-rotate-signer-before-migrating
format: 2
title: Withdrawal signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ed67981362846fe5c49f90c2f8c54ab1147a41d'
  label: 'deployed by BeFi Labs: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0x7ed67981362846fe5c49f90c2f8c54ab1147a41d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe848e0cb822f17be8b0df5d376946af81f08a87f'
value:
  usd: 53274
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddresses before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x7ed67981362846fe5c49f90c2f8c54ab1147a41d'
  has: 5050604051601f1901516002546001600160a01b039081169116149d
  says: after the ecrecover call the recovered address is compared with the signer in slot 2
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x7ed67981362846fe5c49f90c2f8c54ab1147a41d'
  slot: '0x2'
  is: '0x00000000000000000000000090fde08c111e0ffa728a87047e0b16418b23bd5f'
  says: the stored signer is 0x90fd...bd5f
  for:
  - what
- id: signer-eoa
  code: '0x90fde08c111e0ffa728a87047e0b16418b23bd5f'
  is: empty
  says: the signer has no code today
  for:
  - what
- id: withdrawer
  storage: '0x7ed67981362846fe5c49f90c2f8c54ab1147a41d'
  slot: '0x3'
  is: '0x0000000000000000000000005c7f5f73203fbe233943e27210be919cb2f5a2d2'
  says: the withdrawer is 0x5c7f...a2d2 and the withdrawals-blocked bit is clear
  for:
  - what
- id: setter
  bytecode: '0x7ed67981362846fe5c49f90c2f8c54ab1147a41d'
  has: 600280546001600160a01b031916
  says: setSignerAddresses overwrites slot 2 after the owner check
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x7ed67981362846fe5c49f90c2f8c54ab1147a41d'
  fn: owner()(address)
  is: '0xe848e0cb822f17be8b0df5d376946af81f08a87f'
  says: the owner is 0xe848...87f
  for:
  - action
  - justification
- id: owner-live
  nonce: '0xe848e0cb822f17be8b0df5d376946af81f08a87f'
  min: 166
  says: the owner key has sent 166 transactions
  for:
  - action
- id: tx
  tx: '0x05bf681cce85c2b411507b4806b30e0413994bf631a8f66ed8a3282a641f6ea2'
  to: '0x7ed67981362846fe5c49f90c2f8c54ab1147a41d'
  ok: true
  says: a signed withdraw call succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7ed67981, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified vault: withdraw, called by its stored withdrawer (a live account), pays out only
    with an ECDSA signature equal to the signer in slot 2 (one equality after an all-gas ecrecover); the owner (live,
    166 transactions) replaces it with setSignerAddresses and can also take tokens out alone (ownerWithdrawERC20).
    A signer that takes real code makes withdrawals revert: a migration notice (PQ-17), re-rated from the old LOW
    to INFORMATIONAL, a candidate on bytecode evidence. Nothing called it in 90 days; whose the 53,327 USDT is stays
    open. The refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (0x9003afee) requires an ecrecover result equal to slot 2 (signer, no code); owner-gated setSignerAddresses rewrites slot 2; cited tx is the withdrawer calling withdraw"
  claims: "26a055d5f64053c91bdb3de4f1a3b636dfab4a0a4a76daed4b6c54df90647faa"
related: []
---

## What happens

This vault pays out tokens when its withdrawer calls withdraw with an ECDSA signature from one stored signer key. If that key's account takes real code, signed withdrawals revert; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x7ed67981362846fe5c49f90c2f8c54ab1147a41d#code) compares the recovered address with the stored signer, which the owner can replace.
- [A signed withdrawal](https://etherscan.io/tx/0x05bf681cce85c2b411507b4806b30e0413994bf631a8f66ed8a3282a641f6ea2) sent by the withdrawer.

## Reviewer notes

### Mechanism

Unverified code. withdraw(address,uint256,address,bytes) (0x9003afee) reverts WITHDRAWALS_BLOCKED when bit 160 of slot 3 is set (it is clear at the block), reverts UNAUTHORIZED_WITHDRAWER unless the caller is the address in slot 3 (0x5c7f...a2d2), then recovers the signature through the ecrecover precompile with all remaining gas and requires the result to equal slot 2 (0x90fd...bd5f, the signer, also returned by 0x73c8e33a). setSignerAddresses(address) (0xfaa156cf) is gated by an owner check (slot 0 == CALLER) and overwrites slot 2. The owner (0xe848...87f) is an EOA with 166 transactions. The owner can also take tokens out directly with ownerWithdrawERC20 without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: the only check after the recovery is equality with slot 2.
- Ruled out: a fixed gas amount: the precompile call forwards GAS.
- Ruled out: the key already having code: the signer has no code at the block.
- Ruled out: dormancy: no call in the last 90 days per the study's lead, and the last recovery the public table shows is at block 24,123,482; the withdrawer's nonce rose from 237 to 241 since, so its key is live. Not stated on the card for lack of a check on the contract's own last call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
