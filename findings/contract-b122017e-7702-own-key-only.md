---
id: contract-b122017e-7702-own-key-only
format: 2
title: Account's funds lock if it takes its delegated wallet logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb122017e36d1b4c5524c32257da9f90a0e882c8f'
  code: bytecode
  code_url: https://etherscan.io/address/0xb122017e36d1b4c5524c32257da9f90a0e882c8f#code
  copies: 129531
  family: 8fe0d4ef007f0c2cd306569e562c31da
value:
  usd: 2103552
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: funds-locked
action: Tell account holders to keep the EIP-7702 delegation, or move to logic with another key, before taking real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xb122017e36d1b4c5524c32257da9f90a0e882c8f'
  is: delegation
  target: '0x490aac77c960b0569c8e446ac7e12490bd44ca1d'
  says: the account's code is an EIP-7702 delegation to the unverified wallet logic
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xb122017e36d1b4c5524c32257da9f90a0e882c8f'
  is: 3
  says: 'the account has a nonce of 3: it is an EOA in use'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb122017e36d1b4c5524c32257da9f90a0e882c8f'
  is: '1110382886730576655745'
  says: the account holds 1,110.38 ETH
  for:
  - evidence-3
- id: own
  bytecode: '0x490aac77c960b0569c8e446ac7e12490bd44ca1d'
  has: 5f516001600160a01b03163014
  says: the logic's one recovery compares the recovered address with the address it runs at (ADDRESS EQ)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onerec
  bytecode: '0x490aac77c960b0569c8e446ac7e12490bd44ca1d'
  has: 60015afa
  says: the logic has a single STATICCALL, to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
- id: r1271
  call: '0xb122017e36d1b4c5524c32257da9f90a0e882c8f'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xcfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f'
  is: '0xffffffff'
  says: an ERC-1271 query signed by another key is refused
  for:
  - evidence-1
  - what
- id: ruop
  call: '0xb122017e36d1b4c5524c32257da9f90a0e882c8f'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006022222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b122017e36d1b4c5524c32257da9f90a0e882c8f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a user operation signed by another key fails validation (returns 1) when the EntryPoint asks
  for:
  - evidence-1
  - what
- id: epgate
  call: '0xb122017e36d1b4c5524c32257da9f90a0e882c8f'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006022222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b122017e36d1b4c5524c32257da9f90a0e882c8f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  reverts_with: '0x85db247d'
  says: validateUserOp answers only the EntryPoint 0x4337...f108 (UnsupportedEntryPoint otherwise)
  for:
  - notes
- id: noexec
  selector: '0x490aac77c960b0569c8e446ac7e12490bd44ca1d'
  fn: execute(address,uint256,bytes)
  absent: true
  says: the logic has no execute function that the EntryPoint or the account could call without the validator
  for:
  - what
- id: noexecop
  selector: '0x490aac77c960b0569c8e446ac7e12490bd44ca1d'
  fn: executeUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  absent: true
  says: the logic has no executeUserOp entry
  for:
  - notes
- id: sim
  call: '0xb122017e36d1b4c5524c32257da9f90a0e882c8f'
  data: '0x3b135650000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  reverts_with: '0xddb5de5e'
  says: the unsigned batch function 0x3b135650 reverts (InvalidSender) for any real caller
  for:
  - what
- id: sim2
  call: '0xb122017e36d1b4c5524c32257da9f90a0e882c8f'
  data: '0xf0513f6e00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  reverts_with: '0xddb5de5e'
  says: the unsigned batch function 0xf0513f6e reverts (InvalidSender) for any real caller
  for:
  - what
- id: valaddr
  call: '0xb122017e36d1b4c5524c32257da9f90a0e882c8f'
  data: '0x8ce2c83a'
  is: '0x000000000000000000000000696ada227454bd0bf38e8605ab7bacc02a293605'
  says: relayed batches are checked by the validator contract 0x696a...3605, fixed in the logic
  for:
  - evidence-2
- id: valself
  bytecode: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  has: 6001600160a01b0390811691160361144d57565b638baa579f
  says: the validator reverts InvalidSignature unless the second signature recovers to the caller, the account itself
  for:
  - action
  - evidence-2
  - what
- id: valcaller
  bytecode: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  has: 3361141c
  says: the validator passes CALLER as the address the second signature must recover to
  for:
  - evidence-2
  - what
- id: valsigner
  call: '0xb122017e36d1b4c5524c32257da9f90a0e882c8f'
  data: '0x9265bb9d00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  reverts_with: '0x815e1d64'
  says: a relayed batch whose first signature is not from a listed signer reverts (InvalidSigner)
  for:
  - evidence-2
  - what
- id: nosig
  call: '0xb122017e36d1b4c5524c32257da9f90a0e882c8f'
  data: '0x9265bb9d00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  reverts_with: '0xfce698f7'
  says: a relayed batch without signatures reverts
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
- id: valpaused
  call: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  fn: paused()(bool)
  is: false
  says: the validator is not paused at the block
  for:
  - notes
- id: signer1
  call: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  fn: isValidSigner(address)(bool)
  args:
  - '0xdbea7a7950539f59acf8ffe1980a4e3f65334b14'
  is: true
  says: 0xdbea...4b14 is a listed co-signer
  for:
  - notes
