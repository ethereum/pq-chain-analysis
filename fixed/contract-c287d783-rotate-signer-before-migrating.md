---
id: contract-c287d783-rotate-signer-before-migrating
format: 2
title: "Escrow's contract signatures stop if an operator key moves to real code"
status: confirmed
severity: INFORMATIONAL
justification: "Its isValidSignature accepts only keys holding the operator role; a holder must be replaced before it migrates."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc287d78327d1f528c090c5215a3e28e651c47303"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc287d78327d1f528c090c5215a3e28e651c47303#code
  proxy_of: "0x5c49429f319364dd63a8210d4d1e67043b792b6f"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3838ca0c238c9f6d5ce8f5c7c246cbec2b47d846"
value:
  usd: 20
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Before an operator key moves its account to code, grant the operator role to a new key and revoke the old one."
evidence_level: bytecode
checks:
- id: impl
  storage: '0xc287d78327d1f528c090c5215a3e28e651c47303'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005c49429f319364dd63a8210d4d1e67043b792b6f'
  says: the proxy runs the implementation 0x5c49429f
  for:
  - what
  - evidence-1
- id: helper
  bytecode: '0x5c49429f319364dd63a8210d4d1e67043b792b6f'
  has: 73a09a3d03eea014da947b5638fb675c36abc095a15af4
  says: the implementation delegatecalls the helper 0xa09a3d03 (PUSH20, GAS, DELEGATECALL)
  for:
  - what
  - evidence-1
- id: ecrecover
  bytecode: '0xa09a3d03eea014da947b5638fb675c36abc095a1'
  has: 60015afa
  says: the helper staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for:
  - what
  - evidence-1
- id: refused
  call: '0xc287d78327d1f528c090c5215a3e28e651c47303'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xc4179116b168f71c38d60ef1f2bfc36e0a0aa9832b34e3e32efb1b7278f05bab5e6e479a8b284c664c544d37709556096baab0e63c2fd2edfdbf4a7ba0544acc1c'
  is: '0xffffffff'
  says: a valid signature by a key that holds no role is refused
  for:
  - what
  - evidence-2
- id: accepted
  call: '0xc287d78327d1f528c090c5215a3e28e651c47303'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xc4179116b168f71c38d60ef1f2bfc36e0a0aa9832b34e3e32efb1b7278f05bab5e6e479a8b284c664c544d37709556096baab0e63c2fd2edfdbf4a7ba0544acc1c'
  override:
    '0xc287d78327d1f528c090c5215a3e28e651c47303':
      stateDiff:
        '0x566cd842c224d7200805fb7a1f014b4149debfe46dbd6f9c7324e63058b7e84c': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x1626ba7e'
  says: the same signature is accepted once storage marks its signer as holding the operator role
  for:
  - what
  - evidence-2
  - justification
- id: signer-no-role
  call: '0xc287d78327d1f528c090c5215a3e28e651c47303'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x744f255cf5d4fd2aa969f0ddf6f06372369e85d8'
  is: false
  says: the signer of that signature holds no operator role
  for:
  - notes
- id: operator-1
  call: '0xc287d78327d1f528c090c5215a3e28e651c47303'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x35d409551c3082d1843565e5715c93aa902ef043'
  is: true
  says: '0x35d40955 holds the operator role'
  for:
  - what
  - notes
- id: operator-1-code
  code: '0x35d409551c3082d1843565e5715c93aa902ef043'
  is: empty
  says: '0x35d40955 is an account without code today'
  for:
  - notes
- id: operator-2
  call: '0xc287d78327d1f528c090c5215a3e28e651c47303'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xc02dad70afdf043ac4e1f6d9a5d632bb3a7d3ce0'
  is: true
  says: '0xc02dad70 holds the operator role'
  for:
  - what
  - notes
- id: operator-2-code
  code: '0xc02dad70afdf043ac4e1f6d9a5d632bb3a7d3ce0'
  is: empty
  says: '0xc02dad70 is an account without code today'
  for:
  - notes
- id: operator-3
  call: '0xc287d78327d1f528c090c5215a3e28e651c47303'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x358e71125d5858dfe7466a36efc9ba79edc0421f'
  is: true
  says: '0x358e7112 holds the operator role'
  for:
  - what
  - notes
- id: operator-3-code
  code: '0x358e71125d5858dfe7466a36efc9ba79edc0421f'
  is: empty
  says: '0x358e7112 is an account without code today'
  for:
  - notes
- id: admin
  call: '0xc287d78327d1f528c090c5215a3e28e651c47303'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x3838ca0c238c9f6d5ce8f5c7c246cbec2b47d846'
  is: true
  says: '0x3838ca0c holds the admin role, which grants and revokes roles'
  for:
  - action
  - notes
- id: admin-code
  code: '0x3838ca0c238c9f6d5ce8f5c7c246cbec2b47d846'
  is: empty
  says: the admin is an account without code
  for:
  - notes
- id: grant
  selector: '0x5c49429f319364dd63a8210d4d1e67043b792b6f'
  fn: grantRole(bytes32,address)
  says: the implementation has grantRole
  for:
  - action
- id: upgrader
  call: '0xc287d78327d1f528c090c5215a3e28e651c47303'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x3838ca0c238c9f6d5ce8f5c7c246cbec2b47d846'
  is: true
  says: '0x3838ca0c also holds the upgrader role'
  for:
  - admin
  - upgradeable
  - notes
