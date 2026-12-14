---
id: tetherusdt-3853e0f3-signed-shortcut-lost
format: 2
title: 'Imitation Tether USDt: holders whose accounts take real code lose permit'
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3853e0f3d3908ddf428082a0730368e9b19e5e64'
  name: TetherUSDt
  code: bytecode
  code_url: https://etherscan.io/address/0x3853e0f3d3908ddf428082a0730368e9b19e5e64#code
  copies: 16
  family: a307363b74f691ee01aba63f99f39568
  upgradeable: 'no'
  admin: '0xa8f241451e41459ec91cf407695080a8c1ac1fb4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: executed
checks:
- id: code-here
  code: '0x3853e0f3d3908ddf428082a0730368e9b19e5e64'
  is: contract
  bytes: 8148
  says: the address runs its own 8,148-byte contract code, not a delegation or an empty account
  for:
  - what
- id: name-fn
  call: '0x3853e0f3d3908ddf428082a0730368e9b19e5e64'
  fn: name()(string)
  is: Tether USDt
  says: the token's name on chain is Tether USDt
  for:
  - name
  - what
- id: symbol-fn
  call: '0x3853e0f3d3908ddf428082a0730368e9b19e5e64'
  fn: symbol()(string)
  is: USDT
  says: the token's symbol is USDT
  for:
  - what
- id: permit-fn
  selector: '0x3853e0f3d3908ddf428082a0730368e9b19e5e64'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x3853e0f3d3908ddf428082a0730368e9b19e5e64'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: permit-own
  call: '0x3853e0f3d3908ddf428082a0730368e9b19e5e64'
  data: '0xd505accf000000000000000000000000af3f59c65ea7568da3df34fc108ab912d98ccca400000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000006afe6107000000000000000000000000000000000000000000000000000000000000001b3234e4ac14771017c7c052573ce8a5662e155855599dbd40d55a0310c0f8da924ddfb9aadf8913f5cddafbea40f005e2b92fb336d80048eccdb3e17287d7e589'
  is: 0x
  says: 'a simulated permit signed by the holder''s own key succeeds at the block: the recovery runs and the allowance
    is set'
  for:
  - evidence-1
  - justification
  - what
- id: permit-foreign
  call: '0x3853e0f3d3908ddf428082a0730368e9b19e5e64'
  data: '0xd505accf000000000000000000000000af3f59c65ea7568da3df34fc108ab912d98ccca400000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000006afe6107000000000000000000000000000000000000000000000000000000000000001cfd94f551feddfa103bba01d0e3573223461d255c2ded8222982319ade10947f85eb155e9b4cc9ab76d93035341cd668e4558297709aaeac9a40217f1c581f890'
  reverts_with: '0x4b800e46'
  says: 'a simulated permit signed by another key reverts: the recovered address is compared with the holder named
    in the call'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-own
  call: '0x3853e0f3d3908ddf428082a0730368e9b19e5e64'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1000000000000000000
  from: '0xaf3f59c65ea7568da3df34fc108ab912d98ccca4'
  is: true
  says: a direct approve from the holder's address succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x3853e0f3d3908ddf428082a0730368e9b19e5e64'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x3853e0f3d3908ddf428082a0730368e9b19e5e64'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: recover-bytes
  bytecode: '0x3853e0f3d3908ddf428082a0730368e9b19e5e64'
  has: '0x5f6001888888886040515f81526020016040526040516114e59493929190611f2e565b6020604051602081039080840390855afa'
  says: the recovery call site pushes the ecrecover precompile address (0x01) and makes its STATICCALL with all
    remaining gas
  for:
  - evidence-1
  - what
- id: gas-bytes
  bytecode: '0x3853e0f3d3908ddf428082a0730368e9b19e5e64'
  has: 5afa
  says: GAS sits immediately before the STATICCALL that recovers, so the recovery is given all remaining gas, not
    a fixed amount
  for:
  - notes
- id: supply
  call: '0x3853e0f3d3908ddf428082a0730368e9b19e5e64'
  fn: totalSupply()(uint256)
  is: 110792195884000000000000000000
  says: the token has a supply of 110,792,195,884 tokens at this address
  for:
  - notes
- id: tether-name
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: name()(string)
  is: Tether USD
  says: Tether's own token is named Tether USD
  for:
  - what
