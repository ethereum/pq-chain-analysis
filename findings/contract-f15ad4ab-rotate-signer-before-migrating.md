---
id: contract-f15ad4ab-rotate-signer-before-migrating
format: 2
title: Pack openings stop if the authorisation signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: The owner can replace the signer first; once that account has real code, every pack opening reverts
  until it does.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf15ad4abb2a337f7a7f1f273e6f057b817a547b1'
  code: bytecode
  code_url: https://etherscan.io/address/0xf15ad4abb2a337f7a7f1f273e6f057b817a547b1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf10bdb5c58f6502ec68bd1089bc669ef34c8ddee'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 54
impact: liveness
action: Rotate the signer with the owner-only setter (0x7f30c216) before its account takes real code; pack openings
  revert for everyone.
evidence_level: bytecode
checks:
- id: signer
  call: '0xf15ad4abb2a337f7a7f1f273e6f057b817a547b1'
  data: '0xab5454db'
  is: '0x0000000000000000000000006df4132b066974d5c52cc9ce880524b23915178d'
  says: the stored signer, storage slot 2, is 0x6df4132b066974d5c52cc9ce880524b23915178d
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0xf15ad4abb2a337f7a7f1f273e6f057b817a547b1'
  fn: owner()(address)
  is: '0xf10bdb5c58f6502ec68bd1089bc669ef34c8ddee'
  says: the owner is 0xf10bdb5c58f6502ec68bd1089bc669ef34c8ddee, the contract that can replace the signer
  for:
  - action
  - justification
- id: owner-safe
  call: '0xf10bdb5c58f6502ec68bd1089bc669ef34c8ddee'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a multisig that needs two signatures to act
  for:
  - notes
- id: setter-owner
  call: '0xf15ad4abb2a337f7a7f1f273e6f057b817a547b1'
  data: '0x7f30c2160000000000000000000000006df4132b066974d5c52cc9ce880524b23915178d'
  from: '0xf10bdb5c58f6502ec68bd1089bc669ef34c8ddee'
  is: 0x
  says: the owner's call to the signer setter succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-other
  call: '0xf15ad4abb2a337f7a7f1f273e6f057b817a547b1'
  data: '0x7f30c2160000000000000000000000006df4132b066974d5c52cc9ce880524b23915178d'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: any other caller is refused by the signer setter
  for:
  - action
  - evidence-2
- id: signature
  call: '0xf15ad4abb2a337f7a7f1f273e6f057b817a547b1'
  data: '0x26de2dcc0000000000000000000000000000000000000000000000000000000000000019d096fead0710388e60395ae02e11fea3df964a022002089bff2d8888e05dcb92000000000000000000000000000000000000000000000000000000006ac8290800000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041f51896a8f41650e21cf4f059bc7a3bbf15aa638617d99f58a3ae2d29fac1ad5412627a1385949c3fe282567a24ec4dde1cac4ff6a8cf6c223aaac9dcd22c00e31c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5d0c187f4e1a4c6f07fb41f16c0452c95de4eb9f'
  at: 26150708
  is: 0x
  says: the real opening call succeeds one block before its transaction
  for:
  - evidence-1
  - what
- id: compared
  call: '0xf15ad4abb2a337f7a7f1f273e6f057b817a547b1'
  data: '0x26de2dcc0000000000000000000000000000000000000000000000000000000000000019d096fead0710388e60395ae02e11fea3df964a022002089bff2d8888e05dcb92000000000000000000000000000000000000000000000000000000006ac8290800000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041f51896a8f41650e21cf4f059bc7a3bbf15aa638617d99f58a3ae2d29fac1ad5412627a1385949c3fe282567a24ec4dde1cac4ff6a8cf6c223aaac9dcd22c00e31c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5d0c187f4e1a4c6f07fb41f16c0452c95de4eb9f'
  at: 26150708
  override:
    '0xf15ad4abb2a337f7a7f1f273e6f057b817a547b1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: Invalid authorization
  says: another address in the signer slot makes the same call revert
  for:
  - evidence-2
  - justification
  - what
