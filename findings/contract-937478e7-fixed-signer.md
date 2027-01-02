---
id: contract-937478e7-fixed-signer
format: 2
title: Pool deposits need one signer key that nothing can replace if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, contributors lose the deposit and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x937478e73bf6547843af57564d7265306af024aa'
  code: decompiled
  code_url: code/0xfa47e0c7e88cb6aaac2f6c4376192b5000011503b2f3991e3a1bd9c758fb8b20.sol
  copies: 404
  family: 'b26359b45f7f82f674d2a58e22372d7c'
value:
  usd: 24271
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the deposit signer's account free of real code; to use a new key, deploy a new factory and move contributors
  to its pools.
evidence_level: bytecode
checks:
- id: gate
  bytecode: '0x937478e73bf6547843af57564d7265306af024aa'
  has: 5b60185433600160a060020a0390811691161461093e57600080fd5b730fd42c4a05f18d3b8cf238d5956007213ee00a9c6361d67ca5
  says: 0x5295dfe6 requires msg.sender to equal slot 24, then delegate-calls library function 0x61d67ca5
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter
  bytecode: '0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c'
  has: 5b60168301805460ff1916821515179055601483018054600160a060020a031916600160a060020a038416179055
  says: library 0x61d67ca5 writes the skip flag in slot 22 and the signer in slot 20
  for:
  - justification
- id: issigned
  bytecode: '0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c'
  has: 5b600080612c86612c8085613b09565b84613b4c565b600160a060020a0395861695169490941494935050505056
  says: the check returns whether the recovered address equals the given key
  for:
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c'
  has: 5b6001868285856040516000815260200160405260405193845260ff9092166020808501919091526040808501929092526060840192909252608090920191516020810390808403906000865af1
  says: the recovery is a CALL to address 1 given all remaining gas
  for:
  - evidence-1
  - what
- id: depstage
  bytecode: '0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c'
  has: 5b6000806000610a8f876000610fa356
  says: deposit first requires stage 0
  for:
  - what
- id: stage
  bytecode: '0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c'
  has: 5b806003811115610faf57fe5b825460ff166003811115610fbf57fe5b14610fc957600080fd5b505056
  says: the stage is the low byte of slot 0
  for:
  - what
- id: depflag
  bytecode: '0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c'
  has: 601687015460ff1615610b9e57
  says: deposit skips the signature only when slot 22 bit 0 is set
  for:
  - what
- id: depsig
  bytecode: '0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c'
  has: 6014870154610b7790600160a060020a03163033
  says: otherwise the deposit signature must recover to the key in slot 20, over the pool and the caller
  for:
  - evidence-1
  - justification
  - what
- id: callsig
  bytecode: '0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c'
  has: 601487015461090590600160a060020a0316308888888888
  says: the admin call also needs a signature recovering to the key in slot 20
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c'
  has: 1626ba7e
  absent: true
  says: the library holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c'
  has: 20c13b0b
  absent: true
  says: the library holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer
  storage: '0x937478e73bf6547843af57564d7265306af024aa'
  slot: '0x14'
  is: '0x000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d8777'
  says: the signer key is 0xaa0afc85
  for:
  - action
  - what
- id: flag0
  storage: '0x937478e73bf6547843af57564d7265306af024aa'
  slot: '0x16'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the skip flag is not set
  for:
  - what
- id: stage0
  storage: '0x937478e73bf6547843af57564d7265306af024aa'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the pool is at stage 0
  for:
  - what
- id: owner
  storage: '0x937478e73bf6547843af57564d7265306af024aa'
  slot: '0x18'
  is: '0x0000000000000000000000003dcf3f6306a86cbc9c29a5d0a1baaec4871baa3c'
  says: slot 24 holds the factory 0x3dcf3f63
  for:
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: empty
  says: the signer has no code
  for:
  - action
  - what
- id: signer-nonce
  nonce: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: 223
  says: the signer has nonce 223
  for:
  - action
  - what
- id: f-code
  code: '0x3dcf3f6306a86cbc9c29a5d0a1baaec4871baa3c'
  is: contract
  says: the factory is a contract
  for:
  - evidence-2
- id: f-nonce
  nonce: '0x3dcf3f6306a86cbc9c29a5d0a1baaec4871baa3c'
  is: 404
  says: the factory has nonce 404
  for:
  - evidence-2
