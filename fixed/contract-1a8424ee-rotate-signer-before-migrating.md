---
id: contract-1a8424ee-rotate-signer-before-migrating
format: 2
title: 'DarkHorizon NFT staking: replace the release key before it takes real code'
status: candidate
severity: INFORMATIONAL
justification: The release key is stored and its live owner can replace it, so rotating it first avoids any break.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a8424ee46241d91279bf2f62895957c1dc904aa'
  code: bytecode
  code_url: https://etherscan.io/address/0x1a8424ee46241d91279bf2f62895957c1dc904aa#code
  proxy_of: '0x8e5f8d666b017f8d14946926ab5788898825d6f9'
  copies: 2
  family: 6550055be7df646b9d0673ec2661ea2a
  upgradeable: 'yes'
  admin: '0x72a67ccf03a54e2e51553f2b6d3fb03a418f0a4c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner replace the verifier with setVerifier before the verifier's account moves to real code.
evidence_level: bytecode
checks:
- id: nft-name
  call: '0xd46814b736db3c6feed576a59e3ff140075c9e0a'
  fn: name()(string)
  is: DarkHorizon
  says: the staked NFT collection is named DarkHorizon
  for:
  - what
- id: sig-path
  bytecode: '0x8e5f8d666b017f8d14946926ab5788898825d6f9'
  has: 63044f67e3
  says: the implementation dispatches selector 0x044f67e3, the release call
  for:
  - what
- id: sig-path-err
  bytecode: '0x8e5f8d666b017f8d14946926ab5788898825d6f9'
  has: 44485374616b696e673a20696e76616c6964207369676e6174757265
  says: 'the release refuses with DHStaking: invalid signature when the signer does not match'
  for:
  - notes
- id: ecdsa
  bytecode: '0x8e5f8d666b017f8d14946926ab5788898825d6f9'
  has: 457468657265756d205369676e6564204d6573736167653a
  says: the signature is checked as an Ethereum signed message by ECDSA recovery
  for:
  - what
- id: ecdsa-revert
  bytecode: '0x8e5f8d666b017f8d14946926ab5788898825d6f9'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the ECDSA library reverts with invalid signature when nothing is recovered
  for:
  - notes
- id: verifier
  storage: '0x1a8424ee46241d91279bf2f62895957c1dc904aa'
  slot: '0x67'
  is: '0xbc2be33aa56186764e716b04a64c5aa617139cad'
  says: the stored verifier is 0xbc2b…3cad
  for:
  - evidence-2
  - what
- id: verifier-eoa
  code: '0xbc2be33aa56186764e716b04a64c5aa617139cad'
  is: empty
  says: the verifier's account has no code at the block
  for:
  - evidence-2
- id: verifier-nonce
  nonce: '0xbc2be33aa56186764e716b04a64c5aa617139cad'
  is: 0
  says: the verifier has never sent a transaction
  for:
  - evidence-2
- id: owner
  storage: '0x1a8424ee46241d91279bf2f62895957c1dc904aa'
  slot: '0x33'
  is: '0xd82557b15baad78052c1cb85a16eac12162e242d'
  says: the owner is 0xd825…242d
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-eoa
  code: '0xd82557b15baad78052c1cb85a16eac12162e242d'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
  - evidence-3
  - justification
- id: setter-bytecode
  bytecode: '0x8e5f8d666b017f8d14946926ab5788898825d6f9'
  has: 6067805473ffffffffffffffffffffffffffffffffffffffff19
  says: the implementation writes the address in slot 0x67 where the verifier is kept
  for:
  - notes
- id: setter-sel
  bytecode: '0x8e5f8d666b017f8d14946926ab5788898825d6f9'
  has: 635437988d
  says: the implementation dispatches setVerifier(address), selector 0x5437988d
  for:
  - notes
- id: setter-ok
  call: '0x1a8424ee46241d91279bf2f62895957c1dc904aa'
  fn: setVerifier(address)()
  args:
  - '0xbc2be33aa56186764e716b04a64c5aa617139cad'
  from: '0xd82557b15baad78052c1cb85a16eac12162e242d'
  is: ''
  says: setVerifier accepts a call from the owner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-denied
  call: '0x1a8424ee46241d91279bf2f62895957c1dc904aa'
  fn: setVerifier(address)()
  args:
  - '0xbc2be33aa56186764e716b04a64c5aa617139cad'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: setVerifier refuses anyone but the owner
  for:
  - action
  - justification
  - what
