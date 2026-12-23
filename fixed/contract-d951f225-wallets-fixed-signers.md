---
id: contract-d951f225-wallets-fixed-signers
format: 2
title: One-owner wallet locks its funds once its owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if its one owner moves to real code; no function can replace that owner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd951f22596fa1a9400fd831395c0824c4bc6cbc4'
  code: bytecode
  code_url: https://etherscan.io/address/0xd951f22596fa1a9400fd831395c0824c4bc6cbc4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have the owner sign the wallet's funds out to a wallet with replaceable owners before moving its account
  to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xd951f22596fa1a9400fd831395c0824c4bc6cbc4'
  has: 5afa158015610aa557
  says: each signature is recovered by a static call to the precompile that forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: owner
  bytecode: '0xd951f22596fa1a9400fd831395c0824c4bc6cbc4'
  has: 6001600160a01b0316816001600160a01b0316118015610aea57506001600160a01b03811660009081526002602052604090205460ff16
  says: each recovered address must exceed the previous one and be flagged in the isOwner mapping (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: nonceonly
  bytecode: '0xd951f22596fa1a9400fd831395c0824c4bc6cbc4'
  has: '600080546001019055'
  says: execute increments the nonce in slot 0, the only storage write in the runtime code
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0xd951f22596fa1a9400fd831395c0824c4bc6cbc4'
  has: 6080604052600436106101095760003560e01c8063877ba46a11610095578063a0e67e2b11610064578063a0e67e2b14610557578063affed0e0146105bc578063ba9a91a5146105d1578063cd2cc740146105e6578063f698da25146105fb57610109565b8063877ba46a146102bb5780639babdd40146102d05780639e4e7318146102e5578063a0ab9653146102fa57610109565b80632dc41eae116100dc5780632dc41eae146102205780632f54bf6e1461023557806342cde4e81461027c5780635b768ee914610291578063619c1295146102a657610109565b806304622c2e146101455780630c8bd6701461016c5780631279991b146101f65780631ed23c8c1461020b57
  says: 'the dispatcher lists 18 functions: execute and views only; none sets owners or threshold'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: thr
  call: '0xd951f22596fa1a9400fd831395c0824c4bc6cbc4'
  fn: threshold()(uint256)
  is: '1'
  says: one owner signature is needed
  for:
  - evidence-1
  - justification
  - what
- id: owners
  call: '0xd951f22596fa1a9400fd831395c0824c4bc6cbc4'
  data: '0xa0e67e2b'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000028ce9793123344cde592f393b96a8368c1b0abb'
  says: getOwners returns one owner, 0x028ce9793123344cde592f393b96a8368c1b0abb
  for:
  - action
  - what
- id: isown
  call: '0xd951f22596fa1a9400fd831395c0824c4bc6cbc4'
  fn: isOwner(address)(bool)
  args:
  - '0x028ce9793123344cde592f393b96a8368c1b0abb'
  is: 'true'
  says: the owner is flagged in isOwner
  for:
  - action
  - what
- id: ocode
  code: '0x028ce9793123344cde592f393b96a8368c1b0abb'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd951f22596fa1a9400fd831395c0824c4bc6cbc4'
  is: '41999999999798'
  says: the wallet holds about 0.00004 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-d951f225, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 1-of-1 SimpleMultiSig-style wallet (bytecode, decompile): execute needs an ECDSA signature
    recovered with all gas from an owner in isOwner; the only storage write is the nonce, so the owner set at deployment
    cannot change; no ERC-1271. Owner 0x028ce979... has no code and is live (22 txs). Holds about 0.00004 ETH; nonce
    2. Locks only if the owner moves its account to real code: migration notice PQ-17 INFORMATIONAL, re-rated from
    HIGH. Refuter agrees; no corrections.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks: owner fixed (only nonce written), ECDSA recovery with all gas against isOwner, no 1271; owner live"
  claims: "77db4df26a85dba114eccfb577b40326c0235a3c87c0d5545b3be07af2fad2a7"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the one owner loses, and it sends the transaction itself: execute checks the caller only against its executor argument (disassembly 0x08b9 CALLER EQ, else a zero executor), then recovers the owner with all gas (0x0a93 GAS STATICCALL), so the owner's wallet vouches in its own call; the payout CALL (0x0c68) uses the signed gasLimit to any destination, so nothing else locks."
related: []
---

## What happens

This wallet moves funds only with an ECDSA signature of its one owner, set when it was deployed. If the owner's account takes real code, its signature stops counting and the wallet's funds lock; an EIP-7702 delegation keeps working. It holds about 0.00004 ETH.

## Evidence

- [execute](https://etherscan.io/address/0xd951f22596fa1a9400fd831395c0824c4bc6cbc4#code) recovers each signature and requires an owner; it needs one signature, and no function changes the owners.

## Reviewer notes

### Mechanism

Unverified SimpleMultiSig-style wallet (EIP-712). execute (0xa0ab9653: sigV, sigR, sigS, destination, value, data, executor, gasLimit) requires the number of signatures to equal threshold (1), matches msg.sender only against the executor argument, then for each signature makes a STATICCALL to the recovery precompile forwarding all remaining gas (offset 0xa93), and requires each recovered address to be greater than the last and flagged in the isOwner mapping (slot 2, offsets 0xab3-0xae9), reverting 'FAILED TO RECOVER SIGNATURES' otherwise. It then increments the nonce (slot 0, the only SSTORE in the runtime code before the data section, offset 0xb81) and calls the destination with value and data. The dispatcher lists 18 selectors: execute and 17 views (nonce, threshold, getOwners, isOwner, domainSeparator and constant hashes and revert strings), so owners and threshold are set only at deployment. No proxy, no DELEGATECALL. The single owner 0x028ce9793123344cde592f393b96a8368c1b0abb has no code and nonce 22 at the block. The wallet's nonce is 2: two signed executes have run.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an owner with code: the only external calls are the recovery STATICCALL and the execute CALL to the destination.
- Ruled out: a function that replaces the owner or the threshold, or an upgrade: the dispatcher has no such selector, the only SSTORE writes the nonce, and there is no DELEGATECALL.
- Ruled out: a direct call by the owner without a signature: execute always requires threshold signatures from owners; the caller only matches the executor argument.
- Ruled out: breaks by itself (gas): the recovery STATICCALL forwards all remaining gas (GAS before STATICCALL).
- Ruled out: owner already with code: the owner's address has no code at the block.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
