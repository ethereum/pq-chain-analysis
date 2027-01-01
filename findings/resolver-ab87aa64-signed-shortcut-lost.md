---
id: resolver-ab87aa64-signed-shortcut-lost
format: 2
title: EvaUSD signed transfers and withdrawals stop for holders with real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; a moderator sends, and the plain paths pay 0 commission."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  name: Resolver
  code: bytecode
  code_url: https://etherscan.io/address/0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2#code
  proxy_of: '0x73de29d06ca8b4acfd89dda7011399ff317f0ff6'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Upgrade the token to ask holders with real code through ERC-1271, before their signed transfers and withdrawals
  stop.
evidence_level: bytecode
checks:
- id: proto
  call: '0x72c27736aec97394fb499ed069772f53c5ef47b4'
  fn: getPrototype()(address)
  is: '0x73de29d06ca8b4acfd89dda7011399ff317f0ff6'
  says: the token runs the code its router names at the block
  for:
  - proxy_of
- id: resolver
  source: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  file: Resolver.sol
  lines:
  - 11
  - 16
  has: RouterInterface(PLACEHOLDER).getPrototype();
  says: the address asks the router for its code on every call and runs it by delegatecall
  for:
  - action
  - proxy_of
  - upgradeable
- id: name
  call: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  fn: name()(string)
  is: EvaCurrency USD
  says: the token's name
  for:
  - what
- id: open
  call: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: list
  call: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  fn: moderList()(address)
  is: '0x21e6493ad31a788d79fe0836b336d86862bfe191'
  says: the list of moderators the token asks
  for:
  - notes
- id: moder
  call: '0x21e6493ad31a788d79fe0836b336d86862bfe191'
  fn: onList(address)(bool)
  args:
  - '0xfa4b1109bf1d4aa9c4ea7d9bafd99fcee257ec4f'
  is: true
  says: this account is on the moderator list at the block
  for:
  - what
  - justification

- id: setmod
  source: '0x21e6493ad31a788d79fe0836b336d86862bfe191'
  file: AddressList.sol
  line: 127
  has: function changeList(address _to, bool _onList) public onlyContractOwner
  says: the list's owner adds and removes moderators
  for:
  - notes
- id: supply
  call: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  fn: totalSupply()(uint256)
  is: 660534
  says: EvaUSD tokens exist at the block (two decimals)
  for:
  - whose
- id: holder
  call: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6d1db106d95e615319fd82af396299ebf4205afa'
  is: 40496
  says: this holder, whose signature moderators submitted before, still has a balance
  for:
  - whose
- id: w-ok
  call: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  data: '0xdb78f5ef00000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006553f100000000000000000000000000000000000000000000000000000000000000001bfe774a526ab70fa3d16427ecc4afe080556011acae58a76f11aa3a99b71bec704f85706624dda2686ff7864a28bd1d9e8641ee76ed0f11c1792e972f9977a06d000000000000000000000000000000000000000000000000000000000000000650617950616c0000000000000000000000000000000000000000000000000000'
  from: '0xfa4b1109bf1d4aa9c4ea7d9bafd99fcee257ec4f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2':
      stateDiff:
        '0xc9de427f1ea2df672adf99c9aaf108f155495e0fcfc3d54b38dfe270d8e9df17': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: 'simulated: a moderator submits a withdrawal signed by a test account given 10 tokens in the simulation,
    and it succeeds'
  for:
  - what
  - justification

- id: w-debit
  call: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  data: '0xdb78f5ef00000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006553f100000000000000000000000000000000000000000000000000000000000000001bfe774a526ab70fa3d16427ecc4afe080556011acae58a76f11aa3a99b71bec704f85706624dda2686ff7864a28bd1d9e8641ee76ed0f11c1792e972f9977a06d000000000000000000000000000000000000000000000000000000000000000650617950616c0000000000000000000000000000000000000000000000000000'
  from: '0xfa4b1109bf1d4aa9c4ea7d9bafd99fcee257ec4f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'simulated: the same call without that balance fails, so the recovered signer is the account debited'
  for:
  - what
  - whose
- id: w-empty
  call: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  data: '0xdb78f5ef00000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006553f1000000000000000000000000000000000000000000000000000000000000000001fe774a526ab70fa3d16427ecc4afe080556011acae58a76f11aa3a99b71bec704f85706624dda2686ff7864a28bd1d9e8641ee76ed0f11c1792e972f9977a06d000000000000000000000000000000000000000000000000000000000000000650617950616c0000000000000000000000000000000000000000000000000000'
  from: '0xfa4b1109bf1d4aa9c4ea7d9bafd99fcee257ec4f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2':
      stateDiff:
        '0xc9de427f1ea2df672adf99c9aaf108f155495e0fcfc3d54b38dfe270d8e9df17': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: 'simulated: the same call with a signature that recovers nobody returns false, as it does when the recovery
    is empty'
  for:
  - justification
  - what
