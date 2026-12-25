---
id: contract-08a26b6f-7702-own-key-only
format: 2
title: Account can no longer sweep its funds if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08a26b6fe60c1bd0b1da1aef16f2d3227cef45f9'
  code: bytecode
  code_url: https://etherscan.io/address/0x08a26b6fe60c1bd0b1da1aef16f2d3227cef45f9#code
  copies: 10
  family: '0xf80396c63fec6cbc6b62da37639228c00c83089cac51a379f382d33f108398aa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Keep the EIP-7702 delegation, or move funds out and switch to logic with another key, before giving this
  account real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x08a26b6fe60c1bd0b1da1aef16f2d3227cef45f9'
  is: delegation
  target: '0xd51da1eb05a41b3d391178240256702c8c3e9693'
  says: the account holds an EIP-7702 delegation to the logic 0xd51da1eb
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0xd51da1eb05a41b3d391178240256702c8c3e9693'
  has: 5f3560e01c8063332bc96114610041578063affed0e014610062578063f698da2514610088575f5ffd
  says: the dispatcher knows only selectors 0x332bc961, 0xaffed0e0 and 0xf698da25 and reverts otherwise
  for:
  - action
  - what
- id: recover
  bytecode: '0xd51da1eb05a41b3d391178240256702c8c3e9693'
  has: 60019060a0016020604051602081039080840390855afa
  says: the logic calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: selfcheck
  bytecode: '0xd51da1eb05a41b3d391178240256702c8c3e9693'
  has: 6001600160a01b0381161580159061031057506001600160a01b03811630145b6103485760405162461bcd60e51b81526020600482015260096024820152683737ba1037bbb732b960b91b
  says: the recovered address must be nonzero and equal to the account's own address, else it reverts with "not
    owner"
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ethbranch
  bytecode: '0xd51da1eb05a41b3d391178240256702c8c3e9693'
  has: 0160a01b038d166103ff578a5f036103615747
  says: with token zero it sends ETH, the whole balance when the amount is zero; otherwise it goes to the token
    transfer branch
  for:
  - what
- id: receive
  bytecode: '0xd51da1eb05a41b3d391178240256702c8c3e9693'
  has: 5b3661003d57005b5f5ffd
  says: a call with empty calldata succeeds, so the account accepts ETH
  for:
  - what
- id: tx1
  tx: '0x38125180e30cbb1db53c4d88a879a0b7db955a85cb3c238b371e79f896bcd8ba'
  to: '0x08a26b6fe60c1bd0b1da1aef16f2d3227cef45f9'
  ok: true
  says: a relayer's call of the signed function succeeded
  for:
  - evidence-2
- id: tx2
  tx: '0xdd763f020cd618ffb685c920e51b41cb95ad93a4a5b8be935308add785b6b916'
  to: '0x08a26b6fe60c1bd0b1da1aef16f2d3227cef45f9'
  ok: true
  says: a second call of the signed function succeeded
  for:
  - evidence-2
- id: usdtlogs
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000008a26b6fe60c1bd0b1da1aef16f2d3227cef45f9'
  from: 25965471
  to: 25965474
  count: 2
  says: those two calls moved USDT out of the account
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x08a26b6fe60c1bd0b1da1aef16f2d3227cef45f9'
  is: '0'
  says: the account holds no ETH at the block
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x08a26b6fe60c1bd0b1da1aef16f2d3227cef45f9'
  is: '0'
  says: the account holds no USDT at the block
  for:
  - evidence-3
