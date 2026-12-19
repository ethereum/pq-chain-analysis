---
id: contract-4bacc118-own-signature-only-exit
format: 2
title: Fast withdrawals stop for users whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a user moves its account to real code; its withdrawals then need the hub route and
  allowed relayers.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4bacc118f9cee2f6e9b52aab317f8b5aaf2503f5'
  code: decompiled
  code_url: code/0x1d809cd86228862766c1e9c1f3752bc32b4a0451f17e019e578f15b92e4ec33d.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xebc09c7e19811568165b781cb89411958a33e938'
value:
  usd: 236680
  whose: users
  basis: held
activity:
  txs_90d: 520
impact: liveness
action: Tell users to fast-withdraw before their accounts take real code; afterwards, withdrawals start on the hub
  and come via allowed relayers.
evidence_level: bytecode
checks:
- id: bcuser
  bytecode: '0x4bacc118f9cee2f6e9b52aab317f8b5aaf2503f5'
  has: 33036128a35761266c6126666001600160a01b0394612674943691612230565b8861334a565b929092613382565b50160361284557
  says: the user signature is recovered with ECDSA (failure reverts) and must equal the permit's user, after the
    caller check
  for:
  - evidence-1
  - justification
  - what
- id: bcop
  bytecode: '0x4bacc118f9cee2f6e9b52aab317f8b5aaf2503f5'
  has: 612693906001600160a01b0360085416923691612230565b9161269e838261334a565b9093906126aa81612285565b159384612832575b508315612773575b5050501561271557
  says: the operator key in slot 8 is recovered with ECDSA first; when that does not match, the code jumps to an
    ERC-1271 call
  for:
  - what
- id: bc1271
  bytecode: '0x4bacc118f9cee2f6e9b52aab317f8b5aaf2503f5'
  has: 7f1626ba7e000000000000000000000000000000000000000000000000000000008752602484015260406044840152606483019061244b565b51915afa
  says: the operator branch calls isValidSignature (0x1626ba7e) on the operator address; this is the only ERC-1271
    call in the code
  for:
  - notes
- id: struser
  bytecode: '0x4bacc118f9cee2f6e9b52aab317f8b5aaf2503f5'
  has: 496e76616c69642075736572207369676e6174757265
  says: the revert text 'Invalid user signature' is in the code
  for:
  - evidence-1
- id: typehash
  bytecode: '0x4bacc118f9cee2f6e9b52aab317f8b5aaf2503f5'
  has: 84b8f5ff127b79fd6d2d4258f1ee34377766499e07fe4f44e7ad059444472b20
  says: the EIP-712 type hash of FastWithdrawalPermit(uint256 nonce,uint32 spokeChainId,address token,uint256 amount,address
    user,address caller)
  for:
  - notes
- id: callb
  call: '0x4bacc118f9cee2f6e9b52aab317f8b5aaf2503f5'
  data: '0xcc090b380000000000000000000000000000000000000000000000001234567890abcdef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000a83acbe5e71d90de7fda1543e55d81b9bd0c617200000000000000000000000006f4e6e923586c3f30ebfc7f0af33d0638d27cb300000000000000000000000006f4e6e923586c3f30ebfc7f0af33d0638d27cb3000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000418dc73032bcebdd8e1085dd66fe880981ae1c1e00f5270bf7fe542eb6a85bbcd9729025a893ead26118a01621ea2e55712b88a48521a867baaa43954a81b793f81b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416b7d16f6185a40e5b408ad3706647f7bfd9b97aaf67a6762cd75b86e106b76f126d4c365f0a73d327b2121b21cc2819099c39b1a9e9853ccf6a78adb7b0989231c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x06f4e6e923586c3f30ebfc7f0af33d0638d27cb3'
  reverts_with: Invalid user signature
  says: a permit for user 0xa83acbe5e71d90de7fda1543e55d81b9bd0c6172 signed by another key reverts at the user check
  for:
  - action
  - evidence-1
  - what
