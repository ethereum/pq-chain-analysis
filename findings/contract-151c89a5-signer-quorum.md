---
id: contract-151c89a5-signer-quorum
format: 2
title: "Bridge pays withdrawals on three of five guardians' ECDSA keys"
status: confirmed
severity: LOW
justification: "Paused, and only its admin can lift that. A release pays only what the bridge holds, which is nothing: nobody waits."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x151c89a5584a91d1b8369596dd4d671e2d53f833#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5a95b0c7186fa515579358c6f3a4bfc894740552"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Keep the bridge paused and move to one that checks post-quantum guardian signatures."
evidence_level: bytecode
checks:
- id: "guardian-check"
  bytecode: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  has: "5369676e6572206e6f7420696e20677561726469616e20736574"
  says: "the code rejects a recovered signer with 'Signer not in guardian set'"
  for:
  - evidence-1
  - what
- id: "set-update"
  bytecode: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  has: "53657420494420657869737473"
  says: "the code has the guardian-set update, which refuses an existing set id ('Set ID exists')"
  for:
  - evidence-1
- id: "set-now"
  call: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  data: "0xe1a08a64"
  is: "0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000006aedc52f000000000000000000000000000000000000000000000000000000000000000500000000000000000000000056c91543de3ede09d641c5550da819a5074c6b1c000000000000000000000000d24e8166bd07a5d0f55ddaafee6326fa684633cc000000000000000000000000c3385ecf44d999ab1487f0f9d4c9c1a54de3c6b7000000000000000000000000e7eb1b934c0b85e60ccf569e8a737487496d38090000000000000000000000003bb748b97d67cf0b9251d3ee9782000a3da02ae3000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  says: "getCurrentGuardianSet returns set 1: five guardians of weight 1 and threshold 3"
  for:
  - what
- id: "paused"
  call: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  fn: "paused()(bool)"
  is: true
  says: "the contract is paused at the block"
  for:
  - what
  - justification
  - action
- id: "admin"
  call: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  fn: "admin()(address)"
  is: "0x5a95b0c7186fa515579358c6f3a4bfc894740552"
  says: "the admin is 0x5a95"
  for:
  - justification
  - action
- id: "unpause-other"
  call: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  fn: "unpause()()"
  from: "0x56c91543de3ede09d641c5550da819a5074c6b1c"
  reverts_with: "Only admin"
  says: "an unpause call from anyone else reverts"
  for:
  - justification
  - action
- id: "withdraw-tx"
  tx: "0xf53b0cb9caf4043729b16fce861ff4070e9f95f9c77cd57f765b4e6e93927b0e"
  to: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  ok: true
  says: "a withdrawal carrying three guardian signatures succeeded on 2026-11-08"
  for:
  - notes
  - justification
- id: "admin-key"
  code: "0x5a95b0c7186fa515579358c6f3a4bfc894740552"
  is: empty
  says: "the admin is a plain key: its account has no code"
  for:
  - notes
  - justification
- id: "admin-live"
  nonce: "0x5a95b0c7186fa515579358c6f3a4bfc894740552"
  min: 29
  says: "the admin key has sent transactions"
  for:
  - notes
  - justification
- id: "unpause-admin"
  call: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  fn: "unpause()()"
  from: "0x5a95b0c7186fa515579358c6f3a4bfc894740552"
  is: ""
  says: "an unpause call from the admin succeeds at the block"
  for:
  - notes
  - justification
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x151c89a5584a91d1b8369596dd4d671e2d53f833"]
  is: "0"
  says: "the bridge holds no ETH at the block"
  for:
  - notes
  - justification
