---
id: contract-bf4cfccd-rotate-signer-before-migrating
format: 2
title: 'StrikeFinanceVault validator and guardian keys: rotate them before real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only if three validators or guardians move accounts to real code; the governors can replace
  them first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  code: bytecode
  code_url: https://etherscan.io/address/0xbf4cfccd11257e568a936a7867d138f54a43cffa#code
  proxy_of: '0x81bb05904e3102b4312f855ccee48904deaa0a7c'
  copies: 2
  family: cd637a1eb0ac78bc8fd1efd6773d4cbf
  upgradeable: 'yes'
  admin: '0x643381adf2f9a677539daef42a92cba2b12e17c6'
value:
  usd: 13428
  whose: users
  basis: held
activity:
  txs_90d: 2150
impact: liveness
action: Have the governors replace a validator or guardian key with proposeRotateRole and finalizeRotateRole before
  its account takes real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000081bb05904e3102b4312f855ccee48904deaa0a7c'
  says: the proxy runs the code at 0x81bb05904e3102b4312f855ccee48904deaa0a7c
  for:
  - what
- id: domain
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - StrikeFinanceVault
  - '2'
  - '1'
  - '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the proxy's EIP-712 domain name is StrikeFinanceVault
  for:
  - what
- id: module
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: governanceModule()(address)
  is: '0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23'
  says: its governance module is 0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23
  for:
  - what
- id: gov-call
  bytecode: '0x81bb05904e3102b4312f855ccee48904deaa0a7c'
  has: 7f00000000000000000000000062a012bdb4ddeb6b6ac4f48536855493e1c79c236001600160a01b0316846040516129bc9190615afd565b5f60405180830381855af4
  says: the implementation delegate-calls the governance module with no fixed gas amount
  for:
  - what
- id: rec-mod
  bytecode: '0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23'
  has: 019060a0016020604051602081039080840390855afa
  says: the governance module recovers signatures by a call to address 1 given no fixed gas amount
  for:
  - what
- id: rec-impl
  bytecode: '0x81bb05904e3102b4312f855ccee48904deaa0a7c'
  has: 019060a0016020604051602081039080840390855afa
  says: the implementation recovers signatures by a call to address 1 given no fixed gas amount
  for:
  - evidence-1
  - what
- id: gov-gate
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  data: '0x2aba9a2800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000184232097e9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e7000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0xf2d0dde600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003'
  says: 'a governance proposal with one bad signature reverts: 3 governor signatures needed'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: governors
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: governors()(address[])
  is:
  - '0x043a204e4c35382782eb48cc6267a4f8756ea39d'
  - '0x26e2f57a6133908f2317a500428465880be1bd8d'
  - '0x2b0b0ee395e5ec8c9444150e9aaa9d01a925f95b'
  - '0x3e657bf5ee5a8aaea5dd5b8b76ab94f01a0fb5fe'
  - '0xbb54b102933de67a92cb6ad86ef01bdbfe9c6aa5'
  says: the vault lists five governors
  for:
  - what
- id: gov-thr
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: governorThreshold()(uint64)
  is: 3
  says: three governor signatures are needed
  for:
  - justification
  - what
- id: sel-bw
  selector: '0x81bb05904e3102b4312f855ccee48904deaa0a7c'
  fn: batchWithdraw((bytes32,address,address,uint256,uint256)[],address[],bytes[],bytes)
  says: the implementation dispatches batchWithdraw
  for:
  - what
- id: no-1271-i
  bytecode: '0x81bb05904e3102b4312f855ccee48904deaa0a7c'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-il
  bytecode: '0x81bb05904e3102b4312f855ccee48904deaa0a7c'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: no-1271-m
  bytecode: '0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23'
  has: 1626ba7e
  absent: true
  says: the governance module holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-ml
  bytecode: '0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23'
  has: 20c13b0b
  absent: true
  says: the governance module holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: vcount
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: validatorCount()(uint64)
  is: 5
  says: the vault has five validators
  for:
  - what
- id: vthr
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: signatureThreshold()(uint64)
  is: 3
  says: three validator signatures are needed
  for:
  - justification
  - what
- id: val0
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: validators(uint256)(address)
  args:
  - 0
  is: '0x1fe5e1373b39121f58432103ad33cac214b1253a'
  says: validator 0 is 0x1fe5e1373b39121f58432103ad33cac214b1253a
  for:
  - justification
  - what
