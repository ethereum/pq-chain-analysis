---
id: hashflow0-c7ede8d6-rotate-signer-before-migrating
format: 2
title: Hashflow pool signer key must rotate before the account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signer key is stored and replaceable; once its account holds real code the signed operations
  refuse it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  name: hashflow0
  code: bytecode
  code_url: https://etherscan.io/address/0xc7ede8d6799d4bd924061d940eebabf5f8ce7977#code
  copies: 2
  family: b92d8bf24a12c69fea518074b9b86900
  upgradeable: 'no'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the stored signer key from the operations or admin account before that signer's account moves to
  real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  fn: getSigner()(address)
  args: []
  is: '0x000000000000000000000000bc9c48963792e8a181b706656e5b978088ea0fb4'
  says: the address stored as the pool's signer
  for:
  - what
- id: signercode
  code: '0xbc9c48963792e8a181b706656e5b978088ea0fb4'
  is: empty
  says: the signer's account holds no code, so it can still move to real code
  for:
  - evidence-1
- id: invsig
  call: '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  data: '0x23ba6f97000000000000000000000000c7ede8d6799d4bd924061d940eebabf5f8ce7977000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000041ae451fe974345a448e94d822872539d5e4c97abd78c60cce833addc74f4d9e1228dbe6aeec1462bc3287f2109b97a2399b150a662ec9b3c97cb35b9bb6fbf44b1b'
  from: '0x19753d86be021b0851572a95dea61a801b222748'
  reverts_with: 'HashflowPool: Invalid signer'
  says: the router-run signed operation refuses a valid signature from any address but the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: secondgate
  call: '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  data: '0xd2e23ace000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041ae451fe974345a448e94d822872539d5e4c97abd78c60cce833addc74f4d9e1228dbe6aeec1462bc3287f2109b97a2399b150a662ec9b3c97cb35b9bb6fbf44b1b'
  from: '0x19753d86be021b0851572a95dea61a801b222748'
  reverts_with: 'HashflowPool: Cannot perform this action on a private pool'
  says: the second signed operation only runs on pools flagged public; this one is not
  for:
  - notes
- id: setter
  selector: '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  fn: updateSigner(address)
  says: the pool has a function that replaces the stored signer
  for:
  - action
  - justification
- id: guard
  call: '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  fn: updateSigner(address)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'HashflowPool: Account not authorized to perform this operation'
  says: only the admin or the operations account can replace the signer
  for:
  - action
  - justification
  - what
- id: admin
  call: '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  fn: _admin()(address)
  args: []
  is: '0x0000000000000000000000005b7d2f7a78ececefada17275646b764f45deea9f'
  says: the admin account that may replace the signer
  for:
  - action
  - what
- id: operations
  call: '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  fn: _operations()(address)
  args: []
  is: '0x0000000000000000000000002150dd462b496bd5e4a37b5411c13319427be83e'
  says: the operations account that may replace the signer
  for:
  - action
  - what
- id: withdrawguard
  call: '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  fn: withdraw(address,uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'HashflowPool: Account not authorized to perform this operation'
  says: moving the pool's balances needs the admin or the operations account, not the signer
  for:
  - what
  - whose
- id: factorylists
  call: '0xa8fc93211412bf078ffee7b74787660c69b56358'
  data: '0x5c39f4670000000000000000000000002150dd462b496bd5e4a37b5411c13319427be83e'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c7ede8d6799d4bd924061d940eebabf5f8ce7977'
  says: the factory lists this pool under its operations account
  for:
  - notes
- id: routerauth
  storage: '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  slot: '0x78567f75fb72d8bf9cdb1fcbd805da4e66aeb0db147f58b504facc7093b040cf'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  at: 12079901
  says: the router that ran the March 2021 transactions was authorized on the pool then
  for:
  - evidence-2
- id: routerauthnow
  storage: '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  slot: '0x78567f75fb72d8bf9cdb1fcbd805da4e66aeb0db147f58b504facc7093b040cf'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same router is still authorized at the review block
  for:
  - notes
