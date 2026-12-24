---
id: contract-1666ddc4-7702-own-key-only
format: 2
title: Signed-batch account stops working if it takes its logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x1666ddc4beeab825a03b07080f331c8dfcfa9940"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1666ddc4beeab825a03b07080f331c8dfcfa9940#code
  proxy_of:
  copies: 2
  family: '0xa3d4aa3fcb1d285b4b69fbcd951202a604a955f79b1c84392a1180b4a5d62ffc'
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
evidence_level: bytecode
checks:
- id: deleg
  code: '0x1666ddc4beeab825a03b07080f331c8dfcfa9940'
  is: delegation
  target: '0x043511afa49cd02b2f3fbb19387939901b792e81'
  says: 'the account''s code is an EIP-7702 delegation to unverified logic at 0x043511af'
  for:
  - what
  - evidence-3
  - justification
- id: nonce
  nonce: '0x1666ddc4beeab825a03b07080f331c8dfcfa9940'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1666ddc4beeab825a03b07080f331c8dfcfa9940'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: own
  bytecode: '0x043511afa49cd02b2f3fbb19387939901b792e81'
  has: 306001600160a01b031661016582868661035a565b6001600160a01b0316146101a55760405162461bcd60e51b81526020600482015260076024820152666261642073696760c81b
  says: 'ADDRESS is pushed, the recovery helper runs, and the masked result must equal ADDRESS, else the call reverts ''bad sig'''
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signed
  selector: '0x043511afa49cd02b2f3fbb19387939901b792e81'
  fn: 'execute((address,uint256,bytes)[],uint256,bytes)'
  says: the logic has the signed batch execute
  for:
  - evidence-1
- id: dispatch
  bytecode: '0x043511afa49cd02b2f3fbb19387939901b792e81'
  has: 63d5f423201461004357
  says: the dispatcher routes selector 0xd5f42320
  for:
  - evidence-2
- id: no1271
  selector: '0x043511afa49cd02b2f3fbb19387939901b792e81'
  fn: 'isValidSignature(bytes32,bytes)'
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - evidence-2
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
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account); checks ok at 26650000"
  claims: "89ba92854afcd152664cd5a8931531798735dae2d41d4bc7dc137f53a79cd5db"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. Anyone may submit a batch, but it runs only with a signature from the account's own key. As real code its key would recover nothing and it could not send transactions, so it could no longer act.

## Evidence

- The [account's logic](https://etherscan.io/address/0x043511afa49cd02b2f3fbb19387939901b792e81#code) runs a signed batch only when the signature recovers the account itself, else it reverts 'bad sig'.
- Its only other [function](https://etherscan.io/address/0x043511afa49cd02b2f3fbb19387939901b792e81#code) reads the batch nonce; there is no owner, other key or ERC-1271 answer.
- The [account](https://etherscan.io/address/0x1666ddc4beeab825a03b07080f331c8dfcfa9940) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic at 0x043511afa49cd02b2f3fbb19387939901b792e81 (2,111 bytes). The dispatcher has two selectors: execute((address,uint256,bytes)[],uint256,bytes) (0x143ca9b0) and 0xd5f42320, which returns slot 0 (the batch nonce). execute hashes the calls and nonce as an Ethereum signed message, recovers the signature with precompile 1 (offset 0x428, all gas) and requires the result to equal ADDRESS (offsets 0x151-0x173, else 'bad sig'); it then stores the next nonce (offset 0x1b5) and runs the calls. The code reads CALLER nowhere outside its metadata, and no stored key, owner or module exists. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x043511afa49cd02b2f3fbb19387939901b792e81)
- the delegate 0x043511afa49cd02b2f3fbb19387939901b792e81 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x1666ddc4beeab825a03b07080f331c8dfcfa9940: not verified
- Sourcify/Blockscout/Routescan for 0x043511afa49cd02b2f3fbb19387939901b792e81: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another key or owner: the only recovery is compared with ADDRESS, and the only storage is the nonce in slot 0.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS (offset 0x427).
- Copies: 2 accounts delegate to 0x043511afa49cd02b2f3fbb19387939901b792e81 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account). As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
- 2026-12-24: copies stay 2, every account on the delegate at block 26,650,000 (#3670).
