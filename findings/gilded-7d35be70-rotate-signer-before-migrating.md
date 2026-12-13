---
id: gilded-7d35be70-rotate-signer-before-migrating
format: 2
title: Gilded mint signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop if the signer key moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f'
  name: Gilded
  code: bytecode
  code_url: https://etherscan.io/address/0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd6eb5d211513889d5840cdffa2c133b6af8f7441'
value:
  usd: 11
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new mint signer with setSigner before the current signer's account moves to real code.
evidence_level: executed
checks:
- id: good
  call: '0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f'
  data: '0x52200dfc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bdb29000000000000000000000000000000000000000000000000000000006afd10b300000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041080434b2f1a21564a42545dec1582bbcdfae13edaefb557a3badc775ffa26c8940eedd1c7a851d4c1f59e2a21d542556269e0453315440ac3353893b247f03781b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x00000000000000000000000017c5185167401ed00cf5f5b2fc97d9bbfdb7d025'
  is: 0x
  says: with slot 11 set to a test key, a mint signed by that key passes every guard at the block
  for:
  - evidence-1
  - justification
  - what
- id: bad
  call: '0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f'
  data: '0x52200dfc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bdb29000000000000000000000000000000000000000000000000000000006afd10b3000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000419cf126ca44bb3d03f9ca092b41a745483e7f42d1074f64f6c47d78b90cf479b660af611df2b37a39a676bcbc44feba5bff8e5c6612ad64aad677ea44d0d430c01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x00000000000000000000000017c5185167401ed00cf5f5b2fc97d9bbfdb7d025'
  reverts_with: '0x8baa579f'
  says: the same mint signed by a different key reverts with InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: real
  call: '0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f'
  data: '0x52200dfc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bdb29000000000000000000000000000000000000000000000000000000006afd10b300000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041080434b2f1a21564a42545dec1582bbcdfae13edaefb557a3badc775ffa26c8940eedd1c7a851d4c1f59e2a21d542556269e0453315440ac3353893b247f03781b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: 'without the override the test key''s signature is refused: the stored signer decides'
  for:
  - evidence-1
  - what
- id: signer
  call: '0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f'
  fn: signer()(address)
  is: '0x721a8a805ffb5cbd5d73141fb91df19d2cedc2d4'
  says: the stored mint signer
  for:
  - action
  - what
- id: signerslot
  storage: '0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f'
  slot: 11
  is: '0x000000000000000000000000721a8a805ffb5cbd5d73141fb91df19d2cedc2d4'
  says: slot 11 holds the signer the override replaces
  for:
  - notes
- id: signer-code
  code: '0x721a8a805ffb5cbd5d73141fb91df19d2cedc2d4'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: no1271
  selector: '0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: setter-owner
  call: '0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f'
  data: '0x6c19e7830000000000000000000000005975c152fe58cdcb7e25586a3c9b994a16dbb615'
  from: '0xd6eb5d211513889d5840cdffa2c133b6af8f7441'
  is: 0x
  says: the owner can set a new signer
  for:
  - action
  - evidence-2
  - justification
- id: setter-other
  call: '0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f'
  data: '0x6c19e7830000000000000000000000005975c152fe58cdcb7e25586a3c9b994a16dbb615'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: anyone else is refused (OwnableUnauthorizedAccount)
  for:
  - evidence-2
  - justification
- id: owner
  call: '0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f'
  fn: owner()(address)
  is: '0xd6eb5d211513889d5840cdffa2c133b6af8f7441'
  says: the owner
  for:
  - evidence-2
  - justification
- id: owner-code
  code: '0xd6eb5d211513889d5840cdffa2c133b6af8f7441'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xd6eb5d211513889d5840cdffa2c133b6af8f7441'
  min: 5
  says: the owner has sent transactions
  for:
  - evidence-2
- id: paused
  call: '0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f'
  fn: paused()(bool)
  is: false
  says: minting is not paused
  for:
  - what
- id: freeleft
  call: '0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f'
  fn: freeMintsLeft()(uint256)
  is: 1883
  says: free mints remain
  for:
  - what
