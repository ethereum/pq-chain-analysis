---
id: contract-bd395a54-fixed-gas-recovery
format: 2
title: Oraclize callbacks here will reject every proof once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: The 3,000 gas is fixed in the callback, which the dispatcher runs itself; no setter or upgrade reaches
  it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd395a5468b31cb27434f532cb7e08730bf3d6c5'
  code: bytecode
  code_url: https://etherscan.io/address/0xbd395a5468b31cb27434f532cb7e08730bf3d6c5#code
  copies: 1
  admin: '0x4a1e2df98b9178cec6bebc2aec906c3d56d1d4c6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Retire this contract before EIP-8151 activates; its Oraclize callback cannot be replaced or given more gas.
evidence_level: bytecode
checks:
- id: disp-cb3
  bytecode: '0xbd395a5468b31cb27434f532cb7e08730bf3d6c5'
  has: 6338bbfa501461041f57
  says: the dispatcher itself routes __callback(bytes32,string,bytes) to 0x041f
  for:
  - action
  - evidence-2
  - justification
- id: disp-cb2
  bytecode: '0xbd395a5468b31cb27434f532cb7e08730bf3d6c5'
  has: 6327dc297e1461037957
  says: the dispatcher itself routes __callback(bytes32,string) to 0x0379
  for:
  - action
  - evidence-2
  - justification
- id: fallback-last
  bytecode: '0xbd395a5468b31cb27434f532cb7e08730bf3d6c5'
  has: 63feec7cd514610b1d575b6002543660008037600080366000845af4
  says: the slot-2 delegate-call runs only after the last selector comparison fails
  for:
  - action
  - evidence-2
  - justification
- id: fixed-gas
  bytecode: '0xbd395a5468b31cb27434f532cb7e08730bf3d6c5'
  has: 60006001610bb8f1
  says: the code calls the ecrecover precompile (address 1) with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: callback
  selector: '0xbd395a5468b31cb27434f532cb7e08730bf3d6c5'
  fn: __callback(bytes32,string,bytes)
  says: the code has Oraclize's proof callback
  for:
  - what
- id: oar
  bytecode: '0xbd395a5468b31cb27434f532cb7e08730bf3d6c5'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code holds Oraclize's mainnet resolver address
  for:
  - what
- id: setter
  bytecode: '0xbd395a5468b31cb27434f532cb7e08730bf3d6c5'
  has: 5b600080548190600160a060020a031633146116f557600080fd5b600160a060020a038316151561170a57600080fd5b600254600160a060020a038481169116141561172557600080fd5b61172e83613155565b151561173957600080fd5b5060028054600160a060020a03848116600160a060020a0319831617909255
  says: a function that only the owner in slot 0 may call writes a new non-zero address to slot 2
  for:
  - notes
- id: fallback
  bytecode: '0xbd395a5468b31cb27434f532cb7e08730bf3d6c5'
  has: 5b6002543660008037600080366000845af4
  says: the fallback delegate-calls the address in slot 2 with the full calldata
  for:
  - notes
- id: slot2
  storage: '0xbd395a5468b31cb27434f532cb7e08730bf3d6c5'
  slot: '0x2'
  is: 0
  says: no fallback code is set at the block
  for:
  - notes
- id: owner
  call: '0xbd395a5468b31cb27434f532cb7e08730bf3d6c5'
  fn: owner()(address)
  is: '0x4a1e2df98b9178cec6bebc2aec906c3d56d1d4c6'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0x4a1e2df98b9178cec6bebc2aec906c3d56d1d4c6'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x4a1e2df98b9178cec6bebc2aec906c3d56d1d4c6'
  min: 21
  says: the owner key has sent transactions
  for:
  - notes
- id: oc1-12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: an Oraclize callback sender's count in March 2021
  for:
  - what
- id: oc1-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'the same count at the block: nothing sent since'
  for:
  - what
- id: oc2-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the other sender's count in August 2021
  for:
  - what
