---
id: contract-3842e895-7702-own-key-only
format: 2
title: 'Relayed-payment account''s funds lock if it takes its logic as real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x3842e895fbc4097155aadcb79fd3e3be206dead1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3842e895fbc4097155aadcb79fd3e3be206dead1#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 11
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: bytecode
checks:
- id: deleg
  code: '0x3842e895fbc4097155aadcb79fd3e3be206dead1'
  is: delegation
  target: '0xd1b747e1a434a03710a262b3f44b583346d6965b'
  says: 'the account''s code is an EIP-7702 delegation to unverified logic at 0xd1b747e1'
  for:
  - what
  - evidence-3
  - justification
  - whose
- id: nonce
  nonce: '0x3842e895fbc4097155aadcb79fd3e3be206dead1'
  is: 2
  says: 'the account''s transaction nonce is 2: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3842e895fbc4097155aadcb79fd3e3be206dead1'
  is: '6312586434135'
  says: the account holds 0.00000631 ETH
  for:
  - evidence-3
- id: own
  bytecode: '0xd1b747e1a434a03710a262b3f44b583346d6965b'
  has: 60a01b0381161580610b5057506001600160a01b0381163014155b15610b6e57604051635cd5d2
  says: 'a zero recovered address fails, and the masked recovered address must equal ADDRESS, else the call reverts with custom error 0x5cd5d233'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own-1271
  bytecode: '0xd1b747e1a434a03710a262b3f44b583346d6965b'
  has: 60a01b038116158061058e57506001600160a01b0381163014155b156105a857
  says: 'a second site: the recovered address must be non-zero and equal ADDRESS for the code to jump to its success branch'
  for:
  - evidence-1
  - what
- id: rec
  bytecode: '0xd1b747e1a434a03710a262b3f44b583346d6965b'
  has: 905260019060a0016020604051602081039080840390855afa158015610b24573d5f5f3e3d5ffd
  says: precompile 1 (ecrecover) is called with all gas
  for:
  - evidence-1
- id: erc1271
  selector: '0xd1b747e1a434a03710a262b3f44b583346d6965b'
  fn: 'isValidSignature(bytes32,bytes)'
  says: the logic has an ERC-1271 isValidSignature
  for:
  - evidence-1
- id: relayer
  bytecode: '0xd1b747e1a434a03710a262b3f44b583346d6965b'
  has: 336001600160a01b037f000000000000000000000000e259aae6c744a934f80e91f17c9f883c99a6442a1614
  says: CALLER is compared with the immutable address 0xe259aae6c744a934f80e91f17c9f883c99a6442a
  for:
  - evidence-2
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relayed payments and isValidSignature need a recovery equal to ADDRESS (own, own-1271, rec) and the relayer only submits (relayer); deleg, nonce 2, 0.00000631 ETH ok"
  claims: "059f752959565d57bebf6dae522bdd55da8d51b40d0ab931a9938717669209b6"
related: []
---

## What happens

This account runs unverified payment logic through an EIP-7702 delegation, which keeps working. A fixed relayer submits payments, but each needs a signature from the account's own key. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account's logic](https://etherscan.io/address/0xd1b747e1a434a03710a262b3f44b583346d6965b#code) runs a relayed payment, and answers isValidSignature, only when the signature recovers the account itself.
- Its [payment functions](https://etherscan.io/address/0xd1b747e1a434a03710a262b3f44b583346d6965b#code) accept only a fixed relayer address as caller; the relayer cannot sign for the account.
- The [account](https://etherscan.io/address/0x3842e895fbc4097155aadcb79fd3e3be206dead1) delegates to this logic, has nonce 2 and holds 0.00000631 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic at 0xd1b747e1a434a03710a262b3f44b583346d6965b (3,955 bytes). Two recoveries use precompile 1 with all gas (offsets 0x553, 0xb15); each requires a non-zero result equal to ADDRESS (offsets 0x58b, 0xb4d). The first serves isValidSignature; the second serves the payment functions 0x290c6477 (ERC-20 transfer), 0x862ca979 (call) and 0x8e1c1466 (ETH), which also require CALLER to be the immutable relayer 0xe259aae6c744a934f80e91f17c9f883c99a6442a (offset 0xa33), build their digests with ADDRESS, and mark each digest paid in storage (offsets 0xbc6, 0xbec) before transferring. No stored key, owner or module can sign; the relayer only submits. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so what it holds would lock. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xd1b747e1a434a03710a262b3f44b583346d6965b)
- the delegate 0xd1b747e1a434a03710a262b3f44b583346d6965b is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x3842e895fbc4097155aadcb79fd3e3be206dead1: not verified
- Sourcify/Blockscout/Routescan for 0xd1b747e1a434a03710a262b3f44b583346d6965b: not verified
- value at block 26,650,000: 0.00 ETH + 2 priced tokens = $11
- Ruled out: another key or owner: both recoveries compare with ADDRESS; the only storage is the paid map.
- Ruled out: the relayer acting alone: it passes the caller check but not the signature check.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; corrections: three payment functions, not two; `whose` added to the `deleg` and `nonce` checks.
