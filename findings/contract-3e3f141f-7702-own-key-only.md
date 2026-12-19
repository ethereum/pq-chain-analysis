---
id: contract-3e3f141f-7702-own-key-only
format: 2
title: Batch account stops working if it moves its logic to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x3e3f141f5e2ded67012ba08a28f4d552d4051478"
  name: BatchCallAndSponsor
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x51f286db35d9d97dca64590ee49c07ccb6698730#code
  proxy_of:
  copies: 1665
  family: '0x8b9db205cf887b8ca94b037492c9c4965e3befd5a77efd4129e3716891a9f62e'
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
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: source
checks:
- id: deleg
  code: '0x3e3f141f5e2ded67012ba08a28f4d552d4051478'
  is: delegation
  target: '0x51f286db35d9d97dca64590ee49c07ccb6698730'
  says: 'the account''s code is an EIP-7702 delegation to unverified logic at 0x51f286db'
  for:
  - what
  - evidence-3
  - justification
- id: nonce
  nonce: '0x3e3f141f5e2ded67012ba08a28f4d552d4051478'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3e3f141f5e2ded67012ba08a28f4d552d4051478'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: own
  bytecode: '0x51f286db35d9d97dca64590ee49c07ccb6698730'
  has: 5b306001600160a01b039091160361018c5761000f916103f4565b60405162461bcd60e51b8152602060048201526011602482015270496e76616c6964207369676e6174757265
  says: 'the masked recovered address is subtracted from ADDRESS; a difference reverts ''Invalid signature'''
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signed
  selector: '0x51f286db35d9d97dca64590ee49c07ccb6698730'
  fn: 'execute((address,uint256,bytes)[],bytes)'
  says: the logic has a signed batch execute
  for:
  - evidence-1
- id: self
  bytecode: '0x51f286db35d9d97dca64590ee49c07ccb6698730'
  has: 30330361029e5761000f92506103f4565b62461bcd60e51b8352602060048401526011602484015270496e76616c69642061
  says: 'CALLER is subtracted from ADDRESS; a difference reverts with a message starting ''Invalid a'''
  for:
  - action
  - evidence-2
  - what
- id: exec
  selector: '0x51f286db35d9d97dca64590ee49c07ccb6698730'
  fn: 'execute((address,uint256,bytes)[])'
  says: the logic has an unsigned batch execute
  for:
  - evidence-2
- id: no1271
  selector: '0x51f286db35d9d97dca64590ee49c07ccb6698730'
  fn: 'isValidSignature(bytes32,bytes)'
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - evidence-1
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: an account with real code cannot send transactions
  for:
  - what
- id: name
  source: '0x51f286db35d9d97dca64590ee49c07ccb6698730'
  file: src/BatchCallAndSponsor.sol
  line: 23
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - name
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28ba2-ef70-759a-9b5e-e504d578ee1a, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BatchCallAndSponsor.sol requires recovered == address(this) (line 64) and msg.sender == address(this) (line 76); the account holds no ETH or priced token"
  claims: "c31fc3485d96d0d4757a25bc4ca523e3f4d9f4d6c96930fc5310c3436c9d800f"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A batch runs only when the account calls itself or signs it with its own key. As real code its key would recover nothing and it could not send transactions, so it could no longer act.

## Evidence

- The [account's logic](https://sourcify.dev/#/lookup/0x51f286db35d9d97dca64590ee49c07ccb6698730) (verified on Sourcify, not on Etherscan) runs a signed batch only when the signature recovers the account itself, else it reverts 'Invalid signature'.
- Its [unsigned batch call](https://sourcify.dev/#/lookup/0x51f286db35d9d97dca64590ee49c07ccb6698730) runs only when the account calls itself.
- The [account](https://etherscan.io/address/0x3e3f141f5e2ded67012ba08a28f4d552d4051478) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0x51f286db35d9d97dca64590ee49c07ccb6698730 (verified on Sourcify, not on Etherscan; 1,954 bytes), with the selectors and revert strings of BatchCallAndSponsor: execute((address,uint256,bytes)[]) (0x3f707e6b), execute((address,uint256,bytes)[],bytes) (0x6171d1c9) and nonce() (0xaffed0e0). The unsigned execute requires CALLER == ADDRESS (offset 0x28e, else 'Invalid authority'). The signed execute hashes the nonce and calls, recovers the signature with precompile 1 (offset 0x72f, all gas) and requires the result to equal ADDRESS (offsets 0x173-0x183, else 'Invalid signature'); the only SSTORE is the nonce (offset 0x408). No stored key, owner, module or isValidSignature exists. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act. 1,665 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x51f286db35d9d97dca64590ee49c07ccb6698730)
- the delegate 0x51f286db35d9d97dca64590ee49c07ccb6698730 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x3e3f141f5e2ded67012ba08a28f4d552d4051478: not verified
- Sourcify/Blockscout/Routescan for 0x51f286db35d9d97dca64590ee49c07ccb6698730: verified, name BatchCallAndSponsor
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another key or owner: the only recovery is compared with ADDRESS, and the only storage written is the nonce.
- Source read (src/BatchCallAndSponsor.sol): execute(calls, signature) requires the recovered address to equal address(this) (line 64); execute(calls) requires msg.sender == address(this) (line 76); the only storage is the nonce.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS (offset 0x72e).
- Copies: 1665 accounts delegate to 0x51f286db35d9d97dca64590ee49c07ccb6698730 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3550: second reading from the delegate's source: the delegate's every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; the delegate's source (src/BatchCallAndSponsor.sol) is verified on Sourcify, not on Etherscan: the card now names it and links the Sourcify source; `copies` (1665) is the finder's scan count and stays unconfirmed until its list is published.
