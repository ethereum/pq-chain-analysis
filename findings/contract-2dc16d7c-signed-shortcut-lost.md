---
id: contract-2dc16d7c-signed-shortcut-lost
format: 2
title: InfraLayerAI owner loses its signed trading switch if it takes real code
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
  address: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
  code: bytecode
  code_url: https://etherscan.io/address/0x2dc16d7cff368b4362e91925b3a43cb20c690bd9#code
  copies: 3
  family: 2fb651740aff52816e8561be5a90893f
  upgradeable: 'no'
  admin: '0x9834cf00ff0a2eee145c11e94c506b39b78f7710'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use enableTrading or the owner's swap switch directly, not a signed enableTradingWithPermit, once the owner
  account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
  fn: name()(string)
  is: InfraLayerAI
  says: the token's name is InfraLayerAI
  for:
  - what
- id: selpermit
  selector: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
  fn: enableTradingWithPermit(uint8,bytes32,bytes32)
  says: the code has the signed function enableTradingWithPermit
  for:
  - what
- id: recover
  bytecode: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
  has: 5f6001828888886040515f8152602001604052604051611d82949392919061499c565b6020604051602081039080840390855afa
  says: the signed function calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmpowner
  bytecode: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
  has: 611db6611860565b73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614611e2357
  says: the recovered address is compared with owner() (the getter of slot 5), else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  call: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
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
  bytecode: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
  has: 5b6001600d60016101000a81548160ff0219169083151502179055506001600d60026101000a81548160ff021916908315150217905550
  says: after a matching signature, slot 13 gets bytes 1 and 2 (tradingActive, swapEnabled) set to true
  for:
  - evidence-1
  - what
- id: seldirect
  selector: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
  fn: enableTrading()
  says: the code has the direct function enableTrading
  for:
  - what
- id: directsets
  bytecode: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff1614611828576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161181f90614439565b60405180910390fd5b6001600d60016101000a81548160ff0219169083151502179055506001600d60026101000a81548160ff02191690831515021790555056
  says: a function gated on the caller equal to owner() sets the same two flags in slot 13, with no check of the
    caller's code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: swapset
  bytecode: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
  has: 161461190a576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161190190614439565b60405180910390fd5b80600d60026101000a81548160ff02191690831515021790555050565b
  says: an owner-gated function sets byte 2 of slot 13 (swapEnabled) from its argument, on or off
  for:
  - action
  - what
- id: swapoff
  call: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
  data: '0x924de9b70000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9834cf00ff0a2eee145c11e94c506b39b78f7710'
  is: ''
  says: the owner can switch swaps off at the block
  for:
  - action
  - what
- id: owner
  call: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
  fn: owner()(address)
  is: '0x9834cf00ff0a2eee145c11e94c506b39b78f7710'
  says: the owner at the block
  for:
  - what
- id: ownerslot
  storage: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
  slot: 5
  is: '0x9834cf00ff0a2eee145c11e94c506b39b78f7710'
  says: slot 5, which the signed and direct functions compare with, holds the owner
  for:
  - what
- id: ownereoa
  code: '0x9834cf00ff0a2eee145c11e94c506b39b78f7710'
  is: empty
  says: the owner has no code at the block
  for:
  - justification
- id: ownernonce
  nonce: '0x9834cf00ff0a2eee145c11e94c506b39b78f7710'
  is: 14
  says: the owner key has sent 14 transactions, so it is live
  for:
  - justification
- id: flags
  storage: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
  slot: 13
  is: '0x010100'
  says: slot 13 has tradingActive and swapEnabled set and limitsInEffect cleared
  for:
  - what
- id: trading
  call: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
  fn: tradingActive()(bool)
  is: true
  says: trading is on at the block
  for:
  - what
- id: swap
  call: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
  fn: swapEnabled()(bool)
  is: true
  says: swaps are on at the block
  for:
  - what
- id: directowner
  call: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
  data: '0x8a8c523c'
  from: '0x9834cf00ff0a2eee145c11e94c506b39b78f7710'
  is: ''
  says: the owner can call enableTrading directly at the block
  for:
  - action
  - justification
  - what
- id: directother
  call: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
  data: '0x8a8c523c'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: enableTrading is owner-only
  for:
  - what
- id: no1271
  bytecode: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no1271shift
  bytecode: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
- id: no1271legacy
  bytecode: '0x2dc16d7cff368b4362e91925b3a43cb20c690bd9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2dc16d7c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: InfraLayerAI (unverified): enableTradingWithPermit recovers the owner''s ECDSA signature (all gas
    forwarded, no ERC-1271) and sets the trading and swap flags; the owner can do the same act directly with enableTrading()
    and the owner-only swap switch, so an owner that takes real code loses only the signed shortcut. Moved from
    rotate-signer to signed-shortcut-lost (PQ-19, INFORMATIONAL) by patterns.md step 3''s direct-call branch, as
    the filed card contract-86ebb369-signed-shortcut-lost; a candidate on bytecode evidence. Dormant: both flags
    on, the owner can turn swaps off. The refuter agreed with the card and the move.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show enableTradingWithPermit recovers and compares with owner (slot 5) and sets the flags enableTrading sets; owner direct calls succeed; flags read on, dormant as stated."
  claims: "3262dfe2b095449faf99d9031fa609bfee5d1fd86dd42e7aada50bd007c09709"
related: []
---

## What happens

Anyone can submit the owner's signature to enableTradingWithPermit on the InfraLayerAI token to turn trading and swaps on. An owner whose account takes real code loses this; its direct owner calls still work, as does an EIP-7702 delegation. Both flags are on at the block: the signed path is dormant.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x2dc16d7cff368b4362e91925b3a43cb20c690bd9#code) recovers the signer with ecrecover and requires owner(); enableTrading sets the same flags.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. enableTradingWithPermit(uint8,bytes32,bytes32) (selector 0xa90eab8c) builds an EIP-712 digest over the domain 'Trading Token' version 1 and a fixed 'Enable Trading' struct, calls the ecrecover precompile (address 1) with all remaining gas, compares the result with the owner in slot 5 and reverts with 'Invalid signature' on a mismatch; on a match it sets bytes 1 and 2 of slot 13 (tradingActive, swapEnabled). There is no nonce and no deadline. enableTrading() sets the same two bytes when msg.sender equals slot 5, and selector 0x924de9b7 (an owner-only swap switch) sets byte 2 from its argument under the same caller check; neither checks the caller's code. No code clears byte 1, so trading has no off switch. At the block slot 13 is 0x010100: trading and swaps on, limits off. The owner 0x9834cf00ff0a2eee145c11e94c506b39b78f7710 has no code and has sent 14 transactions, so its key is live; ownership can be handed over by transferOwnership.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: removal: the owner key is live (no code, nonce 14) and the owner can turn swaps off with 0x924de9b7(false), after which the signed path could turn them on again, so the path is dormant, not closed.
- Ruled out: the old root issue (rotate the signer before migrating): the owner keeps the same act by direct owner calls, so the loss is only the signed shortcut.
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e, its shifted form 0x0b135d3f, nor the legacy 0x20c13b0b is in the runtime code; the recovered address is compared directly with slot 5.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: activity: the dossier's 90-day count (0) and the row's (31) disagree, so the card states no activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
