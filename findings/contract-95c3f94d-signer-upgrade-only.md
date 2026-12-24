---
id: contract-95c3f94d-signer-upgrade-only
format: 2
title: Rocksteady swaps stop if its quote signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, swappers lose the swap and cannot make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95c3f94d27f25e338051a7c05b255fb1f9e46930'
  project: rocksteady
  code: bytecode
  code_url: https://etherscan.io/address/0x95c3f94d27f25e338051a7c05b255fb1f9e46930#code
  proxy_of: '0x77bf302667deccbc65dd59b08a334cadcdbdc2bf'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe0a9a343dc741420f5699a7c7a72c78192883b73'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 549
impact: liveness
unfixed: third-party
action: Upgrade to an implementation with a new quote signer before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x77bf302667deccbc65dd59b08a334cadcdbdc2bf'
  has: 60015afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - justification
  - what
- id: compare
  bytecode: '0x77bf302667deccbc65dd59b08a334cadcdbdc2bf'
  has: 7f00000000000000000000000079a095ff8f72bb59ed8522319bba4bd4f679d0be8116911603610db457
  says: the recovered address is compared with the constant 0x79a095ff… and a mismatch jumps to 0x0db4
  for:
  - evidence-1
  - justification
  - what
- id: reject
  bytecode: '0x77bf302667deccbc65dd59b08a334cadcdbdc2bf'
  has: 5b638baa579f60e01b5f5260045ffd
  says: 0x0db4 reverts with InvalidSignature()
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x77bf302667deccbc65dd59b08a334cadcdbdc2bf'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: getter
  call: '0x95c3f94d27f25e338051a7c05b255fb1f9e46930'
  fn: quoteSigner()(address)
  is: '0x79a095ff8f72bb59ed8522319bba4bd4f679d0be'
  says: the quote signer is 0x79a095ff…
  for:
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0x79a095ff8f72bb59ed8522319bba4bd4f679d0be'
  is: empty
  says: the quote signer's account has no code at the block
  for:
  - notes
- id: impl
  storage: '0x95c3f94d27f25e338051a7c05b255fb1f9e46930'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x77bf302667deccbc65dd59b08a334cadcdbdc2bf'
  says: the proxy runs implementation 0x77bf3026
  for:
  - notes
- id: admin
  storage: '0x95c3f94d27f25e338051a7c05b255fb1f9e46930'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xe0a9a343dc741420f5699a7c7a72c78192883b73'
  says: the proxy's admin is the ProxyAdmin 0xe0a9a343
  for:
  - action
  - what
- id: padmin-owner
  call: '0xe0a9a343dc741420f5699a7c7a72c78192883b73'
  fn: owner()(address)
  is: '0xa326184cb2c0074f7e0b74b515c426911d9e0ec4'
  says: the ProxyAdmin, which can upgrade the proxy, is owned by 0xa326184c
  for:
  - action
  - justification
  - what
- id: owner-eoa
  nonce: '0xa326184cb2c0074f7e0b74b515c426911d9e0ec4'
  min: 12
  says: the upgrade owner is a live account that has sent transactions
  for:
  - action
- id: treasury
  call: '0x95c3f94d27f25e338051a7c05b255fb1f9e46930'
  fn: treasury()(address)
  is: '0xa326184cb2c0074f7e0b74b515c426911d9e0ec4'
  says: the treasury is the operator's account 0xa326184c
  for:
  - evidence-2
  - what
  - whose
- id: value-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x95c3f94d27f25e338051a7c05b255fb1f9e46930'
  is: 0
  says: the contract itself holds no ETH
  for:
  - whose
- id: swap-tx
  tx: '0x2e8c6597ba255b68eb6daaa914f2da0ab6998019d21acf90ae259496c582b695'
  to: '0xb222da0f9c22ad2addcb0b0d6b150f398e44157a'
  ok: true
  says: the settlement that used a Rocksteady quote succeeded
  for:
  - evidence-2
  - justification
  - notes
  - what
- id: swaplog
  logs: '0x95c3f94d27f25e338051a7c05b255fb1f9e46930'
  topic: '0x75483d1a5d92fc2349e762f7360f0e35d4e65c18c3efd0c42c52976d19774701'
  from: 26394500
  to: 26394500
  count: 1
  says: the contract logged one swap in that block
  for:
  - evidence-2
- id: payout
  logs: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000a326184cb2c0074f7e0b74b515c426911d9e0ec4'
  - '0x00000000000000000000000012be7ac011b4c7795dde991f8d3a1df19d653e17'
  from: 26394500
  to: 26394500
  count: 1
  says: in that block the treasury paid WETH to the taker
  for:
  - evidence-2
  - what
  - whose
- id: name
  call: '0x95c3f94d27f25e338051a7c05b255fb1f9e46930'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Rocksteady
  - '1'
  - 1
  - '0x95c3f94d27f25e338051a7c05b255fb1f9e46930'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract's EIP-712 domain names it Rocksteady
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-95c3f94d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-17: a swap proxy that pays from the operator''s treasury on quotes signed
    by a signer constant in the implementation; a live ProxyAdmin owner can upgrade to a new signer. Author and
    refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Implementation bytecode compares ecrecover's result with PUSH32 constant 0x79a095ff (quoteSigner()) and reverts InvalidSignature; no 1271; ProxyAdmin owned by live EOA can upgrade"
  claims: "c26c8cedea3071f3545f20bc12c3f62829fae26698774e95cd004ec6930c79bb"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: swappers hold the key's signature and lose the swap; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "32c408c8f60205202679a8ce8329015fc9b30f902156004a68744e83e7021998"
related: []
---

## What happens

This Rocksteady contract fills swaps from its treasury at prices signed by one key fixed in the implementation code. If that key's account takes real code, every quote is refused until the owner upgrades, and swappers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation code](https://etherscan.io/address/0x77bf302667deccbc65dd59b08a334cadcdbdc2bf#code) compares the recovered address with a constant quote signer and reverts on a mismatch.
- In [this swap](https://etherscan.io/tx/0x2e8c6597ba255b68eb6daaa914f2da0ab6998019d21acf90ae259496c582b695) the treasury pays out WETH on a signed quote.

## Reviewer notes

### Mechanism

Unverified implementation 0x77bf3026 behind an EIP-1967 transparent proxy. The swap function (selector 0x0988fd78, entry 0x0b29) hashes the quote (EIP-712 domain Rocksteady, version 1), calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL at 0x1402), then at 0x0c52 compares the result with the immutable 0x79a095ff8f72bb59ed8522319bba4bd4f679d0be (PUSH32) and jumps to 0x0db4, which reverts with InvalidSignature() (0x8baa579f), on a mismatch. It then checks the used-quote mapping (slot 4) and moves tokens with transferFrom: in the cited swap the taker pays USDC to the treasury and the treasury pays WETH to the taker. quoteSigner() returns the same constant. The proxy admin is ProxyAdmin 0xe0a9a343, owned by the EOA 0xa326184c (nonce 12), which is also the proxy's owner() and treasury(). Amended text: swappers send the key's signature and lose the swap when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the implementation code.
- Ruled out: a storage setter for the signer: the signer is pushed as an immutable constant (PUSH32) in the implementation, so only an upgrade replaces it.
- Ruled out: a fixed gas amount for the recovery: the precompile gets all remaining gas (GAS before STATICCALL); the dossier lists no replays.
- Ruled out: an unsigned swap path: the only state-changing functions besides the swap are owner functions (recoverToken, ownership transfer, initialize).
- Ruled out: a dead upgrade path: the ProxyAdmin owner is an EOA with nonce 12 and no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
