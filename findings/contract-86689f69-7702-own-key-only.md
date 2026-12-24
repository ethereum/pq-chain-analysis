---
id: contract-86689f69-7702-own-key-only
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
  address: '0x86689f69cd218c5de49b2891089588e5e76015d7'
  code: decompiled
  code_url: code/0xe8a65d1e2f25056ad25ab39c2694e190633e926236877071662ac1e4220e9caa.sol
  copies: 64657
  family: '0xc92577d84ce0d69a1cd2d7a6beb057909abd0e0942d595a5ad4ffee12240d394'
value:
  usd: 821195
  whose: users
  basis: held
activity:
  txs_90d: 14
impact: funds-locked
action: Tell account holders to keep the EIP-7702 delegation, or move to logic with another key, before taking real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x86689f69cd218c5de49b2891089588e5e76015d7'
  is: delegation
  target: '0xa845c74344fc9405b1fcf712f04668979573c1bf'
  says: the account's code is an EIP-7702 delegation to the unverified wallet logic
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x86689f69cd218c5de49b2891089588e5e76015d7'
  is: 40
  says: 'the account has sent 40 transactions: an EOA in use'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x86689f69cd218c5de49b2891089588e5e76015d7'
  is: '415562981435516148728'
  says: the account holds 415.56 ETH
  for:
  - evidence-3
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
  call: '0x86689f69cd218c5de49b2891089588e5e76015d7'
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
  call: '0x86689f69cd218c5de49b2891089588e5e76015d7'
  data: '0x19822f7c00000000000000000000000000000000000000000000000000000000000000602222222222222222222222222222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000000000000000000000000000086689f69cd218c5de49b2891089588e5e76015d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a user operation signed by another key fails validation (returns 1) when the EntryPoint asks
  for:
  - evidence-1
  - what
- id: epgate
  call: '0x86689f69cd218c5de49b2891089588e5e76015d7'
  data: '0x19822f7c00000000000000000000000000000000000000000000000000000000000000602222222222222222222222222222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000000000000000000000000000086689f69cd218c5de49b2891089588e5e76015d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x85db247d'
  says: validateUserOp answers only the EntryPoint 0x4337...f108 (UnsupportedEntryPoint otherwise)
  for:
  - notes
- id: epaddr
  call: '0x86689f69cd218c5de49b2891089588e5e76015d7'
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
  call: '0x86689f69cd218c5de49b2891089588e5e76015d7'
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
  call: '0x86689f69cd218c5de49b2891089588e5e76015d7'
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
  call: '0x86689f69cd218c5de49b2891089588e5e76015d7'
  data: '0x9265bb9d00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x8baa579f'
  says: a relayed batch signed by other keys reverts InvalidSignature
  for:
  - evidence-2
  - what
- id: nosig
  call: '0x86689f69cd218c5de49b2891089588e5e76015d7'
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
  is: false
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
- who: r-86689f69, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Live EOA (nonce 40, 415.56 ETH) delegated by EIP-7702 to unverified Bitget Wallet 7702 logic
    v0.0.2 0xa845...: its one recovery passes only when it returns the account itself (user operations, ERC-1271
    replies and the validator-gated batch all depend on it); the fixed validator 0x380f...5e25 needs a stored co-signer''s
    signature as well as the account''s own, never instead; the only unsigned function needs caller address zero;
    no stored key. Same shape as the accepted b122017e card. Re-rated LOW -> INFORMATIONAL PQ-20, impact funds-locked
    (ETH claimed only; tokens and earlier allowances not read); candidate (bytecode evidence). Refuter agreed with
    no objection; reader read the sheet.'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account logic recovers one signature and accepts it only when it equals the account's own address. All 26 checks re-ran ok on the node at block 26,438,999."
  claims: "158e8a62e421d41ab9ffbeb68bc93bf74d195b69f908939cc020f6c53d3a81af"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the account delegates to exactly 0xa845c743; family is the hash of that delegation; the 64,138 copies match the list and a separate code-diff count at 26,668,129; 20 of 20 sampled"
  claims: "def150dbe477331d391d41eb90cc350e56cc48b2f962260330d6c44d306a8e06"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at 26,438,999: family is the hash of the delegation to 0xa845c743; the list is exactly the 64,657 accounts XATU shows on it, the card's own included; 20 of 20 sampled on the node."
  claims: "f44d6973e2f777b4598e54d92d983a831eb1f3c94c53d4ab739a76f843fd684b"
