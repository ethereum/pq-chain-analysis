---
id: contract-6c58f2fb-rotate-signer-before-migrating
format: 2
title: Swap fee signers must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a listed signer moves to real code; the owner can then point the contract at a new signer
  list.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8'
  code: bytecode
  code_url: https://etherscan.io/address/0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1804c8ab1f12e6bbf3894d4083f33e07309d1f38'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Point this contract at a fee configuration without a signer's key before that signer's account moves to
  real code.
evidence_level: bytecode
checks:
- id: swap-sel
  selector: '0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8'
  fn: swap(address,address,address,address,bytes)
  says: the code has swap, the function the signed path enters through
  for:
  - evidence-1
- id: callers-gate
  bytecode: '0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8'
  has: 335f52600360205260ff60405f20541615610bd857
  says: swap reverts unless callers[msg.sender] (slot 3 mapping) is set
  for:
  - what
- id: fee-config-call
  bytecode: '0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8'
  has: 60045f60018060a01b0382541660405192838092632fdde06960e11b82525afa
  says: swap calls getFeeConfig() (0x5fbbc0d2) on the address stored in slot 4
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: eth-prefix
  bytecode: '0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed digest carries the Ethereum signed-message prefix
  for:
  - evidence-1
  - what
- id: domain
  bytecode: '0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8'
  has: 4660e082015230610100820152610100815261102461012082610dab565b519020
  says: the signed data ends with the chain id and this contract's address
  for:
  - evidence-1
- id: deadline
  bytecode: '0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8'
  has: 6020820192835142116110c357
  says: a signature past its deadline reverts
  for:
  - evidence-1
- id: nonce-bitmap
  bytecode: '0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8'
  has: 600560205260405f208181541880915516156110b4
  says: each nonce is marked used in the bitmap at slot 5 and cannot be used twice
  for:
  - evidence-1
- id: signer-list
  bytecode: '0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8'
  has: 5b511683146110ae57
  says: the recovered address is compared with each entry of the signer list
  for:
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8'
  has: 5b8151916001600160a01b03909116905f5b83811061108c57632057875960e21b5f5260045ffd
  says: when no entry matches, the call reverts with InvalidSigner()
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - what
- id: setter
  bytecode: '0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8'
  has: 610190610d69565b61019861129e565b6101a181610e4f565b600480546001600160a01b0319166001600160a01b03929092169182179055
  says: selector 0xe25a77bb checks the owner, refuses the zero address and replaces the fee configuration address
    in slot 4
  for:
  - action
  - evidence-2
  - justification
- id: owner-only
  bytecode: '0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8'
  has: 5b5f546001600160a01b031633036112b157
  says: the owner check compares the caller with the owner in slot 0
  for:
  - action
  - evidence-2
  - justification
- id: config-getter
  bytecode: '0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8'
  has: 806335b4036b14610c5d57
  says: selector 0x35b4036b is dispatched to the getter of slot 4
  for:
  - evidence-2
- id: owner
  call: '0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8'
  fn: owner()(address)
  is: '0x1804c8AB1F12E6bbf3894d4083f33e07309d1f38'
  says: the owner at the block, who can replace the fee configuration
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x1804c8ab1f12e6bbf3894d4083f33e07309d1f38'
  is: empty
  says: the owner is a key-held account without code, able to act
  for:
  - action
  - justification
- id: config
  call: '0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8'
  data: '0x35b4036b'
  is: '0x000000000000000000000000867d131468e5af9ae486130a90a821d35ee95160'
  says: the fee configuration contract the swap reads its signer list from
  for:
  - evidence-2
  - what
- id: config-code
  code: '0x867d131468e5af9ae486130a90a821d35ee95160'
  is: contract
  says: the fee configuration address holds code, so the swap path is wired
  bytes: 5221
  for:
  - what
- id: signers
  call: '0x867d131468e5af9ae486130a90a821d35ee95160'
  data: '0x5fbbc0d2'
  is: '0x0000000000000000000000000000000000000000000000000000000000002710000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c8000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000040000000000000000000000003950c53ea9e8ae9f3e6eb7b89de4e0dbea9472b0000000000000000000000000322ec64e23a20354808c0b40fbc81f1bf877a94900000000000000000000000040bc1e03ced8b00bd2246c0964a9d067343f15e2000000000000000000000000322ec64e23a20354808c0b40fbc81f1bf877a949000000000000000000000000000000000000000000000000000000000000000200000000000000000000000077e7c5cbeaad915cf5462064b02984e16a902e67000000000000000000000000b317d9b4b00c7664381db8f3132c774c3c99398c000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000d96ae67955de94caac04efc8edb857557dd67c2b000000000000000000000000892afe25be91699b45c8bd618504aca4cb815ac0000000000000000000000000713cd4dc546805b06d2b8188258c355875e9f4e70000000000000000000000002441700844fe17aee1ae5bbe9855e9b1be9a89950000000000000000000000008bce4b09802634b0b719bbdcc1ac930ca6a6becf0000000000000000000000002790e96b15d8abdf55e1cefaf48082abc2d7c1de000000000000000000000000840b0d2a22c7a9621fe123de961fe3e5783064f5000000000000000000000000ee32c81aa9430118158dd413e5e263bc12f7a98500000000000000000000000063ea136019f239c0233adefaf2fb8e11ecb7abc90000000000000000000000009b3a7383db34e4c4b0b8488af39cfbc9c6d2277f'
  says: 'getFeeConfig() at the block: its third list, the one swap matches against, holds ten signer addresses'
  for:
  - what