- id: useevent
  logs: '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  topic: '0xf244d55e69ca7ff5f437287b468ed032ee17d0bbf07da8f5f3c845d0d463e91c'
  topics:
  - '0x0000000000000000000000002150dd462b496bd5e4a37b5411c13319427be83e'
  from: 12079901
  to: 12079901
  has: '0x0000000000000000000000000000000000000000000000000000000003315195'
  says: in the example transaction's block the pool emitted its signed-operation event with the withdrawn amount
  for:
  - evidence-2
- id: useusdc
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000c7ede8d6799d4bd924061d940eebabf5f8ce7977'
  - '0x0000000000000000000000002150dd462b496bd5e4a37b5411c13319427be83e'
  from: 12079901
  to: 12079901
  has: '0x0000000000000000000000000000000000000000000000000000000003315195'
  says: in that block the pool sent 53.563797 USDC to its operations account
  for:
  - evidence-2
  - whose
- id: usetx
  tx: '0x0cfb12d3db42a7aad9a7bb45a81b40434187f2238f5746caebc55e16cf639697'
  to: '0x19753d86be021b0851572a95dea61a801b222748'
  ok: true
  says: the March 2021 transaction that reached the pool's router and succeeded
  for:
  - notes
- id: creation
  tx: '0x6d9b06bc3e5807e718d4d500468b787f38ae438ce8f5663b84d42621269817b5'
  to: '0xa8fc93211412bf078ffee7b74787660c69b56358'
  ok: true
  says: the pool was deployed through the factory that still lists it
  for:
  - notes
- id: poolname
  call: '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  fn: getPoolName()(string)
  args: []
  is: hashflow0
  says: the pool's own name, as the chain returns it
  for:
  - name
- id: ecrecover
  bytecode: '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  has: 45434453413a20696e76616c6964207369676e61747572650000000000000000
  says: 'the recovery is a plain precompile ecrecover whose failure reverts ''ECDSA: invalid signature'''
  for:
  - what
- id: erc1271sel
  bytecode: '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  has: 631626ba7e
  absent: true
  says: the final ERC-1271 signature selector (as a PUSH4 immediate) is absent from the runtime code
  for:
  - what
- id: erc1271oz
  bytecode: '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  has: 630b135d3f6001e11b
  absent: true
  says: the OpenZeppelin 5.6 shifted encoding of the ERC-1271 selector is absent from the runtime code
  for:
  - what
- id: gasforward
  bytecode: '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  has: 855afa
  says: the code's single static-call site (the recovery) forwards all remaining gas instead of a fixed amount
  for:
  - notes
- id: supply
  call: '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: the pool's LP token has no supply at the block
  for:
  - notes
- id: private
  call: '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  fn: publicPool()(bool)
  args: []
  is: false
  says: the pool is not flagged public at the block
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  is: 802195679500056
  says: the pool's ETH balance at the block
  for:
  - notes
- id: usdcbal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  is: 5157
  says: the pool holds 5157 USDC units (6 decimals)
  for:
  - notes
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  is: 6439
  says: the pool holds 6439 USDT units (6 decimals)
  for:
  - notes
- id: permitbad
  call: '0xc7ede8d6799d4bd924061d940eebabf5f8ce7977'
  data: '0x9fd5a6cf000000000000000000000000bc9c48963792e8a181b706656e5b978088ea0fb4000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041ae451fe974345a448e94d822872539d5e4c97abd78c60cce833addc74f4d9e1228dbe6aeec1462bc3287f2109b97a2399b150a662ec9b3c97cb35b9bb6fbf44b1b'
  reverts_with: 'HashflowERC20: Signature is invalid'
  says: the LP token's permit path also enforces a signature; it compares with the holder argument
  for:
  - notes
- id: copycode
  bytecode: '0xd99c8ae7081f1ea036a9992e32276613e24b1f7d'
  has: 48617368666c6f77506f6f6c3a20496e76616c6964207369676e6572
  says: the row's second address runs the same signer-checking code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c7ede8d6, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the pool sent 53.563797 USDC to its operations account (0x3315195 = 53,563,797 units,
    the word carried by the tx''s input, the pool''s event and the USDC Transfer), not 53.636501 USDC (= 0x3326d95,
    which appears nowhere); the card should state 53.563797 (the card was edited after this answer)'
