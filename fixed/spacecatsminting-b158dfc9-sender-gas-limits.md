---
id: spacecatsminting-b158dfc9-sender-gas-limits
format: 2
title: SpaceCatsMinting mints sent with tight gas limits revert under EIP-8151
status: candidate
severity: LOW
justification: One sender's limit leaves less spare gas than EIP-8151's dearer recovery adds; a new estimate fixes
  it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  name: SpaceCatsMinting
  code: verified
  code_url: https://etherscan.io/address/0xb158dfc961a4caff5fcece489ea4c21bfd26a61e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc1c51f903cfa15481fe06958fd8e163d15ad65ab'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 95
impact: liveness
action: Have senders of mint calls, and any mint page that sets their gas, re-estimate the limit under EIP-8151.
evidence_level: executed
checks:
- id: src-mint
  source: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  file: project/contracts/minting/SpaceCatsMinting.sol
  line: 73
  has: _validateSignature(msg.sender, tokenId, amount, nonce, timestamp, signature);
  says: mint checks the caller's signature before it takes payment or mints
  for:
  - evidence-1
  - what
- id: src-cmp
  source: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  file: project/contracts/minting/SpaceCatsMinting.sol
  line: 221
  has: return signedHash.recover(signature) == _systemAddress;
  says: the recovered address must equal the stored system address
  for:
  - evidence-1
  - what
- id: src-recover
  source: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer comes from the built-in recovery
  for:
  - evidence-1
- id: src-mint-target
  source: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  file: project/contracts/minting/SpaceCatsMinting.sol
  line: 77
  has: _spaceCatsContract.mint(msg.sender, tokenId, amount);
  says: the mint hands the token to the caller through the stored ERC-1155 contract
  for:
  - what