related: []
---

## What happens

This account runs unverified wallet logic through an EIP-7702 delegation, which keeps working. User operations, ERC-1271 replies and relayed batches need a signature recovering to the account itself; relayed batches add a listed co-signer. As real code it could neither sign nor send: its ETH locks.

## Evidence

- The [account logic](https://etherscan.io/address/0xa845c74344fc9405b1fcf712f04668979573c1bf#code) recovers one signature and accepts it only when it equals the account's own address.
- Its [validator](https://etherscan.io/address/0x380ff86716cf5911b1d770ed53b74e524a8e5e25#code) runs a relayed batch only if one signature is the listed signer's and one recovers to the calling account.
- The [account](https://etherscan.io/address/0x86689f69cd218c5de49b2891089588e5e76015d7) delegates to this logic and holds 415.56 ETH.

## Reviewer notes

### Mechanism

EOA (nonce 40) delegated by EIP-7702 to unverified logic 0xa845...c1bf (2,303 bytes, no SLOAD, SSTORE or DELEGATECALL). Its only recovery (pc 0x0836) takes a 64-byte compact signature, calls the precompile with all gas and returns recovered == ADDRESS; an empty reply leaves zero and fails. isValidSignature returns 0x1626ba7e or 0xffffffff from it. validateUserOp answers only EntryPoint 0x4337...f108 and returns 0 or 1. There is no execute or executeUserOp: a user operation's calldata reaches the batch functions. 0x9265bb9d (calls, nonce, deadline, two signatures) checks the deadline, CALLs validator 0x380f...5e25 (a constant) and then runs the calls. The validator (unverified, Ownable, pausable, not paused) flips a bitmap nonce, hashes chain id, CALLER, nonce, deadline, itself and the calls, and requires the first signature to recover to its stored signer (slot 1) and the second to CALLER, the account. 0xf0513f6e runs calls unsigned but reverts InvalidSender unless CALLER is zero (simulation only). As real code EIP-8151 returns nothing for the account's address, so every signed path fails, and EIP-3607 stops it sending: nothing moves its ETH.

### Checks

- Header facts: this address alone, at block 26,438,999. `copies` counts the accounts that delegate to exactly 0xa845c743…c1bf at this block: 64,657.
- Ruled out: a stored key or ERC-1271 path beside the own key: the logic reads no storage; another key's ERC-1271 query returns 0xffffffff and its user operation validates to 1.
- Ruled out: a signature-free exit: no execute or executeUserOp; 0xf0513f6e reverts InvalidSender for real callers; relayed batches without signatures, or signed by other keys, revert.
- Ruled out: the co-signer as a stand-in key: required in addition to the account's signature, never instead. The co-signer 0xdbea...4b14 has no code and the validator owner 0x9287...6384 can replace it; its moving to real code would stop relayed batches for all accounts: the validator's matter, not this row.
- Ruled out: fixed-gas-recovery: the one recovery forwards all remaining gas (GAS right before STATICCALL to address 1).
- Ruled out: breaks-by-itself: the family's replays 0x54f1...a189 and 0xbfb0...75cc (other accounts' own transactions) pass under EIP-8151 alone; the first is refused under real code at the sender as not an EOA (EIP-3607). Not this address's transactions: not cited.
- Ruled out: unused-implementation: a live EOA (nonce 40, 415.56 ETH, its last transaction at block 26,436,441), not the logic; the other accounts on this delegate are its copies.
- Ruled out: only ETH is claimed to lock; the account's two tokens (about $71k, mostly USDT) would lock the same way but are not checked here; token allowances it granted earlier (logs) were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again.
- 2026-12-18: confirmed by another model family.
- 2026-12-24: #4940: count and family keyed by delegate address.
