---
id: contract-97a25a04-rotate-signer-before-migrating
format: 2
title: Airdrop signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: The owner can replace the signer key, so rotating it before that account takes real code avoids the
  break.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97a25a04657cb271cc9715e79109967d40472940'
  code: bytecode
  code_url: https://etherscan.io/address/0x97a25a04657cb271cc9715e79109967d40472940#code
  copies: 2
  family: a912c774d57cce35bb84f67e11b23d79
  upgradeable: 'no'
  admin: '0x239e71144d9a24241c64c3d237368c3a3508a0e8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with changeSigner before its account takes real code, if the claim is ever reopened.
evidence_level: bytecode
checks:
- id: claimsel
  selector: '0x97a25a04657cb271cc9715e79109967d40472940'
  fn: claim(uint8,bytes32,bytes32)
  says: the contract has the claim function
  for:
  - what
- id: ecr
  bytecode: '0x97a25a04657cb271cc9715e79109967d40472940'
  has: 60006001828686866040516000815260200160405260405161076d9493929190610bb6565b6020604051602081039080840390855afa
  says: claim passes the hash and signature to the ecrecover precompile (address 1) with all gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x97a25a04657cb271cc9715e79109967d40472940'
  has: 5050604051601f1901516003549092506001600160a01b0380841691161490506107cb
  says: the recovered address is compared with the address in storage slot 3
  for:
  - evidence-1
  - what
- id: signer
  call: '0x97a25a04657cb271cc9715e79109967d40472940'
  fn: signer()(address)
  is: '0xa5b9e906cd4d76c99b6ad4db1d35e9a8c95d9e0e'
  says: slot 3 holds this signer
  for:
  - evidence-1
  - what
- id: signeracct
  code: '0xa5b9e906cd4d76c99b6ad4db1d35e9a8c95d9e0e'
  is: empty
  bytes: 0
  says: the signer account has no code at the block
  for:
  - evidence-1
  - what
- id: pay
  bytecode: '0x97a25a04657cb271cc9715e79109967d40472940'
  has: 33600081815260046020819052604091829020805460ff1916600190811790915554600254925163a9059cbb60e01b81526001600160a01b03919091169363a9059cbb93
  says: after the checks claim marks the caller claimed and calls the token's transfer (0xa9059cbb)
  for:
  - what
- id: token
  call: '0xd068ae19e3d6c44ec0838a6277acc99641f53c08'
  fn: symbol()(string)
  is: NMT
  says: the token in slot 1 is NMT
  for:
  - what
- id: setter
  bytecode: '0x97a25a04657cb271cc9715e79109967d40472940'
  has: 5b6108fa610a81565b6001600160a01b031661090b6106d5565b6001600160a01b0316146109315760405162461bcd60e51b81526004016102b690610ce6565b600380546001600160a01b0319166001600160a01b039290921691909117905556
  says: changeSigner requires the owner (slot 0) as caller and writes slot 3
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x97a25a04657cb271cc9715e79109967d40472940'
  fn: owner()(address)
  is: '0x239e71144d9a24241c64c3d237368c3a3508a0e8'
  says: the owner is this account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownergate
  call: '0x97a25a04657cb271cc9715e79109967d40472940'
  fn: changeSigner(address)()
  args:
  - '0xa5b9e906cd4d76c99b6ad4db1d35e9a8c95d9e0e'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: another caller is refused by changeSigner
  for:
  - action
  - evidence-2
  - justification
- id: ownerlive
  nonce: '0x239e71144d9a24241c64c3d237368c3a3508a0e8'
  min: 4847
  says: the owner is an account that has sent transactions
  for:
  - notes
- id: start
  storage: '0x97a25a04657cb271cc9715e79109967d40472940'
  slot: 6
  is: '0x60acbc90'
  says: claim opens at 25 May 2021 09:00 UTC
  for:
  - what
- id: dur
  storage: '0x97a25a04657cb271cc9715e79109967d40472940'
  slot: 7
  is: '0x2a300'
  says: the claim stays open for 172,800 seconds
  for:
  - what
