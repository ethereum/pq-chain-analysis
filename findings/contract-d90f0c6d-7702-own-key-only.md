---
id: contract-d90f0c6d-7702-own-key-only
format: 2
title: Signed-call account stops working if it takes its logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xd90f0c6dcc181f1fc60fcc2f7e3bae602cc9701a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd90f0c6dcc181f1fc60fcc2f7e3bae602cc9701a#code
  proxy_of:
  copies: 2
  family: '0x90e71969bf0d239e82978f8378cddd330dea58b30f5d7da714c6faac8fd69e89'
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
  code: '0xd90f0c6dcc181f1fc60fcc2f7e3bae602cc9701a'
  is: delegation
  target: '0x799c65997a5cfacdd0fb2b2cc5874c4103e485b7'
  says: 'the account''s code is an EIP-7702 delegation to unverified logic at 0x799c6599'
  for:
  - what
  - evidence-3
  - justification
- id: nonce
  nonce: '0xd90f0c6dcc181f1fc60fcc2f7e3bae602cc9701a'
  is: 18
  says: 'the account''s transaction nonce is 18: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd90f0c6dcc181f1fc60fcc2f7e3bae602cc9701a'
  is: '197048766507790'
  says: the account holds 0.000197 ETH
  for:
  - evidence-3
- id: own
  bytecode: '0x799c65997a5cfacdd0fb2b2cc5874c4103e485b7'
  has: 306103938285856104b4565b6001600160a01b0316146103ba57604051635cd5d23360e01b
  says: 'ADDRESS is pushed, the recovery helper runs, and the masked result must equal ADDRESS, else the call reverts with custom error 0x5cd5d233'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel
  bytecode: '0x799c65997a5cfacdd0fb2b2cc5874c4103e485b7'
  has: 638f4fab8d1461008757
  says: the dispatcher routes selector 0x8f4fab8d
  for:
  - evidence-1
- id: self
  bytecode: '0x799c65997a5cfacdd0fb2b2cc5874c4103e485b7'
  has: 3330146100c65760405163029a949d60
  says: 'CALLER ADDRESS EQ, else a revert with 0x029a949d shifted left by 3 bits, OnlySelf() (0x14d4a4e8)'
  for:
  - action
  - evidence-2
  - what
- id: exec
  selector: '0x799c65997a5cfacdd0fb2b2cc5874c4103e485b7'
  fn: 'execute((address,uint256,bytes)[])'
  says: the logic has a batch execute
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
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS; checks ok at 26650000"
  claims: "22e76dab5d385357d4605fffc6d8bd3e4f04e2b58947748880537d83f58cdb15"
related: []
---

## What happens

This account runs unverified call logic through an EIP-7702 delegation, which keeps working. Anyone may submit a call its own key signed; a batch runs only when it calls itself. As real code its key would recover nothing and it could not send transactions, so it could no longer act.

## Evidence

- The [account's logic](https://etherscan.io/address/0x799c65997a5cfacdd0fb2b2cc5874c4103e485b7#code) runs a signed call only when the signature recovers the account itself.
- Its [batch execute](https://etherscan.io/address/0x799c65997a5cfacdd0fb2b2cc5874c4103e485b7#code) refuses any caller but the account itself.
- The [account](https://etherscan.io/address/0xd90f0c6dcc181f1fc60fcc2f7e3bae602cc9701a) delegates to this logic, has nonce 18 and holds 0.000197 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic at 0x799c65997a5cfacdd0fb2b2cc5874c4103e485b7 (2,232 bytes). 0x8f4fab8d(target, value, data, ..., signature) hashes msg.sender, the target, value and data under an EIP-712 domain that includes ADDRESS, recovers a 65-byte signature (low s only) with precompile 1 (STATICCALL at offset 0x58a, all gas), requires the result to equal ADDRESS (offsets 0x388-0x3a1, else custom error 0x5cd5d233), marks the digest used (SSTORE at offset 0x437) and makes the call. execute((address,uint256,bytes)[]) requires CALLER == ADDRESS (offset 0xa7, else OnlySelf()). 0x67569d7b is a view of the digest. There is no stored key, owner or module. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x799c65997a5cfacdd0fb2b2cc5874c4103e485b7)
- the delegate 0x799c65997a5cfacdd0fb2b2cc5874c4103e485b7 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xd90f0c6dcc181f1fc60fcc2f7e3bae602cc9701a: not verified
- Sourcify/Blockscout/Routescan for 0x799c65997a5cfacdd0fb2b2cc5874c4103e485b7: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another key or owner: the only recovery is compared with ADDRESS, and storage holds only the used-digest map.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS (offset 0x589).
- Copies: 2 accounts delegate to 0x799c65997a5cfacdd0fb2b2cc5874c4103e485b7 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
- 2026-12-24: copies stay 2, every account on the delegate at block 26,650,000 (#3670).
