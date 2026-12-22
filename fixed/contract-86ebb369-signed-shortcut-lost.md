---
id: contract-86ebb369-signed-shortcut-lost
format: 2
title: Token owner loses its signed trading switch if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the same act stays open to it by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86ebb369a06f91cad145ff90261deb08bb49c45e'
  code: bytecode
  code_url: https://etherscan.io/address/0x86ebb369a06f91cad145ff90261deb08bb49c45e#code
  copies: 2
  family: dc04b7337ab56384ca4da5cfb05c85eb
  upgradeable: 'no'
  admin: '0x08efb89d18551b64bd0df631cfdc4b79ced0d0eb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use enableTrading or updateSwapEnabled directly, not a signed enableTradingWithPermit, once the owner account
  moves to real code.
evidence_level: bytecode
checks:
- id: selpermit
  selector: '0x86ebb369a06f91cad145ff90261deb08bb49c45e'
  fn: enableTradingWithPermit(uint8,bytes32,bytes32)
  says: the code has the signed function enableTradingWithPermit
  for:
  - what
- id: recover
  bytecode: '0x86ebb369a06f91cad145ff90261deb08bb49c45e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signed function calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmpowner
  bytecode: '0x86ebb369a06f91cad145ff90261deb08bb49c45e'
  has: 6115016005546001600160a01b031690565b6001600160a01b0316816001600160a01b031614611555
  says: the recovered address is compared with the owner stored in slot 5, else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  call: '0x86ebb369a06f91cad145ff90261deb08bb49c45e'
  fn: enableTradingWithPermit(uint8,bytes32,bytes32)()
  args:
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: Invalid signature
  says: a signature that does not recover to the owner is refused with 'Invalid signature'
  for:
  - what
- id: permitsets
  bytecode: '0x86ebb369a06f91cad145ff90261deb08bb49c45e'
  has: 5b5050600e805462ffff00191662010100179055
  says: after a matching signature, slot 14 gets bytes 1 and 2 (tradingActive, swapEnabled) set to true
  for:
  - evidence-1
  - what
- id: seldirect
  selector: '0x86ebb369a06f91cad145ff90261deb08bb49c45e'
  fn: enableTrading()
  says: the code has the direct function enableTrading
  for:
  - what
- id: directsets
  bytecode: '0x86ebb369a06f91cad145ff90261deb08bb49c45e'
  has: 6005546001600160a01b03163314610ff65760405162461bcd60e51b81526004016109f2906129b2565b600e805462ffff0019166201010017905556
  says: a function gated on msg.sender == owner (slot 5) sets the same two flags in slot 14, with no check of the
    caller's code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: swapset
  bytecode: '0x86ebb369a06f91cad145ff90261deb08bb49c45e'
  has: a01b031633146110d15760405162461bcd60e51b81526004016109f2906129b2565b600e8054911515620100000262ff000019909216919091179055
  says: an owner-gated function sets byte 2 of slot 14 (swapEnabled) from its argument, on or off
  for:
  - action
  - justification
  - what
- id: swapoff
  call: '0x86ebb369a06f91cad145ff90261deb08bb49c45e'
  data: '0x924de9b70000000000000000000000000000000000000000000000000000000000000000'
  from: '0x08efb89d18551b64bd0df631cfdc4b79ced0d0eb'
  is: ''
  says: the owner can call updateSwapEnabled(false) at the block
  for:
  - action
  - what
- id: owner
  call: '0x86ebb369a06f91cad145ff90261deb08bb49c45e'
  fn: owner()(address)
  is: '0x08efb89d18551b64bd0df631cfdc4b79ced0d0eb'
  says: the owner at the block
  for:
  - what
- id: ownerslot
  storage: '0x86ebb369a06f91cad145ff90261deb08bb49c45e'
  slot: 5
  is: '0x08efb89d18551b64bd0df631cfdc4b79ced0d0eb'
  says: slot 5, which the signed and direct functions compare with, holds the owner
  for:
  - what
