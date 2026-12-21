---
id: contract-08d3df3f-rotate-signer-before-migrating
format: 2
title: NFT mint signer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the stored signer moves to real code; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08d3df3f1e2f642af6bff1473d101fa328de8258'
  code: bytecode
  code_url: https://etherscan.io/address/0x08d3df3f1e2f642af6bff1473d101fa328de8258#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6e3a17e9837d3940834dcf9a3b45a461a4fddb4a'
value:
  usd: 815
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSignerAddress before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x08d3df3f1e2f642af6bff1473d101fa328de8258'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the code carries OpenZeppelin ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: msgs
  bytecode: '0x08d3df3f1e2f642af6bff1473d101fa328de8258'
  has: 5369676e617574726520496e76616c6964
  says: the code rejects a signature that does not match with 'Signautre Invalid'
  for:
  - evidence-1
  - what
- id: signer
  storage: '0x08d3df3f1e2f642af6bff1473d101fa328de8258'
  slot: '0xc'
  is: '0x0000000000000000000000008c7291e33559a5837b6e9e1ec23e9ec496875fd7'
  says: the stored signer is set
  for:
  - justification
  - what
- id: signercode
  code: '0x8c7291e33559a5837b6e9e1ec23e9ec496875fd7'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: setter
  selector: '0x08d3df3f1e2f642af6bff1473d101fa328de8258'
  fn: setSignerAddress(address)
  says: the code has setSignerAddress, which replaces the signer
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x08d3df3f1e2f642af6bff1473d101fa328de8258'
  fn: owner()(address)
  is: '0x6e3a17e9837d3940834dcf9a3b45a461a4fddb4a'
  says: the owner is set
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x6e3a17e9837d3940834dcf9a3b45a461a4fddb4a'
  min: 35
  says: the owner is an account that sends transactions
  for:
  - notes
- id: pause
  call: '0x08d3df3f1e2f642af6bff1473d101fa328de8258'
  fn: PAUSE()(bool)
  is: false
  says: the sale is not paused
  for:
  - what
- id: burnpause
  call: '0x08d3df3f1e2f642af6bff1473d101fa328de8258'
  fn: BURN_PAUSE()(bool)
  is: false
  says: the gold claim is not paused
  for:
  - what
- id: cmp-0c
  bytecode: '0x08d3df3f1e2f642af6bff1473d101fa328de8258'
  has: 5b600c549091506001600160a01b0380831691161461105057
  says: the mint path loads slot 0x0c as an address and compares it with the recovered address, reverting on a mismatch
  for:
  - evidence-1
  - what
- id: set-0c
  bytecode: '0x08d3df3f1e2f642af6bff1473d101fa328de8258'
  has: 5b610c556127cb565b600c80546001600160a01b0383166001600160a01b0319909116179055
  says: setSignerAddress runs the owner check, then writes the new address into slot 0x0c
  for:
  - action
  - evidence-1
- id: onlyowner
  bytecode: '0x08d3df3f1e2f642af6bff1473d101fa328de8258'
  has: 5b6000546001600160a01b03163314611beb57
  says: the check at 0x27cb compares slot 0 (the owner) with CALLER
  for:
  - action
- id: no-1271
  bytecode: '0x08d3df3f1e2f642af6bff1473d101fa328de8258'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-08d3df3f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT contract (metagoldminersclub metadata): the paid mint and the gold claim accept
    only an ECDSA signature that recovers the signer stored in slot 0x0c, a key account; no ERC-1271. The owner,
    a live key account, replaces it with setSignerAddress. Re-rated from LOW to INFORMATIONAL PQ-17. The refuter
    agrees and confirmed the slot comparison and the setter in the bytecode, which the card now cites.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that pass on the node: plain ECDSA recovery compared with the signer in slot 0x0c, an owner-only setSignerAddress, and an EOA owner that has sent transactions. PQ-17 INFORMATIONAL with impact liveness and a rotate-first action follows the migration-notice rules."
  claims: "8ce33dc79c92f2097e577929232cf9c3d1af8a847701e900010c3f67ec69fade"
related: []
---

## What happens

This NFT contract accepts mints and gold claims only with an ECDSA signature from one stored signer key. If that key's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. Minting and claiming are open at the block.

## Evidence

- The [unverified code](https://etherscan.io/address/0x08d3df3f1e2f642af6bff1473d101fa328de8258#code) holds ECDSA recovery and rejects mints with 'Signautre Invalid'; the owner sets the signer with setSignerAddress.

## Reviewer notes

### Mechanism

Unverified code, read from a decompilation and confirmed in the bytecode: the mint path loads slot 0x0c and compares it with the recovered address; setSignerAddress writes slot 0x0c after the owner check. The payable mint (0x08dc9f42, mint(uint256,uint256,bytes)) and the gold claim (0xf50b965b) take a signature, recover it with OpenZeppelin ECDSA and revert with 'Signautre Invalid' or 'Payload Tampered' on mismatch. The signer is stored in slot 0x0c (0x8c7291e3...fd7, an account with no code). setSignerAddress (0x046dc166) rewrites slot 0x0c and is onlyOwner; owner() is an EOA that has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the code has no isValidSignature call; recovery is plain ECDSA (OpenZeppelin revert strings).
- Ruled out: Not a proxy, no copies; the address is used on its own.
- Ruled out: Paused: PAUSE() and BURN_PAUSE() are false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
