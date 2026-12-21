---
id: contract-1d68da02-signed-shortcut-lost
format: 2
title: Contract's signature check refuses an owner key that moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner moves its account to real code; the three keys are fixed in the code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d68da0290df4b77a7aafbda6729351dbe4d6fa7'
  label: 'deployed by 1inch: Deployer 5'
  code: bytecode
  code_url: https://etherscan.io/address/0x1d68da0290df4b77a7aafbda6729351dbe4d6fa7#code
  copies: 2
  family: e8e0706422bb69bd24ddaaf83841354c
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Act through the owners' direct calls, or deploy a contract that asks owners through ERC-1271, before an
  owner's account takes real code.
evidence_level: bytecode
checks:
- id: sel
  selector: '0x1d68da0290df4b77a7aafbda6729351dbe4d6fa7'
  fn: isValidSignature(bytes32,bytes)
  says: the contract implements ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: rec
  bytecode: '0x1d68da0290df4b77a7aafbda6729351dbe4d6fa7'
  has: 60015afa
  says: 'PUSH1 1, GAS, STATICCALL: the ecrecover precompile is called with all remaining gas'
  for:
  - evidence-1
  - what
- id: k1
  bytecode: '0x1d68da0290df4b77a7aafbda6729351dbe4d6fa7'
  has: 7f000000000000000000000000072c6b591f17c650beb0b9777588d3d0824ec09a16811491821561
  says: the recovered address is compared with the constant 0x072c6b591f17c650beb0b9777588d3d0824ec09a
  for:
  - action
  - evidence-1
  - justification
  - what
- id: k2
  bytecode: '0x1d68da0290df4b77a7aafbda6729351dbe4d6fa7'
  has: 7f000000000000000000000000dc63a9ec408a9422325121b43f933b17ed7027428116821492
  says: when that fails, with the constant 0xdc63a9ec408a9422325121b43f933b17ed702742
  for:
  - action
  - evidence-1
  - justification
  - what
- id: k3
  bytecode: '0x1d68da0290df4b77a7aafbda6729351dbe4d6fa7'
  has: 7f000000000000000000000000baf6a7c5c76dfce2df7d4bac9c68b15da962de3416149050
  says: then with the constant 0xbaf6a7c5c76dfce2df7d4bac9c68b15da962de34
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  call: '0x1d68da0290df4b77a7aafbda6729351dbe4d6fa7'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x3333333333333333333333333333333333333333333333333333333333333333'
  - '0x111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b'
  is: '0x00000000'
  says: a signature that recovers to another address gets 0x00000000, not the ERC-1271 magic value
  for:
  - what
- id: nostore
  code: '0x1d68da0290df4b77a7aafbda6729351dbe4d6fa7'
  is: contract
  bytes: 11313
  says: the runtime code that holds the three keys as constants; it is not a proxy or a delegation
  for:
  - action
  - justification
- id: own1
  call: '0x1d68da0290df4b77a7aafbda6729351dbe4d6fa7'
  data: '0x20969d07'
  from: '0x072c6b591f17c650beb0b9777588d3d0824ec09a'
  is: 0x
  says: rescueEther succeeds when called by 0x072c6b59...
  for:
  - evidence-2
  - what
  - whose
- id: own2
  call: '0x1d68da0290df4b77a7aafbda6729351dbe4d6fa7'
  data: '0x20969d07'
  from: '0xdc63a9ec408a9422325121b43f933b17ed702742'
  is: 0x
  says: rescueEther succeeds when called by 0xdc63a9ec...
  for:
  - evidence-2
  - what
  - whose
- id: own3
  call: '0x1d68da0290df4b77a7aafbda6729351dbe4d6fa7'
  data: '0x20969d07'
  from: '0xbaf6a7c5c76dfce2df7d4bac9c68b15da962de34'
  is: 0x
  says: rescueEther succeeds when called by 0xbaf6a7c5...
  for:
  - evidence-2
  - what
  - whose
