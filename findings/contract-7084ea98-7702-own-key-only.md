---
id: contract-7084ea98-7702-own-key-only
format: 2
title: Account's ETH locks if it takes its unverified wallet logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; it can keep the delegation or add an owner
  key first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  code: decompiled
  code_url: code/0x9488536b675798f1feac388d5b2bd6166b1b988f454673c5f990cc5fd9596b2e.sol
  copies: 6864
  family: '0x7df12796777a35d8b0844f1e5cb544d3c5e3804b093fbd50a310eb484b7f29a4'
value:
  usd: 23106
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Tell account holders to keep the EIP-7702 delegation, or add an owner key, before taking real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  is: delegation
  target: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  says: the account's code is an EIP-7702 delegation to the unverified wallet logic
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  is: 202
  says: 'the account has sent 202 transactions: an EOA in use'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  is: '12429446791031043861'
  says: the account holds 12.43 ETH
  for:
  - evidence-3
- id: owners
  call: '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  fn: ownerCount()(uint256)
  is: '0'
  says: the account has added no owner key
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: keys
  call: '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  data: '0xda2f8895'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: the account's owner list is empty
  for:
  - evidence-3
  - what
- id: rootv
  call: '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0xf6705cc7fbb2354d40163cf594c7337a7cd63e7016f0710e1bdacc7689e0b752'
  is: '0x0000000000000000000000000000000000000001'
  says: the hash of the account's own address resolves to the built-in ECDSA validator (1)
  for:
  - evidence-1
  - what
- id: otherv
  call: '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  fn: getVerifiedValidator(bytes32)(address)
  args:
  - '0x8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305'
  is: '0x0000000000000000000000000000000000000000'
  says: the hash of another address resolves to no validator
  for:
  - evidence-1
  - what
- id: selfkh
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6bffffffffffffffffffffffff193060601b1660208201525f906034016040516020818303038152906040528051906020012082036110bc5750600191
  says: a key hash equal to keccak256 of the address the code runs at gets validator 1; others read the stored owner
    (pc 0x1078)
  for:
  - evidence-1
  - what
- id: khcmp
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 6040516bffffffffffffffffffffffff19606083901b16602082015290915087906034016040516020818303038152906040528051906020012014
  says: validator 1 accepts a signature only when keccak256 of the recovered address equals the key hash (pc 0x2ee8)
  for:
  - action
  - evidence-1
  - what
- id: ec
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas
  for:
  - evidence-1
- id: vdisp
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 5f5f196001600160a01b03871601611cee57611ce785858585612e5056
  says: validator 1 takes the ECDSA branch; others take a P-256 branch or an external validator (pc 0x1cca)
  for:
  - evidence-1
- id: selfsig
  bytecode: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  has: 306001600160a01b03821603610a245750630b135d3f60e11b
  says: isValidSignature returns the magic value when a plain signature recovers to ADDRESS, the account (pc 0x0a03)
  for:
  - evidence-1
  - what
- id: r1271
  call: '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xcfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: an ERC-1271 query signed by another key is refused
  for:
  - evidence-2
  - what
- id: r1271kh
  call: '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0xf6705cc7fbb2354d40163cf594c7337a7cd63e7016f0710e1bdacc7689e0b752000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b'
  is: '0xffffffff'
  says: another key's signature under the account's own key hash is refused
  for:
  - evidence-2
  - what
- id: ruop
  call: '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000007084ea983591b6e6a4f1a50f5cb9703caeec6b8e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0x0000000000000000000000000000000000000001000000000000000000000000'
  says: a user operation signed by another key returns nonzero validation data (fails) when the EntryPoint v0.7
    asks
  for:
  - evidence-2
  - what
- id: relay
  call: '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000067f6705cc7fbb2354d40163cf594c7337a7cd63e7016f0710e1bdacc7689e0b752000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x8baa579f'
  says: a relayed batch under the account's key hash signed by another key reverts InvalidSignature
  for:
  - evidence-2
  - what
- id: relaykh
  call: '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  data: '0xa85a325c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000678dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305000000000000cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc954459d8dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef61305'
  says: a relayed batch naming a key the account never added reverts InvalidKeyHash
  for:
  - what
- id: exec
  call: '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xcbd9d2e000000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  says: execute reverts InvalidCaller for another address
  for:
  - evidence-2
  - what
- id: execep
  call: '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  reverts_with: '0xcbd9d2e00000000000000000000000000000000071727de22e5e9d8baf0edac6f37da032'
  says: execute reverts InvalidCaller for the EntryPoint too
  for:
  - evidence-2
  - what
- id: execself
  call: '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  is: 0x
  says: execute runs when the account calls itself
  for:
  - evidence-2
  - what
- id: addowner
  call: '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  is: 0x
  says: the account can add an owner key by calling itself
  for:
  - action
  - justification
