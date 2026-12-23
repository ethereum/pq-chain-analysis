---
id: contract-d79a595f-rotate-signer-before-migrating
format: 2
title: Meme Kombat staking withdrawals stop if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can then replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd79a595f839d020eb6c9d921c82d32d8e8291e39'
  code: bytecode
  code_url: https://etherscan.io/address/0xd79a595f839d020eb6c9d921c82d32d8e8291e39#code
  proxy_of: '0x7085ca1a3882e57df6431c8e562162ba9817b960'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbce284e5b3197c082633b349df23c285a9453808'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the withdrawal signer with setSigner before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: recover-compare
  bytecode: '0x7085ca1a3882e57df6431c8e562162ba9817b960'
  has: 60ca546001600160a01b039081169116146104db57
  says: the withdrawal compares the recovered address with the signer stored in slot 0xca and continues only if
    they are equal
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x7085ca1a3882e57df6431c8e562162ba9817b960'
  has: 4d4b3a20696e76616c6964207369676e6174757265
  says: 'the code carries the revert reason MK: invalid signature'
  for:
  - evidence-1
- id: eth-signed
  bytecode: '0x7085ca1a3882e57df6431c8e562162ba9817b960'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the withdrawal hash is an Ethereum Signed Message, an ECDSA signature
  for:
  - evidence-1
- id: withdraw-to-caller
  bytecode: '0x7085ca1a3882e57df6431c8e562162ba9817b960'
  has: 6105343360c9546001600160a01b0316908561
  says: after the signature matches, the withdrawal transfers the token at slot 0xc9 to the caller
  for:
  - what
- id: deposit-from-caller
  bytecode: '0x7085ca1a3882e57df6431c8e562162ba9817b960'
  has: 3360c9546001600160a01b03169030
  says: a deposit moves the token at slot 0xc9 from the caller to the contract
  for:
  - what
  - whose
- id: set-signer-code
  bytecode: '0x7085ca1a3882e57df6431c8e562162ba9817b960'
  has: 5b6102c7610988565b60ca80546001600160a01b031916
  says: setSigner passes the owner check and writes the new signer into slot 0xca
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0x7085ca1a3882e57df6431c8e562162ba9817b960'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: signer
  storage: '0xd79a595f839d020eb6c9d921c82d32d8e8291e39'
  slot: '0xca'
  is: '0x51f1ae70232d5060724615974fb95536407d05a6'
  says: the stored withdrawal signer at the block
  for:
  - what
- id: signer-code
  code: '0x51f1ae70232d5060724615974fb95536407d05a6'
  is: empty
  says: the signer has no code at the block, so its signatures count today
  for:
  - notes
- id: owner
  call: '0xd79a595f839d020eb6c9d921c82d32d8e8291e39'
  fn: owner()(address)
  is: '0x023560068275243e7affe81577a5096664bf8dd1'
  says: the owner at the block
  for:
  - action
  - evidence-2
- id: owner-code
  code: '0x023560068275243e7affe81577a5096664bf8dd1'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-live
  nonce: '0x023560068275243e7affe81577a5096664bf8dd1'
  is: 219
  says: the owner has sent 219 transactions
  for:
  - notes
- id: rotate-owner
  call: '0xd79a595f839d020eb6c9d921c82d32d8e8291e39'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x023560068275243e7affe81577a5096664bf8dd1'
  is: 0x
  says: setSigner called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0xd79a595f839d020eb6c9d921c82d32d8e8291e39'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody but the owner can replace the signer
  for:
  - justification
- id: paused
  call: '0xd79a595f839d020eb6c9d921c82d32d8e8291e39'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: token
  call: '0xd79a595f839d020eb6c9d921c82d32d8e8291e39'
  fn: token()(address)
  is: '0x9fdfb933ee990955d3219d4f892fd1f786b47c9b'
  says: the token the contract takes and pays
  for:
  - what
- id: token-name
  call: '0x9fdfb933ee990955d3219d4f892fd1f786b47c9b'
  fn: name()(string)
  is: Meme Kombat
  says: the token is Meme Kombat
  for:
  - evidence-2
  - what
- id: held
  call: '0x9fdfb933ee990955d3219d4f892fd1f786b47c9b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd79a595f839d020eb6c9d921c82d32d8e8291e39'
  is: '44447110645322037098055470'
  says: the proxy holds about 44.4 million MK (18 decimals)
  for:
  - evidence-2
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-d79a595f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row (proxy running 0x7085ca1a). PQ-17 INFORMATIONAL, filed as a candidate because the implementation
    is unverified (bytecode evidence): Meme Kombat staking withdraw recovers through precompile 0x01 with all gas
    and compares only with the signer in slot 0xca, no ERC-1271 branch; the live owner (also the proxy admin''s
    owner) can setSigner. Holds about 44.4 million unpriced MK deposited by users. The refuter disassembled the
    code independently and agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source or the disassembled code and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored key or role, no ERC-1271 path exists, and the stated party can replace the key or upgrade as the calls show; candidates keep their open questions; no other card covers this address."
  claims: "9f3a34ffcdd2e9d6aa7081c0667004d6673290e880ed3d4fd950b37a03da059d"
related: []
---

## What happens

This contract holds Meme Kombat (MK) tokens that users deposit, and pays withdrawals on an ECDSA signature from one stored signer. If the signer's account takes real code, withdrawals stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [withdrawal code](https://etherscan.io/address/0x7085ca1a3882e57df6431c8e562162ba9817b960#code) compares the recovered address with the stored signer and reverts with "MK: invalid signature" otherwise.
- The [proxy](https://etherscan.io/address/0xd79a595f839d020eb6c9d921c82d32d8e8291e39#readProxyContract) holds about 44.4 million MK, and its owner can call setSigner.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code at 0x7085…b960; read from its bytecode. withdraw(uint256,uint256,bytes) (0x744fb6ca) increments the caller's nonce (mapping at slot 0xcd), hashes the contract's address, the caller, the nonce and the arguments, adds the Ethereum Signed Message prefix and recovers with ECDSA (staticcall to 0x01 with all gas). At 0x487 it compares the result with slot 0xca and reverts with "MK: invalid signature" when they differ; otherwise it transfers the token at slot 0xc9 to the caller (0x521). deposit(uint256) pulls the token from the caller into the contract (0x7a1). setSigner(address) (0x6c19e783, code at 0x2bf) is onlyOwner (slot 0x65 compared with the caller at 0x988) and writes slot 0xca. At the block slot 0xca is 0x51f1…05a6, an account without code; the owner is 0x0235…8dd1, an account without code that has sent 219 transactions, and it also owns the proxy admin 0xbce2…3808. The contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the final ERC-1271 selector 0x1626ba7e is absent from the code, and the only check is equality with slot 0xca.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile passes all remaining gas (GAS before STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an unset or contract signer: slot 0xca holds an address without code at the block.
- Ruled out: an unreachable setter: an eth_call of setSigner from the owner succeeds, and from another address reverts with the Ownable message.
- Ruled out: a not-in-use proxy: the proxy holds about 44.4 million MK at the block and is initialized (owner, token and signer set).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
