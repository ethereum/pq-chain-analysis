---
id: anima-86dc327d-signed-shortcut-lost
format: 2
title: Anima holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86dc327d0eee4f03549ffed9f2e4907b0a13316a'
  name: Anima
  code: bytecode
  code_url: https://etherscan.io/address/0x86dc327d0eee4f03549ffed9f2e4907b0a13316a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: code
  code: '0x86dc327d0eee4f03549ffed9f2e4907b0a13316a'
  is: contract
  bytes: 4131
  says: the address holds its own runtime code, so this code is what runs here
  for:
  - notes
- id: name
  call: '0x86dc327d0eee4f03549ffed9f2e4907b0a13316a'
  fn: name()(string)
  is: Anima
  says: the token calls itself Anima
  for:
  - name
  - what
- id: supply
  call: '0x86dc327d0eee4f03549ffed9f2e4907b0a13316a'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the whole supply is issued at the block
  for:
  - notes
- id: permit-fn
  selector: '0x86dc327d0eee4f03549ffed9f2e4907b0a13316a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit entry
  for:
  - what
- id: approve-fn
  selector: '0x86dc327d0eee4f03549ffed9f2e4907b0a13316a'
  fn: approve(address,uint256)
  says: the code has a direct approve entry
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0x86dc327d0eee4f03549ffed9f2e4907b0a13316a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - action
  - what
- id: no-1271-legacy
  selector: '0x86dc327d0eee4f03549ffed9f2e4907b0a13316a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: permit-typehash
  bytecode: '0x86dc327d0eee4f03549ffed9f2e4907b0a13316a'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code carries the EIP-2612 permit typehash
  for:
  - evidence-1
  - what
- id: ecrecover-gas
  bytecode: '0x86dc327d0eee4f03549ffed9f2e4907b0a13316a'
  has: 60015afa
  says: the one ecrecover call is given all remaining gas, not a fixed amount
  for:
  - what
- id: permit-ok
  call: '0x86dc327d0eee4f03549ffed9f2e4907b0a13316a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 2000000000
  - 28
  - '0xf954103d16739078c01150d3ffe1a7e3df9ce80318e09ad9d1250a64f68b299a'
  - '0x4f7011cae92a6f02fddc580b88715ca2b6a224d26e71eab020ea62a3a9554bc5'
  is: 0x
  says: a valid permit signature for its owner is accepted at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x86dc327d0eee4f03549ffed9f2e4907b0a13316a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000003'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 2000000000
  - 28
  - '0xf954103d16739078c01150d3ffe1a7e3df9ce80318e09ad9d1250a64f68b299a'
  - '0x4f7011cae92a6f02fddc580b88715ca2b6a224d26e71eab020ea62a3a9554bc5'
  reverts_with: '0x4b800e460000000000000000000000002f245b082bf245624d1e08417c5f31341e9396120000000000000000000000000000000000000000000000000000000000000003'
  says: the same signature under another owner reverts, naming the recovered address and that owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0x86dc327d0eee4f03549ffed9f2e4907b0a13316a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: an account sets its own allowance by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonce
  call: '0x86dc327d0eee4f03549ffed9f2e4907b0a13316a'
  fn: nonces(address)(uint256)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0
  says: the permit signature's nonce is the holder's nonce at the block
  for:
  - notes
- id: moved
  logs: '0x86dc327d0eee4f03549ffed9f2e4907b0a13316a'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26194430
  to: 26194430
  topics:
  - '0x00000000000000000000000028ae3a89d7698048e7a7237d753df103293ea338'
  - '0x000000000000000000000000000000000004444c5dc75cb358380d2e3de08a90'
  min: 1
  says: a Transfer moved the token from one account to another in that block
  has: 00000000000000000000000000000000000000000016adce4c6ead195ff5c404
  for:
  - evidence-3
- id: swap-tx
  tx: '0x3c6213821a54cf1b72f21aedfc47ca0cad403f10f62540f99aebb6d2a46c8ec8'
  to: '0x90c496dea71307da373ea6fbca54b24bf5025de3'
  ok: true
  says: that transfer's transaction succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-batch-2rows, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Anima is an unverified ERC-20 with the EIP-2612 permit: the code has one STATICCALL to 0x01 given
    all gas, the permit typehash is the standard one, and a signature built over the contract''s own domain separator
    and nonce is accepted only for the owner named in the call, while the same signature under another owner reverts
    carrying the recovered address and that owner. Neither ERC-1271 selector is in the code, so a holder whose account
    takes real code loses the signed approval and an EIP-7702 delegation keeps it, while approve stays open: a migration
    notice, INFORMATIONAL under PQ-19. The card is bytecode evidence and stays a candidate. The refuter agreed and
    the filing check accepted the card.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok accepts the signature only for the owner named in the call and permit-bad reverts with the recovered address; no ERC-1271 path exists; approve sets the caller's own allowance unsigned at the block."
  claims: "0ebc724ecda9cfe50ba0ba020b8e960d5f5ff3ca83ec66191f154416f1a31c1c"
related: []
---

## What happens

The Anima token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x86dc327d0eee4f03549ffed9f2e4907b0a13316a#code) accepts a signature from the holder named in the call; the same signature under another owner reverts.
- [approve](https://etherscan.io/address/0x86dc327d0eee4f03549ffed9f2e4907b0a13316a#code) sets the caller's own allowance with no signature; a direct call from the holder returns true at the block.
- The token is in use: [a transaction](https://etherscan.io/tx/0x3c6213821a54cf1b72f21aedfc47ca0cad403f10f62540f99aebb6d2a46c8ec8) moved ANIMA from one account to another.

## Reviewer notes

### Mechanism

permit's entry (selector 0xd505accf) reads owner, spender, value, deadline, v, r, s and rejects a deadline before the block's timestamp. It reads nonces[owner] from slot 7 and increments it, builds the EIP-712 digest from the PERMIT_TYPEHASH constant 0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9 and the stored domain separator, and recovers the signer with OpenZeppelin's ECDSA: the code's one STATICCALL, to the 0x01 precompile, given all remaining gas, with the secp256k1 half-order bound 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0 on s. The recovered address is masked and must equal the owner argument; a mismatch reverts with the custom error 0x4b800e46 carrying the recovered address and the owner. On a match the code at 0x0e45 writes allowance[owner][spender] and emits Approval. approve (0x095ea7b3) writes the caller's own allowance with no signature. Neither isValidSignature selector is in the code, so a holder whose account takes real code is never asked another way.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder whose account takes real code: neither isValidSignature selector is in the code, and the one recovery is the ecrecover precompile.
- Ruled out: a direct call for the same act: approve(address,uint256) is present and a call from the holder returns true at the block.
- Ruled out: the signed path closed: a permit signed by an account that holds no code, on nonce 0, is accepted at the block.
- Ruled out: another signed function left out: the code holds one STATICCALL, to 0x01, and one permit typehash; no other recovery.
- Ruled out: a proxy or an address not in use: the address holds 4,131 bytes of its own runtime code, the code has no delegatecall, and the header's upgradeable is no.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
