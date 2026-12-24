---
id: contract-ab7edba8-7702-own-key-only
format: 2
title: Account's funds lock if it takes its delegated wallet logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab7edba8ea85392d9fdb47dad5724824a426b914'
  code: bytecode
  code_url: https://etherscan.io/address/0xab7edba8ea85392d9fdb47dad5724824a426b914#code
  copies: 64657
  family: '0xc92577d84ce0d69a1cd2d7a6beb057909abd0e0942d595a5ad4ffee12240d394'
  name: null
  upgradeable: null
value:
  usd: 2979264
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Tell account holders to keep the EIP-7702 delegation, or move to logic with another key, before taking real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xab7edba8ea85392d9fdb47dad5724824a426b914'
  is: delegation
  target: '0xa845c74344fc9405b1fcf712f04668979573c1bf'
  says: the account's code is an EIP-7702 delegation to the unverified wallet logic
  for:
  - justification
  - what
- id: own
  bytecode: '0xa845c74344fc9405b1fcf712f04668979573c1bf'
  has: 6000516001600160a01b03163014
  says: the logic's one recovery compares the recovered address with the address it runs at (ADDRESS EQ, pc 0x089b)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onerec
  bytecode: '0xa845c74344fc9405b1fcf712f04668979573c1bf'
  has: 60015afa
  says: the recovery is a STATICCALL to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: r1271
  call: '0xab7edba8ea85392d9fdb47dad5724824a426b914'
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
  call: '0xab7edba8ea85392d9fdb47dad5724824a426b914'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006022222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ab7edba8ea85392d9fdb47dad5724824a426b914000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a user operation signed by another key fails validation (returns 1) when the EntryPoint asks
  for:
  - evidence-1
  - what
- id: epgate
  call: '0xab7edba8ea85392d9fdb47dad5724824a426b914'
  data: '0x19822f7c000000000000000000000000000000000000000000000000000000000000006022222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ab7edba8ea85392d9fdb47dad5724824a426b914000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x85db247d'
  says: validateUserOp answers only the EntryPoint 0x4337...f108 (UnsupportedEntryPoint otherwise)
  for:
  - notes
- id: epaddr
  call: '0xab7edba8ea85392d9fdb47dad5724824a426b914'
  fn: ENTRY_POINT()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the logic's EntryPoint is 0x4337...f108
  for:
  - notes
- id: noexec
  selector: '0xa845c74344fc9405b1fcf712f04668979573c1bf'
  fn: execute(address,uint256,bytes)
  absent: true
  says: the logic has no execute function
  for:
  - what
- id: noexecop
  selector: '0xa845c74344fc9405b1fcf712f04668979573c1bf'
  fn: executeUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  absent: true
  says: the logic has no executeUserOp entry
  for:
  - what
- id: sim
  call: '0xab7edba8ea85392d9fdb47dad5724824a426b914'
  data: '0xf0513f6e00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xddb5de5e'
  says: the unsigned batch function 0xf0513f6e reverts (InvalidSender) for any real caller
  for:
  - what
- id: simgate
  bytecode: '0xa845c74344fc9405b1fcf712f04668979573c1bf'
  has: 336100e457
  says: 0xf0513f6e jumps to the InvalidSender revert whenever CALLER is not zero (pc 0x00bd)
  for:
  - what
- id: valaddr
  call: '0xab7edba8ea85392d9fdb47dad5724824a426b914'
  data: '0x19c0f409'
  is: '0x000000000000000000000000380ff86716cf5911b1d770ed53b74e524a8e5e25'
  says: relayed batches are checked by the validator contract 0x380f...5e25, fixed in the logic
  for:
  - evidence-2
- id: valcall
  bytecode: '0xa845c74344fc9405b1fcf712f04668979573c1bf'
  has: 7f000000000000000000000000380ff86716cf5911b1d770ed53b74e524a8e5e256001600160a01b03165af1
  says: the relayed batch 0x9265bb9d CALLs that validator with all gas before running the calls (pc 0x01d8)
  for:
  - evidence-2
