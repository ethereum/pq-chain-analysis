---
id: contract-12d29247-rotate-signer-before-migrating
format: 2
title: Pool quotes fail if its stored signer moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code, and the operations account can set a new
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12d292471c014a3ff10ab6e05252e14790791e71'
  code: bytecode
  code_url: https://etherscan.io/address/0x12d292471c014a3ff10ab6e05252e14790791e71#code
  proxy_of: '0x83a73b0c427dead5aa5f96e15c430fb766328510'
  copies: 23
  family: bc98d7b65ba7a04a65b6c9602b206ce4
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the operations account set a new signer with updateSigner before the current signer's account moves
  to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x83a73b0c427dead5aa5f96e15c430fb766328510'
  has: 810185905260019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to precompile 0x01 that passes all remaining gas
  for:
  - evidence-1
  - what
- id: cmp-a
  bytecode: '0x83a73b0c427dead5aa5f96e15c430fb766328510'
  has: 5b82516101c08601519192506001600160a01b031690610a3e908390612085565b6001600160a01b031614610a645760405162461bcd60e51b81526004016106ae9061442856
  says: the recovered address must equal the signer read from the stored struct, or the call reverts
  for:
  - evidence-1
  - what
- id: cmp-b
  bytecode: '0x83a73b0c427dead5aa5f96e15c430fb766328510'
  has: 5b82516101c08601519192506001600160a01b031690610b8c908390612085565b6001600160a01b031614610bb25760405162461bcd60e51b81526004016106ae9061442856
  says: a second trade function applies the same equality check against the stored signer
  for:
  - evidence-1
  - what
- id: cmp-c
  bytecode: '0x83a73b0c427dead5aa5f96e15c430fb766328510'
  has: 6003546001600160a01b0381168252600160a01b900460ff1615156020820181905291925090610fe75760405162461bcd60e51b81526004016106ae906143fe565b80600001516001600160a01b031661100d8561018001518461208590919063ffffffff16565b6001600160a01b03161461
  says: a third trade function loads storage slot 3 and requires the recovered address to equal its signer
  for:
  - evidence-1
  - justification
  - what
- id: cmp-d
  bytecode: '0x83a73b0c427dead5aa5f96e15c430fb766328510'
  has: 5b82516101408601519192506001600160a01b031690611372908390612085565b6001600160a01b0316146113985760405162461bcd60e51b81526004016106ae9061442856
  says: a fourth trade function applies the same equality check against the stored signer
  for:
  - evidence-1
  - what
- id: setter-gate
  bytecode: '0x83a73b0c427dead5aa5f96e15c430fb766328510'
  has: 5b6004546001600160a01b031633146111505760405162461bcd60e51b81526004016106ae9061427356
  says: the function body requires the caller to be the address in storage slot 4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-write
  bytecode: '0x83a73b0c427dead5aa5f96e15c430fb766328510'
  has: 808252600380546020909301511515600160a01b026001600160a81b031990931690911791909117905556
  says: the function body writes the new address into storage slot 3
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel
  selector: '0x83a73b0c427dead5aa5f96e15c430fb766328510'
  fn: updateSigner(address)
  says: the setter is dispatched as updateSigner(address)
  for:
  - action
  - evidence-2
- id: nolog1271
  bytecode: '0x83a73b0c427dead5aa5f96e15c430fb766328510'
  has: 631626ba7e
  absent: true
  says: the code never calls isValidSignature (ERC-1271)
  for:
  - notes
- id: init
  storage: '0x12d292471c014a3ff10ab6e05252e14790791e71'
  slot: 0
  says: the clone is initialized
  is: '0x1'
  for:
  - notes
- id: signer
  storage: '0x12d292471c014a3ff10ab6e05252e14790791e71'
  slot: 3
  says: storage slot 3 holds the signer, with a flag set
  is: '0x000000000000000000000001be1be3f3799d063c5b40fdb072ca473c210a74d3'
  for:
  - evidence-3
  - what
- id: ops
  storage: '0x12d292471c014a3ff10ab6e05252e14790791e71'
  slot: 4
  says: the operations account that may call updateSigner
  is: '0x00000000000000000000000035112699c04d791813ca62d23eba30b0f207ddff'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signercode
  code: '0xbe1be3f3799d063c5b40fdb072ca473c210a74d3'
  says: the signer has no code
  is: empty
  for:
  - evidence-3
- id: signernonce
  nonce: '0xbe1be3f3799d063c5b40fdb072ca473c210a74d3'
  says: the signer has never sent a transaction
  is: 0
  for:
  - evidence-3
