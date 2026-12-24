---
id: contract-e21caafe-7702-own-key-only
format: 2
title: Account's signed calls stop if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xe21caafe2e5bb0003b2478b45a794002a6ff3327"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe21caafe2e5bb0003b2478b45a794002a6ff3327#code
  proxy_of:
  copies: 14
  family: '0xf09717697fb05042de1c7177b665c156b75e5136c155194349e14a0a183434de'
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
  code: '0xe21caafe2e5bb0003b2478b45a794002a6ff3327'
  is: delegation
  target: '0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xe21caafe2e5bb0003b2478b45a794002a6ff3327'
  is: 54
  says: 'the account''s transaction nonce is 54: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe21caafe2e5bb0003b2478b45a794002a6ff3327'
  is: '301146132088'
  says: the account holds 0.00000030 ETH
  for:
  - evidence-3
- id: sel-call
  bytecode: '0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b'
  has: 6329b94888
  says: the code pushes selector 0x29b94888, a signed entry
  for:
  - what
- id: sel-asset
  bytecode: '0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b'
  has: 63e3060dda
  says: the code pushes selector 0xe3060dda, a view returning the signed digest
  for:
  - what
- id: own
  bytecode: '0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b'
  has: 5b16308103610be057
  says: ADDRESS is subtracted from the masked recovered signer; a non-zero result jumps away
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b'
  has: 52606082015282805260015afa156116e257
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
- id: pool
  bytecode: '0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b'
  has: d94e5264cb3af8b9255fff5af6cb89ade2f29e04
  says: the code holds the pool address 0xd94e5264cb3af8b9255fff5af6cb89ade2f29e04
  for:
  - evidence-2
  - notes
- id: pool-cmp
  bytecode: '0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b'
  has: 7f000000000000000000000000d94e5264cb3af8b9255fff5af6cb89ade2f29e046001600160a01b03818116989196919216889003610e6f57
  says: 'at 0x0475 the pool immutable, masked, is subtracted from a masked request field; a difference jumps to 0x0e6f'
  for:
  - evidence-2
- id: pool-revert
  bytecode: '0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b'
  has: 5b610e78906111f9565b6320b26ad960e11b5f9081526001600160a01b0391909116600452602490fd
  says: 'the code at 0x0e6f reverts with error 0x41644db2(address)'
  for:
  - evidence-2
- id: deny-chain
  bytecode: '0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b'
  has: 5b6001600160a01b0381169081158015610d36575b8015610d04575b8015610cfb575b610cac57
  says: 'a call target is masked; a zero target, or a match found at 0x0d36 or 0x0d04 (or 0x0cfb), jumps to 0x0cac'
  for:
  - evidence-2
- id: deny-self
  bytecode: '0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b'
  has: 5b50308214610c4456
  says: 'at 0x0d36 the flag is whether the target equals ADDRESS'
  for:
  - evidence-2
- id: deny-logic
  bytecode: '0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b'
  has: 5b507f000000000000000000000000caf44ef11914715356ea4fbe9c22f6e9c19be70b6001600160a01b03168214610c4b56
  says: 'at 0x0d04 the flag is whether the target equals the logic''s own address'
  for:
  - evidence-2
- id: deny-revert
  bytecode: '0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b'
  has: 5b5063e356c1d360e01b5f5260045260245ffd
  says: 'the code at 0x0cac reverts with error 0xe356c1d3(target)'
  for:
  - evidence-2
- id: codeless
  bytecode: '0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b'
  has: 3f8015908115610cd1575b50610cbf57
  says: 'otherwise the target''s EXTCODEHASH is taken; a zero hash, or the empty-code hash tested at 0x0cd1, jumps to 0x0cbf'
  for:
  - evidence-2
- id: codeless-revert
  bytecode: '0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b'
  has: 5b63e356c1d360e01b5f5260045260245ffd
  says: 'the code at 0x0cbf reverts with error 0xe356c1d3(target)'
  for:
  - evidence-2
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
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own, rec, pool and deny checks hold; bytecode shows a single SSTORE (0x577, the nonce bump) and CALLs after the ADDRESS comparison, no CALLER or DELEGATECALL"
  claims: "1fd7e1e741acb7fbd447e4baae2d72e3e4deae479527f8b87b421b4ef65869f8"
related: []
---

## What happens

This account runs unverified signed-call logic through an EIP-7702 delegation, which keeps working. A relayer runs a call or asset move only with a signature recovering the account itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [logic's code](https://etherscan.io/address/0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b#code) runs a signed call or asset move only when the signature recovers the address it runs at.
- The [same code](https://etherscan.io/address/0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b#code) requires a field of the request to name one fixed pool, and refuses call targets that are the account, the logic, zero or codeless.
- The [account](https://etherscan.io/address/0xe21caafe2e5bb0003b2478b45a794002a6ff3327) delegates to this logic, has nonce 54 and holds 0.00000030 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b (no verified source). The only state-changing entry, the signed 0x29b94888 (0x36b), requires a field to equal the immutable pool 0xd94e5264cb3af8b9255fff5af6cb89ade2f29e04 (0x475-0x4aa), checks a deadline and a nonce at an ERC-7201 slot, recovers the signer in helper 0x165a (ecrecover with all remaining gas, STATICCALL at 0x16d8) and reverts 0x145ba8f5(hash, ADDRESS) unless it equals ADDRESS (0x554-0x55c); then it bumps the nonce and makes its calls (0x600, 0x90f, 0xa5f). Its target checks (0xd36 among them) refuse ADDRESS, the logic, zero and codeless targets (revert 0xe356c1d3). 0xe3060dda is a view returning the signed digest. The code has no CALLER opcode and no callback, and no stored key, owner, DELEGATECALL or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 14 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b)
- the delegate 0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xe21caafe2e5bb0003b2478b45a794002a6ff3327: not verified
- Sourcify/Blockscout/Routescan for 0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan getsourcecode for the delegate: no verified source.
- Read from the disassembly: the recovery (0x16d8), the comparison with ADDRESS (0x554-0x55c) and the target checks (0xd36); no CALLER opcode.
- Copies: 14 accounts delegate to 0xcaf44ef11914715356ea4fbe9c22f6e9c19be70b at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; corrections: no flash-loan callback exists, 0xe3060dda is a view, the recovery is at 0x16d8; checks for the pool comparison and the target refusals; `copies` (14) is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies stay 14, every account on the delegate at block 26,650,000 (#3670).