- id: signer-code-1
  code: '0xd96ae67955de94caac04efc8edb857557dd67c2b'
  is: empty
  says: a listed signer has no code, so it still signs
  for:
  - what
- id: signer-code-2
  code: '0x892afe25be91699b45c8bd618504aca4cb815ac0'
  is: empty
  says: a listed signer has no code, so it still signs
  for:
  - what
- id: signer-code-3
  code: '0x713cd4dc546805b06d2b8188258c355875e9f4e7'
  is: empty
  says: a listed signer has no code, so it still signs
  for:
  - what
- id: signer-code-4
  code: '0x2441700844fe17aee1ae5bbe9855e9b1be9a8995'
  is: empty
  says: a listed signer has no code, so it still signs
  for:
  - what
- id: signer-code-5
  code: '0x2790e96b15d8abdf55e1cefaf48082abc2d7c1de'
  is: empty
  says: a listed signer has no code, so it still signs
  for:
  - what
- id: signer-code-6
  code: '0x840b0d2a22c7a9621fe123de961fe3e5783064f5'
  is: empty
  says: a listed signer has no code, so it still signs
  for:
  - what
- id: signer-code-7
  code: '0xee32c81aa9430118158dd413e5e263bc12f7a985'
  is: empty
  says: a listed signer has no code, so it still signs
  for:
  - what
- id: signer-code-8
  code: '0x63ea136019f239c0233adefaf2fb8e11ecb7abc9'
  is: empty
  says: a listed signer has no code, so it still signs
  for:
  - what
- id: signer-code-9
  code: '0x9b3a7383db34e4c4b0b8488af39cfbc9c6d2277f'
  is: empty
  says: a listed signer has no code, so it still signs
  for:
  - what
- id: signer-code-10
  code: '0x8bce4b09802634b0b719bbdcc1ac930ca6a6becf'
  is: delegation
  bytes: 23
  says: a listed signer holds an EIP-7702 delegation, which still recovers
  for:
  - what
- id: code-here-notes
  code: '0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6c58f2fb-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from PQ-19 to PQ-17 INFORMATIONAL rotate-signer-before-migrating: an unverified swap contract
    accepts a swap only with an ECDSA signature from a signer in its fee configuration''s list, with no ERC-1271
    path and no unsigned path; the owner can replace that configuration, so the action is to rotate signers before
    they migrate. Stays a candidate with its question on which callers are approved. Two refuters agreed; card check
    ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show swap matches ecrecover against getFeeConfig's signer list (no 1271), an owner-only setter replaces the config, and the ten signers have no real code"
  claims: "453709823f171d24c8a93903fb4dd30e2eab6d4d29516d434e416db8fd9e3c33"
related: []
---

## What happens

This contract runs swaps for callers its owner approved, only when a signer listed by a separate fee configuration contract signed the terms with ECDSA. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Its ten listed signers have no real code today.

## Evidence

- [swap](https://etherscan.io/address/0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8#code) recovers an ECDSA signature over its terms, a nonce and a deadline, and reverts unless the signer is in the fee configuration's list.
- [The owner](https://etherscan.io/address/0x6c58f2fb2faead30ecd53b91a653a3d28eb3ced8#code) can point the contract at another fee configuration, and so at another signer list.

## Reviewer notes

### Mechanism

swap(address,address,address,address,bytes) (0x54d61b9c) first requires callers[msg.sender] (mapping at slot 3, set by the owner through manageCaller). It calls getFeeConfig() (0x5fbbc0d2) on the address in slot 4, which returns three address lists and a flag. The signature routine checks the deadline against the block time, flips the nonce bit in the bitmap at slot 5 (InvalidNonce if already used), hashes abi.encode(token argument, amount, fee recipient, fee amount, nonce, deadline, chainid, this) with the Ethereum signed-message prefix, recovers it with OpenZeppelin-style ECDSA (precompile 0x01 with all gas) and loops over the third list, reverting InvalidSigner (0x815e1d64) unless the recovered address is in it. The swap then moves the token held by this contract and pays fees. The slot-4 setter (selector 0xe25a77bb) is owner-only (slot 0 == caller) and replaces the configuration address; the getter is 0x35b4036b. The pause flag (slot 0, bit 160) is read only by pause, unpause and paused, not by swap. At the block slot 4 holds 0x867d131468e5af9ae486130a90a821d35ee95160; its getFeeConfig() returns ten signers, nine with no code and one (0x8bce4b09802634b0b719bbdcc1ac930ca6a6becf) with a 23-byte EIP-7702 delegation, so all ten still sign. The owner 0x1804c8ab1f12e6bbf3894d4083f33e07309d1f38 has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's template (a broker NFT's withdrawAllWithSig): not this code; the recovered address is matched against a stored signer list, not a holder.
- Ruled out: a signed shortcut beside a direct call: swap has no unsigned variant and the signer is a listed key, not the caller.
- Ruled out: ERC-1271: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas.
- Ruled out: a signature another party holds and acts on later: it is consumed in the same call under a nonce bitmap.
- Ruled out: a pause closing the path: the pause flag does not guard swap.
- Ruled out: an empty or migrated signer list: ten signers, none with real code (one EIP-7702 delegation).

### Questions

- Which callers has manageCaller approved (topic 0xcf78b0eae4caaf30f25bc7d475afca518dd05cdce1951ac9c7bca4abd3700c6b)? With none, swap is dormant until the owner approves one.
- Can the fee configuration contract replace its own signer list, and who holds the signer keys?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