- id: addstr
  call: '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  data: '0x7935e1458dd832049319556c1cd22ed66ae790d07fea25830a6151c2f0a9879b3ef6130500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xa575ba1c'
  says: addOwner reverts for any other caller
  for:
  - action
- id: pull
  call: '0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e'
  data: '0x9659291c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0xc98f1814'
  says: a plain address cannot pull the account's ETH (native allowance exceeded)
  for:
  - what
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
- who: r-7084ea98, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Live EOA (nonce 202, 12.43 ETH) delegated by EIP-7702 to unverified ''SmartWallet 1.0.0'' logic
    0x36d3...: ownerCount 0, only the account''s own key hash has an ECDSA validator with no ERC-1271 fallback;
    execute only from the account itself; upgrade self-only; initialize fails from another address; the native allowance
    is never granted. Re-rated LOW -> INFORMATIONAL PQ-20, impact funds-locked; candidate (bytecode evidence). Action:
    keep the delegation or add an owner key by calling itself first (addOwner works only from the account). Refuter
    agreed with no objection; reader read the sheet.'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account logic accepts a recovered signer only when its hash is the account's own address or an owner key the account added. All 25 checks re-ran ok on the node at block 26,438,999."
  claims: "1147809992ac7cd076a5b4b9cb5fbda2a7c96ecc905404019c6c467a22502e9f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (114,470 to 6,864) and family changed: the accounts on the delegate at the card's block by XATU's code changes, each read on the node."
  claims: "a4a8c2f1d8980a61cf34870be2fa50dbef6484082e9502cb676a205d5727f4f1"
related: []
---

## What happens

This account runs unverified wallet logic through an EIP-7702 delegation, which keeps working. It added no owner key, so its relayed batches, user operations and ERC-1271 replies count only if they recover to the account itself. As real code it could neither sign nor send: its ETH locks.

## Evidence

- The [account logic](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) accepts a recovered signer only when its hash is the account's own address or an owner key the account added.
- Its [direct execute](https://etherscan.io/address/0x36d3cbd83961868398d056efbf50f5ce15528c0d#code) runs only when the account calls itself; another key's signature is refused by every signed path.
- The [account](https://etherscan.io/address/0x7084ea983591b6e6a4f1a50f5cb9703caeec6b8e) delegates to this logic, has added no owner and holds 12.43 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 202) whose code is the EIP-7702 indicator to unverified logic 0x36d3...8c0d (23,615 bytes; eip712Domain names it SmartWallet 1.0.0). Owners are key hashes with a validator: 1 is built-in ECDSA, 2 a P-256 branch, any other an external validator contract. getVerifiedValidator (pc 0x1078) returns 1 for keccak256(abi.encodePacked(address(this))), the account's own key, and otherwise the stored owner's validator. The ECDSA branch (pc 0x2e50) recovers with OpenZeppelin tryRecover through the precompile with all gas and accepts only when keccak256 of the recovered address equals the key hash (pc 0x2ee8). isValidSignature accepts a plain 65-byte signature that recovers to ADDRESS (pc 0x0a03) or a signature prefixed by key hash and uint48 expiry checked as above; validateUserOp (EntryPoint v0.7 only) and executeWithRelayer (signature prefixed by key hash) use the same check. execute(Call[]) runs only when the caller is the account; the EntryPoint goes through executeUserOp after validation. addOwner, updateOwner, removeOwner and upgradeToAndCall need the account as caller. At the block the account has no owners (ownerCount 0, empty list), so only its own key signs. As real code EIP-8151 returns nothing for its address and EIP-3607 stops it sending: nothing moves its ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 6,864 accounts delegate to this code.
- Ruled out: a stored key or ERC-1271 path for another signer: the logic supports owner keys, but ownerCount() is 0 and an unadded key hash resolves to no validator; another key's ERC-1271 query, user operation and relayed batch are refused.
- Ruled out: a signature-free exit: execute reverts for any caller but the account; transferFromNative reverts for a plain address (no native allowance, and the only SSTORE to that mapping is its own decrement); delegateAndRevert always reverts.
- Ruled out: someone else adding an owner: addOwner needs the account as caller; initialize needs the factory read from the clone's code, which a delegated account does not have (the call halts).
- Ruled out: fixed-gas-recovery: the recovery forwards all remaining gas (GAS right before STATICCALL to address 1).
- Ruled out: breaks-by-itself: the family's replay 0x726d...bca5 (another account, a user operation) passes under EIP-8151 alone and with a delegation; it fails only with real code at its signer. Not this address's transaction: not cited.
- Ruled out: unused-implementation: a live account (nonce 202, 12.43 ETH, its own execute call at block 26,370,559), not the logic; the other 114,469 accounts running this logic are their own rows.
- Ruled out: only ETH is claimed to lock; the account's five tokens (about $676) would lock the same way but are not checked here; token allowances it granted earlier (logs) were not read.

### History

- 2026-11-19: reported.
- 2026-12-01: reviewed again, rewritten.
- 2026-12-24: copies 114,470 -> 6,864 (#3670).
