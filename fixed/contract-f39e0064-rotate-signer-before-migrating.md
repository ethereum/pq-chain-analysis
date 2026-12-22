---
id: contract-f39e0064-rotate-signer-before-migrating
format: 2
title: Deadfellaz vault mints stop if its signing key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signing key's account takes real code; the admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf39e0064942cb5ba0623381dda3056fede56df55'
  code: bytecode
  code_url: https://etherscan.io/address/0xf39e0064942cb5ba0623381dda3056fede56df55#code
  proxy_of: '0xf9b09486262496cd970f0e67a2bbfa347113773f'
  copies: 2
  family: 5befa584214fedf5768fd4e630ca2329
  upgradeable: 'yes'
  admin: '0xeae1be432ed51cdb42e84b2fe534f4dc731c1660'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 36
impact: liveness
action: Point setSignatureVerifier at a new key before the current signing key's account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xf39e0064942cb5ba0623381dda3056fede56df55'
  fn: name()(string)
  is: Deadfellaz RIPTCG Vault
  says: the collection's name on chain
  for:
  - what
- id: mintsel
  selector: '0xf9b09486262496cd970f0e67a2bbfa347113773f'
  fn: mintWithSignature(((string,uint256,uint256,uint256,uint256,uint256,bytes)[]))
  says: the implementation has mintWithSignature
  for:
  - what
- id: ecrecover
  bytecode: '0xf9b09486262496cd970f0e67a2bbfa347113773f'
  has: 60019060a0016020604051602081039080840390855afa
  says: a STATICCALL to the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: cmp
  bytecode: '0xf9b09486262496cd970f0e67a2bbfa347113773f'
  has: 61019e549091506001600160a01b03808316911614610f7157604051638baa579f
  says: the recovered address is compared with the key in slot 0x19e, else the call reverts with InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: verifier
  call: '0xf39e0064942cb5ba0623381dda3056fede56df55'
  fn: signatureVerifier()(address)
  is: '0x22291c924aa26896d4945fe38f79888147d307a3'
  says: the stored signing key
  for:
  - evidence-1
  - what
- id: key-code
  code: '0x22291c924aa26896d4945fe38f79888147d307a3'
  is: empty
  says: the signing key has no code today
  for:
  - notes
- id: key-nonce
  nonce: '0x22291c924aa26896d4945fe38f79888147d307a3'
  is: 0
  says: the signing key has never sent a transaction
  for:
  - notes
- id: no1271
  selector: '0xf9b09486262496cd970f0e67a2bbfa347113773f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - what
- id: setter
  bytecode: '0xf9b09486262496cd970f0e67a2bbfa347113773f'
  has: 5b611f37600080516020614a89833981519152612174565b611f4057600080fd5b61019e8054
  says: setSignatureVerifier checks the caller's role, then rewrites slot 0x19e
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0xf39e0064942cb5ba0623381dda3056fede56df55'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xddb08939f7c3b9ac229b238eb913cadb9d90d534'
  says: the holder of the default admin role
  for:
  - action
  - what
- id: admin-ok
  call: '0xf39e0064942cb5ba0623381dda3056fede56df55'
  data: '0xe08a660500000000000000000000000022291c924aa26896d4945fe38f79888147d307a3'
  from: '0xddb08939f7c3b9ac229b238eb913cadb9d90d534'
  is: 0x
  says: the admin can call setSignatureVerifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stranger
  call: '0xf39e0064942cb5ba0623381dda3056fede56df55'
  data: '0xe08a660500000000000000000000000022291c924aa26896d4945fe38f79888147d307a3'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: another address cannot replace the key
  for:
  - evidence-2
- id: admin-nonce
  nonce: '0xddb08939f7c3b9ac229b238eb913cadb9d90d534'
  min: 1652
  says: the admin account is in use
  for:
  - notes
- id: paused
  call: '0xf39e0064942cb5ba0623381dda3056fede56df55'
  fn: paused()(bool)
  is: false
  says: minting is not paused
  for:
  - what
- id: supply
  call: '0xf39e0064942cb5ba0623381dda3056fede56df55'
  fn: totalSupply()(uint256)
  is: 4455
  says: 4,455 tokens at the block
  for:
  - what