- id: other
  call: '0x1d68da0290df4b77a7aafbda6729351dbe4d6fa7'
  data: '0x20969d07'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x5fc483c5'
  says: any other caller gets OnlyOwner()
  for:
  - evidence-2
  - whose
- id: eoa1
  code: '0x072c6b591f17c650beb0b9777588d3d0824ec09a'
  is: empty
  says: the first owner is a plain account at the block
  for:
  - notes
- id: eoa2
  code: '0xdc63a9ec408a9422325121b43f933b17ed702742'
  is: empty
  says: the second owner is a plain account at the block
  for:
  - notes
- id: eoa3
  code: '0xbaf6a7c5c76dfce2df7d4bac9c68b15da962de34'
  is: empty
  says: the third owner is a plain account at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1d68da0290df4b77a7aafbda6729351dbe4d6fa7'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: arb-owner
  call: '0x1d68da0290df4b77a7aafbda6729351dbe4d6fa7'
  data: '0x1f3177ba0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x072c6b591f17c650beb0b9777588d3d0824ec09a'
  is: 0x
  says: an owner calls arbitraryCalls directly
  for:
  - action
  - what
- id: arb-other
  call: '0x1d68da0290df4b77a7aafbda6729351dbe4d6fa7'
  data: '0x1f3177ba0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x5fc483c5'
  says: arbitraryCalls is owner-only
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-1d68da02, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Refuter agreed with the fixed-signer notice; moved to signed-shortcut-lost (PQ-19) to match the
    sibling bots, since each owner still calls arbitraryCalls directly (checks arb-owner, arb-other from the refuter)'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: checks sel,k1-k3,magic settle that isValidSignature returns the magic only for the three fixed owner keys; own1-3 and arb-owner settle owners keep direct calls, so PQ-19 fits"
  claims: "720046920c92297bf61354fcb16bcd8b8e1ffb5bef906b08f968238300e6fbd9"
related: []
---

## What happens

The contract answers ERC-1271 signature checks with yes only when the signature recovers to one of three owner keys fixed in its code. An owner whose account takes real code stops counting there; an EIP-7702 delegation keeps working, and each owner still acts here by direct call.

## Evidence

- [Runtime code](https://etherscan.io/address/0x1d68da0290df4b77a7aafbda6729351dbe4d6fa7#code): isValidSignature recovers with ecrecover and compares the result with three addresses written into the code.
- [Runtime code](https://etherscan.io/address/0x1d68da0290df4b77a7aafbda6729351dbe4d6fa7#code): rescueEther runs for each of the three owner addresses and reverts with OnlyOwner for any other caller.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. isValidSignature(bytes32,bytes) (selector at 0x3d, body at 0x1bd6) accepts a 65-byte or a 64-byte (EIP-2098) signature, rejects a high s, and calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL at 0x1d86). The recovered address is compared with 0x072c6b59... (PUSH32 at 0x1c69), then 0xdc63a9ec... (0x1d20), then 0xbaf6a7c5... (0x1cf4); any match returns 0x1626ba7e, anything else returns zero. The three addresses are PUSH32 constants in the runtime code (immutables); the code has no SSTORE, no DELEGATECALL and no upgrade selector, so nothing replaces them. The other functions (transfer, approve, batch transfers, unwrapTo, rescueEther, and calls to an escrow factory at 0x7f3a3499...) check that CALLER is one of the same three addresses and revert with OnlyOwner otherwise. All three are plain accounts at the block with about 1,750 to 1,810 transactions each.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: fixed gas: the recovery forwards all remaining gas (GAS before STATICCALL), so the higher recovery price breaks nothing by itself.
- Ruled out: an ERC-1271 or code-size fallback for an owner with real code: the body (0x1bd6-0x1dec) has none; a recovered address is only compared with the three constants.
- Ruled out: the old claim of one fixed key: the code accepts any of three keys, and none can be replaced (no SSTORE, no DELEGATECALL, not a proxy).
- Ruled out: funds stuck: the owners move funds by direct calls without a signature; the contract holds no ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
