---
id: contract-8a2a6926-rotate-signer-before-migrating
format: 2
title: Wallet's stored signing key stops working once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signing key's account takes real code, and the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a2a69260b1dae4e59540bfa4422486c41100c60'
  code: bytecode
  code_url: https://etherscan.io/address/0x8a2a69260b1dae4e59540bfa4422486c41100c60#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeef6441233490017bb2f529a6ed02a0e6b255bec'
value:
  usd: 99
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner replace the signing key with setSigner before that account takes real code, or move the funds
  out with transfer.
evidence_level: executed
checks:
- id: storagesigner
  storage: '0x8a2a69260b1dae4e59540bfa4422486c41100c60'
  slot: '0x01'
  is: '0x0000000000000000000000008d7739f6ff8e9e4de17af45d41642f11ad1c4299'
  says: storage slot 1 holds 0x8d7739f6ff8e9e4de17af45d41642f11ad1c4299, the signing key the getter returns
  for:
  - what
- id: sigvalid
  call: '0x8a2a69260b1dae4e59540bfa4422486c41100c60'
  fn: isValidSignature(bytes32,bytes)(bytes32)
  args:
  - '0x6fe7e60f236567a68c7adb94515cea3f574cf8addde359d792e343ee273b17fa'
  - '0xe153649e0d9ccce87eee5fdcbffe6b93fc8693c2be802a538b1beb8ea126e5e83e2c4e18aef8ad34d8c19dbb3af0adaa5b5876ba9fec1067e68ac0cd65a95f6d1c'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the wallet accepts the transaction's own signature over the rebuilt permit digest
  for:
  - evidence-1
  - justification
  - what
- id: sigreject
  call: '0x8a2a69260b1dae4e59540bfa4422486c41100c60'
  fn: isValidSignature(bytes32,bytes)(bytes32)
  args:
  - '0x6fe7e60f236567a68c7adb94515cea3f574cf8addde359d792e343ee273b17fa'
  - '0x0b42ed1bcf2ed586247c1c532516880f3a8fcfb897bc42aa1fc9e3bcffb35a155586e59a181c6e5bdee267c7077ddeaaab320cccbfeba5b3773d758028bc75a61c'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same digest signed by a fresh key is refused, so the check accepts only the stored key
  for:
  - evidence-1
  - justification
  - what
- id: ecdsabytes
  bytecode: '0x8a2a69260b1dae4e59540bfa4422486c41100c60'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the secp256k1 half-N bound of an ECDSA recover is in the runtime code
  for:
  - what
- id: txpull
  tx: '0x93a9824e0c3d4246feff485ed5ce9733a06de6d8e3650b9bece0ec0b23358087'
  to: '0x000000000022d473030f116ddee9f6b43ac78ba3'
  ok: true
  says: the transaction on record called Permit2 and succeeded
  for:
  - evidence-2
  - what
- id: wethlog
  logs: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 22984782
  to: 22984782
  topics:
  - '0x0000000000000000000000008a2a69260b1dae4e59540bfa4422486c41100c60'
  - '0x0000000000000000000000008d7739f6ff8e9e4de17af45d41642f11ad1c4299'
  count: 1
  has: 1ab0732e5c3700
  says: in the pull's block WETH emitted one Transfer from the wallet to the key's account, for 0.00753 WETH
  for:
  - evidence-2
  - what
- id: signercode
  code: '0x8d7739f6ff8e9e4de17af45d41642f11ad1c4299'
  is: empty
  says: the signing key's account is a plain account at the block
  for:
  - what
- id: setowner
  call: '0x8a2a69260b1dae4e59540bfa4422486c41100c60'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0xeef6441233490017bb2f529a6ed02a0e6b255bec'
  is: ''
  says: the owner can store another signing key with setSigner
  for:
  - action
  - justification
  - what
