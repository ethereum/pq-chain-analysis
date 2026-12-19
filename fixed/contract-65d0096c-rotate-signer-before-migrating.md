---
id: contract-65d0096c-rotate-signer-before-migrating
format: 2
title: Signed-request signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Fine until the signer's account takes real code; the owner can then set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65d0096c53527dbf5281ce944da511bfa168e491'
  code: bytecode
  code_url: https://etherscan.io/address/0x65d0096c53527dbf5281ce944da511bfa168e491#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa888072efd22668e16d0367869866560bb3cf169'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: ec
  bytecode: '0x65d0096c53527dbf5281ce944da511bfa168e491'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls address 1 (ecrecover) with a 128-byte input and forwards all gas
  for:
  - evidence-1
  - what
- id: zero
  bytecode: '0x65d0096c53527dbf5281ce944da511bfa168e491'
  has: 73ffffffffffffffffffffffffffffffffffffffff811661459e576040517f5cd5d233
  says: a recovered address of zero reverts
  for:
  - what
- id: cmp
  bytecode: '0x65d0096c53527dbf5281ce944da511bfa168e491'
  has: 60025490915073ffffffffffffffffffffffffffffffffffffffff808316911614612d88576002546040517f366d29f7
  says: the recovered address is compared with the signer stored in slot 2 and any other address reverts
  for:
  - evidence-1
  - justification
  - what
- id: gate
  bytecode: '0x65d0096c53527dbf5281ce944da511bfa168e491'
  has: 60055460ff16156117fe576040517f1309a56300000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b335f9081526003602052604090205460ff1661184857
  says: the function that reaches this recovery reverts when paused and requires the caller to be an operator
  for:
  - what
- id: setsigner
  bytecode: '0x65d0096c53527dbf5281ce944da511bfa168e491'
  has: 5f5473ffffffffffffffffffffffffffffffffffffffff163314610d3a576040517f245aecd3000000000000000000000000000000000000000000000000000000008152336004820152602401610240565b73ffffffffffffffffffffffffffffffffffffffff8116610d87576040517fd92e233d00000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b600280547fffffffffffffffffffffffff00000000000000000000000000000000000000001673ffffffffffffffffffffffffffffffffffffffff8316908117909155
  says: setSigner needs the owner as caller, rejects the zero address and writes the signer to slot 2
  for:
  - evidence-2
  - justification
  - what
- id: slot2
  storage: '0x65d0096c53527dbf5281ce944da511bfa168e491'
  slot: '0x2'
  is: '0xac37a84efe2a6701af90e53e030042fd1adbf8f8'
  says: slot 2 holds the signer
  for:
  - evidence-1
- id: signer
  call: '0x65d0096c53527dbf5281ce944da511bfa168e491'
  fn: signer()(address)
  is: '0xac37a84efe2a6701af90e53e030042fd1adbf8f8'
  says: the signer the code compares with
  for:
  - what
- id: owner
  call: '0x65d0096c53527dbf5281ce944da511bfa168e491'
  fn: owner()(address)
  is: '0xa888072efd22668e16d0367869866560bb3cf169'
  says: the owner that can call setSigner
  for:
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xa888072efd22668e16d0367869866560bb3cf169'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0xa888072efd22668e16d0367869866560bb3cf169'
  is: 9
  says: the owner has sent 9 transactions
  for:
  - evidence-2
- id: no1271
  selector: '0x65d0096c53527dbf5281ce944da511bfa168e491'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check of a signer with code
  for:
  - what
- id: paused
  call: '0x65d0096c53527dbf5281ce944da511bfa168e491'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x65d0096c53527dbf5281ce944da511bfa168e491'
  is: 0
  says: the contract holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-65d0096c, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty although the owner''s setSigner is a verified fix; the card should say to
    rotate the signer with setSigner before its account takes code; what-3/dormancy: the only call in 90 days is
    the owner''s setOperator (block 25,801,344), no signed request is seen; the card should state the contract looks
    unused'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Signed-request signer must be rotated before its account takes real code. The operators'' function
    for a signed request recovers the signature with ECDSA and reverts unless the stored signer made it. A signer
    whose account takes real code stops counting until the owner sets a new one; an EIP-7702 delegation keeps working.
    At the block it is unpaused and holds no ETH. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter
    disagree, objections kept as the reader''s notes, none a failing part: action: left empty although the owner''s
    setSigner is a verified fix; the card should say to rotate the signer with setSigner before its account takes
    code; what-3/dormancy: the only call in 90 days is the owner''s setOperator (block 25,801,344), no signed request
    is seen; the card should state the contract looks unused.'
related: []
---

## What happens

The operators' function for a signed request recovers the signature with ECDSA and reverts unless the stored signer made it. A signer whose account takes real code stops counting until the owner sets a new one; an EIP-7702 delegation keeps working. At the block it is unpaused and holds no ETH.

## Evidence

- [Contract code](https://etherscan.io/address/0x65d0096c53527dbf5281ce944da511bfa168e491#code), unverified: the recovered address is compared with the signer in slot 2; a mismatch reverts.
- [Owner](https://etherscan.io/address/0xa888072efd22668e16d0367869866560bb3cf169) can call setSigner; it is an account without code that has sent 9 transactions.

## Reviewer notes

### Mechanism

Unverified runtime code, read from the disassembly (heimdall/cast, no decompiled file used). The only public function whose code reaches the ecrecover call (address 1, all gas forwarded) is 0xf97718e0, a nonReentrant, whenNotPaused function that first requires operators[msg.sender] (mapping at slot 3), hashes its eight arguments, builds an EIP-712 digest and calls the recover routine. The recovered address must be non-zero (revert 0x5cd5d233) and equal storage slot 2 (signer(), 0x238ac933), else revert 0x366d29f7. setSigner(address) 0x6c19e783 requires msg.sender == slot 0 (owner), a non-zero argument, stores slot 2 and emits SignerSet. There is no ERC-1271 call: selector 0x1626ba7e is absent. Under EIP-8151 the precompile returns nothing for a signer with real code, so the address is zero and the call reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for a signer with code: selector 0x1626ba7e is absent from the code.
- Ruled out: Signer unset or already a contract: slot 2 holds 0xac37...f8f8, which has no code and has sent no transaction.
- Ruled out: Setter not callable: owner 0xa888...f169 is an account without code with nonce 9; pendingOwner() is zero.
- Ruled out: Paused: paused() is false at the block.
- Ruled out: Other functions that recover: none reaches the ecrecover call; 0x03ca96bf takes the same eight words but does not.

### Questions

- Who holds the signer key 0xac37...f8f8 (the team, or a service)? Needed for the action and for whose.
- What does 0xf97718e0 do with a verified request, and whose funds or service depend on it? The code is unverified and holds no ETH.
- Has the signed-request function been used? The only call in the 90 days before the block is the owner's setOperator (dossier lead, not read as a check).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