- id: opscode
  code: '0x35112699c04d791813ca62d23eba30b0f207ddff'
  says: the operations account has no code
  is: empty
  for:
  - evidence-2
- id: opsnonce
  nonce: '0x35112699c04d791813ca62d23eba30b0f207ddff'
  says: the operations account has sent 20 transactions
  is: 20
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x12d292471c014a3ff10ab6e05252e14790791e71'
  says: the pool holds no ETH
  is: '0'
  for:
  - what
- id: eth-18m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x12d292471c014a3ff10ab6e05252e14790791e71'
  at: 18000000
  says: the pool held no ETH at block 18,000,000
  is: '0'
  for:
  - what
- id: eth-21m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x12d292471c014a3ff10ab6e05252e14790791e71'
  at: 21000000
  says: the pool held no ETH at block 21,000,000
  is: '0'
  for:
  - what
- id: pool-name
  call: '0x12d292471c014a3ff10ab6e05252e14790791e71'
  fn: name()(string)
  is: TV test pool
  says: the pool's own name says it is a test pool
  for:
  - what
- id: signer-slot-17m
  storage: '0x12d292471c014a3ff10ab6e05252e14790791e71'
  slot: 3
  at: 17000000
  is: '0x000000000000000000000001be1be3f3799d063c5b40fdb072ca473c210a74d3'
  says: the signer slot held the same value at block 17,000,000
  for:
  - what
- id: reserves-usdc
  call: '0x12d292471c014a3ff10ab6e05252e14790791e71'
  fn: getReserves(address)(uint256)
  args:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  is: '0'
  says: the pool's USDC reserve is zero
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-12d29247, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the pool is named ''TV test pool'', its signer slot has not changed since block 17,000,000
    and it holds none of ETH, WETH, USDC, USDT, DAI; the card says it ''fills trades'' in present tense and must
    say it is an idle test pool with no balance, as of the block (the card was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pool quotes fail if its stored signer moves its account to real code. This test pool (''TV test pool'')
    would fill trades against quotes signed with ECDSA by one stored signer. If that account takes real code, quotes
    stop passing until the operations account sets a new signer. The pool holds no ETH and no USDC; its signer is
    unchanged since block 17M. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness, whose
    None. Refuter: disagree. Dormancy sentence added from the refuter''s checks.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show four trade functions require ecrecover == stored signer (slot 3, no code), no ERC-1271, and updateSigner gated to the ops account (slot 4) can replace it."
  claims: "a77ded5e8288162a741e0c79ce97070c2520cfdd770b243fb0f1005208bb21db"
related: []
---

## What happens

This test pool ('TV test pool') would fill trades against quotes signed with ECDSA by one stored signer. If that account takes real code, quotes stop passing until the operations account sets a new signer. The pool holds no ETH and no USDC; its signer is unchanged since block 17M.

## Evidence

- The [pool code](https://etherscan.io/address/0x83a73b0c427dead5aa5f96e15c430fb766328510#code) recovers each quote signature with ECDSA and reverts unless it is the stored signer.
- [updateSigner](https://etherscan.io/address/0x83a73b0c427dead5aa5f96e15c430fb766328510#code) replaces the signer; only the operations account, an address without code, can call it.
- The stored [signer](https://etherscan.io/address/0xbe1be3f3799d063c5b40fdb072ca473c210a74d3) has no code and has never sent a transaction.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone of 0x83a73b0c (unverified; its revert strings say HPool, a Hashflow-style pool). Its own state is set: slot 0 is 1, slot 3 holds the signer (low 160 bits) and a flag, slot 4 the operations account. Four trade functions each recover the quote signature with OpenZeppelin 4.x ECDSA (precompile 0x01, all remaining gas) and require the result to equal the stored signer. updateSigner(address) requires the caller to be slot 4, rejects the zero address and rewrites slot 3.

### Checks

- Header facts: this address alone, at block 26,438,999; 23 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: no PUSH4 0x1626ba7e appears in the code; the only check is ECDSA.
- Ruled out: a fixed gas amount: the precompile call passes GAS (all remaining), so the price rise alone breaks nothing.
- Ruled out: an unused implementation: this address is an initialized clone with its own signer and operations account.
- Ruled out: an unset signer or a signer with code: slot 3 holds an address without code, and the setter rejects zero.
- Ruled out: a dead setter: updateSigner is gated on slot 4, an address without code that has sent 20 transactions.
- Ruled out: a signature rechecked after reliance: each quote is checked once, in the trade that fills it.
- Ruled out: 22 more addresses run the same implementation; their state is their own and each is its own row.

### Questions

- Is any router authorized in this pool's router mapping, and does it still take trades? Not established; the card claims nothing about use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