- id: ownereoa
  code: '0x08efb89d18551b64bd0df631cfdc4b79ced0d0eb'
  is: empty
  says: the owner has no code at the block
  for:
  - justification
- id: ownernonce
  nonce: '0x08efb89d18551b64bd0df631cfdc4b79ced0d0eb'
  is: 9
  says: the owner key has sent 9 transactions, so it is live
  for:
  - justification
- id: flags
  storage: '0x86ebb369a06f91cad145ff90261deb08bb49c45e'
  slot: 14
  is: '0x010100'
  says: slot 14 has tradingActive and swapEnabled set and limitsInEffect cleared
  for:
  - what
- id: trading
  call: '0x86ebb369a06f91cad145ff90261deb08bb49c45e'
  fn: tradingActive()(bool)
  is: true
  says: trading is on at the block
  for:
  - what
- id: swap
  call: '0x86ebb369a06f91cad145ff90261deb08bb49c45e'
  fn: swapEnabled()(bool)
  is: true
  says: swaps are on at the block
  for:
  - what
- id: directowner
  call: '0x86ebb369a06f91cad145ff90261deb08bb49c45e'
  data: '0x8a8c523c'
  from: '0x08efb89d18551b64bd0df631cfdc4b79ced0d0eb'
  is: ''
  says: the owner can call enableTrading directly at the block
  for:
  - action
  - justification
  - what
- id: directother
  call: '0x86ebb369a06f91cad145ff90261deb08bb49c45e'
  data: '0x8a8c523c'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: enableTrading is owner-only
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-86ebb369-2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost, PQ-19, INFORMATIONAL, a candidate from bytecode. The author first
    proposed not affected; the first refuter objected that the live owner key loses a signed shortcut while keeping
    direct calls, which patterns.md files as PQ-19, and the reader sent the draft back. The token''s enableTradingWithPermit
    recovers a fixed message with all gas and requires the owner (slot 5); enableTrading and updateSwapEnabled stay
    as direct owner calls; both flags are on at the block (slot 14 = 0x010100), so the signed path is dormant, not
    closed. The second refuter agreed with the rewritten card.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enableTradingWithPermit (0x12de) recovers via ecrecover, compares with slot 5 owner and sets slot 14 flags; enableTrading and updateSwapEnabled do the same for the owner directly"
  claims: "91d5aa98107ec91e2117b0845cd20dfd0b77efb9091cb627ef0d613525268d26"
related: []
---

## What happens

Anyone can submit the owner's signature to enableTradingWithPermit, which turns trading and swaps on. An owner whose account takes real code loses this; its direct calls enableTrading and updateSwapEnabled still work. Both flags are on at the block, so the signed path is dormant, not closed.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x86ebb369a06f91cad145ff90261deb08bb49c45e#code) recovers the signer with ecrecover and requires it to equal owner(); enableTrading sets the same flags.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. enableTradingWithPermit(uint8,bytes32,bytes32) hashes a fixed message, calls the ecrecover precompile with all remaining gas, compares the result with the owner in slot 5 and reverts with 'Invalid signature' on a mismatch; on a match it sets bytes 1 and 2 of slot 14 (tradingActive, swapEnabled). There is no nonce and no deadline, so a signature once given can be resubmitted by anyone. enableTrading() sets the same two bytes when msg.sender equals slot 5, and updateSwapEnabled(bool) sets byte 2 from its argument under the same caller check; neither checks the caller's code. At the block slot 14 is 0x010100: trading and swaps are on, limits off. The owner 0x08efb89d18551b64bd0df631cfdc4b79ced0d0eb has no code and has sent 9 transactions, so its key is live. If it turns swaps off, the signed path can turn them on again; trading has no off switch in the decompiled code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: removal: the owner key is live (no code, nonce 9) and swaps can be turned off by updateSwapEnabled(false), so the signed path is dormant, not closed.
- Ruled out: an ERC-1271 or code-size branch for an owner with code: the recovered address is compared directly with slot 5 and nothing else is asked.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas, so nothing breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
