---
id: mockusdc-35933458-signed-shortcut-lost
format: 2
title: 'Idle mock token: holders whose accounts take real code lose permit'
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve sets the
  same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  name: MockUSDC
  code: verified
  code_url: https://etherscan.io/address/0x35933458918eb49159de6e68324c8e2b40906b0b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: mock
  source: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  file: project/contracts/mocks/MockUSDC.sol
  lines:
  - 7
  - 22
  has: _mint(msg.sender, 1_000_000 * 10 ** 6);
  says: the contract is MockUSDC, an ERC-20 whose constructor mints 1,000,000 tokens (6 decimals) to the deployer
    and has no other mint
  for:
  - what
- id: name
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: name()(string)
  is: USD Coin
  says: the token is named USD Coin
  for:
  - what
- id: supply
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: totalSupply()(uint256)
  is: 1000000000000
  says: the supply is 1,000,000,000,000 base units (1,000,000 tokens)
  for:
  - what
- id: deadline
  source: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  file: project/contracts/mocks/MockUSDC.sol
  line: 57
  has: 'require(deadline >= block.timestamp, "MockUSDC: permit expired");'
  says: permit's only guard before the signature is its deadline
  for:
  - what
- id: recover
  source: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  file: project/contracts/mocks/MockUSDC.sol
  line: 74
  has: address signer = digest.recover(v, r, s);
  says: permit recovers the signer of the EIP-712 digest with OpenZeppelin's ECDSA library
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  file: project/contracts/mocks/MockUSDC.sol
  lines:
  - 75
  - 80
  has: signer != address(0) && signer == owner,
  says: permit requires the recovered address to be the owner named in the call, then sets that owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: ecdsa-zero
  source: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  file: npm/@openzeppelin/contracts@5.5.0/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 193
  has: if (signer == address(0)) {
  says: the library turns a zero recovery into an InvalidSignature error
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-throw
  source: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  file: npm/@openzeppelin/contracts@5.5.0/utils/cryptography/ECDSA.sol
  lines:
  - 273
  - 277
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() on that error
  for:
  - evidence-1
  - what
- id: zero-revert
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  data: '0xd505accf000000000000000000000000f89fea11740fb909d097b7fea75df0cd363232180000000000000000000000001b2b2d0757b24bd3e9f74d65b613480dfb70c87700000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a permit whose signature recovers to zero (r = 0) reverts with ECDSAInvalidSignature() at the block
  for:
  - evidence-1
- id: permit-live
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  data: '0xd505accf000000000000000000000000f89fea11740fb909d097b7fea75df0cd363232180000000000000000000000001b2b2d0757b24bd3e9f74d65b613480dfb70c87700000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b41913e65e46c510d910b7e435516cbf35dae7ad9ee05f4b0593d3f3f8b6f228b1494bfb83d66664cd0080e43967c80d9c7c6fb1eb0c8ff78a2927ea48a48ccc4'
  is: 0x
  says: 'a permit correctly signed by a fresh key succeeds at the block: the signed path is live'
  for:
  - what
- id: approve-src
  source: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  file: npm/@openzeppelin/contracts@5.5.0/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approve-fn
  selector: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: approve(address,uint256)
  says: approve is in the runtime code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder's account through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder's account through the legacy ERC-1271 interface
  for:
  - action
  - evidence-1
  - what
- id: no-3009
  selector: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  absent: true
  says: the code has no EIP-3009 signed transfer
  for:
  - notes
- id: last-transfer
  logs: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 24454647
  to: 24454647
  min: 1
  says: a Transfer is logged at block 24,454,647 (14 February 2026)
  for:
  - what
- id: recent-none
  logs: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 0
  says: no Transfer in blocks 26,437,000 to 26,438,999
  for:
  - notes
- id: relay-tx
  tx: '0x4c9443335aedb950155d991bcac2445e0b489d9db75cb9021f64484a1f3414c9'
  to: '0x1b2b2d0757b24bd3e9f74d65b613480dfb70c877'
  ok: true
  says: a relayer's transaction to contract 0x1b2b2d07 succeeded at block 24,409,063
  for:
  - evidence-3
- id: relay-approval
  logs: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 24409063
  to: 24409063
  has: e2055b0485d8ce8984d3329df79210c6720652d2
  says: an Approval by holder 0xe2055b04 is logged in that block
  for:
  - evidence-3
- id: relay-pn-before
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: nonces(address)(uint256)
  args:
  - '0xe2055b0485d8ce8984d3329df79210c6720652d2'
  is: 0
  at: 24409062
  says: holder 0xe2055b04 had signed no permit before block 24,409,063
  for:
  - evidence-3
- id: relay-pn-after
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: nonces(address)(uint256)
  args:
  - '0xe2055b0485d8ce8984d3329df79210c6720652d2'
  is: 1
  at: 24409063
  says: its permit count is 1 after block 24,409,063
  for:
  - evidence-3
- id: relay-own-nonce
  nonce: '0xe2055b0485d8ce8984d3329df79210c6720652d2'
  is: 0
  at: 24409063
  says: 'holder 0xe2055b04 had sent no transaction itself by then: the approval came from its permit'
  for:
  - evidence-3
- id: delegated-holder
  code: '0x24caa35f135d8eef6598b19b13c0c650e09181e4'
  is: delegation
  target: '0xd2e28229f6f2c235e57de2ebc727025a1d0530fb'
  says: holder 0x24caa35f, which signed 20 permits, holds an EIP-7702 delegation at the block
  for:
  - notes
- id: h1-bal-feb
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa3c77ee43e2f68e894d27e21b8276e6905df80bf'
  is: 700000000000
  says: holder 0xa3c77ee4 holds 700,000,000,000 base units at block 24,454,647
  at: 24454647
  for:
  - what
- id: h1-bal-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa3c77ee43e2f68e894d27e21b8276e6905df80bf'
  is: 700000000000
  says: holder 0xa3c77ee4 holds 700,000,000,000 base units at the block
  for:
  - what
- id: h1-pn-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: nonces(address)(uint256)
  args:
  - '0xa3c77ee43e2f68e894d27e21b8276e6905df80bf'
  is: 0
  says: holder 0xa3c77ee4 has signed 0 permits by the block
  for:
  - what
- id: h2-bal-feb
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x24caa35f135d8eef6598b19b13c0c650e09181e4'
  is: 95210410000
  says: holder 0x24caa35f holds 95,210,410,000 base units at block 24,454,647
  at: 24454647
  for:
  - what
- id: h2-bal-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x24caa35f135d8eef6598b19b13c0c650e09181e4'
  is: 95210410000
  says: holder 0x24caa35f holds 95,210,410,000 base units at the block
  for:
  - what
- id: h2-pn-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: nonces(address)(uint256)
  args:
  - '0x24caa35f135d8eef6598b19b13c0c650e09181e4'
  is: 20
  says: holder 0x24caa35f has signed 20 permits by the block
  for:
  - what
- id: h2-pn-feb
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: nonces(address)(uint256)
  args:
  - '0x24caa35f135d8eef6598b19b13c0c650e09181e4'
  is: 20
  at: 24454647
  says: holder 0x24caa35f had already signed 20 permits by block 24,454,647
  for:
  - what
- id: h3-bal-feb
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa55c3c8764a2bf12fc44bbde2034c4e7dda82876'
  is: 68737390000
  says: holder 0xa55c3c87 holds 68,737,390,000 base units at block 24,454,647
  at: 24454647
  for:
  - what
- id: h3-bal-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa55c3c8764a2bf12fc44bbde2034c4e7dda82876'
  is: 68737390000
  says: holder 0xa55c3c87 holds 68,737,390,000 base units at the block
  for:
  - what
- id: h3-pn-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: nonces(address)(uint256)
  args:
  - '0xa55c3c8764a2bf12fc44bbde2034c4e7dda82876'
  is: 28
  says: holder 0xa55c3c87 has signed 28 permits by the block
  for:
  - what
- id: h3-pn-feb
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: nonces(address)(uint256)
  args:
  - '0xa55c3c8764a2bf12fc44bbde2034c4e7dda82876'
  is: 28
  at: 24454647
  says: holder 0xa55c3c87 had already signed 28 permits by block 24,454,647
  for:
  - what
- id: h4-bal-feb
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdd0581b4d6e0421ea31654a2ad82d28810cac867'
  is: 64476026000
  says: holder 0xdd0581b4 holds 64,476,026,000 base units at block 24,454,647
  at: 24454647
  for:
  - what
- id: h4-bal-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdd0581b4d6e0421ea31654a2ad82d28810cac867'
  is: 64476026000
  says: holder 0xdd0581b4 holds 64,476,026,000 base units at the block
  for:
  - what
- id: h4-pn-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: nonces(address)(uint256)
  args:
  - '0xdd0581b4d6e0421ea31654a2ad82d28810cac867'
  is: 0
  says: holder 0xdd0581b4 has signed 0 permits by the block
  for:
  - what
- id: h5-bal-feb
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4b4c526a1b1291bae2b09090f2cb5438e587239d'
  is: 26320000000
  says: holder 0x4b4c526a holds 26,320,000,000 base units at block 24,454,647
  at: 24454647
  for:
  - what
- id: h5-bal-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4b4c526a1b1291bae2b09090f2cb5438e587239d'
  is: 26320000000
  says: holder 0x4b4c526a holds 26,320,000,000 base units at the block
  for:
  - what
- id: h5-pn-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: nonces(address)(uint256)
  args:
  - '0x4b4c526a1b1291bae2b09090f2cb5438e587239d'
  is: 0
  says: holder 0x4b4c526a has signed 0 permits by the block
  for:
  - what
- id: h6-bal-feb
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe2055b0485d8ce8984d3329df79210c6720652d2'
  is: 18652310000
  says: holder 0xe2055b04 holds 18,652,310,000 base units at block 24,454,647
  at: 24454647
  for:
  - what
- id: h6-bal-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe2055b0485d8ce8984d3329df79210c6720652d2'
  is: 18652310000
  says: holder 0xe2055b04 holds 18,652,310,000 base units at the block
  for:
  - what
- id: h6-pn-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: nonces(address)(uint256)
  args:
  - '0xe2055b0485d8ce8984d3329df79210c6720652d2'
  is: 70
  says: holder 0xe2055b04 has signed 70 permits by the block
  for:
  - what
- id: h6-pn-feb
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: nonces(address)(uint256)
  args:
  - '0xe2055b0485d8ce8984d3329df79210c6720652d2'
  is: 70
  at: 24454647
  says: holder 0xe2055b04 had already signed 70 permits by block 24,454,647
  for:
  - what
- id: h7-bal-feb
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x75630ca3454d9260a23a31c309d005fc4edebea6'
  is: 12451114000
  says: holder 0x75630ca3 holds 12,451,114,000 base units at block 24,454,647
  at: 24454647
  for:
  - what
- id: h7-bal-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x75630ca3454d9260a23a31c309d005fc4edebea6'
  is: 12451114000
  says: holder 0x75630ca3 holds 12,451,114,000 base units at the block
  for:
  - what
- id: h7-pn-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: nonces(address)(uint256)
  args:
  - '0x75630ca3454d9260a23a31c309d005fc4edebea6'
  is: 0
  says: holder 0x75630ca3 has signed 0 permits by the block
  for:
  - what
- id: h8-bal-feb
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa8e36117b09bd7597792a9217beab2ef7647c139'
  is: 9990000000
  says: holder 0xa8e36117 holds 9,990,000,000 base units at block 24,454,647
  at: 24454647
  for:
  - what
- id: h8-bal-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa8e36117b09bd7597792a9217beab2ef7647c139'
  is: 9990000000
  says: holder 0xa8e36117 holds 9,990,000,000 base units at the block
  for:
  - what
- id: h8-pn-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: nonces(address)(uint256)
  args:
  - '0xa8e36117b09bd7597792a9217beab2ef7647c139'
  is: 0
  says: holder 0xa8e36117 has signed 0 permits by the block
  for:
  - what
- id: h9-bal-feb
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4d050a5a2b61c23b7a41482b3bc23cb2910a887c'
  is: 3163750000
  says: holder 0x4d050a5a holds 3,163,750,000 base units at block 24,454,647
  at: 24454647
  for:
  - what
- id: h9-bal-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4d050a5a2b61c23b7a41482b3bc23cb2910a887c'
  is: 3163750000
  says: holder 0x4d050a5a holds 3,163,750,000 base units at the block
  for:
  - what
- id: h9-pn-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: nonces(address)(uint256)
  args:
  - '0x4d050a5a2b61c23b7a41482b3bc23cb2910a887c'
  is: 19
  says: holder 0x4d050a5a has signed 19 permits by the block
  for:
  - what
- id: h9-pn-feb
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: nonces(address)(uint256)
  args:
  - '0x4d050a5a2b61c23b7a41482b3bc23cb2910a887c'
  is: 19
  at: 24454647
  says: holder 0x4d050a5a had already signed 19 permits by block 24,454,647
  for:
  - what
- id: h10-bal-feb
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x558a6a8ecb97b0d996dc28f26747d8c6b081cf08'
  is: 499500000
  says: holder 0x558a6a8e holds 499,500,000 base units at block 24,454,647
  at: 24454647
  for:
  - what
- id: h10-bal-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x558a6a8ecb97b0d996dc28f26747d8c6b081cf08'
  is: 499500000
  says: holder 0x558a6a8e holds 499,500,000 base units at the block
  for:
  - what
- id: h10-pn-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: nonces(address)(uint256)
  args:
  - '0x558a6a8ecb97b0d996dc28f26747d8c6b081cf08'
  is: 0
  says: holder 0x558a6a8e has signed 0 permits by the block
  for:
  - what
- id: h11-bal-feb
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1b2b2d0757b24bd3e9f74d65b613480dfb70c877'
  is: 499500000
  says: holder 0x1b2b2d07 holds 499,500,000 base units at block 24,454,647
  at: 24454647
  for:
  - what
- id: h11-bal-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1b2b2d0757b24bd3e9f74d65b613480dfb70c877'
  is: 499500000
  says: holder 0x1b2b2d07 holds 499,500,000 base units at the block
  for:
  - what
- id: h11-pn-now
  call: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: nonces(address)(uint256)
  args:
  - '0x1b2b2d0757b24bd3e9f74d65b613480dfb70c877'
  is: 0
  says: holder 0x1b2b2d07 has signed 0 permits by the block
  for:
  - what
- id: no-owner
  selector: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: no-pause
  selector: '0x35933458918eb49159de6e68324c8e2b40906b0b'
  fn: paused()
  absent: true
  says: the code has no pause switch
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-35933458, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: shows the calendar date 14 February 2026, a date other than the as-of date (AGENTS.md
    as_of: no other date is shown); it should say e.g. ''Permit works, but no holder''s balance or permit count
    has changed in the nine months to the as-of date.'' (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MockUSDC (''USD Coin'', 1M supply): permit is ECDSA only, and a zero recovery reverts ECDSAInvalidSignature();
    approve stays open; no ERC-1271. Live (a fresh-key permit succeeds), but idle: the 11 holders, who hold the
    whole supply, show the same balances and permit counts at block 24,454,647 as at the block. LOW -> INFORMATIONAL
    PQ-19, liveness. The refuter objected to a calendar date on the card; I replaced it with the block number and
    resubmitted.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Brief checks confirm live ECDSA-only permit, zero-recovery reversion, surviving direct approve, unchanged holder balances and nonces, and no duplicate; PQ-19 fits."
  claims: "4eb114221325ec2c36c6cef2dab890f9e48051f50a04b1ab1a9585d3041c611a"
related: []
---

## What happens

This mock token, named USD Coin, lets a holder approve a spender by a signed permit or a direct approve call. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working. Permit works; every balance and permit count match at block 24,454,647 and at this one.

## Evidence

- [permit](https://etherscan.io/address/0x35933458918eb49159de6e68324c8e2b40906b0b#code) recovers the signer with ECDSA and requires the owner named in the call; a zero recovery reverts with ECDSAInvalidSignature().
- [approve](https://etherscan.io/address/0x35933458918eb49159de6e68324c8e2b40906b0b#code) sets the caller's own allowance with no signature.
- [A relayed transaction](https://etherscan.io/tx/0x4c9443335aedb950155d991bcac2445e0b489d9db75cb9021f64484a1f3414c9) used a permit of a holder that had sent no transaction itself.

## Reviewer notes

### Mechanism

permit (MockUSDC.sol, lines 48-81) checks the deadline (line 57), builds an EIP-712 digest with the owner's nonce, and recovers the signer with OpenZeppelin ECDSA.recover (line 74). The library reverts with ECDSAInvalidSignature() when ecrecover returns zero (ECDSA.sol, lines 190-193 and 277), so the contract's own require (non-zero and equal to the owner, lines 75-78) is reached only for a non-zero recovery; then _approve sets the owner's allowance. Under EIP-8151 ecrecover returns zero for a signer whose account has real code, so that holder's permit reverts with ECDSAInvalidSignature(); an EIP-7702 delegation still recovers. Neither ERC-1271 selector is in the code. approve (ERC20.sol, lines 120-124) sets the caller's own allowance with no signature, so the act stays open by a direct call. State at the block: no owner, pause or switch exists; a permit signed by a fresh key succeeds in an eth_call, and a zero recovery reverts with ECDSAInvalidSignature(). The eleven holders with a balance hold the whole supply of 1,000,000,000,000 base units, and each balance and permit count is the same at block 24,454,647 (14 February 2026, the block of a Transfer) as at the block. Permit was used through relayers: at block 24,409,063 a relayer's call to contract 0x1b2b2d07 produced an Approval for holder 0xe2055b04, whose permit count went from 0 to 1 while it had sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch (lines 48-81).
- Ruled out: another signed function: permit is the only function that recovers a signature in the source, and the EIP-3009 transferWithAuthorization selector is absent.
- Ruled out: a closed path: there is no owner or pause switch, and a correctly signed permit succeeds in an eth_call at the block.
- Ruled out: an unused address: the supply of 1,000,000,000,000 base units sits with eleven holders, and holders signed 137 permits in all (70, 28, 20 and 19).
- Ruled out: a holder already cut off: holder 0x24caa35f, which signed 20 permits, holds an EIP-7702 delegation at the block, which still recovers under EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