- id: tether-symbol
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: Tether's own token carries the same symbol USDT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3853e0f3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: ''Tether USDt holders'' names Tether''s token, but nothing Tether issues is affected -
    Tether''s Ethereum USDT is 0xdAC17F958D2ee523a2206206994597C13D831ec7 (''Tether USD'', 6 decimals, no permit
    function at all), USDT0 has no Ethereum token contract, and this address (''Tether USDt'', 18 decimals, unverified
    code, one of 16 copies of the study''s ''RQR'' template family, 0 transactions in 90 days, $0) only carries
    a name one letter from Tether''s; the card should say the token merely names itself Te'
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A 16-copy token that imitates Tether''s USDT: name() reads ''Tether USDt'' (Tether''s own token is
    ''Tether USD'', one letter off) and symbol() reads ''USDT'', the same symbol as Tether''s; unverified 8,148-byte
    bytecode, $0 held, 0 txs in the 90 days to the block. permit (selector 0xd505accf) checks the deadline, builds
    the EIP-712 digest from the contract''s domain separator and recovers with one STATICCALL to the ecrecover precompile
    given all remaining gas (GAS immediately before the call), requires the recovered address to equal the owner
    argument (else ERC2612InvalidSigner), then consumes the nonce and sets the allowance; both ERC-1271 selectors
    are absent and the code never gates on the caller, so a holder whose account takes real code loses permit while
    a direct approve keeps working: simulated at the block, a permit signed by the holder''s own (codeless) key
    succeeds, a permit signed by another key reverts 0x4b800e46 naming the recovered address, and an approve from
    the holder returns true. The signed path is open today and dies only for accounts that take code, and nothing
    can be taken through it: the row''s LOW became INFORMATIONAL under the migration-notice rubric. The author simulated
    all three paths at the block and read the recovery call site from bytecode. The refuter confirmed the permit
    mechanism after disassembling the code but objected to the identity: the title read as Tether''s token, though
    nothing Tether issues is affected, and the fact {name: USDT} was false - USDT is the symbol. Reader corrected:
    title now ''Imitation Tether USDt: holders whose accounts take real code lose permit'', facts.name now ''TetherUSDt''
    backed by the name-fn call, and what-1 states the mimicry with two new checks reading Tether''s own token (0xdac17f958d2ee523a2206206994597c13d831ec7)
    at the block; card re-rendered as tetherusdt-3853e0f3-signed-shortcut-lost and re-checked (accepted, 15 checks).'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that re-ran ok at the block. The identity correction holds: name-fn reads 'Tether USDt' and symbol-fn 'USDT' from the affected token, tether-name reads 'Tether USD' and tether-symbol 'USDT' from Tether's own token, so 'imitation, Tether's symbol with the name one letter off' is exactly what the chain says. The mechanism claims are backed: permit-own succeeds from a codeless signer, permit-foreign reverts with ERC2612InvalidSigner naming the recovered address, no ERC-1271 selector in 8,148 bytes, and the recovery call site uses the ecrecover precompile with all remaining gas (recover-bytes, gas-bytes), so a holder whose account takes real code loses permit while approve keeps working (approve-own). The card conveys the path state from guards read at the block: the signed way works today and dies only for accounts that take code, which is the migration-notice condition. The header name 'TetherUSDt' is the identifier form of the check-backed on-chain name."
  claims: "3e1df3f9263eaf5a9da411390ff3fac31b323df0506124f812186b70bf17e896"
- who: "skylenet:T-01a263b9-2513-7346-b018-a851701e4933, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the simulated permit succeeds for the holder's own key and reverts naming the recovered address for another (permit-own, permit-foreign), the direct approve succeeds, neither ERC-1271 selector appears in any form, and the name and symbol facts distinguish this imitation from Tether's own token read at the block."
  claims: "3e1df3f9263eaf5a9da411390ff3fac31b323df0506124f812186b70bf17e896"
related: []
---

## What happens

The token names itself Tether USDt (symbol USDT), Tether's symbol with the name one letter off, and lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x3853e0f3d3908ddf428082a0730368e9b19e5e64#code) recovers the signature with the ecrecover precompile and requires it to equal the holder; a simulated permit reverts for another key.
- [approve](https://etherscan.io/address/0x3853e0f3d3908ddf428082a0730368e9b19e5e64#code) sets the caller's own allowance without a signature; a simulated approve returns true.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) checks the deadline against the block timestamp, builds the EIP-712 digest from the domain separator the contract returns, the Permit typehash and the owner, spender, value, nonce and deadline arguments, and recovers the signature with one STATICCALL to the ecrecover precompile (address 0x01), given all remaining gas (the GAS instruction sits immediately before the call). The code requires s to be at most the secp256k1 half-order and the recovered address to equal the owner argument; otherwise the call reverts with an error naming the recovered address and the owner (selector 0x4b800e46, ERC2612InvalidSigner). On a match the owner's stored nonce is consumed and the spender's allowance is set, with an Approval event. approve (selector 0x095ea7b3) sets the caller's own allowance without a signature. The disassembly shows one STATICCALL and no other external call; neither the final nor the legacy isValidSignature selector appears, so the code never asks an owner's account. Simulated at the block: a permit signed by the holder's own key succeeds, a permit signed by another key reverts with the recovered and named addresses, and a direct approve succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: an ERC-1271 path for owners whose accounts have code: neither the final nor the legacy isValidSignature selector is in the runtime code, and the simulated permit succeeds without a from address, so the code does not gate on the caller either.
- Ruled out: the fixed-gas-recovery pattern: the recovery's STATICCALL is immediately preceded by GAS, so the recovery runs with all remaining gas and no fixed gas amount is pushed.
- Ruled out: an unused copy: the token has 110,792,195,884 tokens outstanding at this address and the simulated permit and approve both work at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
