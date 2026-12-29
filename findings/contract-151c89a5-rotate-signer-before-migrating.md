---
id: contract-151c89a5-rotate-signer-before-migrating
format: 2
title: 'A paused bridge''s money would lock if three of five guardians take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Its admin keeps the bridge paused and it holds nothing; unpausing makes it CRITICAL, as nobody can change the guardians.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x151c89a5584a91d1b8369596dd4d671e2d53f833'
  code: bytecode
  code_url: https://etherscan.io/address/0x151c89a5584a91d1b8369596dd4d671e2d53f833#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5a95b0c7186fa515579358c6f3a4bfc894740552'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 20
impact: liveness
unfixed: third-party
action: 'Keep it paused. The admin''s holder moves that key, or hands the role to a post-quantum account, before anyone could forge it.'
evidence_level: bytecode
checks:
- id: guardian-check
  bytecode: '0x151c89a5584a91d1b8369596dd4d671e2d53f833'
  has: 5369676e6572206e6f7420696e20677561726469616e20736574
  says: the code rejects a recovered signer with 'Signer not in guardian set'
  for:
  - evidence-1
  - justification
  - what
- id: set-update
  bytecode: '0x151c89a5584a91d1b8369596dd4d671e2d53f833'
  has: '53657420494420657869737473'
  says: the code has the guardian-set update, which refuses an existing set id ('Set ID exists')
  for:
  - action
  - evidence-1
  - justification
- id: set-now
  call: '0x151c89a5584a91d1b8369596dd4d671e2d53f833'
  data: '0xe1a08a64'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000006aedc52f000000000000000000000000000000000000000000000000000000000000000500000000000000000000000056c91543de3ede09d641c5550da819a5074c6b1c000000000000000000000000d24e8166bd07a5d0f55ddaafee6326fa684633cc000000000000000000000000c3385ecf44d999ab1487f0f9d4c9c1a54de3c6b7000000000000000000000000e7eb1b934c0b85e60ccf569e8a737487496d38090000000000000000000000003bb748b97d67cf0b9251d3ee9782000a3da02ae3000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  says: 'getCurrentGuardianSet returns set 1: five guardians of weight 1 and threshold 3'
  for:
  - action
  - what
- id: withdraw-tx
  tx: '0xf53b0cb9caf4043729b16fce861ff4070e9f95f9c77cd57f765b4e6e93927b0e'
  to: '0x151c89a5584a91d1b8369596dd4d671e2d53f833'
  ok: true
  says: a withdrawal carrying three guardian signatures succeeded on 2026-11-08
  for:
  - evidence-2
  - what
- id: replay-8151
  replay: '0xf53b0cb9caf4043729b16fce861ff4070e9f95f9c77cd57f765b4e6e93927b0e'
  run: eip8151
  ok: true
  says: under EIP-8151 with nobody migrating, the withdrawal still succeeds
  for:
  - evidence-2
  - what
- id: replay-code
  replay: '0xf53b0cb9caf4043729b16fce861ff4070e9f95f9c77cd57f765b4e6e93927b0e'
  run: eip8151_signer_code
  ok: false
  says: with real code at guardian 0x56c9, the withdrawal reverts
  for:
  - evidence-2
  - justification
  - what
- id: replay-delegated
  replay: '0xf53b0cb9caf4043729b16fce861ff4070e9f95f9c77cd57f765b4e6e93927b0e'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at that guardian, the withdrawal succeeds
  for:
  - what
- id: paused
  call: '0x151c89a5584a91d1b8369596dd4d671e2d53f833'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: admin
  call: '0x151c89a5584a91d1b8369596dd4d671e2d53f833'
  fn: admin()(address)
  is: '0x5a95b0c7186fa515579358c6f3a4bfc894740552'
  says: the admin is 0x5a95
  for:
  - what
- id: admin-live
  nonce: '0x5a95b0c7186fa515579358c6f3a4bfc894740552'
  min: 29
  says: the admin key has sent transactions
  for:
  - what
- id: unpause-admin
  call: '0x151c89a5584a91d1b8369596dd4d671e2d53f833'
  fn: unpause()()
  from: '0x5a95b0c7186fa515579358c6f3a4bfc894740552'
  is: ''
  says: an unpause call from the admin succeeds at the block
  for:
  - what
- id: unpause-other
  call: '0x151c89a5584a91d1b8369596dd4d671e2d53f833'
  fn: unpause()()
  from: '0x56c91543de3ede09d641c5550da819a5074c6b1c'
  reverts_with: Only admin
  says: an unpause call from anyone else reverts
  for:
  - what
- id: deposit-eth
  selector: '0x151c89a5584a91d1b8369596dd4d671e2d53f833'
  fn: depositETH(string)
  says: anyone can deposit ETH into the bridge
  for:
  - whose
