---
id: contract-e5d63421-fixed-gas-recovery
format: 2
title: Two-signature wallet holding TEL tokens locks them for good under EIP-8151
status: candidate
severity: CRITICAL
justification: Every recovery gets a fixed 3,072 gas and the wallet has no proxy or upgrade, so its TEL can never
  leave.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  code: bytecode
  code_url: https://etherscan.io/address/0xe5d6342141ca65973c615fd0c9b5459f0937741f#code
  copies: 1168
  family: cb74eed3c5a8d79fc97559dd179a9eb0
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Have an owner and a co-signer sign the TEL out to a new wallet before EIP-8151 activates; this code cannot
  be upgraded.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  has: 6001610c00fa15156100d057fe
  says: every recovery is a STATICCALL to the precompile with a fixed 3,072 gas, and the call stops (INVALID) when
    it fails
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  has: 63f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb811461009857005b
  says: the dispatcher lists only the two signed payouts, three owner setters and two getters; any other call stops
  for:
  - justification
  - what
- id: owner-check
  bytecode: '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  has: '805415811517'
  says: the first recovered signer's storage flag must be non-zero
  for:
  - what
- id: priv-check
  bytecode: '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  has: '90506003815414158115'
  says: the second recovered signer's storage flag must equal 3
  for:
  - what
- id: execute
  bytecode: '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  has: 6024356044356000808a61010684865af1
  says: after both recoveries, the call's destination, value and data come from the signed message
  for:
  - action
  - what
- id: addowner
  bytecode: '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  has: '600435600081541415303314151715'
  says: adding an owner requires the caller to be this contract
  for:
  - what
- id: rmowner
  bytecode: '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  has: '600435600181541415303314151715'
  says: removing an owner requires the caller to be this contract
  for:
  - what
- id: moveflag
  bytecode: '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  has: '600435602435600081541415600383541415303314151717'
  says: moving the co-signer flag requires the caller to be this contract
  for:
  - what
- id: no-withdraw
  selector: '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  fn: withdraw()
  absent: true
  says: no withdraw() function
  for:
  - what
- id: no-transferowner
  selector: '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  fn: transferOwnership(address)
  absent: true
  says: no transferOwnership function
  for:
  - what
- id: no-sweep
  selector: '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  fn: sweep(address)
  absent: true
  says: no sweep function
  for:
  - what
- id: no-proxy
  storage: '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
  - what
- id: tel
  call: '0x467bccd9d29f223bce8043b84e8c8b282827790f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  is: '178487786'
  says: the wallet holds 1,784,877.86 TEL (2 decimals)
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: tel-dec
  call: '0x467bccd9d29f223bce8043b84e8c8b282827790f'
  fn: decimals()(uint8)
  is: '2'
  says: TEL has 2 decimals
  for:
  - evidence-3
  - what
- id: voucher
  call: '0xd3597a23737a48a29f8560525699267213a41af7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  is: '1000000000000000000'
  says: it holds 1 unpriced 'Airdrop Voucher' token sent unasked
  for:
  - notes
- id: evmosia
  call: '0x525fc44cbe181c1108c209091b5eec5a5028190d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  is: '40000'
  says: it holds 40,000 of an unpriced 'Evmosia.com' token sent unasked
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-3
- id: lastcall
  tx: '0xebd05ecf817b930b296ce16dec32b561254e45596bf2b6f1e2d13992bfce9c15'
  to: '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  ok: true
  says: the latest signed call (block 12,992,818) succeeded
  for:
  - evidence-2
- id: rec1
  call: '0x0000000000000000000000000000000000000001'
  data: '0x6d756a9500de02bd3affe2c7228c9f85e7b53fc85d6a1943c1de5fac000cd02b000000000000000000000000000000000000000000000000000000000000001b3271080d97db1604c641238b274160345934e1ac0d1f95a511e0185ce4fd2830280238fb61c3e278a3a846ab40c48a6eccb05154ad4197ac692d54c45eab2060'
  is: '0x000000000000000000000000871228ddd3b229c98b2b6494c3d64e04e169c733'
  says: the first signature of the latest signed call recovers 0x871228dd
  for:
  - evidence-2
- id: rec2
  call: '0x0000000000000000000000000000000000000001'
  data: '0x6d756a9500de02bd3affe2c7228c9f85e7b53fc85d6a1943c1de5fac000cd02b000000000000000000000000000000000000000000000000000000000000001cafbf0c4c7d2680e8be8c6bac5c32da1ebd77ad873fe0bfe9e7f7a76ed3980cce67e0e0a2f83caa0e16e8ec190da682b405e0bc9d90c645eeb6f995ef0cc8a51f'
  is: '0x00000000000000000000000040fd8aeedd099fb218e2597cf8a6b35d33403428'
  says: the second signature of the latest signed call recovers 0x40fd8aee
  for:
  - evidence-2