- id: "forged"
  call: "0x7777777777777777777777777777777777777777"
  data: "0xb3d7f14f0000000000000000000000000000000000000000000000010000000000000006000000000000000000000000bababababababababababababababababababad10000000000000000000000000000000000000000000000000000000001312d00000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48070b7800e9c201f4549d633a40878502306546cda866bdf4b8975f4270890a4c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b0b4857f2dadddc2e38ab9d9690a5625a6cb32198794c6a55710098b92c957d53295a786e42e3f97c1b18c029b87ccf381d37ea9469a85a703c648e16c82ecf02000000000000000000000000000000000000000000000000000000000000001b5ca3f1265a51085cd8eb01778f62731f54ccf75aee2988a27d01054f0c8dcb9f1a32bc2026ee820034fed4f303c8d902b7c0aba5b7a4dfe6412dbc801ff5636a000000000000000000000000000000000000000000000000000000000000001b177703636074d76637f38902b9b1e67785ebe0454bad5a28904cf09a348cce8c7ee02c825bc74021d06f676fb275ddd7a91a4faabd9d7bd54c0ea60ad81db04c"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x151c89a5584a91d1b8369596dd4d671e2d53f833":
      stateDiff:
        "0x000000000000000000000000000000000000000000000000000000000000000b": "0x00000000000000000000005a95b0c7186fa515579358c6f3a4bfc89474055200"
        "0x4e723302bb042df2306e76d995e4b8cb6b3e776b46da5cf45a1db78395c5c79a": "0x0000000000000000000000001450ca5d8138d3ca7b4263dc3cb60ee02c2e0c45"
        "0x4e723302bb042df2306e76d995e4b8cb6b3e776b46da5cf45a1db78395c5c79b": "0x00000000000000000000000017ec9d48e672a72f7b416682a6673ddae7374064"
        "0x4e723302bb042df2306e76d995e4b8cb6b3e776b46da5cf45a1db78395c5c79c": "0x00000000000000000000000020724338493c5df4f8a7616249618160a61ba763"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0xb9eb237ea44992a8b8c05ee13aee0006601526fa4dfe99e81c4ebaa94cebc287": "0x0000000000000000000000000000000000000000000000000000000001312d00"
    "0x7777777777777777777777777777777777777777":
      code: "0x365f5f375f5f365f5f73151c89a5584a91d1b8369596dd4d671e2d53f8335af1156068576370a0823160e01b5f5273bababababababababababababababababababad160045260205f60245f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485afa5060205ff35b5f5ffd"
  is: "0x0000000000000000000000000000000000000000000000000000000001312d00"
  says: "unpaused, with 20 USDC inside and test keys as three guardians, a withdrawal they signed pays it all to a stranger"
  for: [what, evidence-2, justification, notes]
- id: "forged-two"
  call: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  data: "0xb3d7f14f0000000000000000000000000000000000000000000000010000000000000006000000000000000000000000bababababababababababababababababababad10000000000000000000000000000000000000000000000000000000001312d00000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48070b7800e9c201f4549d633a40878502306546cda866bdf4b8975f4270890a4c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b0b4857f2dadddc2e38ab9d9690a5625a6cb32198794c6a55710098b92c957d53295a786e42e3f97c1b18c029b87ccf381d37ea9469a85a703c648e16c82ecf02000000000000000000000000000000000000000000000000000000000000001b5ca3f1265a51085cd8eb01778f62731f54ccf75aee2988a27d01054f0c8dcb9f1a32bc2026ee820034fed4f303c8d902b7c0aba5b7a4dfe6412dbc801ff5636a"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x151c89a5584a91d1b8369596dd4d671e2d53f833":
      stateDiff:
        "0x000000000000000000000000000000000000000000000000000000000000000b": "0x00000000000000000000005a95b0c7186fa515579358c6f3a4bfc89474055200"
        "0x4e723302bb042df2306e76d995e4b8cb6b3e776b46da5cf45a1db78395c5c79a": "0x0000000000000000000000001450ca5d8138d3ca7b4263dc3cb60ee02c2e0c45"
        "0x4e723302bb042df2306e76d995e4b8cb6b3e776b46da5cf45a1db78395c5c79b": "0x00000000000000000000000017ec9d48e672a72f7b416682a6673ddae7374064"
        "0x4e723302bb042df2306e76d995e4b8cb6b3e776b46da5cf45a1db78395c5c79c": "0x00000000000000000000000020724338493c5df4f8a7616249618160a61ba763"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0xb9eb237ea44992a8b8c05ee13aee0006601526fa4dfe99e81c4ebaa94cebc287": "0x0000000000000000000000000000000000000000000000000000000001312d00"
  reverts_with: "Invalid signatures"
  says: "with two of the three signatures it is refused"
  for: [what, notes]
- id: "forged-real"
  call: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  data: "0xb3d7f14f0000000000000000000000000000000000000000000000010000000000000006000000000000000000000000bababababababababababababababababababad10000000000000000000000000000000000000000000000000000000001312d00000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48070b7800e9c201f4549d633a40878502306546cda866bdf4b8975f4270890a4c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b0b4857f2dadddc2e38ab9d9690a5625a6cb32198794c6a55710098b92c957d53295a786e42e3f97c1b18c029b87ccf381d37ea9469a85a703c648e16c82ecf02000000000000000000000000000000000000000000000000000000000000001b5ca3f1265a51085cd8eb01778f62731f54ccf75aee2988a27d01054f0c8dcb9f1a32bc2026ee820034fed4f303c8d902b7c0aba5b7a4dfe6412dbc801ff5636a000000000000000000000000000000000000000000000000000000000000001b177703636074d76637f38902b9b1e67785ebe0454bad5a28904cf09a348cce8c7ee02c825bc74021d06f676fb275ddd7a91a4faabd9d7bd54c0ea60ad81db04c"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x151c89a5584a91d1b8369596dd4d671e2d53f833":
      stateDiff:
        "0x000000000000000000000000000000000000000000000000000000000000000b": "0x00000000000000000000005a95b0c7186fa515579358c6f3a4bfc89474055200"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0xb9eb237ea44992a8b8c05ee13aee0006601526fa4dfe99e81c4ebaa94cebc287": "0x0000000000000000000000000000000000000000000000000000000001312d00"
  reverts_with: "Signer not in guardian set"
  says: "with the real guardians the same signatures are refused"
  for: [notes]