- id: fdisp
  bytecode: '0x3dcf3f6306a86cbc9c29a5d0a1baaec4871baa3c'
  has: 63bda5d5798114610037578063ca5d083d146100a5575b600080fd
  says: the factory dispatches only 0xbda5d579 and 0xca5d083d
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fset
  bytecode: '0x3dcf3f6306a86cbc9c29a5d0a1baaec4871baa3c'
  has: 6000f08015156101e757600080fd5b600154909150600160a060020a0380831691635295dfe691
  says: after CREATE the factory calls 0x5295dfe6 on the new pool with its slot-1 key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: f-signer
  storage: '0x3dcf3f6306a86cbc9c29a5d0a1baaec4871baa3c'
  slot: '0x1'
  is: '0x000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d8777'
  says: the factory's slot-1 key is the same signer
  for:
  - action
- id: rot-ok
  call: '0x937478e73bf6547843af57564d7265306af024aa'
  data: '0x5295dfe6000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d87770000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3dcf3f6306a86cbc9c29a5d0a1baaec4871baa3c'
  is: 0x
  says: 0x5295dfe6 succeeds only when sent from the factory
  for:
  - evidence-2
  - what
- id: rot-other
  call: '0x937478e73bf6547843af57564d7265306af024aa'
  data: '0x5295dfe6000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d87770000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: 0x5295dfe6 reverts from any other account
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x937478e73bf6547843af57564d7265306af024aa'
  is: '13450000000000000000'
  says: the pool holds 13.45 ETH
  for:
  - whose
- id: contrib
  storage: '0x937478e73bf6547843af57564d7265306af024aa'
  slot: '0x8'
  is: '0x000000000000000000000000000000000000000000000000baa7ffbd25010000'
  says: slot 8, which the deposit code updates, holds 13.45 ETH, the same as the balance
  for:
  - what
  - whose
- id: wd-stage
  bytecode: '0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c'
  has: 5b60008060006128a8856000610fa356
  says: withdraw (library 0xf522fc1b) requires stage 0 and checks no signature
  for:
  - action
  - what
  - whose
- id: wd-pay
  bytecode: '0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c'
  has: 33600160a060020a03168460405160006040518083038185875af1
  says: withdraw pays the caller with all gas
  for:
  - what
  - whose
- id: sel-wd
  selector: '0x937478e73bf6547843af57564d7265306af024aa'
  fn: withdraw(uint256)
  says: the pool's withdraw takes only an amount
  for:
  - action
  - what
  - whose
- id: contrib-then
  storage: '0x937478e73bf6547843af57564d7265306af024aa'
  slot: '0x8'
  at: 11887853
  is: '0x000000000000000000000000000000000000000000000000baa7ffbd25010000'
  says: the contribution total was already 13.45 ETH at block 11,887,853
  for:
  - what
- id: contrib-before
  storage: '0x937478e73bf6547843af57564d7265306af024aa'
  slot: '0x8'
  at: 11887852
  is: '0x000000000000000000000000000000000000000000000000d6696d2473c90000'
  says: one block earlier it was 15.45 ETH
  for:
  - what
- id: "who-sends"
  tx: "0x5efd907ab033b3a6cb2a27c5cd1d31976ae8297145bbbe1826549161eefef472"
  to: "0x937478e73bf6547843af57564d7265306af024aa"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
