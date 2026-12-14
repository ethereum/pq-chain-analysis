---
id: contract-6adc9278-signed-shortcut-lost
format: 2
title: RocketFuel holders whose accounts take real code lose signed permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the holder's own signed shortcut is lost; the holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6adc92789c4829a5ea89ccb8ec8c5b5a9150369d'
  code: bytecode
  code_url: https://etherscan.io/address/0x6adc92789c4829a5ea89ccb8ec8c5b5a9150369d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7a7049709782ce7e648c54651c4d04c1599ebcb9'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-selector
  selector: '0x6adc92789c4829a5ea89ccb8ec8c5b5a9150369d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: permit-typehash
  bytecode: '0x6adc92789c4829a5ea89ccb8ec8c5b5a9150369d'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - what
- id: permit-ok
  call: '0x6adc92789c4829a5ea89ccb8ec8c5b5a9150369d'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c5784961faf5009af5836bdfdc9f3b07ff73fd568861c328fd63d08d9c138289a0085eb6b9aeb6846b78067e1ef2fe38c3f4f6d4d6efb72314aa4c9dd9ab36c88'
  is: 0x
  says: a permit ECDSA-signed by a test key for its own address is accepted at the block
  for:
  - justification
  - what
- id: permit-signer
  call: '0x6adc92789c4829a5ea89ccb8ec8c5b5a9150369d'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c5784961faf5009af5836bdfdc9f3b07ff73fd568861c328fd63d08d9c138289a0085eb6b9aeb6846b78067e1ef2fe38c3f4f6d4d6efb72314aa4c9dd9ab36c88'
  reverts_with: '0x4b800e460000000000000000000000008f5e09c7a52449be47624266b1b649d5ca8bb69e000000000000000000000000000000000000000000000000000000000000dead'
  says: a permit whose recovered address differs from the owner reverts with ERC2612InvalidSigner(recovered, owner)
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x6adc92789c4829a5ea89ccb8ec8c5b5a9150369d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner's account through ERC-1271
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0x6adc92789c4829a5ea89ccb8ec8c5b5a9150369d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: 'true'
  says: a holder sets an allowance by calling approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x6adc92789c4829a5ea89ccb8ec8c5b5a9150369d'
  fn: totalSupply()(uint256)
  is: '888000000000000000000000000'
  says: 888,000,000 RKFL exist in total
  for:
  - whose
- id: owner
  call: '0x6adc92789c4829a5ea89ccb8ec8c5b5a9150369d'
  fn: owner()(address)
  is: '0x7a7049709782Ce7e648C54651c4D04C1599EbCb9'
  says: the token's owner is the contract at 0x7a70...cb9
  for:
  - whose
- id: owner-balance
  call: '0x6adc92789c4829a5ea89ccb8ec8c5b5a9150369d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7a7049709782ce7e648c54651c4d04c1599ebcb9'
  is: '388000000000000000000000000'
  says: the owner holds 388,000,000 RKFL
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6adc9278, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: self-balance=0 does not back ''users''; the owner 2-of-5 Safe holds 388,000,000 of 888,000,000
    RKFL (43.7%), so whose should be mixed, or backed by a check that the affected balances are users'' (the card
    was edited after this answer)'
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: RocketFuel permit is ECDSA-only and not stopped by pause, direct
    approve open. The refuter''s objection (whose) is resolved: whose is mixed, backed by the owner Safe''s balance
    and totalSupply; reopened once to fix a check''s wording.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "b763aaa875e9dac2d4c6f180704f7f7476edccfe6cd680678744de62a8fc2b95"
related: []
---

## What happens

RocketFuel lets a holder approve a spender by an ECDSA-signed permit, accepted only if it recovers the holder. Permit is live: a fresh signed permit is accepted at the block. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [Bytecode](https://etherscan.io/address/0x6adc92789c4829a5ea89ccb8ec8c5b5a9150369d#code): a permit with a wrong signer reverts with the recovered address; no ERC-1271 call exists.
- [Bytecode](https://etherscan.io/address/0x6adc92789c4829a5ea89ccb8ec8c5b5a9150369d#code): approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

Unverified code; judged from the bytecode and calls at the block. The code holds the EIP-2612 permit selector and typehash and behaves like OpenZeppelin ERC20Permit: a permit signed with a test key for that key's own address succeeds in an eth_call at the block (returns empty, no revert), and the same signature submitted for another owner reverts with ERC2612InvalidSigner(recovered, owner) (0x4b800e46), which shows ECDSA recovery compared with the owner argument. The ERC-1271 selector isValidSignature(bytes32,bytes) is absent from the code, so an owner whose account has real code is not asked another way; under EIP-8151 its recovery returns nothing and its permits revert. approve (0x095ea7b3) sets the caller's allowance directly; an eth_call from a non-blacklisted address returns true. The owner (a contract at 0x7a70...cb9) can pause and blacklist; whether pause also gates permit was not read. The token holds none of its own tokens and no ETH; of the 888,000,000 RKFL supply, the owner (a 2-of-5 Safe) holds 388,000,000 and other holders the rest.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: the isValidSignature(bytes32,bytes) selector is absent from the runtime code.
- Ruled out: a fixed gas amount: the decompiled code shows no constant gas given to the precompile, and a valid permit succeeds in an eth_call at the block.
- Ruled out: a rechecked signature: permit consumes the signature at once (nonce-based EIP-2612); nothing is checked later.
- Ruled out: copies: the dossier lists none; the code hash read matches the dossier's (0xd197a852...93ae).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
