---
id: contract-1e7c3286-rotate-signer-before-migrating
format: 2
title: Contract's signer must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can have the signer replaced
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e7c32864e40a4dd7235bb9b6ea9fc3d53cdd6b1'
  code: bytecode
  code_url: https://etherscan.io/address/0x1e7c32864e40a4dd7235bb9b6ea9fc3d53cdd6b1#code
  copies: 6
  family: 80b6fd4bc60f447c35e951f51c8e78cd
  upgradeable: 'no'
  admin: '0xc82b6ca474c474592a781d0f92d97b5391ecf89a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Name an operator with setOperator and replace the signer with setSigner before the signer's account takes
  real code.
evidence_level: bytecode
checks:
- id: isvalid-sel
  selector: '0x1e7c32864e40a4dd7235bb9b6ea9fc3d53cdd6b1'
  fn: isValidSignature(bytes32,bytes)
  says: the contract has an isValidSignature(bytes32,bytes) function
  for:
  - what
- id: isvalid-dispatch
  bytecode: '0x1e7c32864e40a4dd7235bb9b6ea9fc3d53cdd6b1'
  has: 631626ba7e146100c057
  says: selector 0x1626ba7e is dispatched to 0x00c0, which decodes the arguments and jumps to the check at 0x059e
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x1e7c32864e40a4dd7235bb9b6ea9fc3d53cdd6b1'
  has: 600188838360405160200180807f19457468657265756d205369676e6564204d6573736167653a0a353400000000
  says: the check builds an Ethereum signed message of 54 bytes and targets the ecrecover precompile (address 1)
  for:
  - evidence-1
  - what
- id: ecrec-gas
  bytecode: '0x1e7c32864e40a4dd7235bb9b6ea9fc3d53cdd6b1'
  has: 6020604051602081039080840390855afa158015610ea9
  says: the precompile is called with all remaining gas (GAS STATICCALL) and a failed call reverts
  for:
  - notes
- id: cmp
  bytecode: '0x1e7c32864e40a4dd7235bb9b6ea9fc3d53cdd6b1'
  has: 5b60006105aa8383610d6e565b73ffffffffffffffffffffffffffffffffffffffff16600360009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1614
  says: isValidSignature returns whether the recovered address equals the address in storage slot 3
  for:
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0x1e7c32864e40a4dd7235bb9b6ea9fc3d53cdd6b1'
  slot: '0x3'
  is: '0x000000000000000000000000c82b6ca474c474592a781d0f92d97b5391ecf89a'
  says: the stored signer is 0xc82b6ca474c474592a781d0f92d97b5391ecf89a
  for:
  - evidence-1
  - evidence-3
  - what
- id: setsigner-sel
  bytecode: '0x1e7c32864e40a4dd7235bb9b6ea9fc3d53cdd6b1'
  has: 80636c19e7831461041a57
  says: setSigner(address) (0x6c19e783) is dispatched to 0x041a, which jumps to 0x092e
  for:
  - action
  - evidence-2
- id: setsigner
  bytecode: '0x1e7c32864e40a4dd7235bb9b6ea9fc3d53cdd6b1'
  has: 5b600160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146109f1576040517f08c379a00000000000000000000000000000000000000000000000000000000081526004018080602001828103825260168152602001807f4f4e4c595f434f4e54524143545f4f50455241544f520000000000000000000081525060200191505060405180910390fd5b80600360006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: setSigner reverts ONLY_CONTRACT_OPERATOR unless the caller is the address in slot 1, then writes the new
    signer into slot 3
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setop-sel
  bytecode: '0x1e7c32864e40a4dd7235bb9b6ea9fc3d53cdd6b1'
  has: 63b3ab15fb146104a857
  says: setOperator(address) (0xb3ab15fb) is dispatched to 0x04a8, which jumps to 0x0a5a
  for:
  - action
  - evidence-2
- id: setop
  bytecode: '0x1e7c32864e40a4dd7235bb9b6ea9fc3d53cdd6b1'
  has: 5b6000809054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614610b1c576040517f08c379a00000000000000000000000000000000000000000000000000000000081526004018080602001828103825260138152602001807f4f4e4c595f434f4e54524143545f4f574e45520000000000000000000000000081525060200191505060405180910390fd5b80600160006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: setOperator reverts ONLY_CONTRACT_OWNER unless the caller is the address in slot 0, then writes the new
    operator into slot 1
  for:
  - action
  - evidence-2
  - justification