- id: nonce
  storage: '0x08a26b6fe60c1bd0b1da1aef16f2d3227cef45f9'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: 'the account''s signed nonce is 2: two signed sweeps were used'
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-08a26b6f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x08a26b6f is an account delegated by EIP-7702 to unverified logic 0xd51da1eb
    whose one signed sweep pays out ETH or tokens only when the recovered address is the account itself, with no
    ERC-1271, no code-size check and all gas forwarded: if the account takes that logic as real code it can no longer
    sign and what it receives afterwards is stuck, so PQ-20, INFORMATIONAL, impact funds-locked (it accepts ETH
    and its two sweeps moved USDT; it holds nothing at the block). Bytecode evidence only; who runs this account
    and its 21 siblings is an open question, so it stays a candidate. The refuter agreed with no objections. No
    corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegate 0xd51da1eb compares the recovered signer with ADDRESS and reverts \"not owner\" (selfcheck); dispatcher has 3 selectors only; both cited txs call 0x332bc961 from relayer 0x63c4."
  claims: "ddb9f9031835d3e107cde5ccf8244db9952e50f75fd4505a48b3e884190e7e6d"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Executed: signed sweep requires recovered == ADDRESS (not owner), two real uses with USDT logs, nonce 2, balances 0; no duplicate."
  claims: "fb80f0ab20cc952106e6e07ff7c9e16bf287798d67b65764d6effcfec67e6251"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Executed: signed sweep requires recovered == ADDRESS (not owner), two real uses with USDT logs, nonce 2, balances 0; no duplicate."
  claims: "0387a5fbb322ec24ecf18b5abd26c0a3a10b1603ca1a709bedfa025ed18d60cf"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (12 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "d1a3571bf64249ac28d0ee27dd76924771f70a0cd10110c34b00f3322c86c312"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: family is the hash of the account's delegation code (to 0xd51da1eb); 10 accounts hold that code there, all read on the node and in the list. Judgment unchanged."
  claims: "d6d216804e68059e8a4f55aeb7d797ca29793d9a2ac6f779462e341191afe8b9"
related: []
---

## What happens

This account's EIP-7702 logic has one signed function, which sends its ETH or a token to any address when the account's own key signs. If the account takes this logic as real code, its signatures stop counting and what it then receives is stuck.

## Evidence

- The [delegate code](https://etherscan.io/address/0xd51da1eb05a41b3d391178240256702c8c3e9693#code) recovers the signer and reverts with "not owner" unless it is the account itself.
- A relayer [called this function](https://etherscan.io/tx/0x38125180e30cbb1db53c4d88a879a0b7db955a85cb3c238b371e79f896bcd8ba) with the account's signature and moved USDT out of it.
- At the block the [account](https://etherscan.io/address/0x08a26b6fe60c1bd0b1da1aef16f2d3227cef45f9) holds no ETH and no USDT; it has used two signed nonces.

## Reviewer notes

### Mechanism

The account holds an EIP-7702 delegation to 0xd51da1eb (2,130 bytes, unverified). Its dispatcher knows three selectors: 0x332bc961 (the signed sweep), 0xaffed0e0 (nonce, storage slot 0) and 0xf698da25 (EIP-712 domain separator over chainid and the account's address); empty calldata is accepted, so ETH can be received. 0x332bc961 takes (address token, address to, uint256 amount, uint256 nonce, uint256 deadline, bytes sig): it reverts past the deadline, on a nonce other than slot 0 and on a signature that is not 65 bytes, increments the nonce, builds an EIP-712 digest, rejects high s, and calls the ecrecover precompile with all remaining gas (STATICCALL with GAS). It requires the recovered address to be nonzero and equal to ADDRESS, else reverts "not owner". With token zero it sends ETH (amount 0 means the whole balance) by a call with all gas; otherwise it calls the token's transfer (amount 0 means balanceOf). No stored key, no ERC-1271 path and no other function moves funds.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 accounts delegate to its logic, 0xd51da1eb.
- Ruled out: an ERC-1271 or second signer path: the dispatcher has only the three selectors listed, and the only comparison is with ADDRESS.
- Ruled out: a fixed gas amount to the precompile: the recovery STATICCALL passes GAS, so nothing breaks at activation by itself; the dossier lists no replays.
- Ruled out: an implementation that is not in use: this address itself holds the delegation and relayers called it in two successful transactions at blocks 25,965,471 and 25,965,474.
- Ruled out: the nine other accounts delegating to the same logic are not covered by this card; their holdings and use differ.
- Ruled out: an operator name: the sweeps send USDT to 0x4f2f11cb34bb43dfe29e44959058cd71c0277730, which runs the same code, and nothing on chain names the operator; the card names no project.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed from re-run checks; the operator question settled as a scope note (see Checks).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: keyed by the delegate, and `copies` 22 -> 10, the accounts on it at the block (#4933, #4188).
