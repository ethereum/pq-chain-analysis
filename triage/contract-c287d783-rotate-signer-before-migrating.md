---
id: contract-c287d783-rotate-signer-before-migrating
format: 2
title: "Escrow's contract signatures stop if an operator key moves to real code"
status: candidate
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
  admin:
value:
  usd: 20
  whose:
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
reviews: []
related: []
---

## What happens

An escrow behind this proxy answers isValidSignature for itself: it recovers the signer with ECDSA and accepts only a key holding its operator role. If an operator's account takes real code, the escrow's signatures by that key stop passing until the admin grants the role to a new key.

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
- value at block 26,590,000: 0.00 ETH + 5 priced tokens = $20

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: #1974: moved here from the implementation entry contract-5c49429f-signed-shortcut-lost (skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab), which this proxy runs; judgment carried over and re-run against this address; 3 operator grants read from RoleGranted logs (parithosh:01a257b2-46d3).

### Questions

- Is the implementation 0x5c49429f319364dd63a8210d4d1e67043b792b6f upgradeable, and by whom? The tool did not follow its upgrade path (its source is not verified); upgradeable says yes until a person reads it.
- Whose money the escrow holds (whose), and who relies on its isValidSignature; neither is read.