- id: op-zero
  call: '0x1e7c32864e40a4dd7235bb9b6ea9fc3d53cdd6b1'
  fn: operator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no operator is set at the block
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x1e7c32864e40a4dd7235bb9b6ea9fc3d53cdd6b1'
  fn: owner()(address)
  is: '0xc82b6ca474c474592a781d0f92d97b5391ecf89a'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
- id: owner-code
  code: '0xc82b6ca474c474592a781d0f92d97b5391ecf89a'
  is: empty
  says: the owner and signer has no code at the block, so its signatures recover today
  for:
  - action
  - evidence-3
  - justification
- id: owner-nonce
  nonce: '0xc82b6ca474c474592a781d0f92d97b5391ecf89a'
  is: 26
  says: the owner and signer has sent 26 transactions, so it is a live key
  for:
  - action
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1e7c3286, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified signer contract, judged from bytecode (candidate): isValidSignature returns true only
    when ECDSA recovers its one stored signer, no ERC-1271 or code-size fallback. Replacing the key takes two steps:
    the owner (the same account as the signer, live, no code) names an operator with setOperator, then the operator
    calls setSigner. A migration notice: INFORMATIONAL PQ-17 (was LOW). whose left empty; who relies on it needs
    logs. The 5 other copies are not covered. No corrections by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature accepts only the slot-3 signer (cmp, signer-slot); setSigner needs the unset operator (op-zero), which the live owner can name via setOperator (setop, owner-code)"
  claims: "714ce3a7a06c82ee96a252a798e5f7e27067dea646bd7219b47095d9ea4c110f"
related: []
---

## What happens

This contract answers signature checks for itself: a signature counts only if ECDSA recovers its one stored signer. If that account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. No operator is set to replace it.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x1e7c32864e40a4dd7235bb9b6ea9fc3d53cdd6b1#code) recovers a signed message with ECDSA and returns true only for the signer in storage.
- [setSigner](https://etherscan.io/address/0x1e7c32864e40a4dd7235bb9b6ea9fc3d53cdd6b1#code) is open only to the operator, which is unset; the owner names the operator with setOperator.
- [The signer](https://etherscan.io/address/0xc82b6ca474c474592a781d0f92d97b5391ecf89a) is also the owner: an account without code that has sent 26 transactions.

## Reviewer notes

### Mechanism

Unverified code (5,666 bytes), read from the disassembly; no decompiler output. isValidSignature(bytes32,bytes) (0x1626ba7e, dispatched to 0x00c0, body 0x059e) calls 0x0d6e, which hashes the Ethereum signed-message prefix for a 54-byte message, zeroes the output word, and calls the ecrecover precompile (address 1) with all remaining gas (0x0e97); a failed call reverts. 0x059e then returns true only when the result equals the address in slot 3 (0x05c1-0x05fa). Under EIP-8151 a signer with real code recovers nothing, the zeroed word stays, and the check returns false. setSigner(address) (0x6c19e783 -> 0x041a -> 0x092e) requires CALLER == slot 1, the operator ('ONLY_CONTRACT_OPERATOR'), and writes slot 3. setOperator(address) (0xb3ab15fb -> 0x04a8 -> 0x0a5a) requires CALLER == slot 0, the owner ('ONLY_CONTRACT_OWNER'), and writes slot 1. At the block slot 3 holds 0xc82b...f89a, which is also owner(); operator() is zero, so the signer can be replaced only after the owner names an operator. The owner has no code and nonce 26, so it is a live key. The contract holds no ETH and no priced tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 or second path for a signer with code: the code has one STATICCALL, to the ecrecover precompile (0x0e98); its only other calls are the token and ETH transfers of withdraw and the allowance functions, which the operator alone can call.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (0x0e97-0x0e98), and the dossier lists no replays, so nothing is shown to break under the change by itself.
- Ruled out: an unset key: slot 3 holds 0xc82b6ca474c474592a781d0f92d97b5391ecf89a, an account without code.
- Ruled out: a closed path: the owner, a live account without code, can name an operator, who can then replace the signer.
- Ruled out: other copies: the study counts 6 addresses with this code; this card covers this address and its own keys only.

### Questions

- Which contracts call isValidSignature on this address, and which token allowances has it granted with setAllowance? Both need logs or traces; until then it is not shown whose money or service depends on this signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
