---
id: contract-3fc4e774-signed-shortcut-lost
format: 2
title: 8biticon NFT holders lose relayed meta-transactions, keep direct calls
status: candidate
severity: INFORMATIONAL
justification: 'Only the relayed path is lost: any user can still call the contract directly for the same act.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3fc4e77484bfd2397dbed70865aae00174eeb7b6'
  code: bytecode
  code_url: https://etherscan.io/address/0x3fc4e77484bfd2397dbed70865aae00174eeb7b6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x33ac47454b2361a1fb80d0f26d56e7673252a249'
value:
  usd: 1592
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Tell 8biticon holders to call the contract directly instead of signing meta-transactions once their accounts
  take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x3fc4e77484bfd2397dbed70865aae00174eeb7b6'
  fn: name()(string)
  is: 8biticon
  says: the contract is the 8biticon NFT
  for:
  - what
- id: metatx
  selector: '0x3fc4e77484bfd2397dbed70865aae00174eeb7b6'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8) is in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-match
  bytecode: '0x3fc4e77484bfd2397dbed70865aae00174eeb7b6'
  has: 5369676e657220616e64207369676e617475726520646f206e6f74206d617463
  says: the code reverts with 'Signer and signature do not match' when the recovered address differs from the named
    user
  for:
  - evidence-1
  - justification
  - what
- id: exec-fail
  bytecode: '0x3fc4e77484bfd2397dbed70865aae00174eeb7b6'
  has: 46756e6374696f6e2063616c6c206e6f74207375636365737366756c
  says: the relayed call is executed and reverts with 'Function call not successful' if it fails
  for:
  - what
- id: msgsender
  bytecode: '0x3fc4e77484bfd2397dbed70865aae00174eeb7b6'
  has: 6000333014156127d857
  says: _msgSender takes msg.sender unless the caller is the contract itself
  for:
  - action
  - justification
  - what
- id: direct-mint
  tx: '0x6322762eb89c921a96d99c3cdb605e02387db84ace95ca6d487ad00cc90c4080'
  to: '0x3fc4e77484bfd2397dbed70865aae00174eeb7b6'
  ok: true
  says: a holder minted by a direct call to 0x3d6f5d70
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x3fc4e77484bfd2397dbed70865aae00174eeb7b6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no ERC-1271 path
  for:
  - notes
- id: owner-eoa
  code: '0x33ac47454b2361a1fb80d0f26d56e7673252a249'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-payment
  call: '0x3fc4e77484bfd2397dbed70865aae00174eeb7b6'
  fn: payments(address)(uint256)
  args:
  - '0x33ac47454b2361a1fb80d0f26d56e7673252a249'
  is: '850000000000000000'
  says: 0.85 ETH of the balance is owed to the owner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3fc4e774, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: 0.85 of the 0.8822 ETH held is owed to the owner (payments(owner)), the team''s mint proceeds;
    the card should say so instead of ''whose funds not established'''
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 8biticon NFT (unverified): executeMetaTransaction relays a user''s ECDSA-signed call, and every
    function stays reachable directly (_msgSender falls back to msg.sender). No ERC-1271 path, not paused, and the
    direct mint was confirmed at the block. Re-rated LOW -> INFORMATIONAL PQ-19. Candidate on bytecode evidence.
    The refuter objected that whose should be operator, since 0.85 ETH of the 0.8822 ETH held is payments(owner).
    The reader keeps whose empty with the open question: who is owed the other 0.0322 ETH is not established (AGENTS.md:
    leave a field empty when not sure).'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires recovered signer == userAddress (revert string in code); _msgSender returns msg.sender for direct calls, and a direct mint tx succeeded"
  claims: "582d43edb4af5d1e3354bc27ec400d8615c378f777a8f01572d70ea03c234d5a"
related: []
---

## What happens

The 8biticon NFT contract runs a call on a user's behalf when a relayer brings that user's ECDSA signature. A user whose account takes real code can no longer sign for it; an EIP-7702 delegation keeps working, and a direct call does the same act.

## Evidence

- [Bytecode](https://etherscan.io/address/0x3fc4e77484bfd2397dbed70865aae00174eeb7b6#code): executeMetaTransaction reverts with "Signer and signature do not match" unless the recovered address is the named user.
- [A direct mint](https://etherscan.io/tx/0x6322762eb89c921a96d99c3cdb605e02387db84ace95ca6d487ad00cc90c4080) by a holder's own account succeeded without any signature.

## Reviewer notes

### Mechanism

Unverified bytecode. executeMetaTransaction (0x0c53c51c) rebuilds an EIP-712 digest, recovers the signer with the ecrecover precompile (STATICCALL at 0x297a), requires it non-zero ("NativeMetaTransaction: INVALID_SIGNER") and equal to the userAddress argument ("Signer and signature do not match"), bumps the user's nonce (getNonce 0x2d0335ab) and calls address(this) with the function data plus the user's address appended; a failed inner call reverts with "Function call not successful". _msgSender (0x2782: CALLER ADDRESS EQ ISZERO) returns msg.sender for every call not from the contract itself, so a user can call any function directly. The owner 0x33ac...a249 is an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: the bytecode holds no isValidSignature selector (0x1626ba7e absent).
- Ruled out: address constants: the code has no PUSH20 address constant; its four PUSH20 values are ASCII (revert texts and 'action(uint256 nonce'). The only other external call reads an external registry (proxies(address), 0xc4552791) at the address stored in slot 17, 0xa5409ec958c83c3f309868babaca7c86dcb077c1; not the OpenSea registry (different address), and not checked as a signer path.
- Ruled out: a fault that rests on the owner's key: owner() is an account with no code; owner functions and the owner's pull payment (payments(owner) = 0.85 ETH) are direct calls.

### Questions

- Who is owed the 0.0322 ETH the contract holds beyond the owner's 0.85 ETH pull payment? Only the payments' deposit events list the payees; this decides whose.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
