---
id: contract-e9391460-signed-shortcut-lost
format: 2
title: GIWAGMI token permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve stays open to that holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe93914603b08e1c9a22e5b8215b45761eb988de4'
  code: bytecode
  code_url: https://etherscan.io/address/0xe93914603b08e1c9a22e5b8215b45761eb988de4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders that permit stops once their account takes real code; they can call approve directly instead.
evidence_level: bytecode
checks:
- id: name
  call: '0xe93914603b08e1c9a22e5b8215b45761eb988de4'
  fn: name()(string)
  args: []
  is: GIWAGMI
  says: the token's name on chain is GIWAGMI
  for:
  - what
- id: permit-sel
  selector: '0xe93914603b08e1c9a22e5b8215b45761eb988de4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0xe93914603b08e1c9a22e5b8215b45761eb988de4'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash it signs over
  for:
  - what
- id: ecrecover
  bytecode: '0xe93914603b08e1c9a22e5b8215b45761eb988de4'
  has: 82805260015afa156103e2575f5116
  says: permit calls the ecrecover precompile (address 1) with all remaining gas and reads the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xe93914603b08e1c9a22e5b8215b45761eb988de4'
  has: 8181159182156103d7575b50506103c5
  says: permit reverts when the recovered address is zero or, at 0x3d7, differs from the owner
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xe93914603b08e1c9a22e5b8215b45761eb988de4'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: deadline
  bytecode: '0xe93914603b08e1c9a22e5b8215b45761eb988de4'
  has: 8042116103c5
  says: permit reverts when block.timestamp is past the deadline
  for:
  - what
- id: no-owner
  selector: '0xe93914603b08e1c9a22e5b8215b45761eb988de4'
  fn: owner()(address)
  absent: true
  says: the token has no owner function
  for:
  - what
- id: no-pause
  selector: '0xe93914603b08e1c9a22e5b8215b45761eb988de4'
  fn: pause()
  absent: true
  says: the token has no pause function
  for:
  - what
- id: no-paused
  selector: '0xe93914603b08e1c9a22e5b8215b45761eb988de4'
  fn: paused()(bool)
  absent: true
  says: the token has no paused flag
  for:
  - what
- id: approve-sel
  selector: '0xe93914603b08e1c9a22e5b8215b45761eb988de4'
  fn: approve(address,uint256)(bool)
  says: the code has a direct approve function
  for:
  - action
  - justification
  - what
- id: approve-tx
  tx: '0x47f7ffc835400e5b6c26b68746dc501f4353ff2bba155ee7a18d01545419d8a8'
  to: '0xe93914603b08e1c9a22e5b8215b45761eb988de4'
  ok: true
  says: a holder set an allowance on this token by calling approve directly
  for:
  - action
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe93914603b08e1c9a22e5b8215b45761eb988de4'
  is: '0'
  says: the address holds no ETH
  for:
  - notes
- id: self-gmi
  call: '0xe93914603b08e1c9a22e5b8215b45761eb988de4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe93914603b08e1c9a22e5b8215b45761eb988de4'
  is: '0'
  says: the address holds none of its own token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e9391460, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified GIWAGMI (GMI) token, judged from bytecode: permit accepts only an ECDSA signature (ecrecover
    with all gas, zero and owner checks), no ERC-1271; a holder whose account takes real code loses permit and keeps
    approve. INFORMATIONAL PQ-19 candidate; live (only deadline, nonce, v range and signer match; no owner or pause).
    Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires the owner with no 1271 selector; approve stays (selector, tx 0x47f7ff\u2026 calls 0x095ea7b3); no owner/pause, so permit is live"
  claims: "bfdfb715294098ee8ecc0250cd94fc9b76accd3e39f173a0d36c43101b0f2b16"
related: []
---

## What happens

The GIWAGMI (GMI) token has a permit: a holder's ECDSA signature sets an allowance; no ERC-1271 path. Permit is live: a deadline and a nonce guard it, and no owner or pause exists. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation still works.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xe93914603b08e1c9a22e5b8215b45761eb988de4#code) has permit, which recovers the signer with ecrecover and requires the holder; no ERC-1271 selector.
- A holder set an allowance with a direct [approve call](https://etherscan.io/tx/0x47f7ffc835400e5b6c26b68746dc501f4353ff2bba155ee7a18d01545419d8a8).

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (0xd505accf) reverts unless block.timestamp <= deadline, builds the EIP-712 digest from the domain (name GIWAGMI, version 1, chain id, this address) and the permit typehash with nonces[owner], calls the ecrecover precompile with all remaining gas, and reverts with 0xa50e566a if the recovered address is zero or differs from owner. It then increments the nonce and runs the internal approve, which only requires owner and spender to be non-zero. approve (0x095ea7b3) runs the same internal approve for msg.sender with no signature. The transfer path calls an immutable contract (0x49d2...7d78, a constructor argument) to screen the sender; approve and permit do not.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: no isValidSignature selector in the code.
- Ruled out: a fixed gas amount: the precompile call forwards all gas (GAS before STATICCALL), so nothing breaks with nobody migrating; the family has no replay.
- Ruled out: an owner, pause or upgrade that could close permit: no owner(), pause() or paused() selector, no proxy; the tool reads upgradeable no.
- Ruled out: holdings: 0 ETH and 0 GMI at the address; Etherscan lists no ERC-20, ERC-721 or ERC-1155 transfer to it up to the block (a lead, not a fact); the card claims nothing about holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