- id: calla
  call: '0x4bacc118f9cee2f6e9b52aab317f8b5aaf2503f5'
  data: '0xcc090b380000000000000000000000000000000000000000000000001234567890abcdef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000006f4e6e923586c3f30ebfc7f0af33d0638d27cb300000000000000000000000006f4e6e923586c3f30ebfc7f0af33d0638d27cb3000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000041a40a0721042a8376a598c535d82b5961d837d14cd89a8455f74bcc3c52da2efe309efb6424ccd1090cd62586e5bf70b96b6d2e27662bd42548a596f0b51af48e1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416b7d16f6185a40e5b408ad3706647f7bfd9b97aaf67a6762cd75b86e106b76f126d4c365f0a73d327b2121b21cc2819099c39b1a9e9853ccf6a78adb7b0989231c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x06f4e6e923586c3f30ebfc7f0af33d0638d27cb3'
  reverts_with: Invalid operator signature
  says: a permit signed with ECDSA by the user it names passes the user check and stops only at the operator check
  for:
  - what
- id: callc
  call: '0x4bacc118f9cee2f6e9b52aab317f8b5aaf2503f5'
  data: '0xcc090b380000000000000000000000000000000000000000000000001234567890abcdef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000006f4e6e923586c3f30ebfc7f0af33d0638d27cb300000000000000000000000006f4e6e923586c3f30ebfc7f0af33d0638d27cb3000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000041a40a0721042a8376a598c535d82b5961d837d14cd89a8455f74bcc3c52da2efe309efb6424ccd1090cd62586e5bf70b96b6d2e27662bd42548a596f0b51af48e1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416b7d16f6185a40e5b408ad3706647f7bfd9b97aaf67a6762cd75b86e106b76f126d4c365f0a73d327b2121b21cc2819099c39b1a9e9853ccf6a78adb7b0989231c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: Permit caller mismatch
  says: only the caller named in the permit can send it
  for:
  - what
- id: callh
  call: '0x4bacc118f9cee2f6e9b52aab317f8b5aaf2503f5'
  data: '0x56d5d4750000000000000000000000000000000000000000000000000000000000414950000000000000000000000000419bbe63956778d68d45a78d4aadd4c09e4bdc58000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000a83d18aa3f32270762147e0e0f2cc3396a8f157a000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000e9d0acc5c73c55ce3572718e06ebff15e0dc8a03000000000000000000000000000000000000000000000000238b445c612c186e0000000000000000000000000000000000000000000000000000000000099999'
  from: '0xaac1b69381970f95df5cc932e907fa0cd448e330'
  is: 0x
  says: handle, called by the mailbox with a new hub message from domain 4278608, pays a withdrawal without any
    signature
  for:
  - action
  - what
- id: stor5
  storage: '0x4bacc118f9cee2f6e9b52aab317f8b5aaf2503f5'
  slot: 5
  is: '0x000000000000000000000000aac1b69381970f95df5cc932e907fa0cd448e330'
  says: the mailbox that may call handle
  for:
  - evidence-3
  - what
- id: stor3
  storage: '0x4bacc118f9cee2f6e9b52aab317f8b5aaf2503f5'
  slot: 3
  is: '0x100'
  says: the contract is active and not shut down at the block
  for:
  - notes
- id: txfast
  tx: '0x2a1d5a6374689ce773ddbd73aaea9e6a7f0266f01369fbcafd3d6bfee1cfc4eb'
  to: '0x06f4e6e923586c3f30ebfc7f0af33d0638d27cb3'
  ok: true
  says: a fast withdrawal sent through 0x06f4e6e923586c3f30ebfc7f0af33d0638d27cb3 succeeded
  for:
  - evidence-2
- id: logfast
  logs: '0x4bacc118f9cee2f6e9b52aab317f8b5aaf2503f5'
  topic: '0x6f9cbac839b826cc524f53d10416c053fce34ec15fd1001720e777cc49720e76'
  from: 26414878
  to: 26414878
  has: 06f4e6e923586c3f30ebfc7f0af33d0638d27cb3
  says: this contract paid out to 0x06f4e6e923586c3f30ebfc7f0af33d0638d27cb3 in that block
  for:
  - evidence-2
- id: txstd
  tx: '0x236caab50ef9c856659b96515f2ceb6c7d5f00387d7e099a310d378eb24b7903'
  to: '0xaac1b69381970f95df5cc932e907fa0cd448e330'
  ok: true
  says: a standard withdrawal delivered through the mailbox succeeded
  for:
  - evidence-3
- id: logstd
  logs: '0x4bacc118f9cee2f6e9b52aab317f8b5aaf2503f5'
  topic: '0x6f9cbac839b826cc524f53d10416c053fce34ec15fd1001720e777cc49720e76'
  from: 26429048
  to: 26429048
  has: e9d0acc5c73c55ce3572718e06ebff15e0dc8a03
  says: this contract paid out to 0xe9d0acc5c73c55ce3572718e06ebff15e0dc8a03 in that block
  for:
  - evidence-3
