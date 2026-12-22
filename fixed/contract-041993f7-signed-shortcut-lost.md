---
id: contract-041993f7-signed-shortcut-lost
format: 2
title: Owner's signed trading switch fails once the owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'Nothing is lost: the owner can open trading by a direct call, and trading is already open.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x041993f7eb920b33c85920a5021b5f243343bd8c'
  code: bytecode
  code_url: https://etherscan.io/address/0x041993f7eb920b33c85920a5021b5f243343bd8c#code
  copies: 6
  family: 98e333a1c3b3b6fb4968ebd48081f281
  upgradeable: 'no'
  admin: '0xf123cf2b0bf2c2484072ec803e67ad9058d66c6d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use openTrading from the owner's account if trading ever needs opening; the signed path adds nothing to
  it.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x041993f7eb920b33c85920a5021b5f243343bd8c'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x041993f7eb920b33c85920a5021b5f243343bd8c'
  has: 610fa96005546001600160a01b031690565b6001600160a01b0316816001600160a01b031614610ffd57
  says: the recovered address is compared with the owner stored in slot 5, else the call reverts
  for:
  - evidence-1
  - what
- id: msg
  bytecode: '0x041993f7eb920b33c85920a5021b5f243343bd8c'
  has: 70496e76616c6964207369676e6174757265
  says: the revert reason on a mismatch is "Invalid signature"
  for:
  - evidence-1
- id: typed
  bytecode: '0x041993f7eb920b33c85920a5021b5f243343bd8c'
  has: 6d456e61626c652054726164696e67
  says: the signed message contains the text "Enable Trading"
  for:
  - evidence-1
- id: set
  bytecode: '0x041993f7eb920b33c85920a5021b5f243343bd8c'
  has: 6009805461ffff60a01b191661010160a01b179055
  says: the trading flags in slot 9 are set to on
  for:
  - evidence-2
  - what
- id: permit-sel
  bytecode: '0x041993f7eb920b33c85920a5021b5f243343bd8c'
  has: 636323d7cb1461049357
  says: the signed function's selector is dispatched
  for:
  - what
- id: open
  bytecode: '0x041993f7eb920b33c85920a5021b5f243343bd8c'
  has: 5b6005546001600160a01b0316331461142f5760405162461bcd60e51b815260040161090b9061272c565b6009805461ffff60a01b191661010160a01b17905556
  says: openTrading requires the caller to be the owner in slot 5 and sets the same trading flags
  for:
  - action
  - evidence-2
  - justification
  - what
- id: open-sel
  selector: '0x041993f7eb920b33c85920a5021b5f243343bd8c'
  fn: openTrading()
  says: the code has the direct openTrading function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: active
  call: '0x041993f7eb920b33c85920a5021b5f243343bd8c'
  fn: tradingActive()(bool)
  is: true
  says: trading is already open at the block
  for:
  - justification
  - what
- id: owner
  call: '0x041993f7eb920b33c85920a5021b5f243343bd8c'
  fn: owner()(address)
  is: '0xf123cf2b0bf2c2484072ec803e67ad9058d66c6d'
  says: the owner at the block
  for:
  - action
- id: owner-eoa
  code: '0xf123cf2b0bf2c2484072ec803e67ad9058d66c6d'
  is: empty
  says: the owner is an account with no code, so it can still sign and call today
  for:
  - action
- id: no1271
  selector: '0x041993f7eb920b33c85920a5021b5f243343bd8c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-041993f7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified token (on chain name ''Elon Musk'') whose openTradingWithPermit recovers an EIP-712 ''Enable
    Trading'' signature with all gas and accepts only the stored owner; openTrading() lets the owner set the same
    flags directly, so this is a signed shortcut (PQ-19, INFORMATIONAL), moved from rotate-signer-before-migrating.
    Trading is already open at the block and no code clears that flag. Fix: the owner uses openTrading directly.
    Refuter agreed; no corrections by the reader.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rec, cmp and open show an owner-only signed trading switch beside the owner's direct openTrading; tradingActive() is true at the block"
  claims: "87a36bee705328287cb9a0468e46d7f82488ed3b3c072eaad5cf45287e44884d"
related: []
---

## What happens

This token opens trading when anyone submits a signature by its stored owner, or when the owner calls openTrading directly. If the owner's account takes real code, the signed path fails; an EIP-7702 delegation keeps working. Trading is already open.

## Evidence

- [The code](https://etherscan.io/address/0x041993f7eb920b33c85920a5021b5f243343bd8c#code) recovers the signer of an "Enable Trading" message and reverts with "Invalid signature" unless it is the owner.
- [openTrading](https://etherscan.io/address/0x041993f7eb920b33c85920a5021b5f243343bd8c#code) sets the same trading flags for the owner, with no signature.

## Reviewer notes

### Mechanism

Unverified bytecode. Selector 0x6323d7cb (4byte: openTradingWithPermit(uint8,bytes32,bytes32)) jumps to 0x0d80, which builds an EIP-712 digest (domain name "Trading Token", version "1", struct text "Enable Trading"), calls the ecrecover precompile with all gas (0x0f64-0x0f7a), compares the result with slot 5 (the owner, owner() at the block) and reverts "Invalid signature" on mismatch (0x0f98-0x0ffc). On a match it sets bits 0xa0 (tradingActive) and 0xa8 (swap enabled) of slot 9 (0x1000-0x1014). openTrading() (0xc9567bf9 -> 0x1405) requires caller == slot 5 and writes the same two bits. Only those two places write bit 0xa0, and both set it to 1, so trading cannot be closed again; bit 0xa8 also has an owner-only setter (0x1179). The owner is an account with no code and nonce 7 at the block; transferOwnership and renounceOwnership exist.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: the row's old root issue (a stored key to rotate): the owner can do the same act by the direct openTrading call, so the code shows a signed shortcut, not a key the contract depends on.
- Ruled out: an ERC-1271 path for an owner with real code: the code has no isValidSignature selector.
- Ruled out: a failure with nobody migrating: the precompile gets all remaining gas (GAS before STATICCALL), and the dossier lists no replays.
- Ruled out: a proxy: the tool read no proxy and the code has no DELEGATECALL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
