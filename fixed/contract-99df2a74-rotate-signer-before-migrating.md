---
id: contract-99df2a74-rotate-signer-before-migrating
format: 2
title: 'Withdrawal vault: replace the signer before it takes real code'
status: candidate
severity: INFORMATIONAL
justification: Works until the signer moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  code: bytecode
  code_url: https://etherscan.io/address/0x99df2a74821458ec5bf8bc39ec423404789df63c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x268637d2dae0c8f17e8c1d8f76cccbfb04d9ce8b'
value:
  usd: 38
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with the owner-only signer setter before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  has: 6080810186905260019060a0016020604051602081039080840390855afa
  says: the code calls the precompile at address 1 (ecrecover), forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code applies the Ethereum signed message prefix before recovering
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  has: 6001549091506001600160a01b0380831691161461095e
  says: the recovered address is compared with the address stored in slot 1
  for:
  - evidence-1
  - justification
  - what
- id: tee
  bytecode: '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  has: 496e76616c696420544545207369676e6174757265
  says: the code reverts with the text 'Invalid TEE signature' when the signature does not match
  for:
  - what
- id: no-1271
  selector: '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 call
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  has: 5b610dcf611d66565b6001600160a01b038116610e105760405162461bcd60e51b81526020600482015260086024820152675a65726f206b657960c01b604482015260640161025d565b600180546001600160a01b03838116
  says: a function checks the owner, rejects the zero address with 'Zero key' and writes slot 1, the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-selector
  bytecode: '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  has: 63318cd99214
  says: selector 0x318cd992 is in the code's dispatch table
  for:
  - notes
- id: setter-owner
  call: '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  data: '0x318cd99200000000000000000000000000000000000000000000000000000000000000bb'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0x118cdaa7'
  says: a caller that is not the owner is refused with the Ownable unauthorized-account error
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-zero
  call: '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  data: '0x318cd9920000000000000000000000000000000000000000000000000000000000000000'
  from: '0x268637d2dae0c8f17e8c1d8f76cccbfb04d9ce8b'
  reverts_with: Zero key
  says: the owner's call with the zero address is refused with 'Zero key'
  for:
  - what
- id: owner-call
  call: '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  fn: owner()(address)
  is: '0x268637d2dae0c8f17e8c1d8f76cccbfb04d9ce8b'
  says: the owner is 0x2686…cE8B
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x268637d2dae0c8f17e8c1d8f76cccbfb04d9ce8b'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: signer-call
  call: '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  data: '0xafe53629'
  is: '0x000000000000000000000000df8c05dba82b2b0a1cd3a720bcf040bbe6b59cc4'
  says: the stored signer (slot 1) is 0xdf8c…9cc4
  for:
  - action
  - evidence-3
- id: signer-code
  code: '0xdf8c05dba82b2b0a1cd3a720bcf040bbe6b59cc4'
  is: empty
  says: the signer is an account without code
  for:
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0xdf8c05dba82b2b0a1cd3a720bcf040bbe6b59cc4'
  is: 0
  says: the signer has never sent a transaction
  for:
  - evidence-3
- id: counter
  call: '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  fn: currentNonce()(uint256)
  is: 0
  says: the withdrawal counter is 0 at the block
  for:
  - notes
- id: counter-creation
  call: '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  fn: currentNonce()(uint256)
  is: 0
  at: 24482670
  says: the withdrawal counter was 0 at the block of the vault's creation transaction
  for:
  - notes
- id: emergency-owner
  call: '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  fn: requestEmergencyWithdrawal(address,uint256)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0x118cdaa7'
  says: the emergency withdrawal request is refused for a caller that is not the owner
  for:
  - notes
- id: emergency-delay
  call: '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  fn: EMERGENCY_DELAY()(uint256)
  is: 2592000
  says: the emergency delay is 2,592,000 seconds, 30 days
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  is: 20820000000000000
  says: the vault holds 0.02082 ETH
  for:
  - notes
- id: send-all-gas
  bytecode: '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  has: 5f886001600160a01b0316886040515f6040518083038185875af1
  says: the ETH payout is a call that forwards all gas
  for:
  - notes