- id: logdep
  logs: '0x4bacc118f9cee2f6e9b52aab317f8b5aaf2503f5'
  topic: '0x01527be533d184d44e3111afa7800fa60ced6e1b44bd025f8b457deb8ce0ce35'
  from: 26429043
  to: 26429043
  has: 8b3f9f47c1bf56e3e0fd1fa4d6acbf6a51b3f4cd
  says: an outside account, 0x8b3f9f47c1bf56e3e0fd1fa4d6acbf6a51b3f4cd, deposited here
  for:
  - whose
- id: rep8151
  replay: '0x2a1d5a6374689ce773ddbd73aaea9e6a7f0266f01369fbcafd3d6bfee1cfc4eb'
  run: eip8151
  ok: true
  says: the real fast withdrawal still succeeds under EIP-8151 with nobody migrating
  for:
  - justification
- id: usercode
  code: '0xa83acbe5e71d90de7fda1543e55d81b9bd0c6172'
  is: empty
  says: the user of the real fast withdrawals has no code at the block
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4bacc118f9cee2f6e9b52aab317f8b5aaf2503f5'
  is: '52051265669029091683'
  says: the contract holds 52.05 ETH
  for:
  - whose
- id: handleuser
  call: '0x4bacc118f9cee2f6e9b52aab317f8b5aaf2503f5'
  data: '0x56d5d4750000000000000000000000000000000000000000000000000000000000414950000000000000000000000000419bbe63956778d68d45a78d4aadd4c09e4bdc58000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000a83d18aa3f32270762147e0e0f2cc3396a8f157a000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000e9d0acc5c73c55ce3572718e06ebff15e0dc8a03000000000000000000000000000000000000000000000000238b445c612c186e0000000000000000000000000000000000000000000000000000000000099999'
  from: '0xa83acbe5e71d90de7fda1543e55d81b9bd0c6172'
  reverts_with: '0xdb4efe9b'
  says: handle called by the user itself, not the mailbox, is refused
  for:
  - action
  - justification
  - what
- id: mbuser
  call: '0xaac1b69381970f95df5cc932e907fa0cd448e330'
  data: '0x928bc4b2000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001f80000000000000000000000000000000000000000000000000000000000414950000000000000000000000000419bbe63956778d68d45a78d4aadd4c09e4bdc5800000000000000000000000000000000000000000000000000000000000000010000000000000000000000004bacc118f9cee2f6e9b52aab317f8b5aaf2503f500000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000a83d18aa3f32270762147e0e0f2cc3396a8f157a000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000e9d0acc5c73c55ce3572718e06ebff15e0dc8a03000000000000000000000000000000000000000000000000238b445c612c186e0000000000000000000000000000000000000000000000000000000000000229'
  from: '0xa83acbe5e71d90de7fda1543e55d81b9bd0c6172'
  reverts_with: '0xb9d2cf81'
  says: the mailbox refuses to deliver a message for a caller off its relayer list, here the user
  for:
  - action
  - justification
  - what
- id: mbrelay
  call: '0xaac1b69381970f95df5cc932e907fa0cd448e330'
  data: '0x928bc4b2000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001f80000000000000000000000000000000000000000000000000000000000414950000000000000000000000000419bbe63956778d68d45a78d4aadd4c09e4bdc5800000000000000000000000000000000000000000000000000000000000000010000000000000000000000004bacc118f9cee2f6e9b52aab317f8b5aaf2503f500000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000a83d18aa3f32270762147e0e0f2cc3396a8f157a000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000e9d0acc5c73c55ce3572718e06ebff15e0dc8a03000000000000000000000000000000000000000000000000238b445c612c186e0000000000000000000000000000000000000000000000000000000000000229'
  from: '0xf4515cf698e6ebba7af48158ad6ed1e320412e55'
  reverts_with: '0x4d053e94'
  says: the relayer that sent the standard withdrawal passes that gate; the used message then fails another check
  for:
  - action
  - justification