- id: oc2-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: oc2-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'the same count at the block: nothing sent since January 2022'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-14
reviews:
- who: r-bd395a54, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: refuted
  note: 'disagree: severity/justification: the fallback cannot replace __callback (dispatched before it), so there
    is no update path: CRITICAL, not LOW; action: pointing the fallback elsewhere fixes nothing; the team can only
    pause/retire the contract and move players; cold read: the card never says whose money (the game''s players)
    is at stake (the card was edited after this answer)'
- who: reader-10, the reader who settled the row (also its author)
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize consumer (a game; paused() false, no ETH held): its two __callback functions
    check the proof''s signatures with a constant 3,000 gas to the recovery precompile and drop the success flag,
    so under EIP-8151 every proof fails. Re-rated from HIGH (the author proposed LOW) to CRITICAL, PQ-14: the author
    took the owner''s setter for the fallback''s delegate target as an update path, but the refuter showed, with
    bytecode checks I re-ran through submit (disp-cb3, disp-cb2, fallback-last), that the dispatcher routes both
    callbacks itself and the fallback runs only when no selector matches, so nothing can replace the fixed-gas check;
    a fixed gas amount with no update path is CRITICAL whatever the contract holds. Corrected justification, action
    (retire the contract) and the second evidence bullet; resubmitted. The card states that Oraclize''s known callback
    senders have sent nothing since January 2022 (dormant, not closed). A candidate on bytecode evidence; whose
    stays empty.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks show a constant 3,000-gas CALL to 0x01, both __callback selectors routed by the dispatcher, and the slot-2 fallback (unset) reached only after every selector fails."
  claims: "452205d1718a6534f978d7e261781e960ac37b2df96ae1e742c6bc4e2fa7c66a"
related: []
---

## What happens

The contract takes Oraclize callbacks and checks the signatures in each proof with a fixed 3,000 gas. Once EIP-8151 makes a recovery cost more, every proof fails that check. Oraclize's known callback senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0xbd395a5468b31cb27434f532cb7e08730bf3d6c5#code) calls the recovery precompile with a constant 3,000 gas.
- The [deployed code](https://etherscan.io/address/0xbd395a5468b31cb27434f532cb7e08730bf3d6c5#code) routes both Oraclize callbacks itself; the owner-set fallback runs only when no function matches.

## Reviewer notes

### Mechanism

Unverified bytecode. At 0x558e the code runs PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL: a call to the ecrecover precompile with a constant 3,000 gas, 128 bytes in, 32 bytes out written over the input; the success flag is dropped and the output word is read as the signer (the shape of oraclizeAPI's safer_ecrecover). It is called from two sites (0x4c35, 0x4cc5: v=27 and v=28). A static jump trace from every dispatcher entry reaches 0x5592 only from __callback(bytes32,string) and __callback(bytes32,string,bytes), so the routine is the Oraclize proof check. The code holds Oraclize resolver addresses (0x1d3b2638... and others). Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call fails, the routine reads its own input back as the signer, and no proof matches. Update path: selector 0x51eff8bd(address) (0x16db) requires msg.sender == slot 0 (owner), a non-zero new address different from the current one and a check at 0x3155, then writes slot 2 and emits ProxyUpgraded(address,address). The fallback (0x02a5) delegate-calls slot 2 with all calldata, so the owner can add functions that run on this contract's storage; the callback itself and its fixed gas cannot change. Slot 2 is zero at the block; owner() is an account with no code and nonce 21. The contract holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy: EIP-1967, EIP-1822, beacon and ZeppelinOS slots are empty; the only DELEGATECALL is the fallback to slot 2, which is unset.
- Ruled out: a handled failure: the success flag of the 3,000-gas call is popped and the output word is read regardless.
- Ruled out: other callers of the fixed-gas call: of all dispatcher entries, only the two __callback selectors reach it in a static jump trace.
- Ruled out: paused: paused() is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
