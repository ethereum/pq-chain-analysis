---
id: idunifiedresolver-8ab2a5c7-rotate-signer-before-migrating
format: 2
title: Name resolver rejects gateway answers once its signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key moves to real code, and a config admin can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ab2a5c7b03763f13e2dc5a1ace7c969f3e5f7ec'
  name: IDUnifiedResolver
  code: verified
  code_url: https://etherscan.io/address/0x8ab2a5c7b03763f13e2dc5a1ace7c969f3e5f7ec#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key with setSigner before the gateway's signing account moves to real code.
evidence_level: source
checks:
- id: callback
  source: '0x8ab2a5c7b03763f13e2dc5a1ace7c969f3e5f7ec'
  file: src/resolvers/IDUnifiedResolver.sol
  line: 148
  has: function resolveWithProof(bytes calldata response, bytes calldata extraData) external view returns (bytes
    memory)
  says: the gateway's answer is checked in the CCIP-Read callback, a view function
  for:
  - what
- id: recover
  source: '0x8ab2a5c7b03763f13e2dc5a1ace7c969f3e5f7ec'
  file: src/resolvers/IDUnifiedResolver.sol
  line: 164
  has: address recovered = ECDSA.recover(hash, signature);
  says: the gateway's signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x8ab2a5c7b03763f13e2dc5a1ace7c969f3e5f7ec'
  file: src/resolvers/IDUnifiedResolver.sol
  line: 165
  has: if (recovered != signer) revert InvalidSigner();
  says: the answer is refused unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x8ab2a5c7b03763f13e2dc5a1ace7c969f3e5f7ec'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile and asks no contract
  for:
  - what
- id: setter
  source: '0x8ab2a5c7b03763f13e2dc5a1ace7c969f3e5f7ec'
  file: src/resolvers/IDUnifiedResolver.sol
  lines:
  - 193
  - 195
  has: function setSigner(address _signer) external onlyRole(CONFIG_ADMIN_ROLE)
  says: a holder of CONFIG_ADMIN_ROLE replaces the signer key
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x8ab2a5c7b03763f13e2dc5a1ace7c969f3e5f7ec'
  fn: signer()(address)
  is: '0xace8a67561465cddf3c0ccc6475e56c428362f7e'
  says: the stored signer key at the block
  for:
  - action
  - what
- id: signer-code
  code: '0xace8a67561465cddf3c0ccc6475e56c428362f7e'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: active
  call: '0x8ab2a5c7b03763f13e2dc5a1ace7c969f3e5f7ec'
  fn: chainLabelToId(bytes32)(uint256)
  args:
  - '0xf1f3eb40f5bc1ad1344716ced8b8a0431d840b5783aea1fd01786bc26f35ac0f'
  is: 8453
  says: the label base is configured, routing lookups to chain 8453
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8ab2a5c7b03763f13e2dc5a1ace7c969f3e5f7ec'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: xid
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x23c84b3a246ebe330d85cccac0658bb20a597ac33b02c75e8be7f32b57776216'
  is: '0xf29100983e058b709f3d539b0c765937b804ac15'
  says: xid.eth's resolver in the ENS registry is another contract
  for:
  - notes
- id: moved-1
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x70880b3b9743bbab64bce401fe5d376ef7b3b95140d4acead2099e7f01c56747'
  is: '0xf4606833a389e8394b8c5ce1b3deeb9f0b4c7f1a'
  says: a name that once named this resolver uses its successor at the block
  for:
  - what
- id: moved-2
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0xc2eaf08113a2115954db1f641d1fa87393a230548354b85f4dc9da9341378fa7'
  is: '0xf4606833a389e8394b8c5ce1b3deeb9f0b4c7f1a'
  says: a name that once named this resolver uses its successor at the block
  for:
  - what
- id: moved-3
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x4f382ff48d51a837301d5e3b5190ba3b3c336089d11a48d7e48c8ef4c0c2e367'
  is: '0xf4606833a389e8394b8c5ce1b3deeb9f0b4c7f1a'
  says: a name that once named this resolver uses its successor at the block
  for:
  - what
- id: moved-4
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0xb80650ee6c16cb9f7e575788184b043861bddecb4f2f8f0d0335adb4aa99949a'
  is: '0xf4606833a389e8394b8c5ce1b3deeb9f0b4c7f1a'
  says: a name that once named this resolver uses its successor at the block
  for:
  - what
