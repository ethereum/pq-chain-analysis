---
id: contract-7381fc65-signed-shortcut-lost
format: 2
title: Trading bot's signed entry refuses an executor whose account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only an executor that moves its account to real code loses the signed entry; an unsigned entry stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7381fc65aab91274c929da65dfccf577be573fc3'
  code: bytecode
  code_url: https://etherscan.io/address/0x7381fc65aab91274c929da65dfccf577be573fc3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 518
impact: liveness
action: Send trades through the unsigned entry, not the signed one, once an executor's account takes real code.
evidence_level: bytecode
checks:
- id: sig
  bytecode: '0x7381fc65aab91274c929da65dfccf577be573fc3'
  has: 5b60006106f732868686866112c5565b9050326001600160a01b0382161461072157
  says: the signature routine is called with ORIGIN and its result must equal ORIGIN, else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x7381fc65aab91274c929da65dfccf577be573fc3'
  has: 600184828585604051600081526020016040526040516113bc9493929190615061565b6020604051602081039080840390855afa
  says: the routine calls precompile 0x01 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - what
- id: signed-entry
  bytecode: '0x7381fc65aab91274c929da65dfccf577be573fc3'
  has: 5b610273614801565b61027c326106b0565b428410156102a55760405162461bcd60e51b815260040161029c906152a0565b60405180910390fd5b6102b585602001518585856106e8565b6102bd614840565b6102c881898961072856
  says: the signed entry checks the allow list, a deadline and the signature, then calls the trade routine 0x0728
  for:
  - evidence-2
  - what
- id: unsigned
  bytecode: '0x7381fc65aab91274c929da65dfccf577be573fc3'
  has: 5b610628326106b0565b610630614840565b61063b81858561072856
  says: the unsigned entry checks only the allow list for ORIGIN, then calls the same trade routine 0x0728
  for:
  - action
  - evidence-2
  - justification
  - what
- id: whitelist
  bytecode: '0x7381fc65aab91274c929da65dfccf577be573fc3'
  has: 5b6001600160a01b03811660009081526002602052604090205460ff1661061c57
  says: the allow-list check reads a mapping at slot 2 keyed by the address
  for:
  - action
  - evidence-2
  - what
- id: dispatch-signed
  bytecode: '0x7381fc65aab91274c929da65dfccf577be573fc3'
  has: 63e8b5901f146100e357
  says: selector 0xe8b5901f is dispatched (to the signed entry)
  for:
  - what
- id: dispatch-unsigned
  bytecode: '0x7381fc65aab91274c929da65dfccf577be573fc3'
  has: 63cd0dd49a146100c357
  says: selector 0xcd0dd49a is dispatched (to the unsigned entry)
  for:
  - action
  - justification
  - what
- id: owner-gate
  bytecode: '0x7381fc65aab91274c929da65dfccf577be573fc3'
  has: 5b6000546001600160a01b038281169116148061060057506001546001600160a01b038281169116145b61061c57
  says: the owner check accepts only the addresses in slots 0 and 1
  for:
  - whose
- id: withdraw-owner
  bytecode: '0x7381fc65aab91274c929da65dfccf577be573fc3'
  has: 5b6104ba336105d756
  says: withdraw first runs the owner check on msg.sender
  for:
  - whose
- id: owner
  storage: '0x7381fc65aab91274c929da65dfccf577be573fc3'
  slot: '0x0'
  is: '0x000000000000000000000000506a1003c66d943dfee90b1173634ab62c296666'
  says: slot 0 holds the owner 0x506a1003c66d943dfee90b1173634ab62c296666
  for:
  - notes
- id: owner-listed
  storage: '0x7381fc65aab91274c929da65dfccf577be573fc3'
  slot: '0x943fbd443dd346f62641aed52f155942e6be69c3420fd3b9fa78e56db54bea8a'
  is: '0x1'
  says: the owner is on the allow list
  for:
  - notes
- id: owner-eoa
  code: '0x506a1003c66d943dfee90b1173634ab62c296666'
  is: empty
  says: the owner's account has no code at the block
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7381fc65aab91274c929da65dfccf577be573fc3'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7381fc65, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified trading bot: entry 0xe8b5901f runs a trade only if ecrecover returns tx.origin; unsigned
    entry 0xcd0dd49a runs the same trade routines for allow-listed senders. INFORMATIONAL PQ-19, candidate from
    bytecode with the open question of who else is on the allow list. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode settles it: 0xe8b5901f (0x026b) requires ecrecover == ORIGIN ('E sig') before trade 0x0728; 0xcd0dd49a (0x0258->0x061f) checks only the slot-2 allow list on ORIGIN, then 0x0728"
  claims: "09bfeaabc62e483430e55a28ba6627008ce353a3b63094723683dc846677aa09"
related: []
---

## What happens

This unverified trading contract runs trades for senders on its allow list, and one entry also requires the sender to sign the trade. A sender whose account takes real code fails that signature check; another entry runs the same trade code unsigned, and an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x7381fc65aab91274c929da65dfccf577be573fc3#code) recovers a signature with ecrecover and reverts unless the signer is the transaction's sender.
- Another entry in the [bytecode](https://etherscan.io/address/0x7381fc65aab91274c929da65dfccf577be573fc3#code) checks only the sender's allow-list entry, then calls the same trade routine.

## Reviewer notes

### Mechanism

Dispatcher: 0xe8b5901f jumps to 0x00e3 and then 0x026b; 0xcd0dd49a jumps to 0x00c3 and then 0x0258 -> 0x061f. Signed path 0x026b: checks tx.origin in the allow-list mapping at slot 2 (routine 0x06b0, revert 'e:u1'), requires the deadline argument >= block.timestamp, then 0x06e8 calls 0x12c5(tx.origin, a struct field, deadline, signature): it hashes the packed origin and the two values, accepts a 65-byte or 64-byte compact signature, calls precompile 0x01 with all gas (0x139a-0x13cd), and 0x06fa requires the recovered address to equal ORIGIN (revert 'E sig'). It then runs 0x0728 and 0x0891 (the trade). Unsigned path 0x061f: allow-list check on ORIGIN, then the same 0x0728 and 0x0891. withdraw (0xf3fef3a3 -> 0x04b1) and the arbitrary-call entry 0x4d33678a (-> 0x0132) require msg.sender to be slot 0 or slot 1 (routine 0x05d7). At the block slot 0 is 0x506a1003c66d943dfee90b1173634ab62c296666, an account without code that is on the allow list; slot 1 is 0xd7ee81c778e2a4d789b3ff19e2c0b3b00c4e79d6, no code, nonce 0. The runtime code has no SSTORE opcode in its disassembly, so the allow list and owners were set at deployment and cannot change. Under EIP-8141 an account with code sends its own frame transaction and is ORIGIN, so it keeps the unsigned entry.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or code-size branch for the signer: the recovered address is compared only with ORIGIN (0x06fa-0x0709).
- Ruled out: a fixed gas amount: the precompile call passes GAS (all remaining gas) at 0x13cc.
- Ruled out: a template match to zkLink (the old note): the code here is a trading contract with a Uniswap v4 unlockCallback, no zkLink functions.
- Ruled out: funds locked: the contract holds no ETH at the block, and the owners withdraw without any signature.

### Questions

- Which addresses besides 0x506a1003c66d943dfee90b1173634ab62c296666 are on the allow list (mapping at slot 2)? They were set at deployment, so the creation transaction or the senders of recent calls would show them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
