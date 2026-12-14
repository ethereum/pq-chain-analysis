---
id: contract-535209ea-signed-shortcut-lost
format: 2
title: GWEI holders whose accounts take real code lose the permit path
status: candidate
severity: INFORMATIONAL
justification: Only the signed way to approve is lost, and only by an account moving to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x535209eaed2ab1133d9156f909c162dd5a76f1a5'
  code: bytecode
  code_url: https://etherscan.io/address/0x535209eaed2ab1133d9156f909c162dd5a76f1a5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 66
impact: liveness
action: Tell holders that permit stops once their account takes real code; approve from that account still grants
  the same allowance.
evidence_level: bytecode
checks:
- id: code-size
  code: '0x535209eaed2ab1133d9156f909c162dd5a76f1a5'
  is: contract
  bytes: 2756
  says: 2,756 bytes of code run at this address, where the token's own functions answer
  for:
  - notes
- id: name
  call: '0x535209eaed2ab1133d9156f909c162dd5a76f1a5'
  fn: name()(string)
  is: gwei.fun
  says: the token's name on chain is gwei.fun
  for:
  - what
- id: symbol
  call: '0x535209eaed2ab1133d9156f909c162dd5a76f1a5'
  fn: symbol()(string)
  is: GWEI
  says: the token's symbol is GWEI
  for:
  - what
- id: supply
  call: '0x535209eaed2ab1133d9156f909c162dd5a76f1a5'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is 1,000,000,000 GWEI at the block, not zero
  for:
  - notes
- id: sel-permit
  selector: '0x535209eaed2ab1133d9156f909c162dd5a76f1a5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: sel-approve
  selector: '0x535209eaed2ab1133d9156f909c162dd5a76f1a5'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x535209eaed2ab1133d9156f909c162dd5a76f1a5'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is not in the code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x535209eaed2ab1133d9156f909c162dd5a76f1a5'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector is not in the code either
  for:
  - evidence-3
  - what
- id: gas-forward
  bytecode: '0x535209eaed2ab1133d9156f909c162dd5a76f1a5'
  has: 6020604051602081039080840390855afa
  says: GAS sits right before the STATICCALL to the recovery precompile, so it gets all remaining gas
  for:
  - evidence-3
- id: permit-ok
  call: '0x535209eaed2ab1133d9156f909c162dd5a76f1a5'
  is: 0x
  data: '0xd505accf0000000000000000000000000bdc8ec1030f1814c002a8eb5f32f2d1040aa20300000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000003039ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c1b15e0f28afc3a6d1846a5be1a607a94664718da1a4a6a4a29b3d8f77513e6ce5ebc5629b9ac2e2679d4e81d1cdc77373309278e351e41f9baa47e142194d636'
  says: a permit for a fresh key's own address, signed with that key over the token's domain and nonce 0, is accepted
    at the block
  for:
  - evidence-1
  - what
- id: permit-wrong
  call: '0x535209eaed2ab1133d9156f909c162dd5a76f1a5'
  reverts_with: INVALID_SIGNER
  data: '0xd505accf0000000000000000000000000bdc8ec1030f1814c002a8eb5f32f2d1040aa20300000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000003039ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b499ff2bb840d46bccd987359bcaa72dd2942191f6ec906e7dcedda2d0f9d2e40213690924a481dde078f27d29d14924baaa68dd57596831afb5dc22c9ef9010e'
  says: the same permit with a signature from another key reverts INVALID_SIGNER, so the recovered address must
    equal the named holder
  for:
  - evidence-1
  - what
- id: permit-expired
  call: '0x535209eaed2ab1133d9156f909c162dd5a76f1a5'
  reverts_with: PERMIT_DEADLINE_EXPIRED
  data: '0xd505accf0000000000000000000000000bdc8ec1030f1814c002a8eb5f32f2d1040aa203000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: a permit whose deadline has passed is refused with PERMIT_DEADLINE_EXPIRED
  for:
  - notes
- id: approve-ok
  call: '0x535209eaed2ab1133d9156f909c162dd5a76f1a5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 12345
  from: '0x0bdC8Ec1030F1814C002a8eB5f32f2D1040aa203'
  is: true
  says: the holder's own address grants the same allowance with a direct approve call, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allow-slot
  storage: '0x535209eaed2ab1133d9156f909c162dd5a76f1a5'
  slot: '0x5edd6e0b5cf90bf9ebe900b5d86b87444f4d97b853810863f0b7db42ca298ed4'
  is: 0
  says: the fresh key's allowance for the spender is empty at the block
  for:
  - notes