- id: name
  call: '0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f'
  fn: name()(string)
  is: Gilded
  says: the token's name on chain
  for:
  - name
  - what
- id: treasury
  call: '0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f'
  fn: mintTreasury()(address)
  is: '0x923e06d8290414d45d673f4bf183d691c6c69452'
  says: where withdraw sends the ETH
  for:
  - whose
- id: withdraw-other
  call: '0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f'
  data: '0x3ccfd60b'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: only the owner can withdraw the ETH held
  for:
  - whose
- id: withdraw-owner
  call: '0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f'
  data: '0x3ccfd60b'
  from: '0xd6eb5d211513889d5840cdffa2c133b6af8f7441'
  is: 0x
  says: 'the owner''s withdraw succeeds: the ETH held is mint proceeds for the operator'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7d35be70, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gilded NFT (unverified): mintWithSignature mints free only with an ECDSA signature (no ERC-1271
    selector) from the signer in slot 11, which the owner, an EOA with nonce 5, replaces with setSigner. Executed
    eth_calls at the block show a test key''s signature passes every guard with slot 11 overridden and another key
    reverts InvalidSignature, so the path is live (not paused, 1,883 free mints left). Re-rated from LOW to an INFORMATIONAL
    migration notice (PQ-17): breaks only if the signer moves its account to real code; the owner can rotate first.
    whose is operator (owner-only withdraw). Author and refuter agree; no corrections by the reader.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: With slot 11 set to a test key its signed mint passes at the block and another key's reverts 0x8baa579f (good, bad, real); owner-only setSigner succeeds; not paused, 1,883 free mints left"
  claims: "26784a5eaf3da94d94709f0f1e76adab8926873a3722c3c7f9a7dc081ed2f9c0"
related: []
---

## What happens

The Gilded NFT contract's mintWithSignature mints only when its one stored signer key signed the request with ECDSA. Minting is open: it is not paused and 1,883 free mints are left. If that key's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- A [simulated mint](https://etherscan.io/address/0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f#code) passes with the stored signer's signature and reverts with InvalidSignature for any other key; the contract has no ERC-1271 check.
- [setSigner](https://etherscan.io/address/0x7d35be7010a3d3181f4bface4c4d9e24c5cd319f#code) replaces the signer key and only the owner, an ordinary account, can call it.

## Reviewer notes

### Mechanism

Unverified code (selector 0x52200dfc, mintWithSignature(uint256,uint256,uint256,bytes)). It is nonReentrant and whenNotPaused, requires block.timestamp <= deadline (third argument) <= block.timestamp + 600, an unused nonce (second argument), then hashes abi.encodePacked(msg.sender, arg0, nonce, deadline, address(this)), applies the EIP-191 prefix, recovers with OpenZeppelin ECDSA.recover (precompile 0x01) and compares with the signer in slot 11; mismatch reverts InvalidSignature (0x8baa579f). With arg0 = 0 and no value it takes the free path: per-block count below 100, one free mint per wallet, 2,000 free mints in all, supply cap 10,000. An eth_call at the block with slot 11 replaced by a test key, signed by that key, succeeds; the same signed by another key reverts 0x8baa579f, so every guard on the path passes at the block and only the key decides. setSigner(address) (0x6c19e783) is onlyOwner (reverts 0x118cdaa7 for others), refuses zero and writes slot 11; the owner 0xd6eb...7441 is an EOA with nonce 5. withdraw() is onlyOwner and sends the balance to mintTreasury.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: an unset or contract signer: signer() is 0x721a...c2d4, an account without code (nonce 0, never sent a transaction, so presumed live).
- Ruled out: a closed path: the simulated signed mint passes every guard at the block; the owner is a live EOA that can pause or change the signer.
- Ruled out: a direct path: publicMint(uint256) mints without a signature but reverts 0xcd1c8867 without payment; I could not simulate it with value through the checks, so the card does not claim it as an alternative to the free signed mint.
- Ruled out: copies: the dossier lists none; nothing called the address in the 90 days to the block (dossier lead, not a check).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
