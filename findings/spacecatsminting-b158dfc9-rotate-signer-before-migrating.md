---
id: spacecatsminting-b158dfc9-rotate-signer-before-migrating
format: 2
title: SpaceCatsMinting stops minting if its system signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the system signer's account takes real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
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
action: Replace the system signer with setSystemAddress before that signer's account takes real code.
evidence_level: executed
checks:
- id: mint-validates
  source: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  file: project/contracts/minting/SpaceCatsMinting.sol
  line: 73
  has: _validateSignature(msg.sender, tokenId, amount, nonce, timestamp, signature);
  says: mint checks the caller's signature before it takes payment or mints
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  file: project/contracts/minting/SpaceCatsMinting.sol
  line: 221
  has: return signedHash.recover(signature) == _systemAddress;
  says: the recovered address must equal the stored system address
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer comes from the built-in recovery, which EIP-8151 changes
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: setter
  source: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  file: project/contracts/minting/SpaceCatsMinting.sol
  lines:
  - 156
  - 160
  has: function setSystemAddress(address systemAddress) external onlyOwner
  says: setSystemAddress replaces the stored key; only the owner can call it
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  fn: owner()(address)
  is: '0xc1c51f903cfa15481fe06958fd8e163d15ad65ab'
  says: the owner that can call the setter at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0xc1c51f903cfa15481fe06958fd8e163d15ad65ab'
  is: empty
  says: the owner is a plain account, not a contract with no way to call
  for:
  - action
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0xc1c51f903cfa15481fe06958fd8e163d15ad65ab'
  is: 8
  says: the owner's key has sent transactions, so it is live
  for:
  - action
  - evidence-3
- id: system
  call: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  fn: _systemAddress()(address)
  is: '0x6abc5b95ae8317028e189ebafec8fa48ce573110'
  says: the key the signature must match is set at the block
  for:
  - what
- id: system-code
  code: '0x6abc5b95ae8317028e189ebafec8fa48ce573110'
  is: empty
  says: the system signer has no code at the block, so its signatures recover today
  for:
  - justification
  - what
- id: recover-call
  call: '0x0000000000000000000000000000000000000001'
  data: '0x25cc7a8ed6d96bc92f4b312bf0b7cef8e8d3747d1e474c64973fc02fdfb0bf31000000000000000000000000000000000000000000000000000000000000001c317dd10e5e25f9e40048d5dac70b9654007daf2d834dd557ff8847a61b1ae32c10892a932cae4b2df4b2d0daa63bf1112fa2830d7e610b379e1c103b08deed33'
  is: '0x0000000000000000000000006abc5b95ae8317028e189ebafec8fa48ce573110'
  says: the signature in that mint recovers the stored system address
  for:
  - evidence-2
- id: tx
  tx: '0x9020adc51198a464cb34c82d77ef5d6946a8e9101681a1176bdf11f8e92fb0ff'
  to: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  ok: true
  says: the mint was sent straight to this contract and succeeded
  for:
  - evidence-2
- id: replay-8151
  replay: '0x9020adc51198a464cb34c82d77ef5d6946a8e9101681a1176bdf11f8e92fb0ff'
  run: eip8151
  ok: true
  says: the same mint still succeeds under EIP-8151 when nobody migrates
  for:
  - notes
- id: replay-code
  replay: '0x9020adc51198a464cb34c82d77ef5d6946a8e9101681a1176bdf11f8e92fb0ff'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer under EIP-8151 the mint reverts
  for:
  - evidence-2
  - justification
  - what
- id: replay-delegated
  replay: '0x9020adc51198a464cb34c82d77ef5d6946a8e9101681a1176bdf11f8e92fb0ff'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer the mint still succeeds
  for:
  - evidence-2
  - what
- id: replay-tight
  replay: '0x7055ba4b6286d63b3d987fef479fd42dd53efd3468d484483facfafb03757c07'
  run: eip8151
  ok: false
  says: 'a mint of 2026-11-09 fails under EIP-8151 as sent, on its sender''s gas limit: the separate issue on this
    address'
  for:
  - notes
- id: paused
  call: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: mint-log
  logs: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  topic: '0x5a3358a3d27a5373c0df2604662088d37894d56b7cfd27f315770440f4e0d919'
  from: 26398480
  to: 26398480
  count: 1
  says: a mint logged here at block 26,398,480
  for:
  - notes
- id: gas-all
  bytecode: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 given GAS, no fixed amount
  for:
  - notes
