---
id: contract-4e28bb3f-signed-shortcut-lost
format: 2
title: Exchange users with real code cannot trade, but can still withdraw themselves
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a user with real code; the operator sends and is paid the signed fee, so it calls that wallet first.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x4e28bb3f33b62499edee844f02953b87098beed9#code
  proxy_of: null
  copies: 4
  family: 4379653ad3f912cf53d8c0dfc9499bed
  upgradeable: null
  admin: null
value:
  usd: 29
  whose: mixed
  basis: held
activity:
  txs_90d: 0
  last: null
impact: liveness
action: Tell users to exit with withdrawRequest, then withdrawUser, which need no signature; signed calls refuse real code.
evidence_level: bytecode
sources:
- study: eip-8151-impact
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a140-d5e9-7562-9ad6-a82487dba793, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Trade passes only from the operator and fails with a changed signature; both depositors lack the trade and withdraw roles, and the direct exit pays after the capped delay."
  claims: "3ce1b703fc60bc977e563b5aabf8a7c8658f63234a2efefd4dc5217b46c48f24"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the operator sends the call and is paid the signed fee, so it calls the user's wallet first."
- who: "skylenet:T-01a2a6e3-b5bb-74c1-a7b3-179be2882520, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The operator is feeAccount and holds the trade and withdraw roles; the twin's source credits the signed fee to feeAccount, and the direct exit pays after a day without a signature."
  claims: "0890f0e45e1b6b09e8ac747e1a39cd5d06465d5f8d66117144dc31b32d93b88d"
related:
- exchange-01330204-signed-shortcut-lost
checks:
- id: trade
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  data: '0x4683c5590000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000001b5307a028fbd21e89aad873291485d5ca74cff12849b93181ed0018f43e1c457e204fb4e2409f1058a83c30af4bc8a45b986d71414c80616a5065bedc6e5582a10000000000000000000000000000000000000000000000000000000000000260000000000000000000000000000000000000000000000000000000000000001bb5c78753a53901f5e4fb90f1a367e5368034970b93c5f812e4f71735b48148f6311b2a26dadc1f8a175ce1c158dcbbd9101a3559a7ecd4534d2690db610833e0000000000000000000000000000000000000000000000000000000000000013224ab4dc49c33ed41f6dd8166fcc52103e7433a11bc7c8f792470f66811d63b604a5e96928d8ef1a3056fd409e1d7a124bd7017459dfea2f387b6d5cd056fd409e1d7a124bd7017459dfea2f387b6d5cd0000000000000000000000000000000000000000000000008ac7230489e80000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000ffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000001686106277b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000013224ab4dc49c33ed41f6dd8166fcc52103e7433a11bc7c8f792470f66811d63b604a5e96928d8ef1a3056fd409e1d7a124bd7017459dfea2f387b6d5cd056fd409e1d7a124bd7017459dfea2f387b6d5cd00000000000000000000000000000000000000000000000029a2241af62c0000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000b1a2bc2ec500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000ffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000001687a90c23300010000000000000000000000000000'
  at: 7113687
  is: 0x
  from: '0x71a98512f026a1c2e217e436a6875b7977b0a540'
  says: the last signed trade passes one block before it was sent, from its real sender
  for:
  - what
  - evidence-1
  - notes