- id: signer2
  call: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  fn: isValidSigner(address)(bool)
  args:
  - '0xd5d317584e830309af5f7b7ec5a43bd0e88a0c6a'
  is: true
  says: 0xd5d3...0c6a is a listed co-signer
  for:
  - notes
- id: s1code
  code: '0xdbea7a7950539f59acf8ffe1980a4e3f65334b14'
  is: empty
  says: co-signer 0xdbea...4b14 has no code
  for:
  - notes
- id: s2code
  code: '0xd5d317584e830309af5f7b7ec5a43bd0e88a0c6a'
  is: empty
  says: co-signer 0xd5d3...0c6a has no code
  for:
  - notes
- id: valowner
  call: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  fn: owner()(address)
  is: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  says: the validator's owner, who can add and remove co-signers, is 0x9287...6384
  for:
  - notes
- id: epaddr
  call: '0xb122017e36d1b4c5524c32257da9f90a0e882c8f'
  fn: ENTRY_POINT()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the logic's EntryPoint is 0x4337...f108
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
- who: r-b122017e, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Live EOA (1,110.4 ETH) delegated by EIP-7702 to unverified wallet logic 0x490a...1ca1 (Bitget
    family, 129,531 accounts; this card is this address''s own). From bytecode: its one recovery must equal the
    account''s own address (empty reply counts as zero); user operations and ERC-1271 replies use it; relayed batches
    through validator 0x696a...3605 need a listed co-signer''s signature on top of the account''s own, never instead
    of it; the logic has no owner, no SSTORE, no execute without a signature. Re-rated LOW -> INFORMATIONAL PQ-20
    migration notice, impact funds-locked (no signed exit with real code and EIP-3607 stops sending). Stays a candidate:
    unverified code (bytecode evidence). Action: keep the delegation or move to logic with another key before taking
    real code. Refuter agreed with no objection (it adds that the account''s USDT would lock too); reader read the
    sheet, no correction.'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account logic recovers one signature and accepts it only when it equals the account's own address. All 26 checks re-ran ok on the node at block 26,438,999."
  claims: "fc3768fed7ca87ada654259f98b39c740085fcb858b0ef89e89de57f1c9e395c"
related: []
---

## What happens

This account runs unverified wallet logic through an EIP-7702 delegation, which keeps working. User operations, ERC-1271 replies and relayed batches need a signature recovering to the account itself; relayed batches add a listed co-signer. As real code it could neither sign nor send: its ETH locks.

## Evidence

- The [account logic](https://etherscan.io/address/0x490aac77c960b0569c8e446ac7e12490bd44ca1d#code) recovers one signature and accepts it only when it equals the account's own address.
- Its [validator](https://etherscan.io/address/0x696ada227454bd0bf38e8605ab7bacc02a293605#code) runs a relayed batch only if one signature is a listed signer's and one recovers to the calling account.
- The [account](https://etherscan.io/address/0xb122017e36d1b4c5524c32257da9f90a0e882c8f) delegates to this logic and holds 1,110.4 ETH.

## Reviewer notes

### Mechanism

EOA delegated (EIP-7702) to 0x490a...ca1d: unverified, no SLOAD/SSTORE/DELEGATECALL. Its only recovery (one STATICCALL to 0x01, all gas, at 0x08f0) decodes a 64-byte compact signature and returns ecrecover == ADDRESS. isValidSignature returns 0x1626ba7e or 0xffffffff from it; validateUserOp answers only EntryPoint 0x4337...f108 and returns 0 or 1 from it. Relayed batches 0x6b47a02c and 0x9265bb9d check a deadline, call validator 0x696a...3605 (immutable), then run the calls. The validator (unverified, Ownable, pausable, not paused) uses a bitmap nonce and an EIP-712 hash over chain id, CALLER and itself; the first signature must recover to a listed signer, the second to CALLER, the account. 0x3b135650 and 0xf0513f6e run batches unsigned but revert unless the caller is address zero (simulation only). No execute exists for the EntryPoint; the holder's other way is a transaction its key sends. As real code, every own-key recovery returns nothing and EIP-3607 stops sending: holdings lock. As a delegation it keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999; 129,531 addresses run this code.
- Ruled out: stored key or ERC-1271 beside the own key: none; a foreign key's ERC-1271 query returns 0xffffffff and its user operation validates to 1.
- Ruled out: signature-free exit: 0x3b135650/0xf0513f6e revert InvalidSender for real callers; no execute or executeUserOp; relayed batches without signatures, or with a stranger's co-signature, revert.
- Ruled out: co-signers as a stand-in key: required in addition to the account's signature, never instead. Both listed co-signers have no code; the validator owner 0x9287...6384 can replace them. Their moving to real code would stop relayed batches for all accounts: the validator's matter, not this row.
- Ruled out: breaks-by-itself: replay 0x89ec...c1cb, a relayer's USDC transferWithAuthorization for another account (0xe233...044d), reverts under EIP-8151 alone at its 91,979 gas limit; not this address's transaction (see its sender-gas-limits row). 0x1e35...d34d passes in every run; 0x2bdf...aa0e is refused as not an EOA with real code at the sender (EIP-3607).
- Ruled out: unused-implementation: a live EOA (nonce 3, 1,110.4 ETH), not the logic; the other 129,530 accounts are their own rows. Token allowances the account granted earlier (logs) were not read; the card claims only the ETH locks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