- id: "forged-paused"
  call: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  data: "0xb3d7f14f0000000000000000000000000000000000000000000000010000000000000006000000000000000000000000bababababababababababababababababababad10000000000000000000000000000000000000000000000000000000001312d00000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48070b7800e9c201f4549d633a40878502306546cda866bdf4b8975f4270890a4c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b0b4857f2dadddc2e38ab9d9690a5625a6cb32198794c6a55710098b92c957d53295a786e42e3f97c1b18c029b87ccf381d37ea9469a85a703c648e16c82ecf02000000000000000000000000000000000000000000000000000000000000001b5ca3f1265a51085cd8eb01778f62731f54ccf75aee2988a27d01054f0c8dcb9f1a32bc2026ee820034fed4f303c8d902b7c0aba5b7a4dfe6412dbc801ff5636a000000000000000000000000000000000000000000000000000000000000001b177703636074d76637f38902b9b1e67785ebe0454bad5a28904cf09a348cce8c7ee02c825bc74021d06f676fb275ddd7a91a4faabd9d7bd54c0ea60ad81db04c"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "Contract paused"
  says: "while it is paused, nobody can withdraw, whoever signed"
  for: [justification, notes]
- id: "deposits"
  call: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  fn: "depositNonce()(uint64)"
  is: 3
  says: "it has taken three deposits"
  for: [notes]
- id: "usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x151c89a5584a91d1b8369596dd4d671e2d53f833"]
  is: "0"
  says: "it holds no USDC"
  for: [notes]
- id: "usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x151c89a5584a91d1b8369596dd4d671e2d53f833"]
  is: "0"
  says: "it holds no USDT"
  for: [notes]
- id: "link"
  call: "0x514910771af9ca656af840dff83e8264ecf986ca"
  fn: "balanceOf(address)(uint256)"
  args: ["0x151c89a5584a91d1b8369596dd4d671e2d53f833"]
  is: "0"
  says: "it holds no LINK"
  for: [notes]
- id: "withdrawals"
  logs: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  topic: "0x5073d783c0221e6f2ebd38ec88a7223230f1e6366edb7ef4fd7ed276fa025aee"
  from: 26369796
  to: 26369796
  count: 3
  says: "three withdrawals were paid in one block"
  for: [notes]
- id: "waiting-read"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b7b6b4e49620aa38ca149768a1dd91324001c105/closed-paths/README.md"
  says: "the record of the deposits and withdrawals, and of the other chain, whose public node doesn't answer"
  for: [notes]
- id: "empty-pays-nothing"
  call: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  data: "0xb3d7f14f0000000000000000000000000000000000000000000000010000000000000006000000000000000000000000bababababababababababababababababababad10000000000000000000000000000000000000000000000000000000001312d00000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48070b7800e9c201f4549d633a40878502306546cda866bdf4b8975f4270890a4c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b0b4857f2dadddc2e38ab9d9690a5625a6cb32198794c6a55710098b92c957d53295a786e42e3f97c1b18c029b87ccf381d37ea9469a85a703c648e16c82ecf02000000000000000000000000000000000000000000000000000000000000001b5ca3f1265a51085cd8eb01778f62731f54ccf75aee2988a27d01054f0c8dcb9f1a32bc2026ee820034fed4f303c8d902b7c0aba5b7a4dfe6412dbc801ff5636a000000000000000000000000000000000000000000000000000000000000001b177703636074d76637f38902b9b1e67785ebe0454bad5a28904cf09a348cce8c7ee02c825bc74021d06f676fb275ddd7a91a4faabd9d7bd54c0ea60ad81db04c"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x151c89a5584a91d1b8369596dd4d671e2d53f833":
      stateDiff:
        "0x000000000000000000000000000000000000000000000000000000000000000b": "0x00000000000000000000005a95b0c7186fa515579358c6f3a4bfc89474055200"
        "0x4e723302bb042df2306e76d995e4b8cb6b3e776b46da5cf45a1db78395c5c79a": "0x0000000000000000000000001450ca5d8138d3ca7b4263dc3cb60ee02c2e0c45"
        "0x4e723302bb042df2306e76d995e4b8cb6b3e776b46da5cf45a1db78395c5c79b": "0x00000000000000000000000017ec9d48e672a72f7b416682a6673ddae7374064"
        "0x4e723302bb042df2306e76d995e4b8cb6b3e776b46da5cf45a1db78395c5c79c": "0x00000000000000000000000020724338493c5df4f8a7616249618160a61ba763"
  reverts_with: "ERC20: transfer amount exceeds balance"
  says: "unpaused and signed, the same withdrawal pays nothing when the bridge holds no USDC"
  for: [justification, notes]