- id: trade-bad
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  data: '0x4683c5590000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000001b5307a008fbd21e89aad873291485d5ca74cff12849b93181ed0018f43e1c457e204fb4e2409f1058a83c30af4bc8a45b986d71414c80616a5065bedc6e5582a10000000000000000000000000000000000000000000000000000000000000260000000000000000000000000000000000000000000000000000000000000001bb5c78753a53901f5e4fb90f1a367e5368034970b93c5f812e4f71735b48148f6311b2a26dadc1f8a175ce1c158dcbbd9101a3559a7ecd4534d2690db610833e0000000000000000000000000000000000000000000000000000000000000013224ab4dc49c33ed41f6dd8166fcc52103e7433a11bc7c8f792470f66811d63b604a5e96928d8ef1a3056fd409e1d7a124bd7017459dfea2f387b6d5cd056fd409e1d7a124bd7017459dfea2f387b6d5cd0000000000000000000000000000000000000000000000008ac7230489e80000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000ffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000001686106277b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000013224ab4dc49c33ed41f6dd8166fcc52103e7433a11bc7c8f792470f66811d63b604a5e96928d8ef1a3056fd409e1d7a124bd7017459dfea2f387b6d5cd056fd409e1d7a124bd7017459dfea2f387b6d5cd00000000000000000000000000000000000000000000000029a2241af62c0000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000b1a2bc2ec500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000ffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000001687a90c23300010000000000000000000000000000'
  at: 7113687
  reverts: true
  from: '0x71a98512f026a1c2e217e436a6875b7977b0a540'
  says: the same trade with one digit of a maker's signature changed is refused
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: trade-other
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  data: '0x4683c5590000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000001b5307a028fbd21e89aad873291485d5ca74cff12849b93181ed0018f43e1c457e204fb4e2409f1058a83c30af4bc8a45b986d71414c80616a5065bedc6e5582a10000000000000000000000000000000000000000000000000000000000000260000000000000000000000000000000000000000000000000000000000000001bb5c78753a53901f5e4fb90f1a367e5368034970b93c5f812e4f71735b48148f6311b2a26dadc1f8a175ce1c158dcbbd9101a3559a7ecd4534d2690db610833e0000000000000000000000000000000000000000000000000000000000000013224ab4dc49c33ed41f6dd8166fcc52103e7433a11bc7c8f792470f66811d63b604a5e96928d8ef1a3056fd409e1d7a124bd7017459dfea2f387b6d5cd056fd409e1d7a124bd7017459dfea2f387b6d5cd0000000000000000000000000000000000000000000000008ac7230489e80000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000ffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000001686106277b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000013224ab4dc49c33ed41f6dd8166fcc52103e7433a11bc7c8f792470f66811d63b604a5e96928d8ef1a3056fd409e1d7a124bd7017459dfea2f387b6d5cd056fd409e1d7a124bd7017459dfea2f387b6d5cd00000000000000000000000000000000000000000000000029a2241af62c0000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000b1a2bc2ec500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000ffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000001687a90c23300010000000000000000000000000000'
  at: 7113687
  reverts: true
  from: '0x000000000000000000000000000000000000beef'
  says: the same trade is refused when another account sends it
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: trade-tx
  tx: '0x34e1983cd86c3bd4e54f359eeda08f47ac7e4573164377e1730f654b2196c4c4'
  to: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  ok: true
  says: the last signed trade on chain
  for:
  - evidence-1
  - notes
- id: op-trade
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  fn: hasRole(address,string)(bool)
  args:
  - '0x71a98512f026a1c2e217e436a6875b7977b0a540'
  - trade
  is: true
  says: the account that sent it still has the trade role at the block
  for:
  - what
  - justification
  - notes
- id: op-withdraw
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  fn: hasRole(address,string)(bool)
  args:
  - '0x71a98512f026a1c2e217e436a6875b7977b0a540'
  - withdraw
  is: true
  says: the same account may send signed withdrawals
  for:
  - what
  - notes
- id: user-no-trade
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  fn: hasRole(address,string)(bool)
  args:
  - '0x24ab4dc49c33ed41f6dd8166fcc52103e7433a11'
  - trade
  is: false
  says: a depositor may not send trades itself
  for:
  - justification
  - notes
- id: user-no-withdraw
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  fn: hasRole(address,string)(bool)
  args:
  - '0x24ab4dc49c33ed41f6dd8166fcc52103e7433a11'
  - withdraw
  is: false
  says: a depositor may not send signed withdrawals itself
  for:
  - justification
  - notes
- id: user2-no-trade
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  fn: hasRole(address,string)(bool)
  args:
  - '0x0d8f221b427706e2794fa8fa85410b35762a0d44'
  - trade
  is: false
  says: the other depositor may not send trades itself
  for:
  - justification
  - notes
- id: user2-no-withdraw
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  fn: hasRole(address,string)(bool)
  args:
  - '0x0d8f221b427706e2794fa8fa85410b35762a0d44'
  - withdraw
  is: false
  says: the other depositor may not send signed withdrawals itself
  for:
  - justification
  - notes