- id: txstdfrom
  nonce: '0xf4515cf698e6ebba7af48158ad6ed1e320412e55'
  min: 1
  says: that relayer has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4bacc118-ssl-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''other payouts come only via handle'' is literally false. The owner''s withdrawDust
    (0xb3508011) pays the accumulated dust to any address; it succeeds from the owner at the block and reverts for
    anyone else. Write ''other withdrawals of users'' balances come only via handle, which only the mailbox calls''.;
    pattern (for the reader, not blocking by itself): PQ-16''s header line ''if the account moves to real code first,
    they stay locked'' does not fit here, because handle still pays a migrated us (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified bridge payout contract (bytecode; candidate). Moved signed-shortcut-lost (PQ-19) -> own-signature-only-exit,
    INFORMATIONAL PQ-16, liveness: a fast withdrawal checks the permit''s named caller, then the named user''s ECDSA
    signature (no ERC-1271), then the operator; the user has no direct call for the same act, and the signature
    is compared with the user named in the permit (step 3; as Meebits in #128). A user with real code keeps standard
    withdrawals via handle, which only the mailbox calls, relayed from the hub by allowlisted relayers (checked).
    Holds 52.05 ETH of users. First refuter objected to PQ-19 and the hub-route wording; the author redid; the same
    refuter then objected only to ''other payouts come only via handle'' (owner''s withdrawDust); the reader reworded
    to the user''s other withdrawals and resubmitted ACCEPTED.'
related: []
---

## What happens

A fast withdrawal pays out only if the caller its permit names sends it, the named user signs with ECDSA (no ERC-1271 path) and the operator approves. A user with real code loses this (an EIP-7702 delegation keeps it); its other withdrawals come only via handle, which only the mailbox calls.

## Evidence

- [Code](https://etherscan.io/address/0x4bacc118f9cee2f6e9b52aab317f8b5aaf2503f5#code): a permit whose user signature recovers to another address reverts with "Invalid user signature".
- [A fast withdrawal](https://etherscan.io/tx/0x2a1d5a6374689ce773ddbd73aaea9e6a7f0266f01369fbcafd3d6bfee1cfc4eb) through 0x06f4e6e923586c3f30ebfc7f0af33d0638d27cb3 paid out at block 26,414,878.
- [A standard withdrawal](https://etherscan.io/tx/0x236caab50ef9c856659b96515f2ceb6c7d5f00387d7e099a310d378eb24b7903) came in through the mailbox 0xaac1b69381970f95df5cc932e907fa0cd448e330.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Fast withdrawals (0xcc090b38, 0x0704f0b5) run while the contract is active and for one day after an owner shutdown. Both hash an EIP-712 FastWithdrawalPermit (nonce, spokeChainId, token, amount, user, caller; domain chain id 4278608, verifying contract in slot 7) and run one routine: per-user nonce bitmap, spokeChainId must be this chain, caller must be msg.sender, the first signature is recovered with ECDSA.recover (a zero result reverts) and must equal the user; the second is checked against the operator in slot 8 with ECDSA, then isValidSignature on the operator. The payout lowers the token's pooled balance and transfers out. Under EIP-8151 a user with real code fails the user check; an operator with real code still answers through ERC-1271. Standard withdrawals arrive from the hub: handle (0x56d5d475) needs the mailbox in slot 5 as caller, origin 4278608 and an allowed sender, rejects a used body, and pays with no signature check (simulated with a new body); called by the user it reverts 0xdb4efe9b, and the mailbox's process reverts 0xb9d2cf81 for callers off its relayer list.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signed-shortcut-lost (the row's old issue): the user has no direct call here for the same act; handle refuses it and the mailbox refuses non-relayers (checks handleuser, mbuser). The signature is compared with the user named in the permit, so this is own-signature-only-exit; the hub route stays as another way out.
- Ruled out: an ERC-1271 path for the user: the user branch only recovers and compares (check bcuser); the one isValidSignature call is in the operator branch.
- Ruled out: the operator as the affected signer: it is asked through ERC-1271 when ECDSA fails, so the filed card 4bacc118-rotate-signer-before-migrating (LOW, operator must rotate) does not hold; that row is proposed not-affected.
- Ruled out: a break with nobody migrating: the real fast withdrawal succeeds under EIP-8151 (check rep8151); the eip8151_signer_code run put code at the operator and fails by construction (no ERC-1271 answer), so it is not cited.
- Ruled out: deposits by permit (old lead): those signatures are checked by 0x000000000022d473030f116ddee9f6b43ac78ba3, not here; deposit(address,uint256) needs none.
- Ruled out: a closed path: active, not shut down (check stor3); fast withdrawals ran in the study window.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
