---
id: redenvelope-9c5f0aeb-withdraw-needs-no-code
format: 2
title: Envelope owners whose accounts take code cannot reclaim expired envelopes
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an owner's account takes code; then sendBack refuses it and the envelope balance stays locked.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x9c5f0aeb6c2a5e987cda4334106e3cd5e391d84e"
  name: "RedEnvelope"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9c5f0aeb6c2a5e987cda4334106e3cd5e391d84e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x768f2ebd51176ad3783602dc86cca7c8355cdf94"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell envelope owners to call sendBack before their accounts take code.
evidence_level: onchain
checks:
- id: gate-extcodesize
  source: "0x9c5f0aeb6c2a5e987cda4334106e3cd5e391d84e"
  file: "RedEnvelope.sol"
  line: 224
  has: "assembly {_codeLength := extcodesize(_addr)}"
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x9c5f0aeb6c2a5e987cda4334106e3cd5e391d84e"
  file: "RedEnvelope.sol"
  line: 225
  has: "require(_codeLength == 0, \"sorry humans only\");"
  says: "isHuman refuses a caller that has code"
  for:
  - what
  - evidence-1
  - justification
- id: sendback-gated
  source: "0x9c5f0aeb6c2a5e987cda4334106e3cd5e391d84e"
  file: "RedEnvelope.sol"
  line: 365
  has: "function sendBack(bytes32 hash) public isHuman(){"
  says: "sendBack carries isHuman"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: sendback-expired
  source: "0x9c5f0aeb6c2a5e987cda4334106e3cd5e391d84e"
  file: "RedEnvelope.sol"
  lines:
  - 367
  - 368
  has: "require(info.fill < info.amount);"
  says: "sendBack requires an expired unfilled envelope"
  for:
  - what
  - evidence-3
  - notes
- id: sendback-owner
  source: "0x9c5f0aeb6c2a5e987cda4334106e3cd5e391d84e"
  file: "RedEnvelope.sol"
  line: 369
  has: "require(info.owner == msg.sender);"
  says: "sendBack pays only the envelope owner"
  for:
  - evidence-3
  - notes
- id: sendback-payout
  source: "0x9c5f0aeb6c2a5e987cda4334106e3cd5e391d84e"
  file: "RedEnvelope.sol"
  lines:
  - 371
  - 379
  has: "SpecialERC20(info.token).transfer(msg.sender, back);"
  says: "sendBack transfers the remaining envelope balance to the owner"
  for:
  - what
  - whose
  - evidence-1
  - notes
- id: envelope-info
  call: "0x9c5f0aeb6c2a5e987cda4334106e3cd5e391d84e"
  fn: "getInfo(bytes32)(address,address,uint256,uint256,address[],bool,bool,uint256,uint256,string,uint256)"
  args:
  - "0x5c5b571b81d947a63eabb8303985bc5f96e2ec0e3212b3b1ef12843b79f529a7"
  is:
  - "0x8d6df35bd383033ad6e4a050f8eabf3677b540f6"
  - "0xf13b597cbed8d0aa8c624f8ceacf644134430e50"
  - 2000000000000000000
  - 3
  - ["0xf13b597cbed8d0aa8c624f8ceacf644134430e50", "0xd641bfeebb7753c1be64131b927a2eb461575adb"]
  - true
  - true
  - 1551440450
  - 1547122299
  - "恭喜发财"
  - 1125733333333333304
  says: "the envelope is expired, unfilled, owned by 0xf13b597c, and has 0.874266666666666696 GCT left"
  for:
  - evidence-3
  - notes
- id: gct-balance
  call: "0x8d6df35bd383033ad6e4a050f8eabf3677b540f6"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x9c5f0aeb6c2a5e987cda4334106e3cd5e391d84e"
  is: 73270267600000000000040
  says: "the contract holds 73,270.2676 GCT"
  for:
  - evidence-3
  - notes
- id: weth-balance
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x9c5f0aeb6c2a5e987cda4334106e3cd5e391d84e"
  is: 100000000000
  says: "the contract's priced WETH balance is dust"
  for:
  - notes
- id: owner-code
  code: "0xf13b597cbed8d0aa8c624f8ceacf644134430e50"
  is: "empty"
  says: "the envelope owner's account has no code today"
  for:
  - evidence-2
- id: owner-nonce
  nonce: "0xf13b597cbed8d0aa8c624f8ceacf644134430e50"
  is: 137
  says: "the owner's key has sent transactions"
  for:
  - notes
- id: sendback-ok
  call: "0x9c5f0aeb6c2a5e987cda4334106e3cd5e391d84e"
  data: "0x800557085c5b571b81d947a63eabb8303985bc5f96e2ec0e3212b3b1ef12843b79f529a7"
  from: "0xf13b597cbed8d0aa8c624f8ceacf644134430e50"
  is: "0x"
  says: "sendBack for the expired envelope from its owner succeeds"
  for:
  - evidence-2
  - justification