- id: src-pause
  source: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  file: project/contracts/minting/SpaceCatsMinting.sol
  line: 67
  has: ) external payable whenNotPaused {
  says: mint runs only while the contract is unpaused
  for:
  - what
- id: gas-all
  bytecode: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 given GAS, no fixed amount
  for:
  - action
  - evidence-1
  - justification
  - what
- id: paused
  call: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: sys-addr
  call: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  fn: _systemAddress()(address)
  is: '0x6abc5b95ae8317028e189ebafec8fa48ce573110'
  says: the system address the signature must match is set at the block
  for:
  - evidence-1
  - what
- id: sys-code
  code: '0x6abc5b95ae8317028e189ebafec8fa48ce573110'
  is: empty
  says: the system signer has no real code at the block
  for:
  - evidence-2
  - justification
  - what
- id: sys-code-tx
  code: '0x6abc5b95ae8317028e189ebafec8fa48ce573110'
  is: empty
  at: 26376695
  says: it had no code at the replay's block either
  for:
  - notes
- id: recover-call
  call: '0x0000000000000000000000000000000000000001'
  data: '0x5af4e00ba7e1e52150a9a5f0259a278e0311b96fa5497ea19905a560969e21d0000000000000000000000000000000000000000000000000000000000000001c064e9519fe230f85c7358c818ffb857e9ccddce7aeebde66656ba4cbc2e0dfed6a3afd41334e07e7a91d0be96b911a71c0d1fc42f5b7331429fe18b38c671e8a'
  is: '0x0000000000000000000000006abc5b95ae8317028e189ebafec8fa48ce573110'
  says: the signature in that mint recovers the stored system address
  for:
  - evidence-2
  - what
- id: spacecats
  code: '0x01efcc4ff10c319ee6d67f8bf7d569064fd37305'
  is: contract
  bytes: 163
  says: the ERC-1155 contract the mint calls has code at the block
  for:
  - what
- id: tx-tight
  tx: '0x7055ba4b6286d63b3d987fef479fd42dd53efd3468d484483facfafb03757c07'
  to: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  ok: true
  says: the mint was sent straight to this contract and succeeded
  for:
  - evidence-2
  - what
- id: replay-today
  replay: '0x7055ba4b6286d63b3d987fef479fd42dd53efd3468d484483facfafb03757c07'
  run: today
  ok: true
  says: the mint replays as sent under today's rules
  for:
  - evidence-2
  - justification
  - what
- id: replay-8151
  replay: '0x7055ba4b6286d63b3d987fef479fd42dd53efd3468d484483facfafb03757c07'
  run: eip8151
  ok: false
  says: the same mint reverts under EIP-8151 alone
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx-later
  tx: '0x3282144acd39435b2a366a16708e3f203ccf5b57c7170c3ac02efbea176c6c71'
  to: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  ok: true
  says: a later mint from the same sender succeeded at block 26,398,480
  for:
  - evidence-3
- id: mint-log
  logs: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  topic: '0x5a3358a3d27a5373c0df2604662088d37894d56b7cfd27f315770440f4e0d919'
  from: 26398480
  to: 26398480
  count: 1
  says: the last mint logged here is at block 26,398,480
  for:
  - evidence-3
- id: sender-code
  code: '0xb87c4158b4a5766d67aa8591064bbe5126823514'
  is: empty
  says: the sender is a plain account that sets its own gas limit
  for:
  - action
- id: window
  call: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  fn: _timestampWindow()(uint256)
  is: 180
  says: a signature is accepted only within 180 seconds of the block
  for:
  - notes
- id: price
  call: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  fn: _pricePerToken()(uint256)
  is: 3000000000000000
  says: a mint costs 0.003 ETH per token at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b158dfc9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: SpaceCatsMinting''s mint recovers the system address with all gas (no fixed amount), and a real mint
    of 2026-11-09 used 124,922 of its 126,001 gas with one signature: the 1,079 spare cannot cover the 3,100 a cold
    recovery adds, and the dossier''s eip8151 replay fails while today''s succeeds. Kept LOW, PQ-18 (breaks at activation),
    a candidate because the record has no eip8151_more_gas run, so the card gives no gas figure and says the fix
    rests on the code forwarding all gas. The sibling rotate-signer row stays in ruled_out. Refuter agreed; no corrections.
    Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the cited mint calls this contract directly with one signature, used 124,922 of 126,001 gas, and the recovery costs 3,100 more under EIP-8151, so 1,079 spare cannot cover it; no fixed gas in code"
  claims: "88a275adaeeedf910e5e4ae727bb13f471f8c802a46d6f45e4fcdf4d7a89a943"
related: []
---

## What happens

SpaceCatsMinting mints an ERC-1155 token for a signature from its stored system address; it is unpaused at the block, with the signer set. A real mint of 9 November succeeds as sent and reverts under EIP-8151, whose dearer recovery outruns the gas its sender gave; the signer has no real code.

## Evidence

- [mint](https://etherscan.io/address/0xb158dfc961a4caff5fcece489ea4c21bfd26a61e#code) recovers the caller's signature with the built-in recovery, which gets all gas left, and compares it with the stored system address.
- [This mint](https://etherscan.io/tx/0x7055ba4b6286d63b3d987fef479fd42dd53efd3468d484483facfafb03757c07) succeeded as sent and reverts when replayed under EIP-8151; its signer has no code.
- [A later mint](https://etherscan.io/tx/0x3282144acd39435b2a366a16708e3f203ccf5b57c7170c3ac02efbea176c6c71) landed at block 26,398,480, so mints still came in days before the block.

## Reviewer notes

### Mechanism

SpaceCatsMinting at 0xb158dfc9 is one 4,146-byte contract, no proxy. mint(uint256,uint256,uint256,uint256,bytes) (lines 61-67, payable, whenNotPaused) refuses a timestamp more than 180 seconds from the block (lines 68-72), then calls _validateSignature(msg.sender, ...) (line 73): the request is hashed from the caller, token, amount, nonce, timestamp, this address and the chain id (lines 195-205), wrapped as an Ethereum-signed message, recovered with ECDSA.recover and compared with _systemAddress (line 221). ECDSA.recover calls the built-in ecrecover (ECDSA.sol line 190), the runtime's only STATICCALL, given GAS. The mint then forwards msg.value to _withdrawAddress and calls _spaceCatsContract.mint (0x01efcc4f, 163 bytes at the block). At the block paused() is false, _systemAddress is 0x6abc5b95, the window is 180 seconds and the price 0.003 ETH. Transaction 0x7055ba4b (block 26,376,695, 2026-11-09) from 0xb87c4158 (no code) calls mint for token 12, amount 1, with one 65-byte signature and 0.003 ETH; it recovers 0x6abc5b95, the stored system address. The study's replay reproduces the receipt under today's rules and reverts under EIP-8151 alone, the signer still without code. A later mint from the same sender, 0x3282144a, succeeded. The record has no eip8151_more_gas run for 0x7055ba4b, so that more gas fixes it rests on the code giving the recovery all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in the code: the runtime has one STATICCALL and it takes GAS; the source calls the built-in recovery with no stipend.
- Ruled out: A failure caused by real code at the signer: 0x6abc5b95 has no code at the block or at the replay's block, so the plain EIP-8151 run is decided by the recovery's price.
- Ruled out: A bundled step that checks the same signer: the transaction calls this contract's mint with one 65-byte signature, and its receipt logs one ERC-1155 transfer and one Minted event.
- Ruled out: The family's other replay, 0x9020adc5, passes under EIP-8151 and fails only with real code placed at the signer: that is the system key's own migration notice, not this gas failure.
- Ruled out: A closed path: paused() is false at the block, the system address is set, and a mint landed at block 26,398,480.
- Ruled out: The system address's own migration notice (this address's row under rotate-signer-before-migrating): a separate issue, not folded here.
- Ruled out: Copies: the dossier lists one address running this code, so this card is this address alone.

### Questions

- Replay 0x7055ba4b6286d63b3d987fef479fd42dd53efd3468d484483facfafb03757c07 with run eip8151_more_gas: the dossier has none, so that more gas fixes it, and how much more this mint uses, are not measured; the card rests on the code giving the recovery all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