- id: tx
  tx: '0x473cf60695fb9329da22292098ef61b24d6ce619f20abfa1321ebd6d2157306e'
  to: '0x1a8424ee46241d91279bf2f62895957c1dc904aa'
  ok: true
  says: a call of the release selector to this contract succeeded
  for:
  - evidence-1
  - what
- id: released
  logs: '0xd46814b736db3c6feed576a59e3ff140075c9e0a'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25898999
  to: 25898999
  topics:
  - '0x0000000000000000000000001a8424ee46241d91279bf2f62895957c1dc904aa'
  - '0x000000000000000000000000f9a8467fd5460f7a3070ba42c78be1705194daf7'
  count: 3
  says: in the release block three NFTs went from this contract to the holder named in the call
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x8e5f8d666b017f8d14946926ab5788898825d6f9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 check
  for:
  - notes
- id: owner-route
  call: '0x1a8424ee46241d91279bf2f62895957c1dc904aa'
  data: '0xe9e547870000000000000000000000000000000000000000000000000000000000000040000000000000000000000000d82557b15baad78052c1cb85a16eac12162e242d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000002af'
  from: '0xd82557b15baad78052c1cb85a16eac12162e242d'
  is: ''
  says: the owner-only function accepts a call from the owner for NFT 687, staked here
  for:
  - notes
- id: owner-route-denied
  call: '0x1a8424ee46241d91279bf2f62895957c1dc904aa'
  data: '0xe9e547870000000000000000000000000000000000000000000000000000000000000040000000000000000000000000d82557b15baad78052c1cb85a16eac12162e242d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000002af'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: the same function refuses anyone but the owner
  for:
  - notes
- id: staked
  call: '0xd46814b736db3c6feed576a59e3ff140075c9e0a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a8424ee46241d91279bf2f62895957c1dc904aa'
  is: 3311
  says: the contract holds 3,311 NFTs of the collection
  for:
  - notes
- id: active
  call: '0x1a8424ee46241d91279bf2f62895957c1dc904aa'
  fn: IS_ACTIVE()(bool)
  is: true
  says: the staking contract is active
  for:
  - notes
- id: gas-all
  bytecode: '0x8e5f8d666b017f8d14946926ab5788898825d6f9'
  has: 855afa
  says: the recovery call is given all remaining gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1a8424ee, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ''DarkHorizon NFT staking: replace the release key before it takes real code''. This staking contract
    for DarkHorizon NFTs gives staked NFTs back to their staker on a release signed by its stored verifier key.
    If the verifier''s account takes real code, its signature stops counting; an EIP-7702 delegation keeps working.
    The owner can replace the verifier. Have the owner replace the verifier with setVerifier before the verifier''s
    account moves to real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree. Reader
    (overnight rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

This staking contract for DarkHorizon NFTs gives staked NFTs back to their staker on a release signed by its stored verifier key. If the verifier's account takes real code, its signature stops counting; an EIP-7702 delegation keeps working. The owner can replace the verifier.

## Evidence

- A [release call](https://etherscan.io/tx/0x473cf60695fb9329da22292098ef61b24d6ce619f20abfa1321ebd6d2157306e) returned three staked NFTs to their staker.
- The [verifier](https://etherscan.io/address/0xbc2be33aa56186764e716b04a64c5aa617139cad) is an account with no code that has never sent a transaction.
- The [owner](https://etherscan.io/address/0xd82557b15baad78052c1cb85a16eac12162e242d) is an account with no code and calls setVerifier to replace the key.

## Reviewer notes

### Mechanism

Read from the unverified implementation's bytecode (disassembled; no decompiler used). Selector 0x044f67e3 takes a token list, a holder, a deadline, a nonce string and a signature. It needs the active flag set, a non-empty list, the caller equal to the holder, the deadline not past, and a stored flag keyed by the message hash unset. It then recovers the signer with ECDSA over the Ethereum-signed-message hash and compares it with slot 0x67, and sends each NFT from the contract to the holder. setVerifier (0x5437988d) is owner-only (owner in slot 0x33) and writes slot 0x67. Under EIP-8151 the recovery returns nothing for an account with real code, and the ECDSA library reverts, so the release is refused.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a verifier with real code: the implementation has no isValidSignature(bytes32,bytes) selector.
- Ruled out: a second route: an owner-only function (selector 0xe9e54787, takes a token list and an address) accepts a call from the owner and refuses others; so a stuck release does not lock the NFTs while the owner acts.
- Ruled out: key unset or retired: the verifier is set, the contract is active and holds 3,311 NFTs; the other copy the study lists was not examined.
- Ruled out: a rated gas issue beside this one: the recovery's STATICCALL is given all remaining gas (GAS opcode before it), not a fixed amount (bytecode check gas-all).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
