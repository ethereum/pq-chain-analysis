---
id: contract-0a189dd1-rotate-signer-before-migrating
format: 2
title: Signed calls accept only a listed ECDSA signer; none is listed yet
status: confirmed
severity: INFORMATIONAL
justification: A listed signer whose account takes real code stops counting; the owner replaces it. No signer is listed yet.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0a189dd1b9e5fac0a12084bc2b32cc2496596a7c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0a189dd1b9e5fac0a12084bc2b32cc2496596a7c#code
  proxy_of: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3684e3a73b23019142339738c29b3b1558747481"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: List only signers that will not take real code; rotate one through the owner's setter before its account does.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: "0x0a189dd1b9e5fac0a12084bc2b32cc2496596a7c"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000398e1603c4f2aa8c7745001be9898be45e8ee214"
  says: the proxy's EIP-1967 slot names the implementation 0x398e1603
  for: [what, proxy_of, upgradeable]
- id: owner
  call: "0x0a189dd1b9e5fac0a12084bc2b32cc2496596a7c"
  fn: owner()(address)
  is: "0x3684e3a73b23019142339738c29b3b1558747481"
  says: the proxy's owner is 0x3684e3a7
  for: [admin, justification, action, evidence-2]
- id: owner-slot
  storage: "0x0a189dd1b9e5fac0a12084bc2b32cc2496596a7c"
  slot: "0x64aa2f2234aa5089699383930b91bd6ffcdd06328b8fae7bafded7ceb6610348"
  is: "0x0000000000000000000000003684e3a73b23019142339738c29b3b1558747481"
  says: the owner is stored in slot 0x64aa…0348, the slot the owner check below reads
  for: [admin, what]
- id: owner-code
  code: "0x3684e3a73b23019142339738c29b3b1558747481"
  is: empty
  says: the owner account has no code
  for: [justification, action]
- id: owner-nonce
  nonce: "0x3684e3a73b23019142339738c29b3b1558747481"
  is: 109
  says: the owner account has sent 109 transactions, so it is live
  for: [justification, action]
- id: owner-check
  bytecode: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  has: "5b6001600160a01b037f64aa2f2234aa5089699383930b91bd6ffcdd06328b8fae7bafded7ceb661034854163303610cf657"
  says: the owner check reverts unless msg.sender is the address in slot 0x64aa…0348
  for: [admin, what]
- id: upgrade-sel
  bytecode: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  has: "634f1ef286146119de57"
  says: the dispatcher carries the UUPS upgradeToAndCall selector 0x4f1ef286
  for: [upgradeable]
- id: upgrade-owner
  bytecode: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  has: "611a21612de0565b"
  says: the upgrade function calls the owner check
  for: [upgradeable, admin]
- id: trailer
  bytecode: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  has: "6354525347903560e01c0361469f57"
  says: the signed entry points revert unless the calldata ends with the magic word 0x54525347 ("TRSG")
  for: [what, evidence-1]
- id: recover
  bytecode: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  has: "5260015afa15610b43575f516001600160a01b038116159081156146c757"
  says: the signer is recovered with ecrecover (a static call to address 1 with all gas) and cut to an address
  for: [what, evidence-1]
- id: no-1271
  bytecode: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  has: "1626ba7e"
  absent: true
  says: no ERC-1271 selector appears
  for: [what, evidence-1]
- id: no-1271-shift
  bytecode: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  has: "630b135d3f60e11b"
  absent: true
  says: nor is that selector built by a shift
  for: [what, evidence-1]
- id: allow-check
  bytecode: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  has: "5b60ff9150614705906001600160a01b03165f527f64aa2f2234aa5089699383930b91bd6ffcdd06328b8fae7bafded7ceb661035b60205260405f2090565b5416155f61469856"
  says: the recovered address must have a non-zero low byte in its entry of the mapping at slot 0x64aa…035b
  for: [what, evidence-1, notes]
- id: allow-revert
  bytecode: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  has: "5b5061469f57565b7f0d44954f"
  says: otherwise the call reverts with error 0x0d44954f; a valid signer lets it continue
  for: [what, notes]
- id: entry-sel
  bytecode: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  has: "63aaa8ade81461075e57"
  says: the dispatcher carries the entry point 0xaaa8ade8
  for: [what]
- id: entry-trailer
  bytecode: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  has: "610ad157604861080f61459a565b"
  says: that entry point calls the trailer check (pc 0x459a) after its header checks, and continues at pc 0x080f
  for: [what, notes]
- id: slot-fn
  bytecode: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  has: "5b6001600160a01b03165f527f64aa2f2234aa5089699383930b91bd6ffcdd06328b8fae7bafded7ceb661035b60205260405f209056"
  says: the slot function at pc 0x0529 keys the same mapping, at slot 0x64aa…035b, by address
  for: [what, notes]