- id: deployer-trade
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  fn: hasRole(address,string)(bool)
  args:
  - '0xc513038a8fe8f29319def30c0de6d89c0277baba'
  - trade
  is: true
  says: the deployer holds the trade role
  for:
  - notes
- id: deployer-withdraw
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  fn: hasRole(address,string)(bool)
  args:
  - '0xc513038a8fe8f29319def30c0de6d89c0277baba'
  - withdraw
  is: true
  says: the deployer holds the withdraw role
  for:
  - notes
- id: fee-account
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  fn: feeAccount()(address)
  is: '0x71a98512f026a1c2e217e436a6875b7977b0a540'
  says: the operator is also the fee account
  for:
  - notes
  - whose
- id: op-code
  code: '0x71a98512f026a1c2e217e436a6875b7977b0a540'
  is: empty
  says: the operator account has no code
  for:
  - notes
- id: user-code
  code: '0x24ab4dc49c33ed41f6dd8166fcc52103e7433a11'
  is: empty
  says: the first depositor has no code
  for:
  - notes
- id: user2-code
  code: '0x0d8f221b427706e2794fa8fa85410b35762a0d44'
  is: empty
  says: the other depositor has no code
  for:
  - notes
- id: exit-pays
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  data: '0xdab70e3c0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  from: '0x24ab4dc49c33ed41f6dd8166fcc52103e7433a11'
  override:
    '0x4e28bb3f33b62499edee844f02953b87098beed9':
      stateDiff: &id001
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7af': '0x00000000000000000000000024ab4dc49c33ed41f6dd8166fcc52103e7433a11'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b0': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b1': '0x0000000000000000000000000000000000000000000000000011c37937e08000'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b2': '0x000000000000000000000000000000000000000000000000000000006afbbe06'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b3': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with a request of its own made just over a day before, a depositor is paid 0.005 ETH without a signature
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: exit-early
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  data: '0xdab70e3c0000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  from: '0x24ab4dc49c33ed41f6dd8166fcc52103e7433a11'
  override:
    '0x4e28bb3f33b62499edee844f02953b87098beed9':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7af': '0x00000000000000000000000024ab4dc49c33ed41f6dd8166fcc52103e7433a11'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b0': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b1': '0x0000000000000000000000000000000000000000000000000011c37937e08000'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b2': '0x000000000000000000000000000000000000000000000000000000006afbbe08'
        '0x6e1540171b6c0c960b71a7020d9f60077f6af931a8bbf590da0223dacf75c7b3': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same request made just under a day before is refused
  for:
  - what
  - evidence-2
  - notes
- id: exit-other
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  data: '0xdab70e3c0000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x4e28bb3f33b62499edee844f02953b87098beed9':
      stateDiff: *id001
  says: another account cannot use that depositor's request
  for:
  - notes
- id: request
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  fn: withdrawRequest(address,uint256)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '5000000000000000'
  is: '0'
  from: '0x24ab4dc49c33ed41f6dd8166fcc52103e7433a11'
  says: a depositor records a request by a direct call
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: delay
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  fn: delay()(uint256)
  is: '86400'
  says: the wait is one day
  for:
  - what
  - evidence-2
  - notes
- id: cap
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  data: '0xe177246e00000000000000000000000000000000000000000000000000000000001274ff'
  is: 0x
  from: '0x71a98512f026a1c2e217e436a6875b7977b0a540'
  says: the operator can set the wait to just under two weeks
  for:
  - what
  - notes
- id: cap-over
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  data: '0xe177246e0000000000000000000000000000000000000000000000000000000000127500'
  reverts: true
  from: '0x71a98512f026a1c2e217e436a6875b7977b0a540'
  says: a wait of two weeks is refused
  for:
  - what
  - notes