- id: supply-2023
  call: '0xf39e0064942cb5ba0623381dda3056fede56df55'
  fn: totalSupply()(uint256)
  is: 4455
  at: 18245472
  says: the supply was already 4,455 on 2023-09-30
  for:
  - what
- id: max
  call: '0xf39e0064942cb5ba0623381dda3056fede56df55'
  fn: MAX_SUPPLY()(uint256)
  is: 25000
  says: the cap is 25,000
  for:
  - what
- id: mint-tx
  tx: '0xf6dd87722aae758d73379c429aa9a79736f17e2cbe32a327e61b5c1e6c9c133c'
  to: '0xf39e0064942cb5ba0623381dda3056fede56df55'
  ok: true
  says: a mintWithSignature transaction to this address succeeded
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f39e0064, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Deadfellaz RIPTCG Vault proxy (unverified implementation) mints only on a request signed by the key
    in slot 0x19e; the live default admin can replace it with setSignatureVerifier, shown by simulated calls since
    no account holds the setter''s own role. PQ-17, INFORMATIONAL; a candidate on bytecode evidence. Minting is
    dormant since 2023-09 but open. Kept as the author wrote it; the refuter read the bytecode and agreed on every
    part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares ecrecover result with slot 0x19e and reverts 0x8baa579f (check cmp); admin's setSignatureVerifier eth_call succeeds, stranger's reverts; not paused, below cap"
  claims: "6635ad4dcb47cde9dbabffce44700253f19f9a64ff2414bfa420353e66d18da4"
related: []
---

## What happens

This Deadfellaz NFT collection mints tokens on requests signed by one stored ECDSA key. It is not paused, and its supply has stayed at 4,455 of 25,000 since September 2023. If that key's account takes real code, signed mints fail; an EIP-7702 delegation keeps working. The admin can replace the key.

## Evidence

- [A signed mint](https://etherscan.io/tx/0xf6dd87722aae758d73379c429aa9a79736f17e2cbe32a327e61b5c1e6c9c133c) succeeds; the code compares the recovered address with the stored signing key.
- [The code](https://etherscan.io/address/0xf9b09486262496cd970f0e67a2bbfa347113773f#code) lets the admin role replace the key with setSignatureVerifier.

## Reviewer notes

### Mechanism

Unverified implementation 0xf9b0...773f behind an EIP-1967 proxy. mintWithSignature (0x1bbea7d6) hashes the request as an Ethereum signed message (0x2371), recovers it through the ecrecover precompile with all remaining gas (STATICCALL to address 1 at 0x39b6), and at 0x2382 compares the result with storage slot 0x19e (signatureVerifier()), reverting with 0x8baa579f when they differ. setSignatureVerifier (0xe08a6605) at 0x1f20 checks the role 0x2ce8d04a... (keccak of CONTRACT_ADMIN_ROLE) for the caller, falling back to its admin role (DEFAULT_ADMIN_ROLE, getRoleAdmin is zero), then writes slot 0x19e. No account holds CONTRACT_ADMIN_ROLE at the block; DEFAULT_ADMIN_ROLE is held by 0xddb0...d534, an EOA, and an eth_call of setSignatureVerifier from it succeeds while one from another address reverts. The signing key 0x2229...07a3 has no code and has never sent a transaction (an off-chain signing key). The contract holds no ETH or tokens; mint payments, if any, go elsewhere (receivingWallet). Supply was 4,455 at block 18,245,472 (2023-09-30) and is 4,455 at the block, below MAX_SUPPLY 25,000; paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signing key with code: the selector 0x1626ba7e is absent from the implementation, and the recovered address is compared directly with the stored key.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile passes GAS (all remaining gas), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a nobody-can-act setter: setSignatureVerifier succeeds in an eth_call from the DEFAULT_ADMIN_ROLE holder, an EOA with 1,652 transactions, and reverts from another address.
- Ruled out: the dossier's last three traced transactions (setApprovalForAll and a marketplace fill) made no recovery; the signed path was last seen used in 2023, and an unchanged supply does not by itself rule out a mint offset by a burn.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
