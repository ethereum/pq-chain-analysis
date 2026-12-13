---
id: themineboxv2-2b3c1760-sender-gas-limits
format: 2
title: 'The Mine Box: signed mints with tight gas limits fail under EIP-8151'
status: candidate
severity: LOW
justification: 'A sender''s gas limit: ecrecover gets all remaining gas, so a new gas estimate after activation
  fixes it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b3c1760a126275002cf7ea003fa4d513cc89f0d'
  name: TheMineBoxV2
  code: verified
  code_url: https://etherscan.io/address/0xa765f7d5676039301b13146cca9b996864d1d088#code
  proxy_of: '0xa765f7d5676039301b13146cca9b996864d1d088'
  copies: 2
  family: 0ccf723b32ec1f634ae25a525dad535d
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18674
impact: liveness
action: Have senders of signed safeMint calls, and any mint page that sets their gas, re-estimate gas after EIP-8151
  activates.
evidence_level: executed
checks:
- id: name
  call: '0x2b3c1760a126275002cf7ea003fa4d513cc89f0d'
  fn: name()(string)
  is: The Mine Box
  says: the proxy's name() is The Mine Box
  for:
  - what
- id: src-sig
  source: '0xa765f7d5676039301b13146cca9b996864d1d088'
  file: contracts/TheMineBoxV2.sol
  lines:
  - 51
  - 57
  has: bytes calldata signature
  says: safeMint has a public overload that takes a signature
  for:
  - action
  - evidence-1
- id: src-sender
  source: '0xa765f7d5676039301b13146cca9b996864d1d088'
  file: contracts/TheMineBoxV2.sol
  line: 60
  has: 'require(msg.sender == to, "TheMineBoxV2: invalid sender");'
  says: the signed mint goes only to its caller
  for:
  - what
- id: src-recover
  source: '0xa765f7d5676039301b13146cca9b996864d1d088'
  file: contracts/TheMineBoxV2.sol
  line: 148
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: src-role
  source: '0xa765f7d5676039301b13146cca9b996864d1d088'
  file: contracts/TheMineBoxV2.sol
  line: 75
  has: _checkRole(MINTER_SIGNER_ROLE, signer);
  says: the recovered signer must hold MINTER_SIGNER_ROLE
  for:
  - evidence-1
  - what
- id: role-held
  call: '0x2b3c1760a126275002cf7ea003fa4d513cc89f0d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc1a8309526ad9632264c00818c98b089fd5ea7e637b2331e920bd1b710966495'
  - '0x65562bab6128dd563f412e308741563266597b14'
  is: true
  says: the key recovered in real mints holds MINTER_SIGNER_ROLE at the block
  for:
  - what
- id: signer-code
  code: '0x65562bab6128dd563f412e308741563266597b14'
  is: empty
  says: the signer key has no code at the block
  for:
  - notes
- id: paused
  call: '0x2b3c1760a126275002cf7ea003fa4d513cc89f0d'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: gas-all
  bytecode: '0xa765f7d5676039301b13146cca9b996864d1d088'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 given GAS, no fixed amount
  for:
  - action
  - justification
  - what
- id: tx
  tx: '0xb8a737deff06cd902e5d98085aa7d547d48d2e4596b5bd37d2d3a6cd9fd85192'
  to: '0x2b3c1760a126275002cf7ea003fa4d513cc89f0d'
  ok: true
  says: the signed mint was sent straight to this proxy and succeeded
  for:
  - evidence-2
  - what
- id: sender-code
  code: '0xdad51cda467784e6121dba578edd5b2f8b05fa9c'
  is: empty
  says: its sender has no code
  for:
  - notes
- id: replay-today
  replay: '0xb8a737deff06cd902e5d98085aa7d547d48d2e4596b5bd37d2d3a6cd9fd85192'
  run: today
  ok: true
  says: the mint replays as sent under today's rules
  for:
  - evidence-2
  - justification
  - what
- id: replay-8151
  replay: '0xb8a737deff06cd902e5d98085aa7d547d48d2e4596b5bd37d2d3a6cd9fd85192'
  run: eip8151
  ok: false
  says: the same mint reverts under EIP-8151 alone
  for:
  - action
  - evidence-2
  - justification
  - what
- id: replay-other
  replay: '0x976452bab3a1685d71e1864930d95dcf1658b83eb8f9338cbc5a43f90a193e54'
  run: eip8151
  ok: true
  says: another signed mint sent here passes under EIP-8151
  for:
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2b3c1760a126275002cf7ea003fa4d513cc89f0d'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

The Mine Box mints an NFT to its caller when a key holding its minter-signer role signed the request; ecrecover gets all remaining gas. A real mint sent here on 2026-11-18 succeeds as sent and reverts when replayed under EIP-8151, which makes each recovery dearer.

## Evidence

- [safeMint](https://etherscan.io/address/0xa765f7d5676039301b13146cca9b996864d1d088#code) recovers the signer with ecrecover and requires it to hold the minter-signer role.
- [A real signed mint](https://etherscan.io/tx/0xb8a737deff06cd902e5d98085aa7d547d48d2e4596b5bd37d2d3a6cd9fd85192) sent here succeeds as sent and reverts when replayed under EIP-8151.

## Reviewer notes

### Mechanism

0x2b3c1760 is an ERC-1967 proxy of TheMineBoxV2 0xa765f7d5 (UUPS, upgrades gated by UPGRADER_ROLE). safeMint(address,uint256,string,uint256,bytes) (selector 0x7e67ae8d, lines 51-79) requires a future timestamp and msg.sender == to, hashes the request with the chain id and this address, recovers the signer with ecrecover (line 148) and calls _checkRole(MINTER_SIGNER_ROLE, signer) (line 75) before minting. The compiled recovery is a STATICCALL to address 1 given GAS, so no gas amount is fixed in the code. At the block the recovered key 0x65562bab...7b14 holds MINTER_SIGNER_ROLE and has no code, and the contract is not paused. Transaction 0xb8a737de (block 26,438,626, 2026-11-18) from 0xdad51cda (no code) calls the proxy directly with gas limit 258,079 and used 251,747; it minted token 0x4d19c to its sender. The study's replay passes under today's rules and reverts under EIP-8151 alone, with the signer still without code. Another signed mint sent here, 0x976452ba (block 26,398,934), passes under EIP-8151 using 3,100 more gas (251,759 to 254,859), so the code itself works when the sender's limit leaves room. The replay record has no eip8151_more_gas run for 0xb8a737de, so that more gas fixes it rests on the code forwarding all gas to the recovery.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: the implementation's only recovery is a STATICCALL to address 1 given GAS (bytecode check gas-all).
- Ruled out: a failure caused by code at the signer: the recovered key 0x65562bab...7b14 has no code at the block, and the eip8151 run leaves it without code; the failing run is EIP-8151 alone.
- Ruled out: a bundled step that checks the same signer: the transaction calls this proxy directly and its receipt logs only this address's Transfer and MetadataUpdate events.
- Ruled out: a paused or closed path: paused() is false at the block and the signer key still holds the role.
- Ruled out: the minter-signer key's own migration notice (rotate the role holder before it moves to real code): a separate issue, not folded here.
- Ruled out: copies: the family has 2 addresses, but the dossier lists no other copy in use; this card is about this proxy alone.

### Questions

- Replay 0xb8a737deff06cd902e5d98085aa7d547d48d2e4596b5bd37d2d3a6cd9fd85192 with run eip8151_more_gas: the record has none, so that more gas fixes it and how much more this transaction uses are not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
