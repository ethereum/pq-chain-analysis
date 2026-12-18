---
id: contract-adf2d818-7702-own-key-only
format: 2
title: Account's own-key-only execute logic stops working if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xadf2d81801ee76ff729be77cb427e61cd2fa31b0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xadf2d81801ee76ff729be77cb427e61cd2fa31b0#code
  proxy_of:
  copies: 5119
  family: '0x68baddb22924334ab6fdcc4770bd7c998189a356a5010edf4bf9416df01ede37'
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xadf2d81801ee76ff729be77cb427e61cd2fa31b0'
  is: delegation
  target: '0x4ac40fa15ac358c31a9a8ed7a08e6794a9d80039'
  says: the account's code is an EIP-7702 delegation to unverified execute logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xadf2d81801ee76ff729be77cb427e61cd2fa31b0'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xadf2d81801ee76ff729be77cb427e61cd2fa31b0'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: sel-exec
  selector: '0x4ac40fa15ac358c31a9a8ed7a08e6794a9d80039'
  fn: execute(address,bytes,uint256,uint256,bytes)
  says: the logic has a signed execute entry
  for:
  - what
- id: sel-exec2
  bytecode: '0x4ac40fa15ac358c31a9a8ed7a08e6794a9d80039'
  has: 6380bb1d4814
  says: the dispatcher compares the call's selector with 0x80bb1d48, a second signed entry
  for:
  - what
- id: sel-1271
  selector: '0x4ac40fa15ac358c31a9a8ed7a08e6794a9d80039'
  fn: isValidSignature(bytes32,bytes)
  says: the logic has the ERC-1271 entry
  for:
  - evidence-2
- id: own
  bytecode: '0x4ac40fa15ac358c31a9a8ed7a08e6794a9d80039'
  has: 6001600160a01b03811630146102da57604051
  says: a value masked to 20 bytes is compared (EQ) with ADDRESS; otherwise the code builds a revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own2
  bytecode: '0x4ac40fa15ac358c31a9a8ed7a08e6794a9d80039'
  has: 6001600160a01b038116301461044957604051
  says: a second such comparison with ADDRESS guards the other execute entry
  for:
  - evidence-1
  - what
- id: msg
  bytecode: '0x4ac40fa15ac358c31a9a8ed7a08e6794a9d80039'
  has: 6a696e76616c696420736967
  says: the code pushes the text 'invalid sig'
  for:
  - evidence-1
- id: own1271
  bytecode: '0x4ac40fa15ac358c31a9a8ed7a08e6794a9d80039'
  has: 811630146101d2575f6101db565b630b135d3f60e11b
  says: the ERC-1271 answer is 0x1626ba7e only when a value equals ADDRESS, else zero
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account delegates to execute logic whose two signed entries and ERC-1271 answer accept only a signature recovering the account itself. A delegation keeps working. As real code its key would recover nothing and it could not send transactions; it holds nothing.

## Evidence

- The [logic](https://etherscan.io/address/0x4ac40fa15ac358c31a9a8ed7a08e6794a9d80039#code) (unverified) compares the recovered signer with the address the code runs at, and reverts with 'invalid sig' otherwise.
- Its [ERC-1271 answer](https://etherscan.io/address/0x4ac40fa15ac358c31a9a8ed7a08e6794a9d80039#code) is positive only when the signer is the account itself.
- The [account](https://etherscan.io/address/0xadf2d81801ee76ff729be77cb427e61cd2fa31b0) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x4ac40fa1 (unverified, 2,708 bytes) with four entries: onERC721Received, isValidSignature, execute(address,bytes,uint256,uint256,bytes) 0x7d1c2e78 and 0x80bb1d48. Both execute entries hash their arguments with CHAINID and CALLER (pc 0x022d, 0x039c) under the eth-signed prefix, recover the signer and require it to equal ADDRESS (EQ at pc 0x02a0, 0x040f), else 'invalid sig'. isValidSignature returns 0x1626ba7e only when the recovered signer equals ADDRESS (EQ at pc 0x01c8). The code has no SLOAD or SSTORE: no stored key, owner or module. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 5,119 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x4ac40fa15ac358c31a9a8ed7a08e6794a9d80039)
- the delegate 0x4ac40fa15ac358c31a9a8ed7a08e6794a9d80039 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xadf2d81801ee76ff729be77cb427e61cd2fa31b0: not verified
- Sourcify/Blockscout/Routescan for 0x4ac40fa15ac358c31a9a8ed7a08e6794a9d80039: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Read: the full disassembly and text constants of the delegate's runtime code at block 26,650,000.
- Ruled out: another signer: the code keeps no storage, and each signature check compares with ADDRESS.
- Copies: 5119 accounts delegate to 0x4ac40fa15ac358c31a9a8ed7a08e6794a9d80039 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