- id: sendback-safe-code
  call: "0x9c5f0aeb6c2a5e987cda4334106e3cd5e391d84e"
  data: "0x800557085c5b571b81d947a63eabb8303985bc5f96e2ec0e3212b3b1ef12843b79f529a7"
  from: "0xf13b597cbed8d0aa8c624f8ceacf644134430e50"
  override:
    '0xf13b597cbed8d0aa8c624f8ceacf644134430e50':
      code: '0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032'
  reverts_with: "sorry humans only"
  says: "sendBack reverts when the owner's account carries a Safe's code"
  for:
  - evidence-2
  - justification
  - what
- id: sendback-7702-code
  call: "0x9c5f0aeb6c2a5e987cda4334106e3cd5e391d84e"
  data: "0x800557085c5b571b81d947a63eabb8303985bc5f96e2ec0e3212b3b1ef12843b79f529a7"
  from: "0xf13b597cbed8d0aa8c624f8ceacf644134430e50"
  override:
    '0xf13b597cbed8d0aa8c624f8ceacf644134430e50':
      code: '0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b'
  reverts_with: "sorry humans only"
  says: "sendBack reverts when the owner's account carries an EIP-7702 designator"
  for:
  - evidence-2
  - justification
- id: safe-code
  code: "0x690f0581ececcf8389c223170778cd9d029606f2"
  is: "contract"
  says: "the Safe code used in the override is deployed contract code"
  for:
  - evidence-2
sources:
- who: "skylenet:T-01a28ee0-cb82-7706-bbcd-69123624e557, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman on sendBack, the only return of an expired envelope; owner 0xf13b's sendBack reverts with Safe code or a 7702 designator; whose set to users"
  claims: "b2383022c33a0296a3388ed0392d19cbecca5f7efa52b640d452001b9534a679"
related: []
---

## What happens

RedEnvelope holds envelope owners' tokens and returns an expired unfilled envelope only through sendBack, guarded by isHuman, which refuses an account with code. An owner whose account takes code cannot reclaim the remaining GCT in its expired envelope.

## Evidence

- The [verified source](https://etherscan.io/address/0x9c5f0aeb6c2a5e987cda4334106e3cd5e391d84e#code) puts isHuman on sendBack and reads the caller's code size.
- Called from owner [0xf13b597c](https://etherscan.io/address/0xf13b597cbed8d0aa8c624f8ceacf644134430e50#code) for expired envelope 0x5c5b..., sendBack succeeds; with a Safe's code or an EIP-7702 designator it reverts "sorry humans only".
- The envelope has [0.874 GCT](https://etherscan.io/address/0x9c5f0aeb6c2a5e987cda4334106e3cd5e391d84e#code) left and the contract holds 73,270 GCT; its priced WETH balance is dust.

## Reviewer notes

### Mechanism

sendBack (line 365) carries isHuman, which reads extcodesize(msg.sender) (line 224) and reverts with "sorry humans only" unless it is zero (line 225). It requires the envelope to be expired (line 367), unfilled (line 368) and owned by msg.sender (line 369), then pays the remaining balance to msg.sender (lines 371-379). Envelope 0x5c5b571b81d947a63eabb8303985bc5f96e2ec0e3212b3b1ef12843b79f529a7 is expired, has 1125733333333333304 of 2000000000000000000 GCT filled, is owned by 0xf13b597cbed8d0aa8c624f8ceacf644134430e50, and uses the special-token transfer path (line 376). The contract holds 73,270.2676 GCT and dust WETH (100000000000 wei) at the block. Of 33 created envelopes, 17 are expired and unfilled; the ETH envelopes have no contract ETH balance to pay.

### Checks

- Header facts: this address alone, at block 26,660,000. The owner is 0x768f2ebd51176ad3783602dc86cca7c8355cdf94; the contract holds dust WETH and 73,270.2676 GCT.
- At block 26,660,000: envelope owner 0xf13b597cbed8d0aa8c624f8ceacf644134430e50 has no code and has sent 137 transactions. getInfo(0x5c5b...) returns token GCT, owner 0xf13b..., amount 2000000000000000000, count 3, fill 1125733333333333304, expires 1551440450, created 1547122299, isSpecialERC20 true.
- sendBack(0x5c5b...) from the owner succeeds. With the Safe proxy code from 0x690f0581ececcf8389c223170778cd9d029606f2 or the 0xef0100 designator for 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b placed on the owner, the same call reverts with "sorry humans only".

### History

- 2026-12-19: filed from the scan of #3514's non-token matches holding priced tokens (#3714).
- 2026-12-19: confirmed by a second reader (#3772); set whose to users (sendBack returns an envelope owner's own unclaimed tokens).