- id: k1
  storage: '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  slot: '0x000000000000000000000000871228ddd3b229c98b2b6494c3d64e04e169c733'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0x871228dd holds the co-signer flag 3
  for:
  - action
  - evidence-2
  - what
  - whose
- id: k2
  storage: '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  slot: '0x00000000000000000000000040fd8aeedd099fb218e2597cf8a6b35d33403428'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0x40fd8aee holds the co-signer flag 3
  for:
  - action
  - evidence-2
  - what
  - whose
- id: o1
  storage: '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  slot: '0x000000000000000000000000954db42cb1dd0148564bf298f11b70d79443fb6d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x954db42c is an owner (flag 1)
  for:
  - what
  - whose
- id: o2
  storage: '0xe5d6342141ca65973c615fd0c9b5459f0937741f'
  slot: '0x0000000000000000000000003909439af4f6184079e41ebef94acc91041c037a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x3909439a is an owner (flag 1)
  for:
  - what
  - whose
- id: c1
  code: '0x871228ddd3b229c98b2b6494c3d64e04e169c733'
  is: empty
  says: co-signer key 0x871228dd has no code
  for:
  - action
- id: c2
  code: '0x40fd8aeedd099fb218e2597cf8a6b35d33403428'
  is: empty
  says: co-signer key 0x40fd8aee has no code
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code at the block has one STATICCALL(3072, 0x01) then INVALID on every recovery, no DELEGATECALL, self-call-only setters; keys 0x871228dd, 0x40fd8aee hold flag 3: path live"
  claims: "bf9733be5af54befd36777bbeffe24a6131759aab80df1a6f2b674809eaebeb5"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the wallet''s key holders, or a relayer they choose, send the signed payout (no caller check); the sender warms both recovered signer addresses with an access list, and the fixed 3,072 gas then covers the 3,000-gas warm recovery.'
related: []
---

## What happens

This wallet holds 1,784,877.86 TEL and moves it only when an owner and a co-signer both sign; that signed path is live, with its keys set. Each recovery gets a fixed 3,072 gas, below EIP-8151's price, so every payout and key change fails for good and the TEL is locked.

## Evidence

- [Runtime bytecode](https://etherscan.io/address/0xe5d6342141ca65973c615fd0c9b5459f0937741f#code) gives the ecrecover precompile a fixed 3,072 gas at a STATICCALL and stops when it fails.
- [Its latest signed call](https://etherscan.io/tx/0xebd05ecf817b930b296ce16dec32b561254e45596bf2b6f1e2d13992bfce9c15) was signed by two keys that still hold the co-signer flag.
- [TEL balance](https://etherscan.io/token/0x467bccd9d29f223bce8043b84e8c8b282827790f?a=0xe5d6342141ca65973c615fd0c9b5459f0937741f): 1,784,877.86 TEL; the wallet holds no ETH.

## Reviewer notes

### Mechanism

Unverified 1,041-byte code, the same as the filed card's contract; read from the disassembly. 0x9d55b53f hashes 0x1900, this address and the call's fields, recovers a first signature whose signer's flag (a storage slot keyed by the raw address) must be non-zero, and a second whose flag must be 3, checks a nonce word in slot 0 (index, counter, expiry), then calls the signed destination with the signed value and data, forwarding all gas. 0xf063042d is a token payout gated by the same two recoveries. Every recovery goes through one STATICCALL(3072, 0x01) followed by INVALID on failure; under EIP-8151 a recovery costs more than 3,072, so both payouts always revert. The three setters (add owner, remove owner, move the co-signer flag) require msg.sender == this contract, so they run only through a signed self-call, gated by the same recovery. The latest signed call (block 12,992,818) added owner 0x954db42c this way; its two signatures recover 0x871228dd and 0x40fd8aee, both still flag 3 and without code. Owners 0x954db42c and 0x3909439a hold flag 1.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,168 addresses run this code.
- Ruled out: an owner or admin exit without signatures: the dispatcher has seven selectors and stops on anything else; withdraw, sweep and transferOwnership are absent; the setters need a self-call.
- Ruled out: a proxy or upgrade: the EIP-1967 slot is empty and the code has no DELEGATECALL.
- Ruled out: a closed path: two co-signer keys and two owners are set at the block; the nonce word gates only replays and expiry per message.
- Ruled out: other holdings: ETH is 0; Etherscan lists three ERC-20s received (TEL, two unasked spam tokens), no ERC-721 or ERC-1155; each balance is read. TEL is unpriced, so the value figure is 0.
- Ruled out: a replay: the study's replay record has no transaction of this address.

### Questions

- A CRITICAL card waits for a reader of another model family before it is confirmed (SWARM.md): its facts are checked, its confirmation is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
