---
id: contract-1cd889ac-rotate-signer-before-migrating
format: 2
title: Dormant data feed stops counting sources whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if data sources move their accounts to real code; the feed is dormant, but a live key
  can reopen it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  code: bytecode
  code_url: https://etherscan.io/address/0x1cd889acb44bb4514f7e0c89394152631820b7d0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a source's account takes real code, register a replacement source and unstake the old one, so it
  stops counting toward quorum.
evidence_level: bytecode
checks:
- id: code
  code: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  is: contract
  bytes: 21432
  says: the address holds 21,432 bytes of runtime code
  for:
  - notes
- id: report
  selector: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  fn: report(bytes,uint256,uint64,uint8,uint8[],bytes32[],bytes32[])
  says: the code dispatches report, the signed entry point
  for:
  - what
- id: register
  selector: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  fn: register(address,address,uint256)
  says: the code dispatches register, which adds a data source by staking
  for:
  - action
- id: unstake
  selector: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  fn: unstake(address,address,address,uint256)
  says: the code dispatches unstake
  for:
  - action
- id: prefix
  bytecode: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: report hashes the message with the Ethereum signed-message prefix
  for:
  - what
- id: ecr
  bytecode: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  has: 6020604051602081039080840390855afa15801561171d57
  says: the recovery (precompile 1, pushed at 0x1688) is a STATICCALL that forwards all remaining gas (GAS opcode),
    not a fixed amount
  for:
  - evidence-1
  - justification
  - what
- id: order
  bytecode: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  has: 8273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161161176157600080fd
  says: each recovered address must be greater than the previous one, else revert
  for:
  - what
- id: member
  bytecode: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  has: 600073ffffffffffffffffffffffffffffffffffffffff16600260008373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16146118005784806001019550505b
  says: a recovered address counts only when its entry in the active-source list (mapping at slot 2) is non-zero
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  bytecode: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  has: 6118236002600454613af990919063ffffffff16565b611837600385613af990919063ffffffff16565b1161184157600080fd
  says: report requires valid signers * 3 > activeCount (slot 4) * 2, using SafeMath mul at 0x3af9
  for:
  - action
  - evidence-1
  - what
- id: active0
  call: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  fn: activeCount()(uint256)
  is: 0
  says: no data source is active at the block
  for:
  - evidence-1
  - justification
  - what
- id: slot4
  storage: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  slot: '0x4'
  is: 0
  says: slot 4, the active count the quorum reads, is 0
  for:
  - notes
- id: reserve0
  call: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  fn: reserveCount()(uint256)
  is: 0
  says: no data source waits in reserve at the block
  for:
  - what
- id: listempty
  storage: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  slot: '0xe90b7bceb6e7df5418fb78d8ee546e97c83a08bbccc01a0644d599ccd2a7c2e0'
  is: 1
  says: 'the active list''s head (key 0x1 in the slot-2 mapping) points to itself: the list is empty'
  for:
  - evidence-1
  - what
- id: token
  call: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  fn: token()(address)
  is: '0x33d3f653c9d86dc726337cf395fab39583a35988'
  says: the staking token is 0x33d3…5988
  for:
  - evidence-2
- id: symbol
  call: '0x33d3f653c9d86dc726337cf395fab39583a35988'
  fn: symbol()(string)
  is: XFN
  says: the staking token's symbol is XFN
  for:
  - notes
- id: minstake
  call: '0x584dd3df26bd6f6cdfd9b08b85130e9c53709cec'
  fn: get(bytes8,bytes24)(uint256)
  args:
  - '0x7463643a00000000'
  - '0x6d696e5f70726f76696465725f7374616b65000000000000'
  is: '100000000000000000000000'
  says: min_provider_stake for this contract's prefix is 100,000 tokens
  for:
  - notes
- id: wdelay
  call: '0x584dd3df26bd6f6cdfd9b08b85130e9c53709cec'
  fn: get(bytes8,bytes24)(uint256)
  args:
  - '0x7463643a00000000'
  - '0x77697468647261775f64656c617900000000000000000000'
  is: 0
  says: withdraw_delay for this contract's prefix is 0
  for:
  - notes
