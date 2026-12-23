---
id: contract-e7bb7be4-rotate-signer-before-migrating
format: 2
title: Signed Monster NFT payments stop if the signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account takes real code, and the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7bb7be4ded3c0941a2ba8bac35823f432ac9e53'
  code: bytecode
  code_url: https://etherscan.io/address/0xe7bb7be4ded3c0941a2ba8bac35823f432ac9e53#code
  copies: 1
  upgradeable: 'no'
  admin: '0x87edf5217c85d9a86480f3380309b2f52b4a6194'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before that key's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xe7bb7be4ded3c0941a2ba8bac35823f432ac9e53'
  has: 60015afa15
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xe7bb7be4ded3c0941a2ba8bac35823f432ac9e53'
  has: '60085416911614'
  says: the recovered address is compared with the address in storage slot 8
  for:
  - evidence-1
  - justification
  - what
- id: revert
  bytecode: '0xe7bb7be4ded3c0941a2ba8bac35823f432ac9e53'
  has: 15610c3457
  says: a failed signature check jumps to a revert
  for:
  - what
- id: ownerof
  bytecode: '0xe7bb7be4ded3c0941a2ba8bac35823f432ac9e53'
  has: 6331a9108f60e11b
  says: the check calls ownerOf(uint256) on the NFT contract
  for:
  - what
- id: ownercmp
  bytecode: '0xe7bb7be4ded3c0941a2ba8bac35823f432ac9e53'
  has: '8333911603'
  says: the NFT's owner is compared with the caller
  for:
  - what
- id: slot8
  storage: '0xe7bb7be4ded3c0941a2ba8bac35823f432ac9e53'
  slot: '0x8'
  is: '0x00000000000000000000000004e76a0d825b455621c9d8ec3e60cb1cca9aa01f'
  says: the stored signer key is 0x04e76a0d825b455621c9d8ec3e60cb1cca9aa01f
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x04e76a0d825b455621c9d8ec3e60cb1cca9aa01f'
  is: empty
  says: the signer key's account has no code
  for:
  - evidence-1
- id: signernonce
  nonce: '0x04e76a0d825b455621c9d8ec3e60cb1cca9aa01f'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - evidence-1
- id: selector
  selector: '0xe7bb7be4ded3c0941a2ba8bac35823f432ac9e53'
  fn: setSigner(address)
  says: the code has setSigner(address)
  for:
  - action
  - evidence-2
  - what
- id: setsigner
  bytecode: '0xe7bb7be4ded3c0941a2ba8bac35823f432ac9e53'
  has: 60081c16331461150e565b166bffffffffffffffffffffffff60a01b600854161760085580f3
  says: setSigner requires the caller to be the owner in slot 0 and writes the new key to slot 8
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe7bb7be4ded3c0941a2ba8bac35823f432ac9e53'
  fn: owner()(address)
  is: '0x87edf5217c85d9a86480f3380309b2f52b4a6194'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x87edf5217c85d9a86480f3380309b2f52b4a6194'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: paused
  call: '0xe7bb7be4ded3c0941a2ba8bac35823f432ac9e53'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e7bb7be4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Monster NFT contract: its payable function checks the stored signer (slot 8) with
    ecrecover; the live owner replaces it with setSigner. Candidate on bytecode. PQ-17, INFORMATIONAL (re-rated
    from LOW). Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: ecrecover result compared with slot 8 key 0x04e76a0d (no code, nonce 0); setSigner owner-gated writes slot 8; owner is a codeless account; paused() false"
  claims: "bdcda530e738b740592b0b989ac9fa2929b9ed3ee10c433a03063682af365171"
related: []
---

## What happens

A payable function for a Monster NFT the caller owns runs only with a signature from one stored signer key. If that key's account takes real code, the call reverts; an EIP-7702 delegation keeps working. The owner can replace the key with setSigner, and the contract is not paused.

## Evidence

- The [code](https://etherscan.io/address/0xe7bb7be4ded3c0941a2ba8bac35823f432ac9e53#code) recovers the signer with ecrecover and compares it with the stored key 0x04e76a0d, which has never sent a transaction.
- [setSigner](https://etherscan.io/address/0xe7bb7be4ded3c0941a2ba8bac35823f432ac9e53#code) replaces that key and reverts unless the caller is the owner 0x87edf521, an account without code.

## Reviewer notes

### Mechanism

Selector 0x92bec368 (payable, eight arguments) reverts when paused (slot 0 low byte), requires the payment token argument to be one of two stored tokens, reads the storage contract, then calls an internal check. The check builds keccak256 over the caller and the arguments, wraps it in the Ethereum Signed Message prefix, calls the ecrecover precompile with all remaining gas, requires ownerOf(tokenId) on the Monster NFT (slot 2) to equal the caller, and returns whether the recovered address equals slot 8. A false result reverts with a custom error (bytes 15610c3457). setSigner (0x6c19e783) requires CALLER == owner (slot 0 shifted by 8 bits, revert text 'Only the owner can call this function') and writes its argument to slot 8. At the block slot 8 holds 0x04e76a0d825b455621c9d8ec3e60cb1cca9aa01f (no code, nonce 0: a key used only off chain), the owner is 0x87edf5217c85d9a86480f3380309b2f52b4a6194 (no code, nonce 295), and paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the check compares the ecrecover result with slot 8 and has no other branch (bytes 60085416911614).
- Ruled out: a fixed gas amount: the ecrecover call forwards all remaining gas (bytes 60015afa15), so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: a closed path: paused() is false at the block, and the owner can set a new signer.
- Ruled out: an implementation used only by proxies: the address has no proxy pointing at it in the dossier and holds its own state (owner, signer, NFT address).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
