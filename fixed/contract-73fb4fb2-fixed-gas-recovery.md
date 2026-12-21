---
id: contract-73fb4fb2-fixed-gas-recovery
format: 2
title: Oraclize game's draws fail under EIP-8151 until its owner adds a module
status: candidate
severity: LOW
justification: A fixed 3,000 gas fails every Oraclize proof; the live owner can attach a module that adds another
  way to settle draws.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73fb4fb22a38e6a97756964430833a6388277417'
  code: bytecode
  code_url: https://etherscan.io/address/0x73fb4fb22a38e6a97756964430833a6388277417#code
  copies: 1
  admin: '0xdc26316e8c42b90e2cf3949e402f2fcf478544f4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before opening the game, attach a module through the owner's module setter that settles draws without the
  Oraclize proof check.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x73fb4fb22a38e6a97756964430833a6388277417'
  has: 60208160808360006001610bb8f1
  says: the code calls the precompile at 0x01 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: cb-require
  bytecode: '0x73fb4fb22a38e6a97756964430833a6388277417'
  has: 600160a060020a0316331461120657600080fd5b61121188888861307f565b60ff161561121e57600080fd
  says: the callback requires the oracle as caller and reverts unless the proof check returns 0
  for:
  - evidence-2
  - justification
  - what
- id: callback
  selector: '0x73fb4fb22a38e6a97756964430833a6388277417'
  fn: __callback(bytes32,string,bytes)
  says: the Oraclize proof callback is dispatched by this code itself
  for:
  - evidence-2
  - what
- id: resolver
  bytecode: '0x73fb4fb22a38e6a97756964430833a6388277417'
  has: 731d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code uses the mainnet Oraclize resolver
  for:
  - what
- id: fallback
  bytecode: '0x73fb4fb22a38e6a97756964430833a6388277417'
  has: 6002543660008037600080366000845af4
  says: unknown selectors are delegate-called to the address in storage slot 2
  for:
  - action
  - justification
  - what
- id: no-proxy
  storage: '0x73fb4fb22a38e6a97756964430833a6388277417'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x73fb4fb22a38e6a97756964430833a6388277417'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - notes
- id: owner
  call: '0x73fb4fb22a38e6a97756964430833a6388277417'
  fn: owner()(address)
  is: '0xdc26316e8c42b90e2cf3949e402f2fcf478544f4'
  says: the owner at the block
  for:
  - action
- id: owner-code
  code: '0xdc26316e8c42b90e2cf3949e402f2fcf478544f4'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: owner-live
  nonce: '0xdc26316e8c42b90e2cf3949e402f2fcf478544f4'
  is: 66
  says: the owner key has sent 66 transactions
  for:
  - action
  - justification
  - what
- id: no-rings
  call: '0x73fb4fb22a38e6a97756964430833a6388277417'
  fn: ringCounter()(uint256)
  is: 0
  says: no ring was ever created
  for:
  - evidence-3
  - what
- id: no-players
  call: '0x73fb4fb22a38e6a97756964430833a6388277417'
  fn: totalPlayers()(uint256)
  is: 0
  says: no player ever joined
  for:
  - evidence-3
  - what
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x73fb4fb22a38e6a97756964430833a6388277417'
  is: 0
  says: the contract holds no ETH
  for:
  - evidence-3
  - what
- id: oar-unset
  storage: '0x73fb4fb22a38e6a97756964430833a6388277417'
  slot: '0x3'
  is: 0
  says: the Oraclize resolver slot was never set, so no query was ever made
  for:
  - evidence-3
  - what
- id: oraclize-unset
  storage: '0x73fb4fb22a38e6a97756964430833a6388277417'
  slot: '0x4'
  is: 0
  says: the Oraclize connector slot was never set
  for:
  - evidence-3
- id: o1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: Oraclize sender nonce in 2021
  for:
  - what
- id: o1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: o2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: second sender in August 2021
  for:
  - what
- id: o2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: second sender in January 2022
  for:
  - what
- id: o2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged since January 2022
  for:
  - what
