---
id: policyexecutor-501b9f72-rotate-signer-before-migrating
format: 2
title: Session-key swaps stop if a session key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a session key's account takes real code; the user can open a session with another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  name: PolicyExecutor
  project: ctrl-protocol
  code: verified
  code_url: https://etherscan.io/address/0x501b9f72df81415677ab1781bb2f694cde0dd678#code
  copies: 1
  upgradeable: 'no'
  admin: '0x12080fe82af1e3c62d9127775571cabdc0d3ab50'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have each session's user open a new session with another key before the old key's account takes real code.
evidence_level: executed
checks:
- id: name
  source: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  file: src/PolicyExecutor.sol
  line: 25
  has: contract PolicyExecutor is ReentrancyGuard {
  says: this address's verified source names the contract PolicyExecutor
  for:
  - name
- id: selfteam
  source: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  file: src/PolicyExecutor.sol
  line: 15
  has: '@author CTRL Protocol'
  says: this address's verified source names CTRL Protocol as its author
  for:
  - project
- id: notkeeper
  call: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  fn: executeSwap(bytes32,address,address,address,uint256,uint256,uint256,uint256,bytes)(uint256)
  args:
  - '0xc5f6bcb684da17fee269f34268a3c488eb71282755d87b8bad02bf18d2baf4b1'
  - '0x000000000000000000000000000000000000dead'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '1'
  - '0'
  - '1800000000'
  - '0'
  - 0x
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: Not authorized keeper
  says: executeSwap refuses a caller that is not an authorized keeper
  for:
  - evidence-1
  - what
- id: notkeepereth
  call: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  fn: executeSwapToETH(bytes32,address,address,address,uint256,uint256,uint256,uint256,bytes)(uint256)
  args:
  - '0xc5f6bcb684da17fee269f34268a3c488eb71282755d87b8bad02bf18d2baf4b1'
  - '0x000000000000000000000000000000000000dead'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '1'
  - '0'
  - '1800000000'
  - '0'
  - 0x
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: Not authorized keeper
  says: executeSwapToETH refuses a caller that is not an authorized keeper
  for:
  - evidence-1
  - what
- id: paused
  call: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: keeper
  call: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  fn: authorizedKeepers(address)(bool)
  args:
  - '0xd675bc363f7f4a027d695e6c7f11802ee6ce3471'
  is: 'true'
  says: 0xd675…3471 is an authorized keeper
  for:
  - what
- id: keepercode
  code: '0xd675bc363f7f4a027d695e6c7f11802ee6ce3471'
  is: empty
  says: the keeper is an account without code
  for:
  - what
- id: keepernonce
  nonce: '0xd675bc363f7f4a027d695e6c7f11802ee6ce3471'
  is: 191
  says: the keeper has sent 191 transactions
  for:
  - what
- id: owner
  call: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  fn: owner()(address)
  is: '0x12080fe82af1e3c62d9127775571cabdc0d3ab50'
  says: the owner at the block
  for:
  - notes
- id: ownercode
  code: '0x12080fe82af1e3c62d9127775571cabdc0d3ab50'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: ownernonce
  nonce: '0x12080fe82af1e3c62d9127775571cabdc0d3ab50'
  is: 110
  says: the owner has sent 110 transactions
  for:
  - notes
- id: sess
  call: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  fn: getSession(bytes32)(address,address,uint256,uint256,uint256,uint256,bool)
  args:
  - '0xc5f6bcb684da17fee269f34268a3c488eb71282755d87b8bad02bf18d2baf4b1'
  is:
  - '0x12080fe82af1e3c62d9127775571cabdc0d3ab50'
  - '0xf2e0b2ca9c1ed54483f7162c5c43fac89f4d8553'
  - '40000000000000000'
  - '80000000000000000'
  - '0'
  - '1773160967'
  - 'true'
  says: session 0xc5f6…f4b1 belongs to the owner, with session key 0xf2e0…8553 and expiry time 1773160967
  for:
  - what
- id: sesstx
  tx: '0x4e616c06d3b57c6f5eccb63e707afc366275bba4ad2458e6857d2889e5926170'
  to: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  ok: true
  says: the owner's createSession transaction in block 24,413,322
  for:
  - what
- id: sesslog
  logs: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  topic: '0x67633159e164099b4d8fc480543f50851374d3f06fa600a9a2ad650a4063a901'
  from: 24413322
  to: 24413322
  count: 1
  has: c5f6bcb684da17fee269f34268a3c488eb71282755d87b8bad02bf18d2baf4b1
  says: SessionCreated for session 0xc5f6…f4b1 in block 24,413,322
  for:
  - what
- id: digest
  call: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  fn: getSwapDigest(bytes32,address,address,address,uint256,uint256,uint256,uint256)(bytes32)
  args:
  - '0xc5f6bcb684da17fee269f34268a3c488eb71282755d87b8bad02bf18d2baf4b1'
  - '0x000000000000000000000000000000000000dead'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '10000000000000000'
  - '0'
  - '1800000000'
  - '0'
  at: 24628329
  is: '0x67362337186a58a238aaed76c586a6663d6773a83c993fc6af4ca6c3caa2a415'
  says: the swap digest the test signatures sign (signed by private keys 1 and 2)
  for:
  - notes
- id: okkey
  call: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  fn: executeSwap(bytes32,address,address,address,uint256,uint256,uint256,uint256,bytes)(uint256)
  args:
  - '0xc5f6bcb684da17fee269f34268a3c488eb71282755d87b8bad02bf18d2baf4b1'
  - '0x000000000000000000000000000000000000dead'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '10000000000000000'
  - '0'
  - '1800000000'
  - '0'
  - '0x656ee47efc1792009505bad5b09ba28e370cf90321cbeb2ca0244490d03a28740dd81fa67e767cb15762f7eaee291cce0356d6acef1837c1d3bdb2ca2ff30b501b'
  from: '0xd675bc363f7f4a027d695e6c7f11802ee6ce3471'
  at: 24628329
  override:
    '0x501b9f72df81415677ab1781bb2f694cde0dd678':
      stateDiff:
        '0xd56bb2235dbb602b204fd28a2e68a16b4bc968319767dd8c97e4f0c9261e1277': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: Router not allowed
  says: with the session key set to key 1's address, key 1's signature passes the signature check and the swap stops
    later, at the router check
  for:
  - evidence-1
  - justification
  - what
- id: badkey
  call: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  fn: executeSwap(bytes32,address,address,address,uint256,uint256,uint256,uint256,bytes)(uint256)
  args:
  - '0xc5f6bcb684da17fee269f34268a3c488eb71282755d87b8bad02bf18d2baf4b1'
  - '0x000000000000000000000000000000000000dead'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '10000000000000000'
  - '0'
  - '1800000000'
  - '0'
  - '0x2c739e93b8d29491c09c11f0a0f3cb3ad3ad709a181c018050239cdbf8d574841e955b04fbe76a651b4e8007c0bb67790204ae3fad77b838bf934b64845d62bb1c'
  from: '0xd675bc363f7f4a027d695e6c7f11802ee6ce3471'
  at: 24628329
  override:
    '0x501b9f72df81415677ab1781bb2f694cde0dd678':
      stateDiff:
        '0xd56bb2235dbb602b204fd28a2e68a16b4bc968319767dd8c97e4f0c9261e1277': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: Invalid signature
  says: 'the same call signed by another key reverts Invalid signature: the recovered address must equal the session''s
    stored key'
  for:
  - evidence-1
  - justification
  - what
- id: okketh
  call: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  fn: executeSwapToETH(bytes32,address,address,address,uint256,uint256,uint256,uint256,bytes)(uint256)
  args:
  - '0xc5f6bcb684da17fee269f34268a3c488eb71282755d87b8bad02bf18d2baf4b1'
  - '0x000000000000000000000000000000000000dead'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '10000000000000000'
  - '0'
  - '1800000000'
  - '0'
  - '0xb72154279287f57a0742058c51f451d22ab34d778206c1a3ead821c1cff7a95e7853e7525e1f9149179987e4484901c89f838214b17f510808975e76732892611b'
  from: '0xd675bc363f7f4a027d695e6c7f11802ee6ce3471'
  at: 24628329
  override:
    '0x501b9f72df81415677ab1781bb2f694cde0dd678':
      stateDiff:
        '0xd56bb2235dbb602b204fd28a2e68a16b4bc968319767dd8c97e4f0c9261e1277': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: Router not allowed
  says: executeSwapToETH accepts key 1's signature when it is the stored session key
  for:
  - evidence-1
  - what
- id: badketh
  call: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  fn: executeSwapToETH(bytes32,address,address,address,uint256,uint256,uint256,uint256,bytes)(uint256)
  args:
  - '0xc5f6bcb684da17fee269f34268a3c488eb71282755d87b8bad02bf18d2baf4b1'
  - '0x000000000000000000000000000000000000dead'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '10000000000000000'
  - '0'
  - '1800000000'
  - '0'
  - '0x28c26cefc46cf4ea8b952daeb069396e7ddf3e6de7b192f506c115bb9051520131591c719665d05eab1121bb9e1477b23981ee67a79d9a7fa7295a92c3c039291c'
  from: '0xd675bc363f7f4a027d695e6c7f11802ee6ce3471'
  at: 24628329
  override:
    '0x501b9f72df81415677ab1781bb2f694cde0dd678':
      stateDiff:
        '0xd56bb2235dbb602b204fd28a2e68a16b4bc968319767dd8c97e4f0c9261e1277': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: Invalid signature
  says: executeSwapToETH reverts Invalid signature for another key
  for:
  - evidence-1
  - what
- id: zero
  call: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  fn: executeSwapToETH(bytes32,address,address,address,uint256,uint256,uint256,uint256,bytes)(uint256)
  args:
  - '0xc5f6bcb684da17fee269f34268a3c488eb71282755d87b8bad02bf18d2baf4b1'
  - '0x000000000000000000000000000000000000dead'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '10000000000000000'
  - '0'
  - '1800000000'
  - '0'
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011d'
  from: '0xd675bc363f7f4a027d695e6c7f11802ee6ce3471'
  at: 24628329
  override:
    '0x501b9f72df81415677ab1781bb2f694cde0dd678':
      stateDiff:
        '0xd56bb2235dbb602b204fd28a2e68a16b4bc968319767dd8c97e4f0c9261e1277': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0xf645eedf'
  says: a signature that recovers to zero reverts with ECDSAInvalidSignature()
  for:
  - evidence-2
  - justification
  - what
- id: zeroswap
  call: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  fn: executeSwap(bytes32,address,address,address,uint256,uint256,uint256,uint256,bytes)(uint256)
  args:
  - '0xc5f6bcb684da17fee269f34268a3c488eb71282755d87b8bad02bf18d2baf4b1'
  - '0xadfd0ebc71afcd38070a9fb5cecf9a932cbcc46f'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '10000000000000000'
  - '0'
  - '1800000000'
  - '0'
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011d'
  from: '0xd675bc363f7f4a027d695e6c7f11802ee6ce3471'
  at: 24628329
  reverts_with: '0xf645eedf'
  says: executeSwap also reverts ECDSAInvalidSignature() on a zero recovery
  for:
  - evidence-2
  - what
- id: lastok
  call: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  fn: executeSwap(bytes32,address,address,address,uint256,uint256,uint256,uint256,bytes)(uint256)
  args:
  - '0xc5f6bcb684da17fee269f34268a3c488eb71282755d87b8bad02bf18d2baf4b1'
  - '0x000000000000000000000000000000000000dead'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '10000000000000000'
  - '0'
  - '1800000000'
  - '0'
  - '0x2c739e93b8d29491c09c11f0a0f3cb3ad3ad709a181c018050239cdbf8d574841e955b04fbe76a651b4e8007c0bb67790204ae3fad77b838bf934b64845d62bb1c'
  from: '0xd675bc363f7f4a027d695e6c7f11802ee6ce3471'
  at: 24628329
  reverts_with: Invalid signature
  says: at block 24,628,329 the owner's session passes the expiry check and stops only at the signature
  for:
  - what
- id: expired
  call: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  fn: executeSwap(bytes32,address,address,address,uint256,uint256,uint256,uint256,bytes)(uint256)
  args:
  - '0xc5f6bcb684da17fee269f34268a3c488eb71282755d87b8bad02bf18d2baf4b1'
  - '0x000000000000000000000000000000000000dead'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '10000000000000000'
  - '0'
  - '1800000000'
  - '0'
  - '0x2c739e93b8d29491c09c11f0a0f3cb3ad3ad709a181c018050239cdbf8d574841e955b04fbe76a651b4e8007c0bb67790204ae3fad77b838bf934b64845d62bb1c'
  from: '0xd675bc363f7f4a027d695e6c7f11802ee6ce3471'
  at: 24628330
  reverts_with: Session expired
  says: from block 24,628,330 the owner's session is expired
  for:
  - what
- id: expiredhead
  call: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  fn: executeSwap(bytes32,address,address,address,uint256,uint256,uint256,uint256,bytes)(uint256)
  args:
  - '0xc5f6bcb684da17fee269f34268a3c488eb71282755d87b8bad02bf18d2baf4b1'
  - '0x000000000000000000000000000000000000dead'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '10000000000000000'
  - '0'
  - '1800000000'
  - '0'
  - '0x2c739e93b8d29491c09c11f0a0f3cb3ad3ad709a181c018050239cdbf8d574841e955b04fbe76a651b4e8007c0bb67790204ae3fad77b838bf934b64845d62bb1c'
  from: '0xd675bc363f7f4a027d695e6c7f11802ee6ce3471'
  reverts_with: Session expired
  says: the owner's session is expired at the block
  for:
  - what
- id: create
  call: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  fn: createSession(address,uint256,uint256,uint256,address[])(bytes32)
  args:
  - '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf'
  - '1'
  - '1'
  - '1900000000'
  - - '0xadfd0ebc71afcd38070a9fb5cecf9a932cbcc46f'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: '0x7fac5c25790a75400427fbc90fd784bb458e325e4ce03d6cf892b08c56bf497f'
  says: an arbitrary account can open a session with a key of its choice at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revokeother
  call: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  fn: revokeSession(bytes32)()
  args:
  - '0xc5f6bcb684da17fee269f34268a3c488eb71282755d87b8bad02bf18d2baf4b1'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: Not session owner
  says: only a session's user can revoke it
  for:
  - action
- id: allgas
  bytecode: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  has: 60015afa
  says: the recovery is a STATICCALL to precompile 1 with all remaining gas (PUSH1 1, GAS, STATICCALL)
  for:
  - notes
- id: no1271
  bytecode: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - notes
- id: no1271old
  bytecode: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  has: 20c13b0b
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  for:
  - notes
- id: domain
  call: '0x501b9f72df81415677ab1781bb2f694cde0dd678'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x6781cf82421e6d2add70009764cfd3b88133f6ddb57004d514ad8f0d94f3a708'
  says: equals the EIP-712 domain with name CTRL PolicyExecutor, version 1, chain 1 and this address
  for:
  - project
- id: team
  source: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  file: src/PolicyExecutor.sol
  line: 13
  has: '@author CTRL Protocol'
  says: the verified CTRL PolicyExecutor names CTRL Protocol as its author
  for:
  - project
- id: teamdomain
  source: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  file: src/PolicyExecutor.sol
  line: 165
  has: keccak256(bytes("CTRL PolicyExecutor")),
  says: CTRL Protocol's verified contract uses the same EIP-712 domain name
  for:
  - project
- id: teamowner
  call: '0x0e5f5539d3ce217282ffb96b77858f9e4e1dcfd0'
  fn: owner()(address)
  is: '0x12080fe82af1e3c62d9127775571cabdc0d3ab50'
  says: the same account owns CTRL Protocol's verified PolicyExecutor
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-501b9f72, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified CTRL PolicyExecutor 0x501b9f72 (EIP-712 domain ''CTRL PolicyExecutor'', owner 0x1208…ab50,
    same owner as verified 0x0e5f…cfd0). executeSwap/executeSwapToETH are keeper-only and require ECDSA (precompile
    1, all gas) to recover the session''s stored key; a zero recovery reverts ECDSAInvalidSignature (simulated with
    a key-slot override at block 24,628,329). No ERC-1271 selector. createSession is open to any caller, so a user
    replaces a key by opening a new session. Live: not paused, keeper 0xd675…3471 authorized. Owner''s session 0xc5f6…f4b1
    (block 24,413,322) expired from block 24,628,330. INFORMATIONAL PQ-17 migration notice, liveness, evidence executed,
    whose null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm keeper-only swaps require the stored session key, zero recovery reverts, and users can create replacement sessions; expiry is disclosed and no duplicate exists."
  claims: "d6d2b9da08f1cc44f81aad0f6f8d693f8739843f5bf62f2029cef98e105acb8b"
related: []
---

## What happens

Its two swap functions run only for an authorized keeper and with a swap signed by the session key a user stored. If that key's account takes real code, the swap reverts; an EIP-7702 delegation keeps working. The owner's session expired at block 24,628,330; anyone can open a new one.

## Evidence

- [executeSwap and executeSwapToETH](https://etherscan.io/address/0x501b9f72df81415677ab1781bb2f694cde0dd678#code) refuse non-keepers and revert Invalid signature unless ECDSA recovers the session's stored key.
- [createSession](https://etherscan.io/address/0x501b9f72df81415677ab1781bb2f694cde0dd678#code) opens a session for any caller; a signature that recovers to zero reverts with ECDSAInvalidSignature.

## Reviewer notes

### Mechanism

executeSwap and executeSwapToETH revert for any caller that is not an authorized keeper. For an unexpired session they recover an EIP-712 swap digest (getSwapDigest) with ECDSA, through a STATICCALL to precompile 1 with all remaining gas, and revert Invalid signature unless the recovered address equals the session's stored key. Simulated at block 24,628,329 with the session key slot overridden to key 1's address: key 1's signature passes and the call stops later at the router check; key 2's reverts Invalid signature. A signature that recovers to zero reverts ECDSAInvalidSignature(), which is what a session key whose account has real code gets under EIP-8151. createSession opens a session for any caller with a key of its choice; revokeSession is limited to the session's user. The owner opened session 0xc5f6…f4b1 with key 0xf2e0…8553 at block 24,413,322; it is expired from block 24,628,330. The contract is not paused and keeper 0xd675…3471 is authorized, so new sessions can be used today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a session key with code: the code holds neither ERC-1271 selector.
- Ruled out: path closed for good: not paused, a keeper is authorized and createSession opens sessions for any caller at the block.
- Ruled out: a direct path: both swap functions are keeper-only and always check the session key's signature; the user's own account is never recovered.
- Ruled out: a signature checked again later: the swap signature is checked in the call that uses it.
- Ruled out: breaks by itself: the recovery forwards all remaining gas; no fixed gas amount.
- Ruled out: wrong code: every claim rests on simulations of this address's own code at blocks 24,628,329, 24,628,330 and 26,438,999.
- Ruled out: other deployments: CTRL Protocol's verified PolicyExecutor 0x0e5f…cfd0, owned by the same account, has its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