- id: val1
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: validators(uint256)(address)
  args:
  - 1
  is: '0xabfe329f957852a1122be583bc44b27ac6521af7'
  says: validator 1 is 0xabfe329f957852a1122be583bc44b27ac6521af7
  for:
  - justification
  - what
- id: val2
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: validators(uint256)(address)
  args:
  - 2
  is: '0xac52f502e8a72bece5f722007273f51b42983732'
  says: validator 2 is 0xac52f502e8a72bece5f722007273f51b42983732
  for:
  - justification
  - what
- id: val3
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: validators(uint256)(address)
  args:
  - 3
  is: '0xaf9054fe997b50632104fe47c6d41a371212274b'
  says: validator 3 is 0xaf9054fe997b50632104fe47c6d41a371212274b
  for:
  - justification
  - what
- id: val4
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: validators(uint256)(address)
  args:
  - 4
  is: '0xfebdc2088c60c2e7a216ff0f954dcad5e9cfb631'
  says: validator 4 is 0xfebdc2088c60c2e7a216ff0f954dcad5e9cfb631
  for:
  - justification
  - what
- id: vcode0
  code: '0x1fe5e1373b39121f58432103ad33cac214b1253a'
  is: empty
  says: validator 0's account has no code
  for:
  - justification
  - what
- id: vcode1
  code: '0xabfe329f957852a1122be583bc44b27ac6521af7'
  is: empty
  says: validator 1's account has no code
  for:
  - justification
  - what
- id: vcode2
  code: '0xac52f502e8a72bece5f722007273f51b42983732'
  is: empty
  says: validator 2's account has no code
  for:
  - justification
  - what
- id: vcode3
  code: '0xaf9054fe997b50632104fe47c6d41a371212274b'
  is: empty
  says: validator 3's account has no code
  for:
  - justification
  - what
- id: vcode4
  code: '0xfebdc2088c60c2e7a216ff0f954dcad5e9cfb631'
  is: empty
  says: validator 4's account has no code
  for:
  - justification
  - what
- id: gcode0
  code: '0x043a204e4c35382782eb48cc6267a4f8756ea39d'
  is: empty
  says: governor 0's account has no code
  for:
  - justification
- id: gcode1
  code: '0x26e2f57a6133908f2317a500428465880be1bd8d'
  is: empty
  says: governor 1's account has no code
  for:
  - justification
- id: gcode2
  code: '0x2b0b0ee395e5ec8c9444150e9aaa9d01a925f95b'
  is: empty
  says: governor 2's account has no code
  for:
  - justification
- id: gcode3
  code: '0x3e657bf5ee5a8aaea5dd5b8b76ab94f01a0fb5fe'
  is: empty
  says: governor 3's account has no code
  for:
  - justification
- id: gcode4
  code: '0xbb54b102933de67a92cb6ad86ef01bdbfe9c6aa5'
  is: empty
  says: governor 4's account has no code
  for:
  - justification
- id: guardians
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: guardians()(address[])
  is:
  - '0x2c08bc734bf1ef4161a258f3deb872e53d4147d0'
  - '0x850e9fc58a84ccaad34633bf1c70f7daafc21158'
  - '0xd365647995e9fb804950c2b9d52f7582be7a59a8'
  - '0xfbff3ccbc0efc192b2fd422df9d39c7060ef8d42'
  - '0xfc19f2a9a44d38f988a9ce2107d9ec1b573a24dd'
  says: the vault lists five guardians
  for:
  - action
  - justification
  - what
- id: guard-thr
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: guardianThreshold()(uint64)
  is: 3
  says: three guardian signatures are needed
  for:
  - justification
  - what
- id: wd-tx
  tx: '0xc78bf4f24b06cfad2f51652eecbbeecb37b77a9840eda67b08bdbf9559ef274f'
  to: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  ok: true
  says: a real batchWithdraw to the vault succeeded
  for:
  - evidence-2
  - what
- id: wd-today
  replay: '0xc78bf4f24b06cfad2f51652eecbbeecb37b77a9840eda67b08bdbf9559ef274f'
  run: today
  ok: true
  says: its replay succeeds today
  for:
  - evidence-2
  - what
- id: wd-8151
  replay: '0xc78bf4f24b06cfad2f51652eecbbeecb37b77a9840eda67b08bdbf9559ef274f'
  run: eip8151
  ok: true
  says: its replay succeeds under EIP-8151 alone
  for:
  - evidence-2
  - what
