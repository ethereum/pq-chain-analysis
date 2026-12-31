---
id: preimageoracle-8b6aa40c-fault-proof-precompile
format: 2
title: "HashKey Chain's next dispute game would read L1's empty recovery answers"
status: confirmed
severity: LOW
justification: "No withdrawal counts on that game yet, so nothing can be taken; once one does, a wrong verdict can pay out."
category: voided-by-migration
pattern: PQ-22
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x8b6aa40c7fbef3f1d66959556d8c81646c4bdf15"
  name: "PreimageOracle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8b6aa40c7fbef3f1d66959556d8c81646c4bdf15#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 0
  last:
impact: liveness
action: "Before withdrawals count on game type 8, ship a fault-proof program that doesn't ask L1's ecrecover for its answers."
evidence_level: source
checks:
- id: code
  code: "0x8b6aa40c7fbef3f1d66959556d8c81646c4bdf15"
  is: contract
  bytes: 14651
  says: "the address holds this much runtime code: a deployed contract, not an empty account"
  for: [what, evidence-1]
- id: loader
  selector: "0x8b6aa40c7fbef3f1d66959556d8c81646c4bdf15"
  fn: loadPrecompilePreimagePart(uint256,address,uint64,bytes)
  says: "the code has the function that loads a precompile's answer for a caller-chosen precompile"
  for: [what]
- id: site
  bytecode: "0x8b6aa40c7fbef3f1d66959556d8c81646c4bdf15"
  has: "63dd629f866000526004601cfd5b6000808783601c018c5afa"
  says: "the code holds the compiled loader call-site: the static call and its stored answer"
  for: [what, action]
- id: factory-type8
  call: "0x04ec030f362ce5a0b5fe2d4b4219f287c2ebde50"
  fn: "gameImpls(uint32)(address)"
  args: [8]
  is: "0x0c080a342a929fe17654742965c5371268bd6ace"
  says: "HashKey Chain's game factory has a game of type 8"
  for: [what, justification, evidence-2, notes]
- id: factory-type8-vm
  call: "0x04ec030f362ce5a0b5fe2d4b4219f287c2ebde50"
  data: "0x74cc86ac0000000000000000000000000000000000000000000000000000000000000008"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007c03fa849e00f1be0121ca751ca861f15ea3937974a9f55a445d58832347b47a61e94733419359128180b424dd2aa1c18d156e176d32edaf1f3e4c3389b47700a1dd4c6c21675e50f2bb70d595147a141e268532bfef61a8c25054d26d00000000000000000000000000000000000000000000000000000000000000b100000000"
  says: "its settings name the virtual machine 0xe9473341, and no proposer or challenger"
  for: [what, evidence-2, notes]
- id: vm-oracle
  call: "0xe94733419359128180b424dd2aa1c18d156e176d"
  fn: "oracle()(address)"
  is: "0x8b6aa40c7fbef3f1d66959556d8c81646c4bdf15"
  says: "that virtual machine reads preimages from this contract"
  for: [what, justification, evidence-2, notes]
- id: portal-factory
  call: "0xe7aa79b59cac06f9706d896a047feb9d3bda8bd3"
  fn: "disputeGameFactory()(address)"
  is: "0x04ec030f362ce5a0b5fe2d4b4219f287c2ebde50"
  says: "HashKey Chain's withdrawals are proven by games of that factory"
  for: [what, justification, notes]
- id: portal-respects
  call: "0xe7aa79b59cac06f9706d896a047feb9d3bda8bd3"
  fn: "respectedGameType()(uint32)"
  is: 1
  says: "withdrawals count only games of type 1, not type 8"
  for: [what, justification, action, evidence-3, notes]
- id: type8-set
  tx: "0x585602afdd8af8da8e23ebe85bf881f438e0a5953b5518dd67675adf5d42a2d5"
  ok: true
  says: "the factory's owner set type 8 in block 26,639,965"
  for: [notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for: [what, justification, notes]
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: loader present, type 8 on factory reads this oracle, portal counts only type 1 (respectedGameType 1), nothing can be taken; header facts settle; LOW fits as stated."
  claims: "b7791c5d6ddf4f7a0632f4a058441f83946a05f09f98db1b52bf1b10a13e5032"
related: []
---

## What happens

This contract keeps a precompile's answers for dispute games. HashKey Chain's factory has a game type that reads it, but withdrawals don't count on that type yet. After EIP-8151, recovering an account with real code on L1 stores an empty answer, while the chain got the address.

## Evidence

- The [verified source](https://etherscan.io/address/0x8b6aa40c7fbef3f1d66959556d8c81646c4bdf15#code) holds the loader that stores a precompile's answer.
- [HashKey Chain's factory](https://etherscan.io/address/0x04ec030f362ce5a0b5fe2d4b4219f287c2ebde50#readContract) sets game type 8 to a virtual machine whose oracle is this contract.
- [Its portal](https://etherscan.io/address/0xe7aa79b59cac06f9706d896a047feb9d3bda8bd3#readProxyContract) counts only games of type 1.

## Reviewer notes

### Mechanism

`loadPrecompilePreimagePart` hashes the precompile address, the required gas and the input into a type-6 key, static-calls the precompile named in the call with the gas the caller names, and stores the status byte and the output as the preimage. A fault-proof program running on a chain that has migrated its accounts would ask for `ecrecover` this way; the on-chain step then reads the stored answer. The key holds no L1 account state, so after EIP-8151 the stored answer for a recovery of an address with real code on L1 is empty, while the L2 execution, which never saw that code, got the address. No dispute game reads from this copy at the block: the trace index holds no call to it in the 90 days to the block. Rated LOW because no dispute game reads this copy at the block; the carded findings rate the systems that do.

### Checks
- Who reads it: the settings of HashKey Chain's game type 8 name the virtual machine 0xe9473341, which reads this oracle. The portal's guardian can make type 8 count by one setting; then the card is HIGH, as for the oracles whose games anyone can play. Until then LOW: no money rests on such a game.
- eth_getCode at block 26,650,000: 14,651 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x8b6aa40c7fbef3f1d66959556d8c81646c4bdf15: verified, name PreimageOracle
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- activity (txs_90d=0, last=None) given by the caller
- Found by the task #3541 scan: loader-signature scan (4-arg loader); the trace index (XATU, mainnet, to the scan block) holds no call to this address in the 90 days to block 26,650,000.
- `tools/find.py` had no card for this address under any pattern when filed.

### History
- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: judged from the task #3541 scan (bytecode, selector and trace reads above).
- 2026-12-18: the same code also runs at 0x5431da1e79ecca31714bf2e8094b24e3ce4c3e7d and 0x5b9bef4d8c36fb013c70d0a6f455807c6bd5270b, which have their own cards (preimageoracle-5431da1e- and preimageoracle-5b9bef4d-fault-proof-precompile), per task #3541.
- 2026-12-29: "No dispute game reads it" was wrong: HashKey Chain's factory has had a game type on it since block 26,639,965. Withdrawals don't count on that type, so LOW stays; the impact is filled and the questions closed (#6034).