- id: regowner
  bytecode: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  has: 5b60405180606001604052803373ffffffffffffffffffffffffffffffffffffffff16815260200182815260200182815250600160008573ffffffffffffffffffffffffffffffffffffffff16
  says: register stores the caller as owner, with the stake, under the data source address it is given (mapping
    at slot 1)
  for:
  - notes
- id: regadd
  bytecode: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  has: 611f868383613b7f56
  says: register then calls the internal function at 0x3b7f that adds the source to the lists
  for:
  - notes
- id: unstakeskip
  bytecode: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  has: 5b1561478f57614d8556
  says: the list removal unstake starts with returns early when the source is in neither list
  for:
  - action
- id: readd
  bytecode: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  has: 612a548d8a60000160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff16612c67565b10612a6457612a638c8b613b7f565b
  says: unstake re-adds the source when its owner's ownership is not below the minimum stake
  for:
  - notes
- id: lockcall
  bytecode: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  has: 5b600960009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1663282d3fdf33
  says: register calls the token (slot 9) lock(address,uint256) with msg.sender
  for:
  - evidence-2
- id: notcapper
  call: '0x33d3f653c9d86dc726337cf395fab39583a35988'
  fn: isCapper(address)(bool)
  args:
  - '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  is: false
  says: this contract does not hold the token's Capper role
  for:
  - what
