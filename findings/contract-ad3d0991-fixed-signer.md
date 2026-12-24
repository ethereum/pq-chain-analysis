---
id: contract-ad3d0991-fixed-signer
format: 2
title: Bonus claims stop for good if the signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose their bonus and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad3d0991a4fa4cf401249bbbd17cb6c0685c3a91'
  code: bytecode
  code_url: https://etherscan.io/address/0xad3d0991a4fa4cf401249bbbd17cb6c0685c3a91#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc9cc630f1ec9c7251668c74f15352418120fd175'
value:
  usd: 740
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the bonus signer's account free of real code while bonuses are to be paid; no function can replace
  that key.
evidence_level: bytecode
checks:
- id: name
  call: '0xad3d0991a4fa4cf401249bbbd17cb6c0685c3a91'
  fn: name()(string)
  is: FomoCyber
  says: the contract is the FomoCyber NFT collection
  for:
  - what
- id: claim-sel
  bytecode: '0xad3d0991a4fa4cf401249bbbd17cb6c0685c3a91'
  has: 63ef6f65ce146107d4
  says: selector 0xef6f65ce dispatches to the bonus claim path
  for:
  - what
- id: nobonus
  bytecode: '0xad3d0991a4fa4cf401249bbbd17cb6c0685c3a91'
  has: 676e6f20626f6e7573
  says: the claim reverts with 'no bonus' for a zero amount
  for:
  - what
- id: cmp
  bytecode: '0xad3d0991a4fa4cf401249bbbd17cb6c0685c3a91'
  has: 6012546001600160a01b0316611fd3611fcd853386612774565b836127ac565b6001600160a01b031614
  says: the claim loads the signer from slot 0x12, hashes its arguments with the caller, recovers the signature
    and compares the two
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xad3d0991a4fa4cf401249bbbd17cb6c0685c3a91'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a call to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: paramerr
  bytecode: '0xad3d0991a4fa4cf401249bbbd17cb6c0685c3a91'
  has: 6a3830b930b69032b93937b9
  says: a signature from another key reverts with 'param error'
  for:
  - evidence-1
- id: signer
  storage: '0xad3d0991a4fa4cf401249bbbd17cb6c0685c3a91'
  slot: '0x12'
  is: '0x000000000000000000000000c1501e9130505ce7ea7db4e5786939b6d40d6c94'
  says: the stored bonus signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nowrite1
  bytecode: '0xad3d0991a4fa4cf401249bbbd17cb6c0685c3a91'
  has: '601255'
  absent: true
  says: no direct store to slot 0x12
  for:
  - action
  - justification
  - what
- id: nowrite2
  bytecode: '0xad3d0991a4fa4cf401249bbbd17cb6c0685c3a91'
  has: '60128054'
  absent: true
  says: no read-modify-write of slot 0x12, the shape of an address setter
  for:
  - action
  - justification
  - what
- id: signer-eoa
  code: '0xc1501e9130505ce7ea7db4e5786939b6d40d6c94'
  is: empty
  says: the signer's account has no code today
  for:
  - action
- id: minttime
  storage: '0xad3d0991a4fa4cf401249bbbd17cb6c0685c3a91'
  slot: '0x0a'
  is: '0x0000000000000000000000000000000000000000000000000000000062d8f7c5'
  says: the last mint was at 1658386373, 2022-07-21
  for:
  - what
- id: mintover
  call: '0xad3d0991a4fa4cf401249bbbd17cb6c0685c3a91'
  fn: mintOver()(bool)
  is: true
  says: minting is over, so the bonus claim is open
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xad3d0991a4fa4cf401249bbbd17cb6c0685c3a91'
  is: 410000000000000000
  says: the contract holds 0.41 ETH
  for:
  - what
