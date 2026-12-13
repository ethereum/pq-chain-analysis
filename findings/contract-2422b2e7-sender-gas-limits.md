---
id: contract-2422b2e7-sender-gas-limits
format: 2
title: MARBLE-NFT mints sent with a tight gas limit fail under EIP-8151
status: candidate
severity: LOW
justification: A real mint fails at its sender's gas limit under EIP-8151; a higher gas limit is a simple fix.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  label: 'deployed by MARBLE-NFT: Deployer'
  code: decompiled
  code_url: code/0x89db6ad5f2af9df69a901152ae06a1a0adc14796ebd67c19f3d23d566796d9b7.sol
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
action: Re-estimate the gas limit of mint transactions under EIP-8151 wherever it is set, and leave a margin above
  today's estimate.
evidence_level: executed
checks:
- id: ecrec
  bytecode: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the precompile at address 1 that forwards all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  has: 5b6001600160a01b03161461055857604051638baa579f
  says: the recovered address is compared with the stored signer, else InvalidSignature reverts
  for:
  - evidence-1
  - what
- id: sig-hash
  bytecode: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332000000005f908152601c829052603c9020600154
  says: the voucher hash is wrapped as an Ethereum signed message and the signer is read from slot 1
  for:
  - evidence-1
  - what
- id: price
  bytecode: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  has: 5b6002543410156104285760405163cd1c8867
  says: mint reverts unless msg.value is at least the price in slot 2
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
- id: signer
  call: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  fn: signerAddress()(address)
  is: '0x5c5c6074307944639c3630f701ebb90496bfd592'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: paused
  call: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  fn: paused()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - what
- id: owner
  call: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  fn: owner()(address)
  is: '0x9f84440756629b42c57e75033c7b5b77d7679371'
  says: the owner at the block
  for:
  - whose
- id: withdraw
  bytecode: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  has: 5b6103566106e6565b5f80546040516001600160a01b039091169047908381818185875af1
  says: withdraw checks the owner and sends the contract's whole balance to the owner in slot 0
  for:
  - whose
- id: tx-2300
  tx: '0x2300fac56d82beb94a973d50807ab377d9c1594abb4264c6b8afe7a4004ab4c3'
  to: '0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d'
  ok: true
  says: a real mint to this address that succeeded
  for:
  - evidence-2
- id: today-2300
  replay: '0x2300fac56d82beb94a973d50807ab377d9c1594abb4264c6b8afe7a4004ab4c3'
  run: today
  ok: true
  says: the replay reproduces the mint's success under today's rules
  for:
  - evidence-2
  - justification
  - what
- id: e8151-2300
  replay: '0x2300fac56d82beb94a973d50807ab377d9c1594abb4264c6b8afe7a4004ab4c3'
  run: eip8151
  ok: false
  says: under EIP-8151 the same mint with its own gas limit reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: today-6049
  replay: '0x6049f2e960ce92c3509deb151eb0975803373839017aee22764d09ab4d93ba82'
  run: today
  ok: true
  says: a second mint succeeds under today's rules
  for:
  - what
- id: e8151-6049
  replay: '0x6049f2e960ce92c3509deb151eb0975803373839017aee22764d09ab4d93ba82'
  run: eip8151
  ok: false
  says: the second mint also reverts under EIP-8151 with its own gas limit
  for:
  - action
  - what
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
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: MARBLE-NFT minter: two real mints revert under EIP-8151 at their own gas limits, signer has no code;
    candidate until a more-gas replay exists; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode recovers the voucher signer with all gas and compares the stored signer; replays as recorded in the study dossier"
  claims: "35e9d89422613ac97af097227e307a96f3ccb2da94dbc95555fe52bedda6c604"
related: [contract-2422b2e7-rotate-signer-before-migrating]
---

## What happens

Buyers mint MARBLE-NFT tokens here by paying the price and sending a voucher that a stored signer key signs, checked with ECDSA; minting is not paused at the block. The check costs more under EIP-8151, and real mints sent with a tight gas limit revert.

## Evidence

- [The contract's code](https://etherscan.io/address/0x2422b2e752ecac1ab4b3702e501b0bb8f70e923d#code) recovers the voucher's signer with ECDSA, forwarding all gas, and reverts unless it is the stored signer.
- [A real mint](https://etherscan.io/tx/0x2300fac56d82beb94a973d50807ab377d9c1594abb4264c6b8afe7a4004ab4c3) succeeds today and reverts when replayed under EIP-8151 with its own gas limit.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode with a decompiler as a lead. The mint function (selector 0x9f230daf) requires the contract not paused, msg.value at least mintPrice (slot 2), a deadline not past, and an unused voucher hash (slot 4 mapping); it hashes the caller, price, chain id and this address into an Ethereum signed message, recovers it with a STATICCALL to the precompile at address 1 that forwards gas() (offset 0x9f2), and reverts InvalidSignature unless the result equals signerAddress (slot 1, 0x5c5c...d592, no code, nonce 0). It then marks the voucher used, increments lastMintedId and calls mint (0x9407375e) on the MARBLE-NFT token 0x1d96...04ff with all remaining gas, reverting if that call fails. Mint 0x2300fac5 (block 26,379,449) had a gas limit of 417,321 and used 412,877; mint 0x6049f2e9 (block 26,359,007) had 417,152 and used 412,709. Both are replayed: they succeed today and revert under EIP-8151 with their own limits, and the same transaction reverts with the signer given a 7702 delegation too, so the signer's key is not the cause. Withdraw (0x3ccfd60b, onlyOwner) sends the whole balance to the owner 0x9f84...9371, an account with an EIP-7702 delegation and nonce 813.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: the recovery STATICCALL forwards gas() (bytecode at offset 0x9dc to 0x9f2), so no constant below the new price is given to the precompile.
- Ruled out: a closed path: paused() is false at the block, and the last replayed mint (block 26,379,449) succeeded on chain.
- Ruled out: a separate migration notice on the same contract: the signer 0x5c5c6074307944639c3630f701ebb90496bfd592 can be replaced by setSignerAddress (0x046dc166, onlyOwner) by the live owner; if that key moves to real code, mints stop until the owner rotates it. That is a rotate-signer-before-migrating notice for the reader to link, not folded here.
- Ruled out: the replay of 0x2300fac5 run eip8151_signer_code fails at 42,450 gas: that is the signer migration effect above, not a gas limit, and is not cited.
- Ruled out: copies: the dossier lists no other address running this code.

### Questions

- No replay of 0x2300fac56d82beb94a973d50807ab377d9c1594abb4264c6b8afe7a4004ab4c3 or 0x6049f2e960ce92c3509deb151eb0975803373839017aee22764d09ab4d93ba82 with more gas (eip8151_more_gas) is on record; that a higher limit fixes the mint rests on the recovery and the token call forwarding all gas. The replay reports a revert, not out of gas, and gas used below the limit; whether the token's mint call runs out of gas under the 63/64 rule is not read from a trace.
- Whether the MARBLE-NFT token 0x1d963688fe2209a98db35c67a041524822cf04ff still accepts mints from this contract after block 26,379,449 is not read; no minter getter on the token was found.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