- id: valself
  bytecode: '0x380ff86716cf5911b1d770ed53b74e524a8e5e25'
  has: 5b6001600160a01b03908116911603610c8557565b604051638baa579f60e01b8152600490fd
  says: the validator reverts InvalidSignature when a recovered address differs from the one expected
  for:
  - evidence-2
  - what
- id: valsigner
  bytecode: '0x380ff86716cf5911b1d770ed53b74e524a8e5e25'
  has: 5b60015490939084906001600160a01b0316610c4e56
  says: the validator checks the first signature against its stored signer (slot 1)
  for:
  - evidence-2
  - what
- id: valcaller
  bytecode: '0x380ff86716cf5911b1d770ed53b74e524a8e5e25'
  has: 33610c4e56
  says: the validator checks the second signature against CALLER, the account itself
  for:
  - action
  - evidence-2
  - what
- id: relay
  call: '0xab7edba8ea85392d9fdb47dad5724824a426b914'
  data: '0x9265bb9d00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x8baa579f'
  says: a relayed batch signed by other keys reverts InvalidSignature
  for:
  - evidence-2
  - what
- id: nosig
  call: '0xab7edba8ea85392d9fdb47dad5724824a426b914'
  data: '0x9265bb9d00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xfce698f70000000000000000000000000000000000000000000000000000000000000000'
  says: a relayed batch without signatures reverts
  for:
  - what
- id: signer
  call: '0x380ff86716cf5911b1d770ed53b74e524a8e5e25'
  fn: signer()(address)
  is: '0xdbea7a7950539f59acf8ffe1980a4e3f65334b14'
  says: the validator's co-signer is 0xdbea...4b14
  for:
  - notes
- id: s1code
  code: '0xdbea7a7950539f59acf8ffe1980a4e3f65334b14'
  is: empty
  says: the co-signer has no code
  for:
  - notes
- id: valowner
  call: '0x380ff86716cf5911b1d770ed53b74e524a8e5e25'
  fn: owner()(address)
  is: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  says: the validator's owner, who can replace the co-signer (setSigner), is 0x9287...6384
  for:
  - notes
- id: valpaused
  call: '0x380ff86716cf5911b1d770ed53b74e524a8e5e25'
  fn: paused()(bool)
  is: 'false'
  says: the validator is not paused at the block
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a290a0-3954-721a-811d-75f7ec150eb8, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at block 26,438,999. The copy card repeats the PQ-20 judgment of its parent contract-86689f69 for 0xab7edba8 and leaves out only the account-specific nonce and balance checks."
  claims: "e7068e4fce2acd5fbc9ee195c3d88852c631caddc25a470352a58974d62661c6"
- who: "skylenet:T-01a290a0-3954-721a-811d-75f7ec150eb8, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at block 26,438,999. The copy card repeats the PQ-20 judgment of its parent contract-86689f69 for 0xab7edba8 and leaves out only the account-specific nonce and balance checks."
  claims: "514849f387fed3a8ac811ec2f707de0fd72e105f210d38d39edd2f1624d794dd"
related:
- contract-86689f69-7702-own-key-only
---

## What happens

This account runs unverified wallet logic through an EIP-7702 delegation, which keeps working. User operations, ERC-1271 replies and relayed batches need a signature recovering to the account itself; relayed batches add a listed co-signer. As real code it could neither sign nor send: its ETH locks.

## Evidence

- The [account logic](https://etherscan.io/address/0xa845c74344fc9405b1fcf712f04668979573c1bf#code) recovers one signature and accepts it only when it equals the account's own address.
- Its [validator](https://etherscan.io/address/0x380ff86716cf5911b1d770ed53b74e524a8e5e25#code) runs a relayed batch only if one signature is the listed signer's and one recovers to the calling account.

## Reviewer notes

### Mechanism

The same code family as 0x86689f69cd218c5de49b2891089588e5e76015d7 (the same code), whose reviewed card (contract-86689f69-7702-own-key-only) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (epaddr) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check nonce and what rests on it (evidence-3, whose), because it gives FAIL: 20.
- Left out with those parts: check bal.

### History

- 2026-12-23: Written by script from the reviewed card of the same code (contract-86689f69-7702-own-key-only), by tools/copies.py; no reader has read this address.
