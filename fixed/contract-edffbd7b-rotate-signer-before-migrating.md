---
id: contract-edffbd7b-rotate-signer-before-migrating
format: 2
title: Reward claims stop if the stored signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims work until the signer account takes real code; the owner can replace the key with a direct
  call.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xedffbd7b6f6060e29b262681e9ff52d8772258c9'
  code: bytecode
  code_url: https://etherscan.io/address/0xedffbd7b6f6060e29b262681e9ff52d8772258c9#code
  proxy_of: '0xa812a045c0339bfcca66d4c0ea2023c41ee0bb39'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8bfc4bc806a0a9249c22ec3055bd3479e1be4a17'
value:
  usd: 377
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the stored signer with setSignAddress before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: claimeth
  selector: '0xa812a045c0339bfcca66d4c0ea2023c41ee0bb39'
  fn: claimETHByUserId(uint256,uint256,uint256,uint256,bytes)
  says: the implementation has the claimETHByUserId entry point
  for:
  - evidence-1
  - what
- id: claimjump
  selector: '0xa812a045c0339bfcca66d4c0ea2023c41ee0bb39'
  fn: claimJUMPByUserId(uint256,uint256,uint256,uint256,bytes)
  says: the implementation has the claimJUMPByUserId entry point
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0xa812a045c0339bfcca66d4c0ea2023c41ee0bb39'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery calls ecrecover (precompile 0x1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-s
  bytecode: '0xa812a045c0339bfcca66d4c0ea2023c41ee0bb39'
  has: 7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0831115
  says: the ECDSA library rejects a signature with s above the secp256k1 half-order
  for:
  - notes
- id: claimeth-slot
  bytecode: '0xa812a045c0339bfcca66d4c0ea2023c41ee0bb39'
  has: 6065549091506001600160a01b0316610ff982856114c3565b6001600160a01b03161461104f57
  says: claimETH loads the stored signer from slot 0x65 and requires the recovered address to equal it
  for:
  - evidence-1
  - what
- id: claimjump-slot
  bytecode: '0xa812a045c0339bfcca66d4c0ea2023c41ee0bb39'
  has: 6065549091506001600160a01b0316610ddf82856114c3565b6001600160a01b031614
  says: claimJUMP loads the stored signer from slot 0x65 and requires the recovered address to equal it
  for:
  - evidence-1
  - what
- id: claimeth-pay
  bytecode: '0xa812a045c0339bfcca66d4c0ea2023c41ee0bb39'
  has: 5b604051600090339088908381818185875af1
  says: claimETH calls the caller with the claim's ETH amount
  for:
  - what
- id: claimjump-pay
  bytecode: '0xa812a045c0339bfcca66d4c0ea2023c41ee0bb39'
  has: 606d54610e56906001600160a01b0316338861141a56
  says: claimJUMP loads the reward token, the caller and the amount and calls transfer
  for:
  - what
- id: setter-slot
  bytecode: '0xa812a045c0339bfcca66d4c0ea2023c41ee0bb39'
  has: 606580546001600160a01b0319166001600160a01b0392909216919091179055
  says: setSignAddress writes the new address to the signer slot 0x65
  for:
  - action
  - evidence-2
  - what
- id: claim-revert
  call: '0xedffbd7b6f6060e29b262681e9ff52d8772258c9'
  fn: claimETHByUserId(uint256,uint256,uint256,uint256,bytes)
  args:
  - 999999
  - 1
  - 0
  - 0
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'claimETH: Invalid Signed Message'
  says: a claim with a signature that does not recover to the signer reverts
  for:
  - evidence-1
  - justification
  - what
- id: jump-revert
  call: '0xedffbd7b6f6060e29b262681e9ff52d8772258c9'
  fn: claimJUMPByUserId(uint256,uint256,uint256,uint256,bytes)
  args:
  - 999999
  - 1
  - 0
  - 0
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'claimJUMP: Invalid Signed Message'
  says: a JUMP claim with a non-matching signature reverts
  for:
  - evidence-1
  - what
- id: zero-sig
  call: '0xedffbd7b6f6060e29b262681e9ff52d8772258c9'
  fn: claimETHByUserId(uint256,uint256,uint256,uint256,bytes)
  args:
  - 999999
  - 1
  - 0
  - 0
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a recovery that yields no address reverts with ECDSA: invalid signature'
  for:
  - what