- id: sel-2
  bytecode: '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  has: 631a32f79e14
  says: selector 0x1a32f79e, a second signed withdrawal function, is in the dispatch table
  for:
  - notes
- id: sel-3
  bytecode: '0x99df2a74821458ec5bf8bc39ec423404789df63c'
  has: 637eb86e1514
  says: selector 0x7eb86e15, a third signed withdrawal function, is in the dispatch table
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-99df2a74, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified vault (read from the bytecode): it pays ETH only against an ECDSA signature equal
    to one stored signer in its three signed withdrawal functions (all gas forwarded, no ERC-1271), and the owner-only
    setter replaces the signer first; the only other ETH exit is the owner''s emergency payout after 30 days. A
    migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, impact liveness; a candidate. whose and
    project stay empty. The refuter agreed and checked the two withdrawal functions the author had not traced. The
    dossier names no other copy.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show withdraw recovers via ecrecover and requires slot 1 signer, no ERC-1271; owner-only setter 0x318cd992 rewrites slot 1; the owner's emergency path is not the signer's act."
  claims: "e589afd903bb30cacd058ae14c0c252bc0ba472d353dd49c43f035596fa5a071"
related: []
---

## What happens

This vault pays out ETH when a withdrawal request carries an ECDSA signature from its stored signer. If the signer's account takes real code, its signatures are refused; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- The [vault's code](https://etherscan.io/address/0x99df2a74821458ec5bf8bc39ec423404789df63c#code) recovers the withdrawal signature with the ecrecover precompile and requires it to equal the stored signer.
- The vault's signer setter reverts for any caller but the [owner](https://etherscan.io/address/0x268637d2dae0c8f17e8c1d8f76cccbfb04d9ce8b), an account without code.
- The signer at the block is [0xdf8c…9cc4](https://etherscan.io/address/0xdf8c05dba82b2b0a1cd3a720bcf040bbe6b59cc4), an account without code that has never sent a transaction.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. The withdraw function (selector 0x0bd0ca9a, withdraw(address,uint256,uint256,bytes)) checks the recipient, the amount against a limit and the vault balance, and that the nonce equals the stored counter. It hashes the vault address, recipient, amount, nonce and chain id, applies the Ethereum signed message prefix, recovers the signer with the ecrecover precompile (a staticcall to address 1 forwarding all gas) and requires it to equal storage slot 1 (revert text 'Invalid TEE signature' is in the code). It then increments the counter and sends the ETH with a call that forwards all gas, so no 2,300-gas limit applies. Selector 0x318cd992 is an owner-only function that rejects the zero address ('Zero key') and writes slot 1; slot 1 is read back by 0xafe53629. No ERC-1271 selector is in the code. Two more functions (selectors 0x1a32f79e and 0x7eb86e15) take the same arguments, apply the same limit, balance and nonce checks and compare the recovered address with slot 1 after the same prefix; their revert texts name a paymaster and an executor as the recipient. Each has one call, made after the counter is incremented, behind a check of the vault's ETH balance; the call's target and value were not traced further.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: neither isValidSignature selector is in the code, and the one staticcall in the code is the precompile call.
- Ruled out: a direct call that does the same act without the signature: the owner has requestEmergencyWithdrawal and executeEmergencyWithdrawal behind a 30-day delay, for the owner only; the signer has no direct call. (checks: emergency-owner, emergency-delay)
- Ruled out: a shared key: the signer is not the owner, and the owner's functions do not depend on the signer.
- Ruled out: a 2,300-gas ETH exit: the payout sends with a call that forwards all gas. (check: send-all-gas)
- Ruled out: dormancy: the withdrawal counter is 0 at the block and at the block of the vault's creation transaction, so no signed withdrawal through withdraw has completed; a live owner and signer could still use it, so it is not closed. (checks: counter, counter-creation)
- Ruled out: Whose money: not shown by a check; the vault holds 0.0208 ETH. Names of the functions were not recovered from source (unverified); selectors were read from the code. (check: balance) Two further functions (selectors 0x1a32f79e, 0x7eb86e15; checks: sel-2, sel-3) use the same signer; the card names only the main withdraw function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