- id: allow-read
  call: '0x535209eaed2ab1133d9156f909c162dd5a76f1a5'
  fn: allowance(address,address)(uint256)
  args:
  - '0x0bdC8Ec1030F1814C002a8eB5f32f2D1040aa203'
  - '0x1111111111111111111111111111111111111111'
  is: 12345
  override:
    '0x535209eaed2ab1133d9156f909c162dd5a76f1a5':
      stateDiff:
        '0x5edd6e0b5cf90bf9ebe900b5d86b87444f4d97b853810863f0b7db42ca298ed4': '0x0000000000000000000000000000000000000000000000000000000000003039'
  says: the allowance getter reads the storage slot that holds allowance[holder][spender]
  for:
  - what
- id: store-permit
  bytecode: '0x535209eaed2ab1133d9156f909c162dd5a76f1a5'
  has: 6001600160a01b039081165f9081526004602090815260408083208a851680855290835292819020899055
  says: after the signature check the permit path stores the value in the allowance mapping (slot 4) keyed by the
    recovered address and the spender
  for:
  - what
- id: store-approve
  bytecode: '0x535209eaed2ab1133d9156f909c162dd5a76f1a5'
  has: 335f8181526004602090815260408083206001600160a01b0387168085529252808320859055
  says: approve stores the value in the same allowance mapping (slot 4) keyed by the caller and the spender
  for:
  - action
  - evidence-2
  - what
- id: no-pause
  selector: '0x535209eaed2ab1133d9156f909c162dd5a76f1a5'
  fn: paused()
  absent: true
  says: no paused() selector is in the code
  for:
  - notes
- id: no-owner
  selector: '0x535209eaed2ab1133d9156f909c162dd5a76f1a5'
  fn: owner()
  absent: true
  says: no owner() selector is in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-535209ea, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GWEI (gwei.fun) 0x535209ea, unverified code read at the block: a plain ERC-20 with permit whose
    only ecrecover recovers the holder''s own signature and reverts INVALID_SIGNER for another holder, beside a
    direct approve; a permit signed by a fresh key is accepted at the block, approve returns true from an address
    with code, the supply is 1,000,000,000 GWEI, and no pause or owner selector exists. PQ-19 migration notice,
    INFORMATIONAL rather than the study''s LOW: a holder whose account takes real code loses only the signed way
    and keeps approve. The refuter re-read the code and re-ran the reads and agreed with no objection. The code
    is unverified, so the card is a candidate at bytecode evidence. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and reverts for another holder, a fresh key's permit is accepted at the block, and approve works from an address with code."
  claims: "261d984d335f066981332d53fc6aba832a83b11fa8e6a5dfd213429a861a7445"
related: []
---

## What happens

The GWEI token (gwei.fun) grants allowances by signed permit or by a direct approve call. Permit works at the block. An account that takes real code loses the signed way; an EIP-7702 delegation keeps working. The approve call still grants the same allowance, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0x535209eaed2ab1133d9156f909c162dd5a76f1a5#code) accepts a fresh key's ECDSA signature at the block and refuses a signature from another key for the same holder with INVALID_SIGNER.
- [approve](https://etherscan.io/address/0x535209eaed2ab1133d9156f909c162dd5a76f1a5#code) grants the same allowance from the holder's own address, with no signature.
- [The token's code](https://etherscan.io/address/0x535209eaed2ab1133d9156f909c162dd5a76f1a5#code) never asks the holder's account: no ERC-1271 function is present, and the recovery call gets all remaining gas.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode at the address. The dispatcher sends permit(address,address,uint256,uint256,uint8,bytes32,bytes32) to 0x550: it requires deadline >= block.timestamp ('PERMIT_DEADLINE_EXPIRED'), increments nonces[owner] (slot 5), builds keccak(0x1901 || DOMAIN_SEPARATOR() || keccak(PERMIT_TYPEHASH, owner, spender, value, nonce, deadline)) with the standard permit typehash, calls the recovery precompile with STATICCALL right after GAS (all remaining gas), requires the answer to be non-zero and equal to the owner argument ('INVALID_SIGNER'), then writes allowance[recovered][spender] = value in slot 4 and emits Approval. approve(spender, value) writes the same slot keyed by msg.sender. The runtime code's only external call is that STATICCALL, and its only SSTOREs are to slot 3 (balances), slot 4 (allowances) and slot 5 (nonces). Under EIP-8151 the recovery returns nothing once the owner's account has real code, so permit reverts INVALID_SIGNER for that holder, while approve from the same account still works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: the STATICCALL is preceded by GAS, so all remaining gas is forwarded; nothing fails with nobody migrating.
- Ruled out: a hidden fixed signer: the recovered address is compared with the owner argument of the call (a signature from another key reverts INVALID_SIGNER), and no function stores a key.
- Ruled out: a closed or dormant path: no pause or owner selector is in the code, the supply is 1,000,000,000 GWEI, and a valid signature is accepted in a simulated call at the block.
- Ruled out: another address running this code: the dossier's family holds one address, and this address answers name(), symbol() and totalSupply() itself.
- Ruled out: a real transaction to cite: the dossier has no traced transaction and no replay for this code, so the card rests on simulated calls at the block and on the bytecode, and stays a candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