- id: window
  bytecode: '0x97a25a04657cb271cc9715e79109967d40472940'
  has: 5b4260065411156107ed5760405162461bcd60e51b81526004016102b690610c9d565b6007546006546107fc91610a85565b421061081a5760405162461bcd60e51b81526004016102b690610bfa56
  says: claim reverts before start and from start plus duration on
  for:
  - what
- id: bal
  call: '0xd068ae19e3d6c44ec0838a6277acc99641f53c08'
  fn: balanceOf(address)(uint256)
  args:
  - '0x97a25a04657cb271cc9715e79109967d40472940'
  is: 0
  says: the contract holds no NMT
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x97a25a04657cb271cc9715e79109967d40472940'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: reopen
  call: '0x97a25a04657cb271cc9715e79109967d40472940'
  fn: changeDuration(uint256)()
  args:
  - 172800
  from: '0x239e71144d9a24241c64c3d237368c3a3508a0e8'
  is: ''
  says: the owner can call changeDuration
  for:
  - what
- id: reopengate
  bytecode: '0x97a25a04657cb271cc9715e79109967d40472940'
  has: 5b61095b610a81565b6001600160a01b031661096c6106d5565b6001600160a01b0316146109925760405162461bcd60e51b81526004016102b690610ce6565b600755
  says: changeDuration requires the owner and writes slot 7 (the duration)
  for:
  - what
- id: no1271
  selector: '0x97a25a04657cb271cc9715e79109967d40472940'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-97a25a04, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor: the Activity line (1 call in 90 days, a mass EIP-7702 delegation transaction) could not be
    checked without traces; it does not change the card'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Airdrop signer must rotate its key before moving to real code. Its claim function checks a signature
    against one stored signer key, then calls NMT token transfer. A signer that moves its account to real code stops
    counting; an EIP-7702 delegation keeps working. The claim window closed in May 2021 and no NMT is held, but
    the owner can reopen it. Replace the signer with changeSigner before its account takes real code, if the claim
    is ever reopened. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Its claim function checks a signature against one stored signer key, then calls NMT token transfer. A signer that moves its account to real code stops counting; an EIP-7702 delegation keeps working. The claim window closed in May 2021 and no NMT is held, but the owner can reopen it.

## Evidence

- [The contract](https://etherscan.io/address/0x97a25a04657cb271cc9715e79109967d40472940#code) compares the address recovered from the claim signature with the signer stored in slot 3, an account with no code.
- [The owner](https://etherscan.io/address/0x239e71144d9a24241c64c3d237368c3a3508a0e8) can replace that signer with changeSigner; others are refused.

## Reviewer notes

### Mechanism

claim(uint8,bytes32,bytes32) hashes its inputs, recovers an address with the ecrecover precompile (all gas forwarded) and requires it to equal the address in slot 3 (signer()). Only after that it checks the window (slot 6 start, slot 7 duration), marks the caller claimed and calls transfer on the token in slot 1. changeSigner(address) is owner-gated (Ownable, owner in slot 0) and writes slot 3. changeDuration/changeStartAt are owner-gated too, so the owner can reopen the closed window. Signer 0xa5b9... is an EOA with no code and nonce 0; owner 0x239e... is a live account with an EIP-7702 delegation (msg.sender check, not a signature). Read from bytecode; heimdall output agreed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the code has no isValidSignature, so a signer with real code is not asked another way.
- Ruled out: Gas: the recovery call passes the GAS opcode (all gas), so no fixed amount breaks under EIP-8151; the dossier's one call in 90 days (block 25,943,380, a batch) recovered nothing here.
- Ruled out: Closed for good: no, the live owner can extend the duration, so the card states the dormancy and stays a notice.
- Ruled out: Another address runs the same code (family of 2); it is its own row and was not read here.
- Ruled out: Funds: this address holds no ETH and no NMT; the claim payout is the NMT token's transfer from this contract, so nothing is at stake today.

### Questions

- The chain does not show who holds the signer key 0xa5b9...; the action is addressed to the owner, who can replace it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