- who: reader-48, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hashflow pool: the router-run signed operations require a signature recovering the stored signer
    (a plain EOA), which operations/admin can replace with updateSigner; the public-pool path is gated off and the
    live signed flow last ran in March 2021, so the contract is dormant but the path can restart. INFORMATIONAL
    PQ-17 notice, not LOW; holds dust (0.0008 ETH, 5157 USDC units, 6439 USDT units, LP supply 0). The row''s second
    address 0xd99c8ae7 (also the LP token) was listed for its own treatment; the author found its permit compares
    the holder argument (a PQ-19 second issue) and it was added as its own row from this one. Reader correction
    per the refuter: the March 2021 transfer moved 53.563797 USDC, not 53.636501 (the hex word was mis-decoded);
    evidence and mechanism fixed. Bytecode evidence and the unknown key holder keep it a candidate.'
- who: "reader-48"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the router-run operations recover with a plain precompile call against the stored signer, updateSigner is callable from operations or admin, and the March 2021 signed withdrawal (53.563797 USDC, the corrected amount) shows the path ran as described"
  claims: "f5a3e37646f5d2eda60d4b912d3059b23236e86a28d8c69d43bd5017108499f2"
related: []
---

## What happens

The pool's router-run operations need a signature from its stored signer and refuse any other. Operations or the admin can set a new signer in one call and move the pool's balances without it. When the signer's account takes real code, the recovery returns nothing and the signed operations stop.

## Evidence

- A live call from the pool's authorized router with a valid signature from another key reverts 'HashflowPool: Invalid signer'; the stored signer is a plain account. See the [pool's code](https://etherscan.io/address/0xc7ede8d6799d4bd924061d940eebabf5f8ce7977#code).
- In March 2021 the router that is still authorized ran the pool's signed withdrawal: the pool emitted its signed-operation event and sent 53.563797 USDC to its operations account. See [the transaction](https://etherscan.io/tx/0x0cfb12d3db42a7aad9a7bb45a81b40434187f2238f5746caebc55e16cf639697).

## Reviewer notes

### Mechanism

updateSigner(address) stores its argument in slot 11 and requires the caller to equal slot 10 (admin, 0x5b7d2f7a…) or slot 12 (operations, 0x2150dd46…), else it reverts 'HashflowPool: Account not authorized to perform this operation'. Two external functions take a signature (0x23ba6f97: eight static arguments plus bytes; 0xd2e23ace: seven plus bytes). Both require the caller to sit in the router-permission mapping at slot 17, build a typed digest that includes the pool's own address, recover it with a plain precompile ecrecover that forwards all remaining gas, and revert 'HashflowPool: Invalid signer' unless the recovered address equals the stored signer. 0xd2e23ace also requires the public-pool flag byte in slot 13; this pool's flag is zero, so that path is gated off. The live signed path is 0x23ba6f97: after the signer check it validates its arguments and emits event 0xf244d55e. The example March 2021 transaction (block 12,079,901) called 0xc03ce54a on router 0x19753d86…, which ran it: the pool emitted that event and sent 53.563797 USDC to the operations account; the router-permission slot holds 1 at that block and still holds 1 at the review block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a signer with code: both encodings of the ERC-1271 selector are absent from the code; a failed recovery just reverts 'ECDSA: invalid signature'.
- Ruled out: A fixed gas amount for the recovery: the code's single static-call site forwards all remaining gas (bytes 855afa).
- Ruled out: A user-permit issue folded in: permit compares the recovered address with the holder argument; a holder whose account takes real code loses permit but can still approve - a separate issue.
- Ruled out: A re-checked signature: the router verifies the signature and moves the funds in the same transaction; nothing was paid out earlier in reliance on it.
- Ruled out: An unset key or a closed path: the signer is set and holds no code, the router is still authorized, and the signed operation runs to its signature check.
- Ruled out: The row's second address 0xd99c8ae7… runs the same signer-checking code and needs its own card; its state was not read.
- Ruled out: The factory's own updateSigner: a simulated call from the operations account reverts with no message; the pool's own updateSigner suffices.

### Questions

- Who holds the stored signer key (0xbc9c48963792e8a181b706656e5b978088ea0fb4) is not shown by the code or the chain; the March 2021 transactions were sent by the operations account.
- The pool's explorer page lists only USDC and USDT beside its ETH; whether it ever received other assets is not established.
- What the second signed operation (0xd2e23ace) does on a public pool is not established; on this pool it is gated off.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
