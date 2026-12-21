---
id: contract-a79d353b-rotate-signer-before-migrating
format: 2
title: Stake verifier key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the verifier's account takes real code; the owner can install a new verifier key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  code: bytecode
  code_url: https://etherscan.io/address/0xa79d353be39ceb470e9cea870cc0e8a024e423f9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8abde6c55ca701cceed8fa47896c66919c59372c'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new verifier key with updateVerifierAddress before the current verifier's account moves to real
  code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  has: 6001868484846040515f81526020016040526040516123659493929190613ae4565b6020604051602081039080840390855afa15
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: match
  bytecode: '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  has: 60045f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1661204c828561232a56
  says: the address recovered by the routine at 0x232a is compared with the address in storage slot 4
  for:
  - evidence-1
  - justification
  - what
- id: wrongsig
  bytecode: '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  has: 77726f6e67207369676e6174757265
  says: the code holds the revert text "wrong signature"
  for:
  - evidence-1
- id: entry-stake
  bytecode: '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  has: 5b5f610395611f8e565b6103a0338686611fd456
  says: the setStake body runs the signature check at 0x1fd4 with the caller
  for:
  - evidence-2
  - what
- id: entry-2
  bytecode: '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  has: 5b610eba611f8e565b610ec5338585611fd456
  says: the revokeStake body runs the signature check at 0x1fd4 with the caller
  for:
  - what
- id: entry-3
  bytecode: '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  has: 5b5f6111a5611f8e565b6111b0338787611fd456
  says: the sendWinnings body runs the signature check at 0x1fd4 with the caller
  for:
  - what
- id: verifier
  storage: '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  slot: '0x4'
  is: '0x000000000000000000000000477030e2709c58e6f379f5c4ad796cca47ab3bb6'
  says: the stored verifier is 0x477030e2709c58e6f379f5c4ad796cca47ab3bb6
  for:
  - evidence-1
  - what
- id: verifier-code
  code: '0x477030e2709c58e6f379f5c4ad796cca47ab3bb6'
  is: empty
  says: the verifier account has no code today
  for:
  - notes
- id: no-1271
  bytecode: '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: setter-fn
  selector: '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  fn: updateVerifierAddress(address)
  says: the code has updateVerifierAddress
  for:
  - action
  - what
- id: setter
  bytecode: '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  has: 5b6107bb6121b3565b806004
  says: updateVerifierAddress runs the owner check at 0x21b3 and then writes storage slot 4
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  fn: owner()(address)
  is: '0x8abde6c55ca701cceed8fa47896c66919c59372c'
  says: the owner is 0x8abde6c55ca701cceed8fa47896c66919c59372c
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x8abde6c55ca701cceed8fa47896c66919c59372c'
  min: 9
  says: the owner is an account that has sent transactions
  for:
  - what
- id: stake-tx
  tx: '0x38646749d54d1421145a51b4bd06cd96e88798a1cacc39cb3de876c8c1071a6a'
  to: '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  ok: true
  says: a setStake call to this address succeeded
  for:
  - evidence-2
- id: withdraw
  bytecode: '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  has: 5b6106406121b3565b5f33
  says: withdrawFunds runs the owner check and sends to the caller
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  is: '1260000000000000'
  says: the address holds 0.00126 ETH
  for:
  - notes
- id: pool-percent
  storage: '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  slot: '0x6'
  is: '0x000000000000000000000000000000000000000000000000000000000000005d'
  says: the prize pool percent (written by updatePrizePoolPercent) is 93
  for:
  - whose
- id: payout-percent
  bytecode: '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  has: 5b5f606460065f9054906101000a900460ff1660ff16
  says: the payout reads slot 6 as a percent of 100
  for:
  - whose
- id: match-then
  call: '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  data: '0x32ac752b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000183637343835376337366263386430643539303165623832330000000000000000'
  at: 21285991
  is: '0x000000000000000000000000000000000000000000000000003ff2e795f500000000000000000000000000000000000000000000000000000000000000000001'
  says: right after the stake, its match held 0.018 ETH and one player
  for:
  - notes