- id: set-sel
  bytecode: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  has: "6333778b84146122ea57"
  says: the dispatcher carries the setter 0x33778b84
  for: [what, action]
- id: set-owner
  bytecode: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  has: "61232d612de0565b821515"
  says: the setter calls the owner check first
  for: [what, action, justification]
- id: set-write
  bytecode: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  has: "610ef8610529"
  says: the setter writes each address's entry through the slot function at pc 0x0529
  for: [what, notes]
- id: set-event
  bytecode: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  has: "7f805c01bfc7d25e91ed5766cd0065d4eb0120230c96dcd92112b41545816cd062"
  says: the setter logs event 0x805c01bf… for each address
  for: [what, evidence-2, justification]
- id: view-sel
  bytecode: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  has: "63e5e1f8771461050857"
  says: the dispatcher carries the view 0xe5e1f877, which reads the same mapping through the slot function
  for: [what, evidence-2]
- id: owner-listed
  call: "0x0a189dd1b9e5fac0a12084bc2b32cc2496596a7c"
  data: "0xe5e1f8770000000000000000000000003684e3a73b23019142339738c29b3b1558747481"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the view answers false for the owner
  for: [what, evidence-2, justification]
- id: no-signer-1
  logs: "0x0a189dd1b9e5fac0a12084bc2b32cc2496596a7c"
  topic: "0x805c01bfc7d25e91ed5766cd0065d4eb0120230c96dcd92112b41545816cd062"
  from: 26585236
  to: 26587235
  count: 0
  says: the setter's event has no log in blocks 26,585,236 to 26,587,235, from the deployment block
  for: [what, evidence-2, justification]
- id: no-signer-2
  logs: "0x0a189dd1b9e5fac0a12084bc2b32cc2496596a7c"
  topic: "0x805c01bfc7d25e91ed5766cd0065d4eb0120230c96dcd92112b41545816cd062"
  from: 26587236
  to: 26589235
  count: 0
  says: nor in blocks 26,587,236 to 26,589,235
  for: [what, evidence-2, justification]
- id: no-signer-3
  logs: "0x0a189dd1b9e5fac0a12084bc2b32cc2496596a7c"
  topic: "0x805c01bfc7d25e91ed5766cd0065d4eb0120230c96dcd92112b41545816cd062"
  from: 26589236
  to: 26590000
  count: 0
  says: nor in blocks 26,589,236 to 26,590,000
  for: [what, evidence-2, justification]
- id: type-check
  bytecode: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  has: "5b9195909390915f19011561334c57630aec9e7960e41b5f52600160045260245ffd"
  says: the order decoder accepts an order that is not type 3 only if it is type 1, else it reverts with error 0xaec9e790(1)
  for: [notes]
- id: type-2
  call: "0x0a189dd1b9e5fac0a12084bc2b32cc2496596a7c"
  data: "0x61461954020001000100000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0xaec9e7900000000000000000000000000000000000000000000000000000000000000001"
  says: a type-2 order is refused with that error
  for: [notes]
- id: caller-list
  bytecode: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  has: "5b5060ff6143d9336001600160a01b03165f527f64aa2f2234aa5089699383930b91bd6ffcdd06328b8fae7bafded7ceb661035660205260405f2090565b54161561342456"
  says: an unsigned order needs msg.sender's entry in the mapping at slot 0x64aa…0356 to be set
  for: [what, notes]
- id: unlisted-caller
  call: "0x0a189dd1b9e5fac0a12084bc2b32cc2496596a7c"
  data: "0x61461954010002010001000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0x8e4a23d6000000000000000000000000000000000000000000000000000000000000beef"
  says: a type-1 order from a caller not on that list is refused with an unauthorized error naming the caller
  for: [what, notes]
- id: caller-setter
  bytecode: "0x398e1603c4f2aa8c7745001be9898be45e8ee214"
  has: "7fa49dcb99ff1593e316d0955614d970424bf97f34f406b6b75297ddb7e315b7db60206001600160a01b03610eb16126bd565b93610eba612de056"
  says: the caller-list setter 0x9cae6eae calls the owner check and logs event 0xa49dcb99
  for: [notes]
- id: owner-not-caller
  storage: "0x0a189dd1b9e5fac0a12084bc2b32cc2496596a7c"
  slot: "0x4058c90e8cf13541e4d00858c1295045b53bf9bcc7e42477641a928a998b02e4"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the owner's entry in the caller list is empty
  for: [notes]
- id: no-caller-1
  logs: "0x0a189dd1b9e5fac0a12084bc2b32cc2496596a7c"
  topic: "0xa49dcb99ff1593e316d0955614d970424bf97f34f406b6b75297ddb7e315b7db"
  from: 26585236
  to: 26587235
  count: 0
  says: the caller-list setter logged nothing in blocks 26,585,236 to 26,587,235
  for: [notes]