- id: "exit"
  call: "0xb5567b59cf62c0575d84982ece4b3838ee10def5"
  data: "0x853828b6"
  from: "0x1111111111111111111111111111111111111111"
  override: {"0xb5567b59cf62c0575d84982ece4b3838ee10def5": {"code": "0x3615604257365f5f375f5f365f5f73937478e73bf6547843af57564d7265306af024aa5af15073937478e73bf6547843af57564d7265306af024aa315f5260205ff35b00"}}
  is: "0x000000000000000000000000000000000000000000000000598300d391450000"
  says: "withdrawAll, sent by a contributor through stand-in code, takes its 7 ETH out unsigned: the pool goes from 13.45 to 6.45 ETH"
  for:
  - notes
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-937478e7-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''deposits have been idle since block 11,887,853'' dates deposit idleness from a withdrawal.
    The only log at that block is the withdraw event (topic 0x887e73c0, 2 ETH to 0xf3de…c398), with no deposit event,
    and slot 8 falls there from 15.45 to 13.45 ETH. The last deposit event up to block 6,460,000 is at 6,109,806
    (Aug 2018), and readings of slot 8 every 150,000 blocks since 6,010,000 never rise. Say instead: ''the pool
    has been idle since a 2 ETH withdrawal at block 11,887,853, and no depo (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified pool (404 copies, this the richest; library 0x0fd4...0a9c). Moved rotate-signer -> fixed-signer,
    INFORMATIONAL PQ-17, liveness, candidate: deposits (and admin calls) need an ECDSA signature from the key in
    slot 20 (0xaa0a...8777, no code, nonce 223); only the factory 0x3dcf...aa3c can set it and only on pools it
    just created, from its own fixed slot 1 (same key). Contributors withdraw without the signer; holds 13.45 ETH,
    unchanged since a withdrawal at 11,887,853 (dormant; the key could restart deposits). Action: keep the signer
    free of code; a new key needs a new factory. First refuter objected to the action, dormancy and whose; the author
    redid; the same refuter then objected only to dating ''idle'' from a withdrawal; the reader reworded and resubmitted
    ACCEPTED.'
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Deposits are a refused act; contributors withdraw their 13.45 ETH with no signature (withdrawAll takes 7 ETH unsigned in the check), so no funds are locked; the key is factory-set; 33 checks pass."
  claims: "2b006c5ca3bb47df8842707aed63b9a3bd51b154e3d3a8f1547bcb1949c9fecd"
related: []
---

## What happens

This pool takes deposits only with an ECDSA signature from one key no one can replace. If that key's account takes real code, deposits stop for good and contributors can't make it vouch. They still withdraw their 13.45 ETH without a signature.

## Evidence

- [The pool's library](https://etherscan.io/address/0x0fd42c4a05f18d3b8cf238d5956007213ee00a9c#code) recovers deposit and admin-call signatures by ecrecover and requires the key in slot 20; no ERC-1271.
- [The factory](https://etherscan.io/address/0x3dcf3f6306a86cbc9c29a5d0a1baaec4871baa3c#code), the only account allowed to set the key, sets it right after creating a pool and has no other function.

## Reviewer notes

### Mechanism

Unverified; read from bytecode, decompiler as a lead. The pool (version() returns 5) delegate-calls library 0x0fd42c4a for each function with its storage from slot 0. deposit(uint256,uint256,bytes) (library 0x14c937bb, pc 0xa7f) requires stage 0 (slot 0, currently 0) and a positive value, checks the caller's whitelist entry (open while slot 6 is 0), then, unless slot 22 bit 0 is set (it is 0), requires a signature of keccak(pool, caller, two arguments) with an unused nonce and an expiry, recovered by ecrecover (address 1, all gas) and equal to the key in slot 20 (0xaa0afc85). 0x1fb75dbf (library 0x148b9557) lets an account flagged in the pool's member map run any call with value from the pool, again only with that key's signature. Only 0x5295dfe6 writes slot 20 and slot 22 bit 0, and it requires msg.sender to equal slot 24, the factory 0x3dcf3f63. The factory's dispatcher has two functions (0xbda5d579, 0xca5d083d); each creates a pool and then calls 0x5295dfe6 on it with the factory's slot-1 key, the same 0xaa0afc85, and 0xe7f4cc8c. No other path calls 0x5295dfe6 on an existing pool. withdraw, withdrawAll and the other library functions do not reach the recovery. Amended text: contributors need the key's signature and lose the deposit when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 404 addresses run this code.
- Ruled out: The row's root issue: the key is stored, but its setter is open only to the factory, which can call it only on a pool it is creating; no live account can rotate it, so this is filed as fixed-signer, not rotate-signer-before-migrating.
- Ruled out: An ERC-1271 route: neither the pool nor the library holds 0x1626ba7e or 0x20c13b0b.
- Ruled out: A direct path: deposits need the signature unless slot 22 bit 0 is set, which only the factory may set.
- Ruled out: A fixed gas amount: the recovery CALL forwards all gas.
- Ruled out: The old LOW rating: the signer must move its own account to real code first, so this is a migration notice.
- Ruled out: Unused: the pool holds 13.45 ETH and is at stage 0; its contribution total (slot 8) has been 13.45 ETH since block 11,887,853 (15.45 ETH one block earlier), so it is dormant, and the signer, without code, could restart deposits.
- Ruled out: Locked funds: withdraw requires only stage 0, checks no signature and pays the caller with all gas; withdrawAll does not reach the recovery either.
- Ruled out: feedback: the action now names a new factory, since the factory gives every pool its fixed slot-1 key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