- id: match-now
  call: '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  data: '0x32ac752b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000183637343835376337366263386430643539303165623832330000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: that match is settled and cleared
  for:
  - whose
- id: balance-r
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  is: '1260000000000000'
  says: the address holds 0.00126 ETH, 7% of 0.018 ETH
  for:
  - whose
- id: withdraw-r
  bytecode: '0xa79d353be39ceb470e9cea870cc0e8a024e423f9'
  has: 5b6106406121b3565b5f33
  says: withdrawFunds runs the owner check and sends to the caller
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a79d353b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the 0.00126 ETH held is the 7% house cut left after the only 0.018 ETH stake was paid
    out at 93% (match cleared), withdrawable only by the owner; the card should say operator, not users. (the card
    was edited after this answer)'
- who: reader-51, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a PQ-17 migration notice, INFORMATIONAL, with the reader''s correction. The unverified contract
    0xa79d353b runs setStake, revokeStake and sendWinnings only when the recovered ECDSA signer equals the verifier
    in slot 4 (0x4770..3bb6, no code; all gas forwarded, no ERC-1271); the owner 0x8abd..372c (no code, 9 transactions)
    can replace it with updateVerifierAddress, and owner-only withdrawFunds moves funds without a signature, so
    a migrated key locks nothing. The refuter objected that whose was wrong: the 0.00126 ETH is the operator''s
    7% cut of the only stake (0.018 ETH), whose match was paid at the stored 93% and cleared, and only the owner
    can withdraw it. The reader set whose to operator with the refuter''s checks. Bytecode evidence only, so it
    stays a candidate.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show setStake, revokeStake and sendWinnings require ecrecover to equal slot 4's verifier (no ERC-1271); owner-only updateVerifierAddress rewrites slot 4."
  claims: "d5cfb948434e36dad1944cb85fd1036a6bca9be0e605bbdb3e82e1f7721f9804"
related: []
---

## What happens

Three player functions, staking among them, go through only when a verifier key kept in storage has signed the request with ECDSA. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- The [contract code](https://etherscan.io/address/0xa79d353be39ceb470e9cea870cc0e8a024e423f9#code) compares the recovered signer with the stored verifier and reverts with "wrong signature" otherwise.
- [A player's stake](https://etherscan.io/tx/0x38646749d54d1421145a51b4bd06cd96e88798a1cacc39cb3de876c8c1071a6a) passed this check.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. setStake (0x05dad93a, payable), revokeStake (0x8ea92ba3) and sendWinnings (0xa4582502) each run a reentrancy guard and then the internal check at 0x1fd4 with msg.sender and their arguments. That check hashes address(this), the caller and a uint256 with the EIP-191 prefix, calls the ecrecover precompile with all remaining gas (0x2344-0x2376), and requires the result to equal the address in slot 4, else it reverts with "wrong signature" (0x200b-0x20a1); slot 5 then records a processed nonce per caller. Slot 4 holds 0x477030e2709c58e6f379f5c4ad796cca47ab3bb6, an account with no code and nonce 0: a signing key that has never sent a transaction, presumed live. updateVerifierAddress (0x736f1618) runs the onlyOwner check at 0x21b3 (OwnableUnauthorizedAccount, 0x118cdaa7) and writes slot 4. The owner (slot 0, owner()) is 0x8abde6c55ca701cceed8fa47896c66919c59372c, an account without code with nonce 9. Under EIP-8151 a verifier account with real code recovers nothing, so the three player functions revert until the owner installs a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to address 1 takes GAS (0x2375), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: funds locked by a migrated verifier: withdrawFunds (0x155dd5ee) is owner-only and sends ETH to the caller (0x0638), and resolveWinnings, sendAllWinnings and retrySendAllWinnings are owner-only paths without a signature; the address holds 0.00126 ETH.
- Ruled out: an unset or code-holding key: slot 4 holds an account with no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