- id: lockrefused
  call: '0x33d3f653c9d86dc726337cf395fab39583a35988'
  fn: lock(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  from: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  reverts_with: 'CapperRole: caller does not have the Capper role'
  says: the token refuses lock from this contract
  for:
  - evidence-2
- id: registerfails
  call: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  fn: register(address,address,uint256)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x0000000000000000000000000000000000000001'
  - '100000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'CapperRole: caller does not have the Capper role'
  says: registering a new data source with the minimum stake reverts at the token's Capper check
  for:
  - evidence-2
  - what
- id: stakefails
  call: '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  fn: stake(address,address,address,uint256)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '100000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'CapperRole: caller does not have the Capper role'
  says: staking reverts at the same Capper check
  for:
  - what
- id: addcapper
  call: '0x33d3f653c9d86dc726337cf395fab39583a35988'
  fn: addCapper(address)()
  args:
  - '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'CapperRole: caller does not have the Capper role'
  says: only an existing capper can grant the Capper role
  for:
  - notes
- id: capper
  call: '0x33d3f653c9d86dc726337cf395fab39583a35988'
  fn: isCapper(address)(bool)
  args:
  - '0xff04598c2b34bb8efee09fcc605fdc4dd47f6840'
  is: true
  says: 0xff04…6840 holds the token's Capper role
  for:
  - evidence-2
  - justification
  - what
- id: capcode
  code: '0xff04598c2b34bb8efee09fcc605fdc4dd47f6840'
  is: empty
  says: the Capper 0xff04…6840 is an account without code
  for:
  - evidence-2
  - justification
  - what
- id: capnonce
  nonce: '0xff04598c2b34bb8efee09fcc605fdc4dd47f6840'
  min: 189
  says: the Capper 0xff04…6840 has sent at least 189 transactions
  for:
  - evidence-2
  - what
- id: grant
  call: '0x33d3f653c9d86dc726337cf395fab39583a35988'
  data: '0x8dfbcf360000000000000000000000001cd889acb44bb4514f7e0c89394152631820b7d0'
  is: 0x
  from: '0xff04598c2b34bb8efee09fcc605fdc4dd47f6840'
  says: addCapper(this contract), sent by the Capper 0xff04…6840, returns without reverting at the block
  for:
  - evidence-2
  - justification
  - what
- id: eth0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: xfn0
  call: '0x33d3f653c9d86dc726337cf395fab39583a35988'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1cd889acb44bb4514f7e0c89394152631820b7d0'
  is: 0
  says: the contract holds no XFN
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-1cd889ac, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: register only adds a source; the old one stays active and in the two-thirds denominator,
    so the card should say: register a new source address and unstake the old one (below the minimum stake) before
    its account takes real code (the card was edited after this answer)'
- who: reader-16, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Not a wallet with fixed signers: an unverified XFN data feed whose report counts an ECDSA signature
    only from an active data source and needs more than two thirds of the active count. Moved to rotate-signer-before-migrating,
    INFORMATIONAL (was HIGH), dormant: at block 26,438,999 no source is active and register and stake revert because
    the XFN token refuses this contract the Capper role, but a live Capper key without code (0xff04598c) can grant
    it, so the feed can reopen (the reader answered the first author''s question from the token''s CapperAdded logs;
    a fresh author wrote this card). Refuter objection resolved: register alone leaves the old source active and
    counting in the denominator, so the action now says to register a replacement and unstake the old one. One question
    stays open (staked sources outside both lists), so the card stays a candidate. The sister feed 0xd5d2b9e9, also
    a capper, has its own row in the pool.'
- who: "reader-16"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: report counts only recovered active sources (member, quorum checks), no ERC-1271 or direct path; dormant but Capper EOA grant plus register succeeds in an overridden call at the block"
  claims: "cb104d91b3beac0f3bf2e4af9c22c422c4c8fa048a723378533799172b2ce0dd"
related: []
---

## What happens

This data feed accepts a report only when over two thirds of its active data sources sign it with ECDSA. A source whose account takes real code stops counting; an EIP-7702 delegation still counts. No source is active and the token refuses registration today; a live key can reopen it.

## Evidence

- The [bytecode](https://etherscan.io/address/0x1cd889acb44bb4514f7e0c89394152631820b7d0#code) recovers each report signature with ECDSA and counts only active data sources; none is active.
- The [token](https://etherscan.io/address/0x33d3f653c9d86dc726337cf395fab39583a35988) refuses this feed's lock call, so registering reverts; a Capper account without code can grant the role.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. report (0x2ee577ea) hashes the report fields with the Ethereum signed-message prefix, then for each (v, r, s) calls precompile 1 by STATICCALL with all remaining gas. Each recovered address must be greater than the previous one (so signers are distinct and non-zero) and counts only when its entry in the active-source list (mapping at slot 2) is non-zero. The report is stored only if valid*3 > activeCount*2 (slot 4), so more than two thirds of the active sources must sign. Sources enter the lists by register (0x5aec50ab), which takes a source address as an argument, stores the caller as its owner and the stake, locks the caller's XFN through the token's lock(caller, stake) and adds the source to the lists; stake (0x8d5dbd95) also calls lock. The token reverts lock unless the caller holds its Capper role, and this contract does not. At block 26,438,999 activeCount and reserveCount are 0 and the active list's head points to itself, so report cannot pass. The Capper role is held by 0xff04598c2b34bb8efee09fcc605fdc4dd47f6840, an account without code with nonce 189, and addCapper(this contract) from it succeeds in a call at the block; that would let register and stake lock tokens again. min_provider_stake is 100,000 XFN and withdraw_delay is 0 in the parameters contract for this feed's prefix.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery forwards all remaining gas (GAS, then STATICCALL), so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: an ERC-1271 or code-size path for a source with code: between the recovery and the membership read the report loop makes no other call.
- Ruled out: a path closed for good: the token's Capper key is an account without code, nonce 189, and its addCapper call for this contract succeeds at the block.
- Ruled out: a copy: the dossier lists no other address with this code. 0xd5d2b9e9bcd172d5fc8521afd2c98dd239f5b607 is another data feed on the same token, with its own 11,590-byte code and 5 active sources, that holds the Capper role; it is not this row.
- Ruled out: wallets-fixed-signers: no fixed owners; the trusted signers are the stored list of active data sources that register, stake and unstake change.

### Questions

- Does any data source still hold ownership in infoMap while outside both lists (this contract's register, stake and unstake events)? unstake skips the list removal for such a source and re-adds it when its owner's ownership is at least 100,000 XFN, a second way to reopen report; with withdraw_delay 0 the withdrawal goes through the token's unlock, and I did not establish whether a zero withdrawal skips that call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