- id: r-module-setter
  bytecode: '0x73fb4fb22a38e6a97756964430833a6388277417'
  has: 5b600080548190600160a060020a0316331461181557600080fd5b600160a060020a038316151561182a57600080fd5b600254600160a060020a038481169116141561184557600080fd5b61184e83613337565b151561185957600080fd5b5060028054600160a060020a03848116600160a060020a0319831617909255167f3684250ce1e33b790ed973c23080f312db0adb21a6d98c61a5c9ff99e4babc17
  says: a function requires caller == owner (slot 0), a non-zero new address with code, then stores it in slot 2
    and logs the change
  for:
  - action
  - justification
  - what
- id: r-module-dispatch
  bytecode: '0x73fb4fb22a38e6a97756964430833a6388277417'
  has: 6351eff8bd146105f1
  says: selector 0x51eff8bd dispatches to that setter's entry (0x05f1, which jumps to 0x17fb)
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-73fb4fb2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: setter/what-2/justification/action: owner-only 0x51eff8bd sets slot 2, the fallback''s delegatecall
    target, so the live owner EOA can attach a module; the code is not unchangeable; severity: with that owner update
    path, PQ-14 is LOW, not CRITICAL; the card should say the owner can add a module before opening the game; title:
    ''can never settle'' should be limited to the Oraclize callback path (the card was edited after this answer)'
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Unverified Oraclize ring game: __callback requires the randomDS proof, whose recovery gives 0x01
    a constant 3,000 gas, so under EIP-8151 every callback reverts. Re-rated from MEDIUM to LOW (PQ-14 with an update
    path): the live owner (EOA, 66 transactions) can set the fallback''s delegatecall module (0x51eff8bd, slot 2),
    which runs in this storage and can add another way to settle draws. The redo''s first draft said CRITICAL on
    my earlier ruling that the module is no update path; the refuter showed the module can add a settlement path,
    and I corrected severity, title, justification, action and what-2 accordingly. Never used: no players, no rings,
    no ETH, no Oraclize query made. Candidate on bytecode evidence.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: fixed-gas shows a 3,000-gas call to 0x01 in the proof check; cb-require/callback show the draw settles only through it; owner-live and r-module-setter give the update path"
  claims: "cfbc835a891f928bd3c2384f58824f4d9001a40db8aff15f709f2307ff26d4ee"
related: []
---

## What happens

This game settles a draw only when Oraclize's proof passes a signature check with a fixed 3,000 gas. Under EIP-8151 that check always fails; only a module the owner attaches can settle draws. It has never been used: no players, no rings, no ETH. Oraclize's known senders are silent since early 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0x73fb4fb22a38e6a97756964430833a6388277417#code) calls the signature precompile with a constant 3,000 gas inside the Oraclize proof check.
- Its [proof callback](https://etherscan.io/address/0x73fb4fb22a38e6a97756964430833a6388277417#code) reverts unless the caller is the oracle and that proof check passes.
- Its [state](https://etherscan.io/address/0x73fb4fb22a38e6a97756964430833a6388277417#readContract) shows no players, no rings and no ETH, and its Oraclize connection was never set up.

## Reviewer notes

### Mechanism

Unverified code. __callback(bytes32,string,bytes) (selector 0x38bbfa50, body at 0x11e2) requires msg.sender to be the Oraclize callback address (0x2eab), then requires the randomDS proof check (0x307f) to return 0, else it reverts; only then does it settle the ring. The proof check recovers its signatures through the routine at 0x574b, which calls precompile 0x01 with a constant 3,000 gas (PUSH2 0x0bb8 CALL at 0x5774, the only such call). Under EIP-8151 a recovery costs at least 3,200 gas, so the call fails, the recovered address is wrong, the proof check fails and every callback reverts. Update path: not a proxy (EIP-1967 slot empty, no upgradeTo). The fallback DELEGATECALLs unknown selectors to an owner-set module in slot 2 (setter 0x51eff8bd, owner only, target must have code); a module cannot replace __callback, which is dispatched in this code, but it runs in this contract's storage and can add another settlement function, so the live owner has an update path (refuter's objection, accepted by the reader). initialized() reads bit 160 of slot 2; no code here writes that bit and nothing but its getter reads it, so it gates nothing. Slots 3 (resolver) and 4 (connector) are empty: this address never made an Oraclize query.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path closed for good: the owner 0xdc26...44f4 has no code and has sent 66 transactions, so it can still open the game; the Oraclize connector's admin can register a callback sender again.
- Ruled out: an initializer that keeps the game from starting: initialized() is only read by its getter; nothing in this code checks it.
- Ruled out: funds locked: the address holds no ETH and no player has joined.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