- id: not-owner
  call: '0xf15ad4abb2a337f7a7f1f273e6f057b817a547b1'
  data: '0x26de2dcc0000000000000000000000000000000000000000000000000000000000000019d096fead0710388e60395ae02e11fea3df964a022002089bff2d8888e05dcb92000000000000000000000000000000000000000000000000000000006ac8290800000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041f51896a8f41650e21cf4f059bc7a3bbf15aa638617d99f58a3ae2d29fac1ad5412627a1385949c3fe282567a24ec4dde1cac4ff6a8cf6c223aaac9dcd22c00e31c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5d0c187f4e1a4c6f07fb41f16c0452c95de4eb9f'
  at: 26150708
  override:
    '0xf15ad4abb2a337f7a7f1f273e6f057b817a547b1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000f10bdb5c58f6502ec68bd1089bc669ef34c8ddee'
  reverts_with: Invalid authorization
  says: the owner's address in the signer slot is refused, so the compared key is not the owner
  for:
  - notes
- id: hash
  call: '0xf15ad4abb2a337f7a7f1f273e6f057b817a547b1'
  data: '0xfe8670290000000000000000000000005d0c187f4e1a4c6f07fb41f16c0452c95de4eb9f0000000000000000000000000000000000000000000000000000000000000019d096fead0710388e60395ae02e11fea3df964a022002089bff2d8888e05dcb92000000000000000000000000000000000000000000000000000000006ac82908'
  is: '0xf944dee510cb5a7e34fe5cf198d9b81be9e9ff711a368265b7a2fd3abb6b4862'
  says: the contract's own hash of caller, pack, commitment and deadline
  for:
  - evidence-1
- id: recover
  call: '0x0000000000000000000000000000000000000001'
  data: '0x1a4dc08b3ab929cc48d18948020531924fbdc3d60becee24397f5e38514bbf26000000000000000000000000000000000000000000000000000000000000001cf51896a8f41650e21cf4f059bc7a3bbf15aa638617d99f58a3ae2d29fac1ad5412627a1385949c3fe282567a24ec4dde1cac4ff6a8cf6c223aaac9dcd22c00e3'
  is: '0x0000000000000000000000006df4132b066974d5c52cc9ce880524b23915178d'
  says: the transaction's signature recovers to the stored signer
  for:
  - evidence-1
- id: signer-eoa
  code: '0x6df4132b066974d5c52cc9ce880524b23915178d'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0xf15ad4abb2a337f7a7f1f273e6f057b817a547b1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 signature check is in the code
  for:
  - what
- id: expired
  call: '0xf15ad4abb2a337f7a7f1f273e6f057b817a547b1'
  data: '0x26de2dcc0000000000000000000000000000000000000000000000000000000000000019d096fead0710388e60395ae02e11fea3df964a022002089bff2d8888e05dcb92000000000000000000000000000000000000000000000000000000006ac8290800000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041f51896a8f41650e21cf4f059bc7a3bbf15aa638617d99f58a3ae2d29fac1ad5412627a1385949c3fe282567a24ec4dde1cac4ff6a8cf6c223aaac9dcd22c00e31c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5d0c187f4e1a4c6f07fb41f16c0452c95de4eb9f'
  reverts_with: Authorization expired
  says: at the block the same signature is past its deadline
  for:
  - notes
- id: tx
  tx: '0x4a20fe8d6bc7f75ccf36f4b0e56bf49b3c935024acb9ffa1bb03bf9c650b633f'
  to: '0x5d0c187f4e1a4c6f07fb41f16c0452c95de4eb9f'
  ok: true
  says: the transaction that opened the pack succeeded
  for:
  - evidence-1
- id: commit
  call: '0xf15ad4abb2a337f7a7f1f273e6f057b817a547b1'
  data: '0x26de2dcc0000000000000000000000000000000000000000000000000000000000000019d096fead0710388e60395ae02e11fea3df964a022002089bff2d8888e05dcb92000000000000000000000000000000000000000000000000000000006ac8290800000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041f51896a8f41650e21cf4f059bc7a3bbf15aa638617d99f58a3ae2d29fac1ad5412627a1385949c3fe282567a24ec4dde1cac4ff6a8cf6c223aaac9dcd22c00e31c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5d0c187f4e1a4c6f07fb41f16c0452c95de4eb9f'
  at: 26150709
  reverts_with: Commit already exists
  says: in its own block the call finds the commitment already written
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f15ad4ab, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: 0xf15ad4ab (unverified code, bytecode evidence, candidate): a PQ-17 migration notice, kept. The card
    corrects the old claim: the address compared with the recovered signature is not the owner but the stored signer
    at slot 2, 0x6df4132b…, an EOA with no code, recovered from the real opening transaction''s own signature; putting
    the owner''s address in the slot makes the same call revert Invalid authorization. The only writer of slot 2
    is the owner-only setter 0x7f30c216, and the owner is a 2-of-2 Safe whose setter call succeeds, so the key can
    be rotated. If that signer''s account takes real code, every new opening reverts until it is replaced; the reveal
    path needs no signature, so nothing is locked. The card says the reveal of an already committed pack still works.
    INFORMATIONAL, PQ-17. The refuter agreed with no objection.'