- id: deposit-erc20
  selector: '0x151c89a5584a91d1b8369596dd4d671e2d53f833'
  fn: depositERC20(address,uint256,string)
  says: anyone can deposit supported tokens into the bridge
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x151c89a5584a91d1b8369596dd4d671e2d53f833'
  is: 0
  says: the bridge holds no ETH at the block
  for:
  - notes
- id: "shut-withdraw"
  call: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  data: "0xb3d7f14f0000000000000000000000000000000000000000000000010000000000000002000000000000000000000000a11e273f6376fab5d6afe98b48e4433fe9f366c70000000000000000000000000000000000000000000000000000000020cad8e8000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4891c66122a63e59f0e5e0924b7e31b584a416255e7d4505cf5bff4da96e65c7990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c9258a9965e808fd8a60dff1c54e9bd4cc5b72c7e5952c051dcc4011d51a4962c04bfda63efa965a0f9efcbb8f451dfeaaa0693cb665c639dcd73d7daf1941d76000000000000000000000000000000000000000000000000000000000000001b2b34c0ef8bc57ef708b502808be4a6268ee959d4996a1ade3b7af1b733af8fb95a6729654c72a5cc9e14811f0e16c3b3249cde6d99a03a499557a68e6f14214e000000000000000000000000000000000000000000000000000000000000001cd0e240f534cabbc127aac36b7691ac3f48112a4c88189782b63d402c3f168f2c2bd968670bdd6bea9bcac3200ca01ac8c4aa071ea5a8f39e799a32962cd2125c"
  from: "0x8888888888888888888888888888888888888888"
  reverts_with: "Contract paused"
  says: "with the pause on, a withdrawal carrying real guardian signatures is refused: Contract paused"
  for:
  - what
  - justification
  - notes
- id: "shut-deposit"
  call: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  data: "0x5a67cb87000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca000000000000000000000000000000000000000000000002bed5a58f34ff9def0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002a77706431637a6e3061707a3778717672616b336c646b65726b3266326e3777793875356d716471796e6b00000000000000000000000000000000000000000000"
  from: "0x09bbcb2979630156a7241f8e3334ea5eb622872e"
  reverts_with: "Contract paused"
  says: "and so is a real deposit call: Contract paused"
  for:
  - what
  - justification
  - notes
- id: "no-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x151c89a5584a91d1b8369596dd4d671e2d53f833"]
  is: 0
  says: "it holds no USDC, one of the two tokens it has received"
  for:
  - what
  - justification
  - notes
- id: "no-link"
  call: "0x514910771af9ca656af840dff83e8264ecf986ca"
  fn: "balanceOf(address)(uint256)"
  args: ["0x151c89a5584a91d1b8369596dd4d671e2d53f833"]
  is: 0
  says: "it holds no LINK, the other one"
  for:
  - what
  - justification
  - notes
- id: "admin-plain"
  code: "0x5a95b0c7186fa515579358c6f3a4bfc894740552"
  is: "empty"
  says: "the admin is a plain account: one ECDSA key"
  for:
  - justification
  - action
  - notes
- id: support
  logs: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  topic: "0xbbe72b7d9dcb594ee398a4a617885aba53d833e2aad601c813ce9df99fdeb49b"
  from: 26355755
  to: 26438999
  count: 3
  says: "the bridge's token-support event fired 3 times from its creation to the block"
  for: [notes]
- id: support-usdc
  logs: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  topic: "0xbbe72b7d9dcb594ee398a4a617885aba53d833e2aad601c813ce9df99fdeb49b"
  from: 26355755
  to: 26438999
  has: "a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: "one of them supports USDC"
  for: [notes]
- id: support-usdt
  logs: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  topic: "0xbbe72b7d9dcb594ee398a4a617885aba53d833e2aad601c813ce9df99fdeb49b"
  from: 26355755
  to: 26438999
  has: "dac17f958d2ee523a2206206994597c13d831ec7"
  says: "one supports USDT"
  for: [notes]
- id: support-link
  logs: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  topic: "0xbbe72b7d9dcb594ee398a4a617885aba53d833e2aad601c813ce9df99fdeb49b"
  from: 26355755
  to: 26438999
  has: "514910771af9ca656af840dff83e8264ecf986ca"
  says: "and one supports LINK: no other token is ever supported"
  for: [notes]
- id: deposits
  logs: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  topic: "0x35e154e3ff8c12bd952d88847c99ba75ecfbf60119d93058f03e401a128f59fc"
  from: 26355755
  to: 26438999
  count: 3
  says: "the bridge's deposit event fired 3 times: USDC, ETH and LINK"
  for: [notes]
- id: withdrawals
  logs: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  topic: "0x5073d783c0221e6f2ebd38ec88a7223230f1e6366edb7ef4fd7ed276fa025aee"
  from: 26355755
  to: 26438999
  count: 4
  says: "its withdrawal event fired 4 times: the three deposits paid out, and one of 0 ETH to the admin"
  for: [notes]