- id: upgrade-by-admin
  call: '0xc287d78327d1f528c090c5215a3e28e651c47303'
  from: '0x3838ca0c238c9f6d5ce8f5c7c246cbec2b47d846'
  data: '0x4f1ef2860000000000000000000000005c49429f319364dd63a8210d4d1e67043b792b6f00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  is: '0x'
  says: an upgrade to the same implementation goes through when 0x3838ca0c sends it
  for:
  - admin
  - upgradeable
  - notes
- id: upgrade-by-other
  call: '0xc287d78327d1f528c090c5215a3e28e651c47303'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x4f1ef2860000000000000000000000005c49429f319364dd63a8210d4d1e67043b792b6f00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: is missing role 0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3
  says: the same upgrade from an account without the upgrader role reverts
  for:
  - admin
  - notes
- id: operator-role-admin
  call: '0xc287d78327d1f528c090c5215a3e28e651c47303'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role is the one that grants and revokes the operator role
  for:
  - action
  - notes
- id: not-paused
  call: '0xc287d78327d1f528c090c5215a3e28e651c47303'
  fn: paused()(bool)
  is: false
  says: the escrow is not paused
  for:
  - what
  - notes
- id: user-deposit
  tx: '0x2f73bb7c5c5d2582057b81d9459d191f37bf031332e22576e03066d8635dd851'
  to: '0xc287d78327d1f528c090c5215a3e28e651c47303'
  ok: true
  says: an account calls the escrow's deposit and it succeeds
  for:
  - whose
- id: user-deposit-transfer
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000002a6584c9d3c204c27a72652ca95de515bc2f873e'
  - '0x000000000000000000000000c287d78327d1f528c090c5215a3e28e651c47303'
  from: 26584741
  to: 26584741
  count: 1
  says: in it the depositor 0x2a6584c9, an account other than the operators and the admin, sends USDC into the escrow
  for:
  - whose
- id: refund-fn
  selector: '0x5c49429f319364dd63a8210d4d1e67043b792b6f'
  fn: refund(bytes32)
  says: the implementation has a refund function for an order
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-17
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature refuses a non-role ECDSA signer and accepts it with the operator role (refused, accepted); three operator keys have no code; the admin rotates roles and upgrades"
  claims: "3ae94582035d0ed7a2e2dc5f24d74c48e501d9cb927b91bb203491b2a3f04d5f"
related:
- contract-946dc10e-rotate-signer-before-migrating
---

## What happens

This escrow answers isValidSignature itself: it recovers the signer with ECDSA and accepts only an operator key. The path is live: at least three keys hold the role; it is not paused. If an operator's account takes real code, its signatures stop passing until the admin grants a new key the role.

## Evidence

- The proxy runs [implementation 0x5c49429f](https://etherscan.io/address/0x5c49429f319364dd63a8210d4d1e67043b792b6f#code), which delegatecalls [a helper](https://etherscan.io/address/0xa09a3d03eea014da947b5638fb675c36abc095a1#code) that calls the ecrecover precompile.
- Its [isValidSignature](https://etherscan.io/address/0xc287d78327d1f528c090c5215a3e28e651c47303#code) refuses a valid signature from a key without the operator role and accepts it once that key holds the role.

## Reviewer notes

### Mechanism

Moved from contract-5c49429f-signed-shortcut-lost, an entry on the implementation, which runs here and behind one other proxy. isValidSignature(bytes32,bytes) calls the helper's recoverSigner (0x97aba7f9) and returns the magic value only when the recovered address holds keccak("OPERATOR_ROLE"), read from the role mapping at base slot 0xfb; no ERC-1271 path for a signer with code. withdrawToUser and approveAndExecute are gated on the caller holding the role, not on a signature. The admin 0x3838ca0c, an account without code, grants and revokes roles. Under EIP-8151 an operator key whose account takes real code no longer recovers, so it must be replaced first. Who consumes the escrow's isValidSignature is not read.

### Checks

- eth_getCode at block 26,590,000: 209 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x5c49429f319364dd63a8210d4d1e67043b792b6f
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- Sourcify/Blockscout/Routescan for 0xc287d78327d1f528c090c5215a3e28e651c47303: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0x5c49429f319364dd63a8210d4d1e67043b792b6f: not verified
- Upgrades are gated on UPGRADER_ROLE: an eth_call of upgradeToAndCall to the same implementation passes from 0x3838ca0c and reverts with the missing-role message from an outsider (upgrade-by-admin, upgrade-by-other). The admin role administers the operator role (operator-role-admin), so 0x3838ca0c rotates operators and upgrades.
- whose: the escrow takes deposits from accounts other than its operators and admin (0x2a6584c9, user-deposit); the implementation selectors name per-order refund and withdrawToUser paths, so what it holds is users' order deposits.
- No ERC-1271 path: in the implementation's bytecode the two ERC-1271 magic constants are supportsInterface's interface comparison and isValidSignature's own return value (it returns that or 0xffffffff); no outgoing call carries the selector.
- Who consumes the escrow's isValidSignature is not read; the notice does not depend on it: an operator key that takes real code stops passing here whoever asks.
- value at block 26,590,000: 0.00 ETH + 5 priced tokens = $20

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: #1974: moved here from the implementation entry contract-5c49429f-signed-shortcut-lost (skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab), which this proxy runs; judgment carried over and re-run against this address; 3 operator grants read from RoleGranted logs (parithosh:01a257b2-46d3).
- 2026-12-13: #2376: confirmed by a second reader (not the finder): re-read the slots, roles and holdings at the block; added the upgrade path, the operator-role admin and a user deposit for whose, set admin, and closed the two questions; INFORMATIONAL stands (casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99).
