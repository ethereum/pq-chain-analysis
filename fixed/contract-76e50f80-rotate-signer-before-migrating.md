---
id: contract-76e50f80-rotate-signer-before-migrating
format: 2
title: Escrow factory stops deploying escrows if its owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the owner moves its account to real code, and it can hand ownership over first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x76e50f803d887e4ac62e77b7a76b1d4770b86f65'
  code: bytecode
  code_url: https://etherscan.io/address/0x76e50f803d887e4ac62e77b7a76b1d4770b86f65#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf08153f2340b32e011f70e316896e81362939acd'
value:
  usd: 360
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x76e50f803d887e4ac62e77b7a76b1d4770b86f65'
  has: 61028461081d565b6001600160a01b03166102a68361029a84610a3f565b9063ffffffff610a6f16565b6001600160a01b0316146102d55760405162461bcd60e51b81526004016102cc9061214f56
  says: the deploy path recovers the signer of the hashed parameters and requires it to equal owner(), else it reverts
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: ecrec
  bytecode: '0x76e50f803d887e4ac62e77b7a76b1d4770b86f65'
  has: 5b600060018783868660405160008152
  says: the recovery is a call to the ecrecover precompile at address 0x01
  for:
  - what
- id: ownerslot
  bytecode: '0x76e50f803d887e4ac62e77b7a76b1d4770b86f65'
  has: 5b6000546001600160a01b03169056
  says: owner() returns the address stored in slot 0
  for:
  - evidence-1
  - what
- id: revertmsg
  bytecode: '0x76e50f803d887e4ac62e77b7a76b1d4770b86f65'
  has: 496e76616c6964206465706c6f796d656e74207369676e61747572652e
  says: the code carries the revert reason "Invalid deployment signature."
  for:
  - evidence-1
  - what
- id: deploy
  selector: '0x76e50f803d887e4ac62e77b7a76b1d4770b86f65'
  fn: deployEscrow((bytes,address,address,address,uint256,uint256),uint32,bytes)
  says: the factory has a deployEscrow function taking a signature
  for:
  - what
- id: no1271
  selector: '0x76e50f803d887e4ac62e77b7a76b1d4770b86f65'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the factory never asks a signer through ERC-1271
  for:
  - what
- id: xfer
  selector: '0x76e50f803d887e4ac62e77b7a76b1d4770b86f65'
  fn: transferOwnership(address)
  says: the factory has transferOwnership
  for:
  - action
  - evidence-3
  - justification
- id: onlyowner
  bytecode: '0x76e50f803d887e4ac62e77b7a76b1d4770b86f65'
  has: 5b610991611043565b6000546001600160a01b039081169116146109be5760405162461bcd60e51b81526004016102cc9061201356
  says: transferOwnership requires the caller to be the owner in slot 0
  for:
  - action
  - evidence-3
  - justification
- id: owner
  call: '0x76e50f803d887e4ac62e77b7a76b1d4770b86f65'
  fn: owner()(address)
  is: '0xf08153f2340b32e011f70e316896e81362939acd'
  says: the owner whose signature the factory requires
  for:
  - action
  - evidence-3
  - what
- id: ownercode
  code: '0xf08153f2340b32e011f70e316896e81362939acd'
  is: empty
  says: the owner is an account without code at the block
  for:
  - action
  - evidence-3
  - what
- id: ownernonce
  nonce: '0xf08153f2340b32e011f70e316896e81362939acd'
  min: 228
  says: the owner has sent 228 transactions, so its key is live
  for:
  - evidence-3
- id: tx
  tx: '0x1e657ef350e9738f628798a5c7f2e4a75909453461ec03639c8cd1600c53093d'
  to: '0x76e50f803d887e4ac62e77b7a76b1d4770b86f65'
  ok: true
  says: a deployEscrow call to the factory that succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-76e50f80, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified escrow factory whose six deploy functions require a signature recovering to its
    owner, a live key that transferOwnership can replace: INFORMATIONAL under PQ-17 (was LOW). Read from bytecode,
    so a candidate. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the ecrecover signer with owner() in slot 0 and reverts 'Invalid deployment signature.'; owner is a codeless live key, transferOwnership is onlyOwner, no ERC-1271"
  claims: "7343a3f46e2e67485f5b798b0bc804df82c4e11640b231bfdd31445eab14833d"
related: []
---

## What happens

This factory deploys and funds escrows only with a deployment signature that recovers to its owner, an ordinary key. If the owner's account takes real code, every new escrow deployment is refused; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x76e50f803d887e4ac62e77b7a76b1d4770b86f65#code) compares the recovered signer with owner() and reverts with "Invalid deployment signature." otherwise.
- A user's [escrow deployment](https://etherscan.io/tx/0x1e657ef350e9738f628798a5c7f2e4a75909453461ec03639c8cd1600c53093d) went through this signature check and succeeded.
- The [owner](https://etherscan.io/address/0xf08153f2340b32e011f70e316896e81362939acd) is an account without code that can pass ownership on with transferOwnership.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. All six deploy functions (deployEscrow, deployAndFundEscrow, deployERC20Escrow, deployAndFundERC20Escrow and two unnamed variants, selectors 0x2c3ca0c1 and 0xc0818650) start the same way: they hash the escrow parameters, prefix the hash as an Ethereum signed message, recover the signer with OpenZeppelin ECDSA (precompile 0x01, all gas forwarded) and require it to equal owner(), the address in slot 0, else revert "Invalid deployment signature."; then they require the expiry to be in the future and clone the escrow. The owner is Ownable: transferOwnership and renounceOwnership are onlyOwner ("Ownable: caller is not the owner") and are direct calls, not signed. Slot 0 holds 0xf08153f2340b32e011f70e316896e81362939acd, an account with no code and nonce 228 at the block. Under EIP-8151 a recovery of that address returns nothing once it has real code, so no escrow can be deployed until ownership moves to another key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) appears in the bytecode.
- Ruled out: a deployment path without the owner's signature: all six deploy entry points call owner() and the recovery before the comparison (bytecode at 0x0269, 0x0382, 0x069b, 0x0789, 0x082c, 0x0916).
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards GAS, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: the escrows this factory clones (implementations in slots 1 to 3) are separate contracts and are not judged here; this card covers only the factory's deployment signature.
- Ruled out: renounceOwnership sets the owner to zero, and OpenZeppelin ECDSA reverts on a zero recovery, so a renounced owner also stops deployments; that is the owner's own act, not the protocol change.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