- id: "pays-by-transfer"
  selector: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  fn: "transfer(address,uint256)"
  says: "a token withdrawal is paid by a plain transfer from the bridge itself"
  for: [justification, notes]
- id: "no-mint"
  selector: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  fn: "mint(address,uint256)"
  absent: true
  says: "the code calls no mint function, so it cannot issue tokens for the other chain"
  for: [justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode read: withdrawal requires unpaused, paused at the block, admin key can unpause; 3-of-5 guardians. LOW per step 1."
  claims: "5be61af64c198e74e640efc4782c2500d795569bb0eb615f6897f56684812b04"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Admin 0x5a95 now has the no-code check (admin-key) beside admin-live; guard, sole reopener, nothing held and no mint all hold; LOW closed-path conditions backed"
  claims: "49da955e792ebb29355fca2e91eb406193208a4a19ac86bb9912a86fe6c0da78"
related:
- contract-151c89a5-rotate-signer-before-migrating
---

## What happens

This bridge pays withdrawals that three of its five guardians have signed with ECDSA. It is paused at the block. Once the admin unpauses it, a quantum attacker who derives three keys can take what it holds and choose the next guardians.

## Evidence

- The [bytecode](https://etherscan.io/address/0x151c89a5584a91d1b8369596dd4d671e2d53f833#code) rejects a signer not in the guardian set; a guardian-signed function installs the next set.
- In a simulation with the pause lifted, [the bridge](https://etherscan.io/address/0x151c89a5584a91d1b8369596dd4d671e2d53f833#code) pays a withdrawal that three test keys signed to a stranger; with two it refuses.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The withdrawal function (selector 0xb3d7f14f) requires the contract unpaused (slot 11, low byte) and the withdrawal id not executed, hashes the withdrawal with the Ethereum signed-message prefix and calls the internal verifier at 0x1415, which recovers each (v, r, s) with ecrecover, requires ascending signer order ('Invalid signature order') and membership in the current guardian set ('Signer not in guardian set'), and sums the guardians' weights against the stored threshold. The set update (selector 0xf4829d4a) also requires the contract unpaused, a non-empty guardian list ('No guardians'), equal lengths, a positive threshold, id equal to the current id plus one ('Invalid set ID', 'Set ID exists'), and signatures of the current set through the same verifier ('Invalid signatures'). The admin (slot 11 above the pause byte) can pause, unpause, transfer the admin role, set token support and a proof-of-work difficulty; no admin function writes the guardian set. At the block the bridge is paused and holds no ETH; a three-guardian withdrawal went through on 2026-11-08, and the admin, a live key account, can unpause it. Rated LOW (exposure rubric; the closed-path conditions and the census's 04:31 ruling, #5908): it is paused, only its admin can unpause it, and nobody is stranded. Its own state shows that: a withdrawal pays only tokens or ETH the bridge holds, the code has no mint call and no DELEGATECALL, three deposits were paid out in the same amounts, and nothing is left. Unpausing would pay nobody. If it were open, no fix could be counted on: no upgrade, and only the current guardians' signatures install new ones, ECDSA keys too.

### Checks

- eth_getCode at block 26,700,000: 9,220 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,700,000: 0x5a95b0c7186fa515579358c6f3a4bfc894740552
- Sourcify and Etherscan for 0x151c89a5584a91d1b8369596dd4d671e2d53f833: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the guardian set, the pause flag, the admin and the ETH held read at the block; re-rated MEDIUM to LOW (exposure rubric, step 1): the bridge is paused, so nothing can be taken at the block; impact set to liveness.
- 2026-12-28: LOW to CRITICAL for #5908 (the census, 01:42 UTC): the pause holds back anyone who waits on the other chain, and that chain couldn't be read. Added a simulated forged withdrawal and the deposit count.
- 2026-12-28: back to LOW before CRITICAL reached main: by the census's 04:31 ruling (#5908), the bridge's own state settles that nobody waits. Checks added.