- who: "reader-70"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds on the unverified code and the reads at the block: the opening call recovers the signature and requires the stored signer at slot 2 (the real transaction's signature recovers to 0x6df4132b, and putting the owner's address in the slot reverts Invalid authorization), the only writer of that slot is the owner-only setter and the owner is a 2-of-2 Safe whose call succeeds, and the reveal path needs no signature. A signer whose account takes real code stops opening packs until it is replaced, which is the PQ-17 notice; the code is unverified so the card is a candidate."
  claims: "de84fb1c14bc9261801d0e9fd32e3347a5966017a3fa2add71006d584edeb034"
related: []
---

## What happens

Pack holders open packs here with a signature from one stored key, which the owner can replace. Under EIP-8151 a signer whose account takes real code stops recovering, so pack openings revert until the owner sets a new key. An EIP-7702 delegation keeps working.

## Evidence

- [Opening transaction](https://etherscan.io/tx/0x4a20fe8d6bc7f75ccf36f4b0e56bf49b3c935024acb9ffa1bb03bf9c650b633f): its signature recovers to the stored signer; the call succeeds one block earlier.
- [The contract](https://etherscan.io/address/0xf15ad4abb2a337f7a7f1f273e6f057b817a547b1#code) recovers the signature, compares it with the stored signer; only the owner can replace it.
- [signer()](https://etherscan.io/address/0xf15ad4abb2a337f7a7f1f273e6f057b817a547b1#readContract) reads 0x6df4132b…, an account without code, so its signatures recover today.

## Reviewer notes

### Mechanism

The pack-opening call (selector 0x26de2dcc) takes a pack id, a commitment, a deadline and a 65-byte signature. It requires block.timestamp <= the deadline, no commitment yet for that pack, and an ERC-1155 balance of 1 for the caller on the cards contract 0x52d071ad456448867725db157be6668838b3ec9c. It hashes (caller, pack id, commitment, deadline) with the same internal function the view 0xfe867029 exposes, applies the eth_sign prefix, recovers with OpenZeppelin ECDSA (ecrecover, all gas forwarded) and requires the result to equal the address in storage slot 2. The getter 0xab5454db reads that slot; the setter 0x7f30c216 (onlyOwner) writes it. The owner is the 2-of-2 Safe 0xf10bdb5c58f6502ec68bd1089bc669ef34c8ddee, so two signers must act. No ERC-1271 selector is present. Under EIP-8151 ecrecover returns nothing once the recovered account has real code, ECDSA.recover reverts, and every opening fails until the owner sets another signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old claim that the compared address is the owner: with the owner's address in the signer slot the same call reverts 'Invalid authorization', and the owner is 0xf10b…, not the signer 0x6df4132b… (checks not-owner, signer, owner).
- Ruled out: a fixed gas amount: the recovery is a STATICCALL that forwards all gas, and the dossier lists no gas constant and no replays for this code.
- Ruled out: a signature another party relies on and the contract re-checks later: the signature is checked in the same call that writes the commitment (checks signature, compared).
- Ruled out: a direct path for the same act: no other function creates a commitment; the reveal and clear functions only act on an existing one, and the setter writes the signer slot.
- Ruled out: a closed or dormant path: the contract is in use, with 54 calls in the 90 days to the block, the last at block 26,152,890 (clearExpiredCommit for pack 25).
- Ruled out: an ERC-1271 path for a signer with code: the selector is absent (check no-1271).
- Ruled out: the signer already having real code: its account is empty at the block (check signer-eoa).
- Ruled out: other copies: this address alone runs this code at the block; copies are not read here.
- Ruled out: the overrides in checks compared and not-owner replace only storage slot 2 for the duration of the call (eth_call stateDiff), to show what the recovered address is compared with.
- Ruled out: a gas limit too tight for the change: the opening transaction used 142,274 of its 144,570 gas and a cold recovery costs up to 3,100 more under EIP-8151, but that limit belongs to the Safe transaction that calls this contract, not to this contract's code (which forwards all gas), and the dossier lists no replay, so no gas finding is made on this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