- id: no-caller-2
  logs: "0x0a189dd1b9e5fac0a12084bc2b32cc2496596a7c"
  topic: "0xa49dcb99ff1593e316d0955614d970424bf97f34f406b6b75297ddb7e315b7db"
  from: 26587236
  to: 26589235
  count: 0
  says: the caller-list setter logged nothing in blocks 26,587,236 to 26,589,235
  for: [notes]
- id: no-caller-3
  logs: "0x0a189dd1b9e5fac0a12084bc2b32cc2496596a7c"
  topic: "0xa49dcb99ff1593e316d0955614d970424bf97f34f406b6b75297ddb7e315b7db"
  from: 26589236
  to: 26590000
  count: 0
  says: the caller-list setter logged nothing in blocks 26,589,236 to 26,590,000
  for: [notes]
sources:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a271b9-5410-776f-b05e-53c3a9be1f92, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Recover, allow-check and no-1271 bytecode checks show an ecrecover-only signer list; the setter's events and owner-listed show none listed, live owner can set one"
  claims: "d357993c42097ca711069fe82e7c0818dd4c928d3cbc113cdc67b6a824c1ab9e"
related: []
---

## What happens

This proxy's signed entry points need a signed trailer on the calldata. The signer is recovered with ecrecover, with no ERC-1271 path, and must be on a signer list that its owner fills. The owner's setter has logged no signer yet, so it sits dormant.

## Evidence

- [The implementation](https://etherscan.io/address/0x398e1603c4f2aa8c7745001be9898be45e8ee214#code) recovers the trailer's signer with ecrecover and reverts unless that address is on the signer list.
- [The proxy's events](https://etherscan.io/address/0x0a189dd1b9e5fac0a12084bc2b32cc2496596a7c#events) show the signer setter has never logged a signer since deployment; the owner is not on the list.

## Reviewer notes

### Mechanism

The proxy (EIP-1967, implementation 0x398e1603, UUPS) runs packed-calldata entry points. The upgrade function 0x4f1ef286 and the signer setter 0x33778b84 call the owner check at pc 0x2de0 (msg.sender against slot 0x64aa…0348). The trailer check at pc 0x459a is called by 0xaaa8ade8 after its header checks and by the order decoder at pc 0x3268 (0x61461954) for type-3 orders. It needs 200+ bytes of calldata ending in "TRSG", a block-number deadline, r and an EIP-2098 s/v word. The digest covers the calldata between selector and trailer plus msg.sender. ecrecover (address 1, all gas) gives the signer, which must be non-zero with a set entry in the signer list at slot 0x64aa…035b, else revert 0x0d44954f. Setter 0x33778b84(address[], bool), owner only, logs 0x805c01bf… per address; view 0xe5e1f877. After a valid trailer 0xaaa8ade8 reads balances of this contract and the caller, delegatecalls a module from transient storage, compares balance changes with calldata amounts and logs an event.

### Checks

- Block 26,590,000. Created in block 26,585,236 by the owner through the CREATE2 factory 0x4e59…956c; that transaction holds all its logs (upgrade, owner, init, config, 31 adapter registrations); no log of any topic follows to the block (three windows).
- Signer setter: no log since deployment; the owner is not listed. ERC-1271 absent in both forms; ecrecover gets all gas.
- Order types (disassembly, calls at the block): type 3 needs the signed trailer; type 1 needs msg.sender on a caller list at slot 0x64aa…0356 (setter 0x9cae6eae, owner only, no log since deployment, owner not on it); other types revert. Flag combinations tried on a fork reached no other path.
- Adapters: all 31 were disassembled; none has an SSTORE, DELEGATECALL, CALLCODE or SELFDESTRUCT opcode (some TSTORE), so none can write the signer list.
- Pattern: step 3 of "Choosing between patterns", a stored list the owner can replace; dormant while the list is empty.
- Whose: left empty, as the proxy holds $0 at the block; the owner (no code, 109 transactions) is live, so a listed signer can be replaced.

### History

- 2026-12-11: judged from the runtime bytecode at block 26,590,000 (task #561, row 470). First read pcs 0x46c7-0x4704 as a used-nonce check; corrected: it is the signer list.
- 2026-12-11: read by skylenet:T-01a26390-8a69-7278-8f05-5758cc02d373 (task #1706): order type 1 skips the trailer but needs a listed caller (none listed); no adapter writes storage; both questions answered; stays a candidate on whose.
- 2026-12-13: checked by skylenet:T-01a271b9-5410-776f-b05e-53c3a9be1f92 (task #2432): facts and checks re-read at the block; whose stays empty since the proxy holds $0, which closes the last question; INFORMATIONAL kept; confirmed.
- 2026-12-28: re-read for issue #6132. Holds.