- id: setter-guard
  call: '0xedffbd7b6f6060e29b262681e9ff52d8772258c9'
  fn: setSignAddress(address)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner call to setSignAddress reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-ok
  call: '0xedffbd7b6f6060e29b262681e9ff52d8772258c9'
  fn: setSignAddress(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0xce35cea731a6191c01de0f5711d0710967e54ebe'
  is: 0x
  says: the owner can call setSignAddress successfully
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xedffbd7b6f6060e29b262681e9ff52d8772258c9'
  fn: signAddress()(address)
  is: '0xcd3e7adf537f8a0bbfae1c5929918763188dd3c4'
  says: the stored signer at the block is 0xcd3e7adf537f8a0bbfae1c5929918763188dd3c4
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xcd3e7adf537f8a0bbfae1c5929918763188dd3c4'
  is: empty
  says: the stored signer account has no code
  for:
  - evidence-3
  - what
- id: signer-nonce
  nonce: '0xcd3e7adf537f8a0bbfae1c5929918763188dd3c4'
  is: 0
  says: the stored signer account has sent no transactions
  for:
  - evidence-3
- id: signer-slot
  storage: '0xedffbd7b6f6060e29b262681e9ff52d8772258c9'
  slot: '0x65'
  is: '0x000000000000000000000000cd3e7adf537f8a0bbfae1c5929918763188dd3c4'
  says: storage slot 0x65 holds the signer address
  for:
  - what
- id: owner
  call: '0xedffbd7b6f6060e29b262681e9ff52d8772258c9'
  fn: owner()(address)
  is: '0xce35cea731a6191c01de0f5711d0710967e54ebe'
  says: the owner at the block is 0xce35cea731a6191c01de0f5711d0710967e54ebe
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner-code
  code: '0xce35cea731a6191c01de0f5711d0710967e54ebe'
  is: empty
  says: the owner account has no code
  for:
  - action
  - evidence-2
  - what
  - whose
- id: owner-nonce
  nonce: '0xce35cea731a6191c01de0f5711d0710967e54ebe'
  min: 1
  says: the owner account has sent transactions and is live
  for:
  - action
  - what
- id: no1271
  bytecode: '0xa812a045c0339bfcca66d4c0ea2023c41ee0bb39'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no1271-old
  bytecode: '0xa812a045c0339bfcca66d4c0ea2023c41ee0bb39'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xedffbd7b6f6060e29b262681e9ff52d8772258c9'
  is: '208708678243056907'
  says: the proxy holds 0.2087 ETH at the block
  for:
  - whose
- id: teamaddr
  call: '0xedffbd7b6f6060e29b262681e9ff52d8772258c9'
  fn: teamAddr()(address)
  is: '0xfe49c3d7b7ef988233fadded69f7b624a392e017'
  says: the teamAddr that recover pays is 0xfe49c3d7b7ef988233fadded69f7b624a392e017
  for:
  - whose
- id: sweep-guard
  call: '0xedffbd7b6f6060e29b262681e9ff52d8772258c9'
  fn: recover(uint256)
  args:
  - 1
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can call recover(uint256)
  for:
  - whose
- id: sweep-ok
  call: '0xedffbd7b6f6060e29b262681e9ff52d8772258c9'
  data: '0x0ca356820000000000000000000000000000000000000000000000000000000000000001'
  from: '0xce35cea731a6191c01de0f5711d0710967e54ebe'
  is: 0x
  says: the owner can call recover(uint256) successfully
  for:
  - whose
- id: sweep-big
  call: '0xedffbd7b6f6060e29b262681e9ff52d8772258c9'
  fn: recover(uint256)
  args:
  - 208708678243056908
  from: '0xce35cea731a6191c01de0f5711d0710967e54ebe'
  reverts_with: teamAddr Unable to Withdraw ETH
  says: recover tries to send its argument in ETH to teamAddr; the balance is too low here
  for:
  - whose
- id: init
  call: '0xedffbd7b6f6060e29b262681e9ff52d8772258c9'
  fn: initialize(address,address,address,address)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '0x3333333333333333333333333333333333333333'
  - '0x4444444444444444444444444444444444444444'
  reverts_with: 'Initializable: contract is already initialized'
  says: the proxy is already initialized
  for:
  - notes
- id: admin-slot
  storage: '0xedffbd7b6f6060e29b262681e9ff52d8772258c9'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000008bfc4bc806a0a9249c22ec3055bd3479e1be4a17'
  says: the EIP-1967 admin slot holds 0x8bfc4bc806a0a9249c22ec3055bd3479e1be4a17
  for:
  - notes
- id: admin-code
  code: '0x8bfc4bc806a0a9249c22ec3055bd3479e1be4a17'
  is: empty
  says: the proxy admin account has no code
  for:
  - notes
- id: admin-nonce
  nonce: '0x8bfc4bc806a0a9249c22ec3055bd3479e1be4a17'
  min: 1
  says: the proxy admin account is live
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-edffbd7b, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice, covered by the amended text (no unfixed): the proxy
    pays ETH and JUMP claims on an ECDSA signature from its stored signer, recovered with all gas; the owner without
    code can call setSignAddress directly to replace the signer. Candidate at bytecode evidence. Author and refuter
    agree; no reader correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: claimETHByUserId and claimJUMPByUserId recover an ECDSA signature with all gas and require it to equal the stored signer, which has no code; the owner without code can call setSignAddress directly, so the amended text covers it (no unfixed); candidate because the implementation is unverified bytecode; no other card covers this contract."
  claims: "c036f73fc5be98e90c8bc6d65b489b3d9d6f77b40dbe3458d20c190e785bbdcc"
related: []
---

## What happens

This proxy pays ETH and JUMP claims to callers with a signature from its stored signer, recovered with ECDSA. If the signer account takes real code, recovery fails and claims stop until the owner replaces it; an EIP-7702 delegation still works. The owner can replace the signer with setSignAddress.

## Evidence

- [claimETHByUserId and claimJUMPByUserId](https://etherscan.io/address/0xa812a045c0339bfcca66d4c0ea2023c41ee0bb39#code) recover a signature with ECDSA and reject it unless it matches the stored signer.
- [setSignAddress](https://etherscan.io/address/0xa812a045c0339bfcca66d4c0ea2023c41ee0bb39#code) replaces the stored signer; only the [owner](https://etherscan.io/address/0xce35cea731a6191c01de0f5711d0710967e54ebe) can call it.
- The stored signer is [0xCD3E…d3c4](https://etherscan.io/address/0xcd3e7adf537f8a0bbfae1c5929918763188dd3c4), an account without code that has sent no transactions.

## Reviewer notes

### Mechanism

The implementation behind the proxy is 0xa812a045c0339bfcca66d4c0ea2023c41ee0bb39 (unverified, read from bytecode). claimETHByUserId and claimJUMPByUserId build a message hash from the caller, the claim fields, the caller's nonce, the chain id and this proxy, apply the Ethereum Signed Message prefix, load signAddress from storage slot 0x65, recover the address with the ECDSA library (a STATICCALL to precompile 0x1 with GAS, with the s <= n/2 check) and require equality; a mismatch reverts with claimETH or claimJUMP: Invalid Signed Message. Under EIP-8151 ecrecover returns empty for an account with real code; the library reads a zero word and reverts with ECDSA: invalid signature. setSignAddress(address) runs the owner check (caller == owner in slot 0x33), rejects the zero address (invalid address) and stores the new signer in slot 0x65. Neither ERC-1271 selector is in the code. At the block the owner is 0xce35cea731a6191c01de0f5711d0710967e54ebe (no code, nonce 47) and the stored signer is 0xcd3e7adf537f8a0bbfae1c5929918763188dd3c4 (no code, nonce 0, presumed live). The owner can also send the contract's ETH to teamAddr with recover(uint256) (owner-only, slot 0x6e). The proxy admin is 0x8bfc4bc806a0a9249c22ec3055bd3479e1be4a17 (no code, nonce 1).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) appears in the implementation bytecode, so the signer account is never asked.
- Ruled out: a fixed gas amount: the recovery is a STATICCALL to precompile 0x1 with GAS, not a constant, so the gas price change is not this contract's issue.
- Ruled out: a signature-rechecked issue: the claim signature is checked in the same call that uses it, and the owner can replace the signer or withdraw the ETH without the signer migrating, so migrating adds nothing.
- Ruled out: a closed path: the proxy is initialized (initialize reverts), owner and signer are set, and the contract holds ETH; claimETH still runs.
- Ruled out: copies: the dossier lists none; this address is the only one running this code.
- Ruled out: the amended EIP-8151 covers this contract: the owner can replace the signer by a direct call behind the owner check, so no unfixed is claimed.
- Ruled out: the proxy is upgradeable; its admin 0x8bfc4bc806a0a9249c22ec3055bd3479e1be4a17 is an account without code with nonce 1, a second path to replace the code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