- id: no-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x151c89a5584a91d1b8369596dd4d671e2d53f833"]
  is: "0"
  says: "it holds no USDT, the third supported token"
  for: [notes]
- id: search
  ref: https://github.com/ethereum/pq-chain-analysis/blob/6c10cab2ea7b26dbf1ed227b0ca2cdb783940790/triage-questions/README.md
  says: "every token this bridge ever received, and that each left again"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-151c89a5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; bridge pays withdrawals only on 3 of 5 stored ECDSA guardians; the
    guardians can sign a new set (0xf4829d4a). Dormant: paused, live admin can unpause. Executed replays. Bytecode,
    candidate. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode 3-of-5 guardian ECDSA check, guardian-signed set update; state stated: paused, admin can unpause; executed replays"
  claims: "6664c915019f5b3739cbd06ae7b3de420adb1e26daaa1f59faf4613516f45767"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Four assets read 0; deposits (ETH, USDC, LINK) were all paid out by block 26,369,799 and only those tokens were supported (logs read); paused, admin live, only guardians change the set."
  claims: "6fd58625160b64ad81f80e00560e5797086cc750b918ccf6c6db817f644a7cc2"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The merged card holds: the `search` record lists USDC and LINK in and out once; I read all deposit and withdrawal logs earlier (ETH, USDC, LINK paid out); the four assets read 0; paused, admin live."
  claims: "ace763649ca0aa6a6bde3c46dcf6ba3cbca923be63989ea7e102efe39fa349f9"
related: []
---

## What happens

This bridge pays a withdrawal when three of its five guardians sign with ECDSA; they also sign new sets. Its admin keeps it paused, and it holds nothing. If the admin reopens it and three guardians take real code, what users put in stays locked, and users can't make a guardian vouch.

## Evidence

- The [bytecode](https://etherscan.io/address/0x151c89a5584a91d1b8369596dd4d671e2d53f833#code) rejects a signer not in the guardian set; a guardian-signed function installs the next set.
- [A withdrawal](https://etherscan.io/tx/0xf53b0cb9caf4043729b16fce861ff4070e9f95f9c77cd57f765b4e6e93927b0e) signed by three guardians reverts when replayed with real code at one of them.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The withdrawal function (selector 0xb3d7f14f) requires the contract unpaused (slot 11, low byte) and the withdrawal id not executed, hashes the withdrawal with the Ethereum signed-message prefix and calls the internal verifier at 0x1415, which recovers each (v, r, s) with ecrecover, requires ascending signer order ('Invalid signature order') and membership in the current guardian set ('Signer not in guardian set'), and sums the guardians' weights against the stored threshold. The current set id is slot 0 (1 at the block); sets live in the mapping at slot 5 as (id, guardians, weights, threshold, timestamp). The set update (selector 0xf4829d4a) also requires the contract unpaused, a non-empty guardian list ('No guardians'), equal lengths, a positive threshold, id equal to the current id plus one ('Invalid set ID', 'Set ID exists'), and signatures of the current set through the same verifier ('Invalid signatures'). The admin (slot 11 above the pause byte) can pause, unpause, transfer the admin role, set token support and a proof-of-work difficulty; no admin function writes the guardian set. Replay of the withdrawal of 2026-11-08: passes today and under EIP-8151, passes with an EIP-7702 delegation at guardian 0x56c9, reverts with real code there. Closed path (census, 2026-12-28, #6011): the pause stops deposits and withdrawals, only the admin can lift it, and no money is inside. Once open it is CRITICAL: only a call the guardians sign changes the set, and the admin can't pay out, by the decompiled code. Deposits on record: one of USDC and one of LINK, both paid out in block 26,369,796. unfixed third-party (patterns.md, PQ-17): a user can't make a guardian vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a guardian with code: the replay with real code at a guardian reverts, and the verifier only compares ecrecover results with the stored list.
- Ruled out: an admin path that replaces guardians without their signatures: the CALLER-gated functions are pause, unpause, transferAdmin, token support and difficulty; none writes the set.
- Ruled out: a closed path: the contract is paused at the block, but the admin is a live EOA (nonce 29) and an unpause call from it succeeds at the block.
- Ruled out: a break by EIP-8151 alone: the replay under EIP-8151 with nobody migrating passes.
- Ruled out: copies: the dossier lists none and no proxies point here.
- Tokens: it received ETH, USDC and LINK, all paid out by block 26,369,799; only USDC, USDT and LINK were ever supported; all four read 0 (checks `search`, `support`, `deposits`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ (census ruling on closed contracts, #6011).
- 2026-12-29: token question answered (#6034); confirmed (#6336).