- id: "who-sends"
  call: "0xad3d0991a4fa4cf401249bbbd17cb6c0685c3a91"
  data: "0xef6f65ce00000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "ECDSA: invalid signature"
  says: "any account can send the bonus claim: a plain one reaches the signature check"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ad3d0991, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to the root issue fixed-signer: FomoCyber''s NFT contract (unverified code, read from the
    bytecode) pays an ETH bonus on a signature whose plain ecrecover must equal the signer in storage slot 0x12.
    No store in the runtime code writes that slot after deployment, so no function can replace the key; there is
    no ERC-1271 path. If the signer takes real code, bonus claims fail for good; the delegation keeps working: a
    migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, impact liveness. Minting ended in July
    2022 and the signer has nonce 0 (presumed live). A candidate: unverified code, and who holds the key and whose
    the 0.41 ETH is stay open. The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claim recovers via precompile ecrecover and reverts \"param error\" unless it equals slot 0x12 signer; code has no direct store or read-modify-write to slot 0x12, and contract is not upgradeable"
  claims: "144cd2ed558718518bc73e66fdd7a707a16337945138d6f0667e3e7b3d2c0036"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters send the key's signature and lose the bonus; slot 0x12 has no writer; a plain account reaches the check; they cannot make the key vouch"
  claims: "10050f518cc73ddd3813b6e109bb1070537d8a0856a3c04ffdf06c8ab7a50887"
related: []
---

## What happens

This NFT contract (FomoCyber) pays an ETH bonus to a caller who brings a signature from one key, stored at deployment. If that key's account takes real code, minters lose the bonus and cannot make it vouch; no function replaces it. Minting ended in July 2022; it holds 0.41 ETH.

## Evidence

- [Bytecode](https://etherscan.io/address/0xad3d0991a4fa4cf401249bbbd17cb6c0685c3a91#code): the bonus claim recovers the signature with ECDSA and requires the stored signer 0xc1501e9130505ce7ea7db4e5786939b6d40d6c94.

## Reviewer notes

### Mechanism

Unverified code. Selector 0xef6f65ce (three arguments: an amount and two byte strings) jumps to 0x1f54: it requires the mint to be over (0x0ec9, revert 'mint is not over'), the amount above zero ('no bonus'), then loads slot 0x12 (0x1fb4), hashes the amount, the caller, the contract's address and a second argument (0x2774), recovers the signature with OpenZeppelin ECDSA (0x27ac; the precompile call at 0x2d73 forwards all gas) and requires the result to equal slot 0x12 ('param error'). It then marks the caller in mapping slot 0x0d ('already received', once per address) and sends the amount in ETH to the caller. The byte pair PUSH1 0x12 occurs five times in the runtime code: three revert-string lengths, the Panic code for division by zero, and this one SLOAD; no SSTORE uses slot 0x12, so only the constructor set it. The owner functions (transferOwnership, renounceOwnership, setCollaborator, setLastMintTime, withdraw) do not touch it. The code has no delegate call and no proxy slot (tool facts). Amended text: minters send the key's signature and lose their bonus when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or other path for a signer with code: the only STATICCALL in the code is the precompile call at 0x2d73.
- Ruled out: a replaceable key (the row's old issue): no function writes slot 0x12, so this is a fixed signer, not a rotation.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (0x2d72), so nothing breaks on activation day; the scan lists no replays.
- Ruled out: a voucher others already relied on: the bonus is paid for nothing the caller gives in that call, and no bonus claim appears in the address's transaction list on Blockscout (deployment, 41 mints, setApprovalForAll and setLastMintTime only, last on 2022-07-21).
- Ruled out: funds-locked: the owner's withdraw (0x3ccfd60b) needs no signature and has no once-flag, so the ETH can still leave if claims stop; the impact is the claims alone.
- Ruled out: a closed path: mintOver() is true and the signer is an account without code that has never sent a transaction, so a claim can still be made.

### Questions

- Who holds the bonus signer key 0xc1501e9130505ce7ea7db4e5786939b6d40d6c94 (it has never sent a transaction), and does the team still mean to pay bonuses?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