- id: w-self
  call: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  data: '0xdb78f5ef00000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006553f100000000000000000000000000000000000000000000000000000000000000001bfe774a526ab70fa3d16427ecc4afe080556011acae58a76f11aa3a99b71bec704f85706624dda2686ff7864a28bd1d9e8641ee76ed0f11c1792e972f9977a06d000000000000000000000000000000000000000000000000000000000000000650617950616c0000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: Called not by moder
  override:
    '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2':
      stateDiff:
        '0xc9de427f1ea2df672adf99c9aaf108f155495e0fcfc3d54b38dfe270d8e9df17': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: 'simulated: the signer sends the same signed withdrawal itself and is refused'
  for:
  - what
  - evidence-3
  - justification
  - what
- id: t-ok
  call: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  data: '0xa5d02e7a0000000000000000000000003fb6a98ed885a170822f2937ab4fde3afbb4354b00000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000006553f100000000000000000000000000000000000000000000000000000000000000001c47012b83ad39242ba71a77430bf9ac4bf225528d23d47fd35523caacf831e967065d4295566b9d0d062b495cdbd51849ec4408940121f245beb706e35b761ca1'
  from: '0xfa4b1109bf1d4aa9c4ea7d9bafd99fcee257ec4f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2':
      stateDiff:
        '0xc9de427f1ea2df672adf99c9aaf108f155495e0fcfc3d54b38dfe270d8e9df17': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: 'simulated: a moderator submits a transfer signed by the test account, and it succeeds'
  for:
  - what
  - justification

- id: t-empty
  call: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  data: '0xa5d02e7a0000000000000000000000003fb6a98ed885a170822f2937ab4fde3afbb4354b00000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000006553f100000000000000000000000000000000000000000000000000000000000000000147012b83ad39242ba71a77430bf9ac4bf225528d23d47fd35523caacf831e967065d4295566b9d0d062b495cdbd51849ec4408940121f245beb706e35b761ca1'
  from: '0xfa4b1109bf1d4aa9c4ea7d9bafd99fcee257ec4f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2':
      stateDiff:
        '0xc9de427f1ea2df672adf99c9aaf108f155495e0fcfc3d54b38dfe270d8e9df17': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: 'simulated: the same transfer with a signature that recovers nobody returns false'
  for:
  - what
- id: t-self
  call: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  data: '0xa5d02e7a0000000000000000000000003fb6a98ed885a170822f2937ab4fde3afbb4354b00000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000006553f100000000000000000000000000000000000000000000000000000000000000001c47012b83ad39242ba71a77430bf9ac4bf225528d23d47fd35523caacf831e967065d4295566b9d0d062b495cdbd51849ec4408940121f245beb706e35b761ca1'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: Called not by moder
  override:
    '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2':
      stateDiff:
        '0xc9de427f1ea2df672adf99c9aaf108f155495e0fcfc3d54b38dfe270d8e9df17': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: 'simulated: the signer sends the same signed transfer itself and is refused'
  for:
  - what
  - evidence-3
  - justification
  - what
- id: transfer
  call: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x3fb6a98ed885a170822f2937ab4fde3afbb4354b'
  - 100
  from: '0x6d1db106d95e615319fd82af396299ebf4205afa'
  is: true
  says: 'simulated: a real holder transfers tokens by a direct call'
  for:
  - justification
  - what
- id: burn
  call: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  fn: burn(uint256)(bool)
  args:
  - 100
  from: '0x6d1db106d95e615319fd82af396299ebf4205afa'
  is: true
  says: 'simulated: a real holder burns tokens by a direct call'
  for:
  - what
- id: t2-ok
  call: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  data: '0x3165b26e0000000000000000000000003fb6a98ed885a170822f2937ab4fde3afbb4354b00000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000000006553f100000000000000000000000000000000000000000000000000000000000000001bd02550b1aa6c99a59bbe5e486e44b997be6c64d99d397f50cdc4cc4e55486fba334e60bc333fd8b59d9cdb6c1ee933f7fd6d5a34c5fe526d6040e65b5ba265eb'
  from: '0xfa4b1109bf1d4aa9c4ea7d9bafd99fcee257ec4f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2':
      stateDiff:
        '0xc9de427f1ea2df672adf99c9aaf108f155495e0fcfc3d54b38dfe270d8e9df17': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: 'simulated: a moderator submits a transfer signed by the test account through the variant without a stated
    fee, and it succeeds'
  for:
  - notes
