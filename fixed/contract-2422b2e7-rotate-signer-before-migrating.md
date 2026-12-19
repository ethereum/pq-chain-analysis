---
id: contract-2422b2e7-rotate-signer-before-migrating
format: 2
title: MARBLE-NFT mints stop if the voucher signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signer check fails only once its key's account takes real code; the live owner can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  label: 'deployed by MARBLE-NFT: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9f84440756629b42c57e75033c7b5b77d7679371'
value:
  usd: 5
  whose: operator
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Replace the signer key with setSignerAddress before the account that holds it takes real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the precompile at address 1 that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  has: 5b6001600160a01b03161461055857604051638baa579f
  says: the recovered address is compared with the stored signer, else InvalidSignature reverts
  for:
  - evidence-1
  - justification
  - what
- id: sig-hash
  bytecode: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332000000005f908152601c829052603c9020600154
  says: the voucher hash is wrapped as an Ethereum signed message and the signer is read from slot 1
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer
  call: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  fn: signerAddress()(address)
  is: '0x5c5c6074307944639c3630f701ebb90496bfd592'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: price
  bytecode: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  has: 5b6104056107f7565b600254341015
  says: mint checks it is not paused, then reverts unless msg.value is at least the price in slot 2
  for:
  - what
- id: paused
  call: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  fn: paused()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - what
- id: pause-guard
  bytecode: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  has: 5b5f54600160a01b900460ff16156103da5760405163d93c0665
  says: the pause guard reads the flag in slot 0 and reverts EnforcedPause when set
  for:
  - what
- id: nft-call
  bytecode: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  has: 7f0000000000000000000000001d963688fe2209a98db35c67a041524822cf04ff6001600160a01b0316639407375e
  says: after the check, mint calls the token contract 0x1d96...04ff with selector 0x9407375e
  for:
  - what
- id: nft-name
  call: '0x1d963688fe2209a98db35c67a041524822cf04ff'
  fn: name()(string)
  is: MARBLE-NFT
  says: the token minted is named MARBLE-NFT
  for:
  - what
- id: admin
  call: '0x1d963688fe2209a98db35c67a041524822cf04ff'
  fn: isAdmin(address)(bool)
  args:
  - '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  is: true
  says: this contract is an admin of the token at the block, so the token accepts its mints
  for:
  - what
- id: tx-2300
  tx: '0x2300fac56d82beb94a973d50807ab377d9c1594abb4264c6b8afe7a4004ab4c3'
  to: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  ok: true
  says: a real mint to this address succeeded at block 26,379,449
  for:
  - what
- id: setter-selector
  selector: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  fn: setSignerAddress(address)
  says: the code dispatches setSignerAddress (0x046dc166)
  for:
  - action
  - evidence-2
- id: setter-guard
  bytecode: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  has: 5b6102cc6106e6565b6001600160a01b0381166102f35760405163d92e233d
  says: setSignerAddress runs the owner check, then rejects the zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  bytecode: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  has: 5b5f546001600160a01b031633146103da5760405163118cdaa7
  says: the owner check compares the caller with the owner in slot 0, else OwnableUnauthorizedAccount
  for:
  - what
- id: setter-store
  bytecode: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  has: 5b6001546040516001600160a01b038084169216907f2d025324f0a785e8c12d0a0d91a9caa49df4ef20ff87e0df7213a1d4f3157beb905f90a3600180546001600160a01b0319166001600160a01b039290921691909117905556
  says: setSignerAddress emits SignerUpdated(old, new) and writes the new signer to slot 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  fn: owner()(address)
  is: '0x9f84440756629b42c57e75033c7b5b77d7679371'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner-code
  code: '0x9f84440756629b42c57e75033c7b5b77d7679371'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, not real code
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x9f84440756629b42c57e75033c7b5b77d7679371'
  min: 813
  says: the owner has sent transactions, so it is live
  for:
  - evidence-2
  - justification
- id: signer-code
  code: '0x5c5c6074307944639c3630f701ebb90496bfd592'
  is: empty
  says: the signer's account has no code at the block, so its signatures count today
  for:
  - what
- id: withdraw
  bytecode: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  has: 5b6103566106e6565b5f80546040516001600160a01b039091169047908381818185875af1
  says: withdraw checks the owner and sends the contract's whole balance to the owner in slot 0
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  is: 2500000000000000
  says: the contract holds 0.0025 ETH of mint payments
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2422b2e7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-77, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: wording only: dropped ''at the block'' from What happens; no claim changed; the refuter''s last
    answer (agree) stands'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MARBLE-NFT mints stop if the voucher signer's account takes real code: all 22 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers t"
  claims: "ec4989f77edc7e197d05b601dcf3fdce99f825dd99dfad2784c284ede2474d59"
related: [contract-2422b2e7-sender-gas-limits]
---

## What happens

Buyers mint MARBLE-NFT tokens here by paying the price with a voucher signed by one stored key, checked with ECDSA; minting is open. If that key's account takes real code, its vouchers stop recovering to it and mints revert until the owner replaces it; a 7702 delegation still recovers.

## Evidence

- [The contract's code](https://etherscan.io/address/0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d#code) recovers the voucher's signer with ECDSA, has no ERC-1271 path, and reverts unless it is the stored signer.
- [The same code](https://etherscan.io/address/0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d#code) lets only the owner, a live account, replace the stored signer with setSignerAddress.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode with a decompiler as a lead. Mint (0x9f230daf) requires not paused (slot 0 flag), msg.value at least mintPrice (slot 2), a per-voucher deadline not past and an unused voucher hash (slot 4). It wraps a hash of the arguments, caller, price, chain id and this address as an Ethereum signed message, recovers it with a STATICCALL to the precompile that forwards all gas (0x9f2), and reverts InvalidSignature unless the result is the signer in slot 1 (0x5c5c...d592, no code, nonce 0). It then marks the voucher used and calls mint on the MARBLE-NFT token 0x1d96...04ff, which accepts only its admins; this contract is one at the block. setSignerAddress (0x046dc166, at 0x2c4) runs the owner check on slot 0, rejects zero, emits SignerUpdated and writes slot 1. The owner 0x9f84...9371 holds an EIP-7702 delegation and has nonce 813; its functions check msg.sender, not a signature. Path state at the block: live. The owner can pause, unpause, set the price and replace the signer; the token's owner could remove this contract as a token admin, which would close the path. Mint 0x2300fac5 at block 26,379,449 succeeded. Under EIP-8151, if the signer's account took real code, ecrecover would return nothing and every mint would revert until the owner sets a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent, and the code's only calls are the withdraw, the token mint, the precompile STATICCALL and the metadata CBOR (offsets 0x372, 0x5fb, 0x9f2).
- Ruled out: a closed path: paused() is false, this contract is an admin of the token, and a real mint succeeded at block 26,379,449.
- Ruled out: a voucher another party already acted on (a rated signature finding): the voucher is checked in the same call that mints, so nothing was delivered before the check.
- Ruled out: a fault without migration on this path: the same address's real mints also fail at their senders' gas limits under EIP-8151; that is a separate rated finding (contract-2422b2e7-sender-gas-limits) and is not folded here.
- Ruled out: a direct path for buyers: no function of this contract mints without the voucher signature; the token's own admins can mint on the token directly, but that is not the paid public mint.
- Ruled out: the replay of 0x2300fac5 run eip8151_signer_code reverts at 42,450 gas, before the token mint, but the run eip8151 alone also reverts (gas limit), so it is not cited as evidence of the signer effect.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