- id: moved-5
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0xc57c8eec953c0f2a914d97440b1218fec428fb73110e2ebf4cb01b1a097dcba8'
  is: '0xf4606833a389e8394b8c5ce1b3deeb9f0b4c7f1a'
  says: a name that once named this resolver uses its successor at the block
  for:
  - what
- id: moved-6
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0xca47f342df0708ed660b4ef4839ed09cc88126102bffd13201a62883f4c8d1a6'
  is: '0xf4606833a389e8394b8c5ce1b3deeb9f0b4c7f1a'
  says: a name that once named this resolver uses its successor at the block
  for:
  - what
- id: moved-7
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0xb1cf27ee8cc08b84fd82c1fc7138cbf5b6030d3570fc26ede06c3f63a95f97d4'
  is: '0xf4606833a389e8394b8c5ce1b3deeb9f0b4c7f1a'
  says: a name that once named this resolver uses its successor at the block
  for:
  - what
- id: admin
  call: '0x8ab2a5c7b03763f13e2dc5a1ace7c969f3e5f7ec'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb92d52e77ebaa0cae5c23e882d85609efbcb44029214147dd132daf9ef1018af'
  - '0xf8e03bd4436371e0e2f7c02e529b2172fe72b4ef'
  is: true
  says: 0xf8e0…b4ef holds CONFIG_ADMIN_ROLE
  for:
  - action
  - justification
- id: admin-code
  code: '0xf8e03bd4436371e0e2f7c02e529b2172fe72b4ef'
  is: empty
  says: that admin has no code at the block
  for:
  - notes
- id: admin-nonce
  nonce: '0xf8e03bd4436371e0e2f7c02e529b2172fe72b4ef'
  min: 173
  says: that admin has sent transactions
  for:
  - justification
- id: used-1
  logs: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  topic: '0x335721b01866dc23fbee8b6b2c7b1e14d6f05c28cd35a2c934239f94095602a0'
  topics:
  - '0x70880b3b9743bbab64bce401fe5d376ef7b3b95140d4acead2099e7f01c56747'
  from: 24689651
  to: 24689651
  has: 8ab2a5c7b03763f13e2dc5a1ace7c969f3e5f7ec
  says: the ENS registry pointed this name at this resolver
  for:
  - what
- id: used-2
  logs: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  topic: '0x335721b01866dc23fbee8b6b2c7b1e14d6f05c28cd35a2c934239f94095602a0'
  topics:
  - '0xc2eaf08113a2115954db1f641d1fa87393a230548354b85f4dc9da9341378fa7'
  from: 24689854
  to: 24689854
  has: 8ab2a5c7b03763f13e2dc5a1ace7c969f3e5f7ec
  says: the ENS registry pointed this name at this resolver
  for:
  - what
- id: used-3
  logs: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  topic: '0x335721b01866dc23fbee8b6b2c7b1e14d6f05c28cd35a2c934239f94095602a0'
  topics:
  - '0x4f382ff48d51a837301d5e3b5190ba3b3c336089d11a48d7e48c8ef4c0c2e367'
  from: 24689440
  to: 24689440
  has: 8ab2a5c7b03763f13e2dc5a1ace7c969f3e5f7ec
  says: the ENS registry pointed this name at this resolver
  for:
  - what
- id: used-4
  logs: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  topic: '0x335721b01866dc23fbee8b6b2c7b1e14d6f05c28cd35a2c934239f94095602a0'
  topics:
  - '0xb80650ee6c16cb9f7e575788184b043861bddecb4f2f8f0d0335adb4aa99949a'
  from: 24689674
  to: 24689674
  has: 8ab2a5c7b03763f13e2dc5a1ace7c969f3e5f7ec
  says: the ENS registry pointed this name at this resolver
  for:
  - what
- id: used-5
  logs: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  topic: '0x335721b01866dc23fbee8b6b2c7b1e14d6f05c28cd35a2c934239f94095602a0'
  topics:
  - '0xc57c8eec953c0f2a914d97440b1218fec428fb73110e2ebf4cb01b1a097dcba8'
  from: 24689427
  to: 24689427
  has: 8ab2a5c7b03763f13e2dc5a1ace7c969f3e5f7ec
  says: the ENS registry pointed this name at this resolver
  for:
  - what