- id: setguard
  call: '0x8a2a69260b1dae4e59540bfa4422486c41100c60'
  fn: setSigner(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can store another key; anyone else is refused
  for:
  - action
  - what
- id: owner
  call: '0x8a2a69260b1dae4e59540bfa4422486c41100c60'
  fn: owner()()
  is: '0x000000000000000000000000eef6441233490017bb2f529a6ed02a0e6b255bec'
  says: the wallet's owner is 0xeef6441233490017bb2f529a6ed02a0e6b255bec
  for:
  - whose
- id: ownercode
  code: '0xeef6441233490017bb2f529a6ed02a0e6b255bec'
  is: empty
  says: the owner is a plain account that can act
  for:
  - whose
- id: sweep
  call: '0x8a2a69260b1dae4e59540bfa4422486c41100c60'
  fn: transfer(address,address,uint256)()
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xeef6441233490017bb2f529a6ed02a0e6b255bec'
  is: ''
  says: the owner can move the wallet's tokens out without any signature
  for:
  - action
  - whose
- id: signernonce
  nonce: '0x8d7739f6ff8e9e4de17af45d41642f11ad1c4299'
  is: 2
  says: the key's account has sent two transactions as of the block
  for:
  - notes
- id: ownernonce
  nonce: '0xeef6441233490017bb2f529a6ed02a0e6b255bec'
  is: 145
  says: the owner has sent 145 transactions as of the block
  for:
  - notes
- id: ownernoncepull
  nonce: '0xeef6441233490017bb2f529a6ed02a0e6b255bec'
  at: 22984782
  is: 129
  says: the owner had sent 129 transactions at the pull's block
  for:
  - notes
- id: nolegacy
  selector: '0x8a2a69260b1dae4e59540bfa4422486c41100c60'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: only the final isValidSignature(bytes32,bytes) exists; no legacy isValidSignature(bytes,bytes)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8a2a6926, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A Permit2-enabled wallet that accepts only its one stored signing key (slot 1) through a bare ECDSA
    recover-and-compare: if that key''s account takes real code, its signed Permit2 spends fail until the owner
    rotates the key; rotation, owner change and sweep are owner-only, and the owner (live, nonce 145) can also sweep
    the balance, about 0.05 ETH plus 0.004975 WETH, roughly 99 dollars, its own. Dormant since the two July 2025
    Permit2 pulls and 0 calls in 90 days, but reopenable: the author re-ran the real July 2025 acceptance at the
    block (rebuilt digest, tx signature returns the magic, a fresh key refused) and the refuter''s disassembly found
    exactly one key comparison, no ERC-1271 fallback, no owner-key acceptance. Both agents agreed; no correction
    to the row''s data was needed.'
- who: "reader-41"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 16 checks re-run at the block pass: the rebuilt Permit2 digest returns the magic for the stored key and the refusal value for a fresh key, the pull tx and its WETH Transfer log read, and setSigner is owner-only."
  claims: "4c40c17c7afea52e4339cb824ab68d08e6577846ec8e905dd3acd09915bb760b"
- who: "skylenet:T-01a263b9-2513-7346-b018-a851701e4933, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the wallet's own isValidSignature recovers with ecrecover and accepts only the stored slot-1 key (sigvalid, sigreject), its Permit2 pull moved 0.00753 WETH at the block, setSigner is owner-only with the owner live, and the key's account is compared, never asked through ERC-1271."
  claims: "4c40c17c7afea52e4339cb824ab68d08e6577846ec8e905dd3acd09915bb760b"
related: []
---

## What happens

One stored key is the only signer accepted; signatures are recovered with ECDSA and compared with it. Its holder used that yes to pull WETH out through Permit2. If that account takes real code, signed spends fail until the owner stores another key; an EIP-7702 delegation still works.

## Evidence

- The [code](https://etherscan.io/address/0x8a2a69260b1dae4e59540bfa4422486c41100c60#code) answers yes for the stored key's signature on the permit digest and no for a fresh key's.
- In [this transaction](https://etherscan.io/tx/0x93a9824e0c3d4246feff485ed5ce9733a06de6d8e3650b9bece0ec0b23358087) a permit signed by the key moved 0.00753 WETH from the wallet to the key.

## Reviewer notes

### Mechanism

Unverified solc 0.8.19 code. The owner sits in slot 0, the signing key in slot 1; setSigner (onlyOwner) writes slot 1; the getters, transfer, approveToken and permit2Approve (to Permit2 at 0x000000000022d473030f116ddee9f6b43ac78ba3) are owner-only. isValidSignature runs an ECDSA recover over the bytes32 as given, no EIP-191 prefix: the OpenZeppelin half-N bound and 'ECDSA: invalid signature' strings are in the bytecode, and the only other STATICCALL is a balanceOf probe while the recovery call is set up with precompile address 0x1. The recovered address is compared with slot 1: equal returns 0x1626ba7e, anything else 0xffffffff00000000; the signer is never called nor code-size-checked there, so a signer with code gets no ERC-1271 fallback. The recovery is one precompile call given whatever gas the caller sent (the scan's gas field is empty). At the block the owner is 0xeef6441233490017bb2f529a6ed02a0e6b255bec and the signer is 0x8d7739f6ff8e9e4de17af45d41642f11ad1c4299, both plain accounts (145 and 2 transactions). In the transaction on record the key's account called Permit2's signature-transfer permit naming the wallet as owner; Permit2 asks a coded owner through ERC-1271, the wallet answered yes, and 0.00753 WETH went to the key. sigvalid rebuilds the permit digest from Permit2's deployed constants at the block (source pinned at commit a9f1e5cd88aa4899b027861837498353857a1f50) and re-runs the acceptance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 fallback that asks the signer when it has code: none. The only path from the entry point reaches the recovery and the comparison with the stored value; the bytecode never calls the signer nor checks its code size on that path.
- Ruled out: A fixed gas amount on the recovery (what the study files when ecrecover gets a constant): the recovery is one precompile call given whatever gas the caller sent, and the scan's gas field is empty for this code.
- Ruled out: A signed shortcut beside a direct call for the same act (which would make this a different notice): every moving function, setSigner, transfer, approveToken and permit2Approve, requires the owner; the key holder has no direct path.
- Ruled out: The path being closed: the stored key's account is a plain account and setSigner from the live owner succeeds at the block.
- Ruled out: Other addresses running this code: the dossier's scan lists none, so the card is about this wallet alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