- id: w2-ok
  call: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  data: '0x3261eed800000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000006553f100000000000000000000000000000000000000000000000000000000000000001c69b022acfb36bed373b0f1730457c64991c04dc601f1c3b6da80ce6a7ee55ef7478a539566fe64f2a80c248417d9fc671ee7072389ed4041b01e0311f9c1e990'
  from: '0xfa4b1109bf1d4aa9c4ea7d9bafd99fcee257ec4f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2':
      stateDiff:
        '0xc9de427f1ea2df672adf99c9aaf108f155495e0fcfc3d54b38dfe270d8e9df17': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: 'simulated: a moderator submits a withdrawal signed by the test account through the variant with a stated
    fee, and it succeeds'
  for:
  - notes
- id: zero
  call: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: the zero address, which an empty recovery names, holds no tokens
  for:
  - notes
- id: no1271
  bytecode: '0x73de29d06ca8b4acfd89dda7011399ff317f0ff6'
  has: '0x1626ba7e'
  absent: true
  says: the token's code never asks an account through ERC-1271
  for:
  - action
  - what
- id: wtx
  tx: '0xd96b83112892813648eb2694259465104947d70abad86e8d1fe3f3b1acf15208'
  to: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  ok: true
  says: a moderator submitted a holder's signed withdrawal, and it succeeded
  for:
  - evidence-1
- id: ttx
  tx: '0xdc129b78776d9b5d1a7d9f46f393d91143ec020d12d6b3da2bfec442c6210ff9'
  to: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  ok: true
  says: a moderator submitted a holder's signed transfer, and it succeeded
  for:
  - evidence-2
- id: upgrade
  call: '0x72c27736aec97394fb499ed069772f53c5ef47b4'
  fn: updateVersion(address)(bool)
  args:
  - '0x73de29d06ca8b4acfd89dda7011399ff317f0ff6'
  from: '0x0f363c50e63bf8b420073feaf644cae5ef7c7802'
  is: true
  says: 'simulated: this account can set the router''s code address at the block'
  for:
  - action
  - upgradeable
- id: staker
  call: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  fn: staker()(address)
  is: '0xd5bf22930749b22b601df600104293a597060505'
  says: the staker who receives commissions is 0xd5bf..., not the moderator 0xfa4b
  for:
  - justification
- id: fees
  call: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  fn: commissionList()(address)
  is: '0xbf23004c2ff9fc22da30cb79d76a39ed7a430c23'
  says: the commission list the signed paths ask
  for:
  - justification

- id: fee-t
  call: '0xbf23004c2ff9fc22da30cb79d76a39ed7a430c23'
  fn: calcTransfer(uint256)(uint256)
  args:
  - '100000'
  is: 0
  says: calcTransfer charges 0 at the block
  for:
  - justification

- id: fee-w-paypal
  call: '0xbf23004c2ff9fc22da30cb79d76a39ed7a430c23'
  fn: calcWithdraw(string,uint256)(uint256)
  args:
  - 'PayPal'
  - '100000'
  is: 0
  says: calcWithdraw charges 0 on PayPal at the block
  for:
  - justification

- id: fee-w-usd
  call: '0xbf23004c2ff9fc22da30cb79d76a39ed7a430c23'
  fn: calcWithdraw(string,uint256)(uint256)
  args:
  - 'Payeer_USD_USD'
  - '100000'
  is: 0
  says: calcWithdraw charges 0 on Payeer_USD_USD at the block
  for:
  - justification

- id: fee-w-eur
  call: '0xbf23004c2ff9fc22da30cb79d76a39ed7a430c23'
  fn: calcWithdraw(string,uint256)(uint256)
  args:
  - 'Payeer_EUR_EUR'
  - '100000'
  is: 0
  says: calcWithdraw charges 0 on Payeer_EUR_EUR at the block
  for:
  - justification

- id: fee-log-w
  logs: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 9898554
  to: 9898554
  topics:
  - '0x0000000000000000000000006d1db106d95e615319fd82af396299ebf4205afa'
  - '0x000000000000000000000000d5bf22930749b22b601df600104293a597060505'
  has: '000000000000000000000000000000000000000000000000000000000000000a'
  says: the cited withdrawal paid 0.10 EvaUSD to staker
  for:
  - what
  - justification