- id: total
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  fn: tokensTotal(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '16100000000000000'
  says: 0.0161 ETH is credited to depositors
  for:
  - whose
  - notes
- id: bal-op
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x71a98512f026a1c2e217e436a6875b7977b0a540'
  is: '10000000000000000'
  says: 0.01 ETH of it is the operator account's own
  for:
  - whose
  - notes
- id: bal-u
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x24ab4dc49c33ed41f6dd8166fcc52103e7433a11'
  is: '5000000000000000'
  says: 0.005 ETH belongs to 0x24ab4dc4…
  for:
  - whose
  - notes
- id: bal-v
  call: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x0d8f221b427706e2794fa8fa85410b35762a0d44'
  is: '1100000000000000'
  says: 0.0011 ETH belongs to 0x0d8f221b…
  for:
  - whose
  - notes
- id: no-1271
  bytecode: '0x4e28bb3f33b62499edee844f02953b87098beed9'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - justification
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
- id: "fee-line"
  source: "0x013302040c3bc03b68fbde41d10b93ccf5f561b2"
  file: "Exchange.sol"
  line: 813
  has: "balanceOf[token][feeAccount] = balanceOf[token][feeAccount].add(fee);"
  says: "in the verified twin of this code the signed fee is credited to feeAccount"
  for:
  - what
  - justification
- id: "rate"
  call: "0x4e28bb3f33b62499edee844f02953b87098beed9"
  fn: "feeAccount()(address)"
  is: "0x71a98512f026a1c2e217e436a6875b7977b0a540"
  says: "feeAccount is the operator, which sends the calls"
  for:
  - what
  - justification
---

## What happens

An operator settles trades and quick withdrawals on users' signatures, and the fee each user signs is credited to the operator's own account. The operator loses it if a signature fails, so it can call the user's wallet first, which vouches. Without a signature, a user withdraws after a delay.

## Evidence

- The [last signed trade](https://etherscan.io/tx/0x34e1983cd86c3bd4e54f359eeda08f47ac7e4573164377e1730f654b2196c4c4) passes from the operator account that sent it. It is refused from another account, or with one digit of a user's signature changed.
- [withdrawRequest, then withdrawUser](https://etherscan.io/address/0x4e28bb3f33b62499edee844f02953b87098beed9#code), pay a depositor from its own account after one day, without a signature; both were run as calls at the block.

## Reviewer notes

### Mechanism

The code of 0x013302040c3bc03b68fbde41d10b93ccf5f561b2 (verified, `related`), byte for byte except the address of a linked library (0x1bfe712f here, 0xf38dfbbb there; both 1,386 bytes and the same apart from their own address and metadata) and the metadata hash. So the parent's source describes this contract: trade, withdrawAdmin and transferTokens can be sent only by an account with the matching role and require ecrecover to give each user or order maker. With real code at a user's account the recovery is empty and the call reverts. The operator sends the call and is paid the signed fee, so it loses by a failure and can call the user's wallet first, whose code vouches. The user signs the fee, so it could sign 0. The direct exit: withdrawRequest records a withdrawal for msg.sender and withdrawUser pays it once the delay has passed. ETH leaves by a 2,300-gas transfer that the holder sends itself, so it is not a lock (#3455). Roles at the block: 0x71a98512f026a1c2e217e436a6875b7977b0a540 (the operator, also feeAccount) has trade, withdraw and change delay (the cap checks); the deployer 0xc513038a8fe8f29319def30c0de6d89c0277baba has trade and withdraw. The two other depositors have neither role. Depositors at the block: the operator 0.01 ETH, 0x24ab4dc49c33ed41f6dd8166fcc52103e7433a11 0.005 ETH, 0x0d8f221b427706e2794fa8fa85410b35762a0d44 0.0011 ETH; together they are the whole 0.0161 ETH credited. All three accounts have no code. Use: three signed trades, the last in block 7,113,688 (January 2019); the last deposit is in block 7,841,615. The operator still has its roles, so trading can go on; there is no switch that stops it.

### Checks

- eth_getCode at block 26,438,999: 20,150 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,438,999: no answer
- Sourcify and Routescan for 0x4e28bb3f33b62499edee844f02953b87098beed9: not verified
- value at block 26,438,999: 0.02 ETH + 0 priced tokens = $29
- activity (txs_90d=0, last=None) given by the caller
- Every transaction to the contract was listed from XATU (blocks 7.0M to 26.7M; a lead, not a check).
- The depositor's exit was run with a request put into the withdrawals array (slot 9) by a state override: paid when just over a day old, refused when just under.
- Ruled out: a lock: the exit needs no signature, and its wait has a fixed upper limit.
- Ruled out: an ERC-1271 path; an upgrade.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-23: read for #4744, a follow-up of #4711: a copy of the parent's code with no verified source, so read on its own.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