- id: wd-code
  replay: '0xc78bf4f24b06cfad2f51652eecbbeecb37b77a9840eda67b08bdbf9559ef274f'
  run: eip8151_signer_code
  ok: false
  says: its replay reverts once validator 0x1fe5e1373b39121f58432103ad33cac214b1253a has real code
  for:
  - evidence-2
  - justification
  - what
- id: wd-deleg
  replay: '0xc78bf4f24b06cfad2f51652eecbbeecb37b77a9840eda67b08bdbf9559ef274f'
  run: eip8151_signer_delegated
  ok: true
  says: its replay succeeds when that validator holds an EIP-7702 delegation
  for:
  - evidence-2
  - justification
  - what
- id: rot-sel
  selector: '0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23'
  fn: proposeRotateRole(uint8,address[],uint64,uint256,uint256,bytes[])
  says: the governance module dispatches proposeRotateRole
  for:
  - action
  - evidence-3
  - justification
  - what
- id: fin-sel
  selector: '0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23'
  fn: finalizeRotateRole(bytes32,uint8,address[],uint64)
  says: the governance module dispatches finalizeRotateRole
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rot-clear
  bytecode: '0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23'
  has: 5b60ff8416614720575f5b6001548110156145c957
  says: for role 0 the rotation walks the old validator list in slot 1 to unset each
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rot-write
  bytecode: '0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23'
  has: 5b506002805477ffffffffffffffff0000000000000000ffffffffffffffff1916600160801b6001600160401b03858116919091026001600160401b03191691909117908316179055
  says: the rotation writes the new validator count and threshold into slot 2
  for:
  - action
  - evidence-3
  - justification
  - what
- id: slot2
  storage: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  slot: '0x2'
  is: '0x0000000000000000000000000000000500000000000000030000000000000003'
  says: slot 2 holds validator count 5 and threshold 3
  for:
  - what
- id: timelock
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: timelockConfig()(uint256,uint256)
  is:
  - 86400
  - 604800
  says: queued actions wait 86,400 seconds and expire 604,800 seconds later
  for:
  - action
  - what
- id: no-direct-up
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  data: '0x4f1ef286000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x643381adf2f9a677539daef42a92cba2b12e17c6'
  reverts_with: '0x922cb675'
  says: upgradeToAndCall reverts DirectUpgradeDisabled even from the owner
  for:
  - notes
- id: owner
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  fn: owner()(address)
  is: '0x643381adf2f9a677539daef42a92cba2b12e17c6'
  says: the vault's owner() is 0x643381adf2f9a677539daef42a92cba2b12e17c6
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  is: '13431711057'
  says: the vault holds 13,431.711057 USDC (6 decimals)
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  is: 0
  says: the vault holds no ETH
  for:
  - notes
- id: dep1
  tx: '0x88de1b96b31efc258b0626e61b97035b268ebb093282c80a90edaae072841efd'
  to: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  ok: true
  says: a deposit by 0x2dd6e7c667784e4477e695e788b9ba43f1ca243f succeeded
  for:
  - whose
- id: dep2
  tx: '0xa87fbbf659a5dec66ae6be0fea7f61bf8aea0db18640a06d663da32c870f21a8'
  to: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  ok: true
  says: a deposit by 0x16a533cf32d9961d4d77487b44bdc9b6ae57412f succeeded
  for:
  - whose
- id: sel-dep
  selector: '0x81bb05904e3102b4312f855ccee48904deaa0a7c'
  fn: depositERC20(bytes32,bytes32,address,uint256,bytes)
  says: the implementation dispatches depositERC20
  for:
  - whose
- id: pause-gate
  call: '0xbf4cfccd11257e568a936a7867d138f54a43cffa'
  data: '0x682eda8600000000000000000000000000000000000000000000000000000000000003e7000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x8d8af41000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003'
  says: 'pause with no signatures reverts: 3 guardian signatures needed'
  for:
  - justification
  - what
- id: sel-pause
  selector: '0x81bb05904e3102b4312f855ccee48904deaa0a7c'
  fn: pause(uint256,uint256,bytes[])
  says: the implementation dispatches pause
  for:
  - justification
  - what
- id: grcode0
  code: '0x2c08bc734bf1ef4161a258f3deb872e53d4147d0'
  is: empty
  says: guardian 0's account has no code
  for:
  - justification
  - what
- id: grcode1
  code: '0x850e9fc58a84ccaad34633bf1c70f7daafc21158'
  is: empty
  says: guardian 1's account has no code
  for:
  - justification
  - what
- id: grcode2
  code: '0xd365647995e9fb804950c2b9d52f7582be7a59a8'
  is: empty
  says: guardian 2's account has no code
  for:
  - justification
  - what