- id: fee-log-t
  logs: '0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 10298805
  to: 10298805
  topics:
  - '0x0000000000000000000000006d1db106d95e615319fd82af396299ebf4205afa'
  - '0x000000000000000000000000d5bf22930749b22b601df600104293a597060505'
  has: '0000000000000000000000000000000000000000000000000000000000000007'
  says: the cited transfer paid 0.07 EvaUSD to staker
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ab87aa64, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-204, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: EvaUSD, a token that delegate-calls unverified code: holders sign transfers and withdrawals, only
    listed moderators can send the calls that recover the signature, and a holder whose account takes real code
    loses them. Moved from PQ-16 to PQ-19: at the block a holder''s direct transfer and burn both succeed, so nothing
    is locked. INFORMATIONAL, liveness, unfixed: no-vouch (15:00 interim); the census said third-party. Unverified
    code, so it stays a candidate on bytecode evidence. The refuter agreed; the reader took out the one question,
    about an off-chain payout no check can read, and says in the notes that it is not known.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. EvaUSD, a token that delegate-calls unverified code: holders sign transfers and withdrawals, only listed moderators can send the calls that recover the"
  claims: "b3168cd8f5058b2eb607a5b0d34592fac2937c0a07947403d3f9405f505e2e19"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; a moderator sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "7f86ed183998be2fbf534c7d23ea619ee121b0798e3ffb748eb5ab5ecb7c7e00"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; a moderator sends, and the plain paths pay 0 commission.; checks re-ran on the node at the block"
  claims: "e6c981f0eea36f4e8f2bad92f3d207a7db6c4a215c51db3cfca4f38e752777b4"
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 33 checks re-ran ok: a holder's signed call fails once the recovery is empty, only a listed moderator can send it, and the plain paths cost him nothing."
  claims: "453ff4737d7215d571067dae5645fab465be1fbe3276d60ae8f62910657b5cb6"
related: []
---

## What happens

EvaUSD is open. Moderators submit holders' signed transfers and withdrawals, and the token debits the recovered address. If a holder's account takes real code, those calls fail. A moderator sends them, so the holder's account can't vouch. Direct transfers and burns still work.

## Evidence

- A moderator submitted a holder's [signed withdrawal](https://etherscan.io/tx/0xd96b83112892813648eb2694259465104947d70abad86e8d1fe3f3b1acf15208).
- A moderator submitted a holder's [signed transfer](https://etherscan.io/tx/0xdc129b78776d9b5d1a7d9f46f393d91143ec020d12d6b3da2bfec442c6210ff9).
- The [token](https://etherscan.io/address/0xab87aa641c0fddb24907f6d5e2e02b8dbd844dd2) refuses a signed withdrawal or transfer that its signer sends.

## Reviewer notes

### Mechanism

The address asks a router for its code and runs it by delegatecall. In that unverified code, transferOnBehalf, transferOnBehalfWithFee, withdrawOnBehalf and withdrawOnBehalfWithFee first require the caller on the moderator list, then that the token is not paused. They call ecrecover with all remaining gas over a hash of the amounts, the nonce and the token address, compare the nonce with the recovered address's last one, and debit the recovered address. A transfer credits the recipient; a withdrawal burns the amount; the fee goes to the staker address. The holder is not named in the call, so an empty recovery makes the zero address the payer, whose balance is zero, and the call returns false without moving anything. The moderators are ordinary senders and the holder cannot send the call, so the holder's own code does not run before the check. Whether the operator pays out for tokens burned by a direct call is decided off chain and is not known, so the direct burn is not called a replacement for a signed withdrawal. The plain transferOnBehalf and withdrawOnBehalf take their fee from commissionList 0xbf23...: calcTransfer returns 0 at the block and calcWithdraw returns 0 on PayPal, Payeer_USD_USD and Payeer_EUR_EUR (checks fees, fee-t, fee-w-paypal, fee-w-usd, fee-w-eur). transferOnBehalfWithFee and withdrawOnBehalfWithFee take the fee the moderator states; the cited transactions paid 7 and 10 units to staker 0xd5bf (checks fee-log-t, fee-log-w). On the plain paths the moderator earns nothing, so no-vouch stays under the owner's sender ruling.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The older issue, that a signature is the only way out: a direct transfer and a direct burn succeed for a real holder, so tokens are not locked and the withdrawal's burn is open directly.
- Ruled out: An ERC-1271 path: its selector is absent from the running code.
- Ruled out: A holder that sends the signed call itself: refused unless the holder is on the moderator list, which the list's owner controls.
- Ruled out: A fixed gas amount for the recovery: the code passes all remaining gas.
- Ruled out: A closed path: the token is not paused and a moderator is listed at the block; the two transactions cited are from 2020.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
- 2026-12-24: lead ruling on #4967: the plain transferOnBehalf and withdrawOnBehalf pay 0 commission via the commission list; the WithFee variants pay staker; stays no-vouch for the plain paths.
- 2026-12-31: What happens says in plain words why a holder's account can't vouch; the commissions stay in the notes (#209).