- id: used-6
  logs: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  topic: '0x335721b01866dc23fbee8b6b2c7b1e14d6f05c28cd35a2c934239f94095602a0'
  topics:
  - '0xca47f342df0708ed660b4ef4839ed09cc88126102bffd13201a62883f4c8d1a6'
  from: 24689433
  to: 24689433
  has: 8ab2a5c7b03763f13e2dc5a1ace7c969f3e5f7ec
  says: the ENS registry pointed this name at this resolver
  for:
  - what
- id: used-7
  logs: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  topic: '0x335721b01866dc23fbee8b6b2c7b1e14d6f05c28cd35a2c934239f94095602a0'
  topics:
  - '0xb1cf27ee8cc08b84fd82c1fc7138cbf5b6030d3570fc26ede06c3f63a95f97d4'
  from: 24689667
  to: 24689667
  has: 8ab2a5c7b03763f13e2dc5a1ace7c969f3e5f7ec
  says: the ENS registry pointed this name at this resolver
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8ab2a5c7, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-17 is Fixed by vouch but the card has no unfixed; the signature is checked in a CCIP-Read
    view callback run by eth_call, where the gateway''s code cannot vouch first, so it should state unfixed: no-vouch;
    what-3: no check shows the seven names ever used this resolver; only their current resolver 0xf460…7f1a (which
    shares the same signer key) is read, so the history should be backed by a check or dropped (the card was edited
    after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: IDUnifiedResolver, an idle ENS resolver whose gateway answers need the signature of one stored key;
    a live config admin can replace it. PQ-17, INFORMATIONAL. The refuter: the seven names'' history had no check;
    seven log checks added. It also asked for unfixed no-vouch because the check runs in a view call; not taken,
    since the registry''s thirteen other resolver notices of this kind carry none (0x59a89c71, its predecessor''s,
    is one).'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof needs the stored signer; a live config admin can replace it; seven names pointed here by the registry's logs and all read the successor at the block."
  claims: "0e69cb350bd8cb3e222a9befeca5d75d6f10bd15d29c8885a41d2637242f1ce5"
related: []
---

## What happens

This ENS resolver accepts an off-chain gateway's answer only when one stored key signed it. If that key's account moves to real code, every answer is refused; an EIP-7702 delegation keeps working. It is idle: the seven names that used it now use its successor, but any name can point here.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x8ab2a5c7b03763f13e2dc5a1ace7c969f3e5f7ec#code) recovers the gateway's signature with ECDSA and reverts unless it is the stored signer.
- [setSigner](https://etherscan.io/address/0x8ab2a5c7b03763f13e2dc5a1ace7c969f3e5f7ec#code) lets a holder of the config admin role replace the signer key.

## Reviewer notes

### Mechanism

resolve (lines 86-140) always reverts with an EIP-3668 OffchainLookup whose callback is resolveWithProof, for both the chain-label path and the linked-name path. resolveWithProof (lines 148-168), a view function the client calls, decodes the gateway's result, expiry and signature, hashes them with the request, recovers the signer with OpenZeppelin ECDSA.recover (line 164, which calls the ecrecover precompile at ECDSA.sol line 148) and reverts InvalidSigner unless it equals the stored signer (line 165). setSigner (lines 193-195), gated by CONFIG_ADMIN_ROLE, replaces that key. At the block the signer is 0xace8a67561465cddf3c0ccc6475e56c428362f7e, an account with no code, and the label base maps to chain 8453. Seven ENS names named this resolver (the registry's NewResolver logs in blocks 20,000,000 to 26,720,000, XATU); at the block all seven point at its successor 0xf4606833. The deployer 0xf8e03bd4 got both roles at deployment, no other role log exists, and it still holds CONFIG_ADMIN_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: resolveWithProof has none (lines 164-165) and ECDSA.recover only calls ecrecover (ECDSA.sol line 148).
- Ruled out: a fixed gas amount: the recovery is the Solidity ecrecover builtin, which forwards the available gas.
- Ruled out: a signer that already has code: the stored signer has no code at the block.
- Ruled out: funds at stake: the contract holds no ETH at the block, and its callback is a view function that moves nothing.
- Ruled out: use by xid.eth itself: the ENS registry names 0xf29100983e058b709f3d539b0c765937b804ac15, not this address, as the resolver of xid.eth at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