- id: system-mint
  source: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  file: project/contracts/minting/SpaceCatsMinting.sol
  lines:
  - 97
  - 105
  has: _validateSignature(to, tokenId, amount, nonce, timestamp, signature);
  says: systemMint also requires a signature recovering to the stored key
  for:
  - notes
- id: window
  call: '0xb158dfc961a4caff5fcece489ea4c21bfd26a61e'
  fn: _timestampWindow()(uint256)
  is: 180
  says: a signature is accepted only within 180 seconds of the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b158dfc9-2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SpaceCatsMinting''s mint recovers with ECDSA and requires the stored system address (0x6abc5b95,
    no code), which setSystemAddress (onlyOwner) replaces; the owner is a live EOA (nonce 8). The path is live at
    the block (unpaused, a mint logged at block 26,398,480). Re-rated LOW to INFORMATIONAL (migration notice, PQ-17),
    confirmed from source. The sibling PQ-18 tight-gas card on this address is a separate issue. Refuter agreed;
    it recomputed the mint''s recovery and checked the setter, the owner, the pause and the no-1271 bytecode. Checked
    with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint recovers with ECDSA and compares with the stored system address, which a live owner can replace; no ERC-1271; the cited mint succeeds today and reverts only with real code at the signer"
  claims: "e6257fdc9f5cb64ed4a122a0ca2ec049c8c5a8170f33179688e947ae07f7e5b0"
related: []
---

## What happens

SpaceCatsMinting mints an ERC-1155 token on a signature from the system signer it stores. It is unpaused at the block, with that key set. If that signer takes real code, its signatures stop counting and the mint refuses them until the owner sets another key; an EIP-7702 delegation still works.

## Evidence

- [mint](https://etherscan.io/address/0xb158dfc961a4caff5fcece489ea4c21bfd26a61e#code) recovers the caller's signature with the built-in recovery and accepts only the stored system signer.
- [This mint](https://etherscan.io/tx/0x9020adc51198a464cb34c82d77ef5d6946a8e9101681a1176bdf11f8e92fb0ff) succeeded; with real code at its signer it reverts, and an EIP-7702 delegation works.
- [The owner](https://etherscan.io/address/0xc1c51f903cfa15481fe06958fd8e163d15ad65ab) has no code and can replace the key with setSystemAddress.

## Reviewer notes

### Mechanism

mint(uint256,uint256,uint256,uint256,bytes) (SpaceCatsMinting.sol, lines 61-67, payable, whenNotPaused) refuses a timestamp more than 180 seconds from the block (lines 68-71) and calls _validateSignature(msg.sender, ...) (line 73). That hashes the caller, token, amount, nonce, timestamp, this address and the chain id (lines 195-205), wraps it as an Ethereum-signed message and recovers it with ECDSA.recover, comparing the result with _systemAddress (line 221). ECDSA.recover calls the built-in ecrecover (ECDSA.sol line 190), the runtime's only STATICCALL, given GAS. systemMint (lines 90-110) also requires msg.sender == _systemAddress and a signature recovering to it (line 105), so it is no way round for a signer with real code. setSystemAddress (lines 156-160, onlyOwner) replaces the key; owner() at the block is 0xc1c51f903cfa15481fe06958fd8e163d15ad65ab, an account without code that has sent 8 transactions. At the block paused() is false and _systemAddress is 0x6abc5b95ae8317028e189ebafec8fa48ce573110, an account without code. A mint landed at block 26,398,480. The replay of 0x9020adc5 succeeds today and under EIP-8151, fails with real code at the signer and succeeds with a 7702 delegation there.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the runtime's one STATICCALL is given GAS, so no stipend starves the recovery.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code, and _isValidSignature only recovers and compares.
- Ruled out: a direct call that spares the signature: systemMint also requires a signature recovering to the stored key (line 105), so a signer with real code cannot mint through it.
- Ruled out: a closed path: paused() is false at the block, the system address is set, and a mint landed at block 26,398,480.
- Ruled out: the signer already having code: 0x6abc5b95ae8317028e189ebafec8fa48ce573110 has none at the block, so its signatures recover today.
- Ruled out: nothing breaking at activation: the same mint replays under EIP-8151 with nobody migrating; the sender's gas limit on the mint of 2026-11-09 (0x7055ba4b) fails as sent and is a separate issue on this address, not folded into this notice.
- Ruled out: copies: the dossier lists one address running this code, so this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