- id: grcode3
  code: '0xfbff3ccbc0efc192b2fd422df9d39c7060ef8d42'
  is: empty
  says: guardian 3's account has no code
  for:
  - justification
  - what
- id: grcode4
  code: '0xfc19f2a9a44d38f988a9ce2107d9ec1b573a24dd'
  is: empty
  says: guardian 4's account has no code
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-bf4cfccd-up-2, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StrikeFinanceVault proxy, filed under rotate-signer-before-migrating: withdrawals need 3 of 5
    validators, admin actions 3 of 5 governors, pauses 3 of 5 guardians, all ECDSA, none with code, no ERC-1271;
    proposeRotateRole (3 governor signatures, one-day delay) replaces any role; direct upgrades disabled. The row''s
    ''replaced only by an upgrade'' premise is wrong, hence the issue change. LOW -> INFORMATIONAL PQ-17, liveness,
    users (13,431.71 USDC deposits), candidate (unverified). Refuter objected that guardians were missing; the author
    added them; the same refuter agreed.'
related:
- contract-bf4cfccd-governor-self-renewal
---

## What happens

StrikeFinanceVault pays withdrawals signed by three of its five validators; three of five governors sign admin actions and three of five guardians sign pauses. A validator or guardian whose account takes real code stops counting. Governors can replace either after a one-day delay.

## Evidence

- [The implementation](https://etherscan.io/address/0x81bb05904e3102b4312f855ccee48904deaa0a7c#code) recovers signatures with ECDSA, given no fixed gas amount, and holds no ERC-1271 selector.
- [A real batchWithdraw](https://etherscan.io/tx/0xc78bf4f24b06cfad2f51652eecbbeecb37b77a9840eda67b08bdbf9559ef274f) passes in EIP-8151 replays, delegated validator too, but not once it has real code.
- [The governance module](https://etherscan.io/address/0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23#code) has proposeRotateRole, needing three governor signatures, and finalizeRotateRole.

## Reviewer notes

### Mechanism

Unverified; read from bytecode. ERC1967Proxy 0xbf4cfccd11257e568a936a7867d138f54a43cffa runs 0x81bb05904e3102b4312f855ccee48904deaa0a7c (EIP-712 name StrikeFinanceVault). withdraw and batchWithdraw recover validator signatures with a STATICCALL to address 1 given no fixed gas amount and need signatureThreshold (3) of the five validators. Admin actions go through selector 0x2aba9a28, which delegate-calls the constant governance module 0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23; its propose functions need governorThreshold (3) governor signatures (InsufficientGovernorSignatures otherwise) and queue the action for 86,400 seconds. pause needs guardianThreshold (3) of the five guardians' signatures (InsufficientGuardianSignatures otherwise). proposeRotateRole (0x232097e9) queues a new member list and threshold for a role; finalizeRotateRole (0xfce3ebcc) checks the queued hash and, for role 0, unsets each old validator, deletes the list in slot 1, pushes and flags the new members, and writes count and threshold into slot 2; roles 1 and 2 (governors, guardians) are written to the module's namespaced storage. Neither code holds an ERC-1271 selector, so under EIP-8151 a validator or guardian whose account takes real code recovers to nothing and stops counting; an EIP-7702 delegation still recovers. upgradeToAndCall reverts DirectUpgradeDisabled; upgrades too go through governor proposals.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: signer-upgrade-only, this row's old issue: the keys are not replaceable only by an upgrade; proposeRotateRole and finalizeRotateRole replace any role's keys, so it is a rotate-signer notice.
- Ruled out: an owner upgrade: upgradeToAndCall reverts DirectUpgradeDisabled even when called from owner() 0x643381adf2f9a677539daef42a92cba2b12e17c6.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the implementation or the governance module.
- Ruled out: a gas amount fixed in the code: the recoveries are STATICCALLs to address 1 given all but 1/64 of the remaining gas.
- Ruled out: the governance proposals that fail under EIP-8151 alone at their sender's gas limit: a separate rated card, this address's sender-gas-limits row, not folded here.
- Ruled out: the earlier filed card bf4cfccd-signer-upgrade-only rated this LOW; a key holder that must move its own account to code first makes it a migration notice, INFORMATIONAL.
- Ruled out: a direct path: withdrawals need the validators' signatures and admin actions the governors'; neither has a signature-free route for the same act.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132. Holds.
- 2026-12-29: narrowed to the validators' and guardians' keys; the governors, who renew themselves, have their own card (the census on #6259).
