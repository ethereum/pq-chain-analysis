---
id: contract-1c8852f1-fixed-gas-recovery
format: 2
title: A two-key wallet's 4.57 million TEL get stuck for good under EIP-8151
status: candidate
severity: CRITICAL
justification: Every signature check gets a fixed 3,072 gas, too little after EIP-8151; the code has no upgrade
  path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  code: bytecode
  code_url: https://etherscan.io/address/0x1c8852f141e3eaa467ee522757448e870f95db8b#code
  copies: 1168
  family: cb74eed3c5a8d79fc97559dd179a9eb0
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Have the wallet's keys sign a transfer of its 4,567,798.31 TEL to a new wallet before EIP-8151 activates.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  has: 6001610c00fa
  says: the precompile is called with a fixed 3,072 gas
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  has: 63f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb81146100985700
  says: the dispatcher lists two payouts, three key setters and two getters, and stops otherwise
  for:
  - justification
  - what
- id: owner-check
  bytecode: '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  has: '805415811517'
  says: the first recovered signer's storage flag must be non-zero
  for:
  - what
- id: priv-check
  bytecode: '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  has: '90506003815414158115'
  says: the second recovered signer's storage flag must equal 3
  for:
  - what
- id: execute
  bytecode: '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  has: 6024356044356000808a61010684865af1
  says: after both recoveries, the call's destination, value and calldata come from the signed message, with all
    remaining gas
  for:
  - action
  - what
- id: token-pay
  bytecode: '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  has: 63a9059cbb6000528160205282604052602060006044601c60
  says: the other payout calls an ERC-20 transfer
  for:
  - what
- id: addowner
  bytecode: '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  has: '600435600081541415303314151715'
  says: adding an owner requires the slot to be empty and the caller to be this contract
  for:
  - what
- id: rmowner
  bytecode: '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  has: '600435600181541415303314151715'
  says: removing an owner requires the flag to be 1 and the caller to be this contract
  for:
  - what
- id: no-withdraw
  selector: '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  fn: withdraw()
  absent: true
  says: no withdraw() function
  for:
  - notes
- id: no-execute
  selector: '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  fn: execute(address,uint256,bytes)
  absent: true
  says: no unsigned execute function
  for:
  - notes
- id: no-proxy
  storage: '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: last
  tx: '0x62c3ddc2adef961df573148ae7ddaa93768b3081be2f79e513e56903f5c8caed'
  to: '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  ok: true
  says: the wallet's latest signed call, a self-call to addOwner, succeeded
  for:
  - evidence-2
  - what
- id: rec1
  call: '0x0000000000000000000000000000000000000001'
  data: '0xe1aba43edda731c51c01ad174d7e741bd1158ad08e74c8bdd0039721ef86745e000000000000000000000000000000000000000000000000000000000000001b3a6403b860ea674168cd82c5c2f4ab87b840affb90b1c42cc369317f99d052f920fc8bc18d7c4ffbe8fe61e83c348892b22b446cedf6ac8c18bded21815f1283'
  is: '0x000000000000000000000000c99ebd407f29de64e20d8ecd5601670c8b8d0ca6'
  says: the first signature of the last signed call recovers 0xc99ebd40…
  for:
  - evidence-2
  - what
- id: rec2
  call: '0x0000000000000000000000000000000000000001'
  data: '0xe1aba43edda731c51c01ad174d7e741bd1158ad08e74c8bdd0039721ef86745e000000000000000000000000000000000000000000000000000000000000001cdcde80a7ae6b99d3403dce270ae92a363a3b14f9bff322033149a52a7b51ae211f838923a6a144c1fe0497f1b145d014387cd442d04ad63d99f0aecae2a90fbe'
  is: '0x000000000000000000000000c8975db477e46fd5d268de8410165dc48b5dd905'
  says: the second signature of the last signed call recovers 0xc8975db4…
  for:
  - evidence-2
  - what
- id: k1
  storage: '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  slot: '0x000000000000000000000000c99ebd407f29de64e20d8ecd5601670c8b8d0ca6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0xc99ebd40… is a co-signer key (flag 3)
  for:
  - action
  - evidence-2
  - what
  - whose
- id: k2
  storage: '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  slot: '0x000000000000000000000000c8975db477e46fd5d268de8410165dc48b5dd905'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0xc8975db4… is a co-signer key (flag 3)
  for:
  - action
  - evidence-2
  - what
  - whose
- id: k3
  storage: '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  slot: '0x00000000000000000000000033ab57b3a58e6b2c939c0d578338d38c2195ff39'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x33ab57b3… is an owner key (flag 1)
  for:
  - action
  - evidence-2
  - what
  - whose
- id: c1
  code: '0xc99ebd407f29de64e20d8ecd5601670c8b8d0ca6'
  is: empty
  says: key 0xc99ebd40… has no code
  for:
  - action
- id: c2
  code: '0xc8975db477e46fd5d268de8410165dc48b5dd905'
  is: empty
  says: key 0xc8975db4… has no code
  for:
  - action
- id: c3
  code: '0x33ab57b3a58e6b2c939c0d578338d38c2195ff39'
  is: empty
  says: key 0x33ab57b3… has no code
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-3
  - what
- id: tel
  call: '0x467bccd9d29f223bce8043b84e8c8b282827790f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  is: '456779831'
  says: the wallet holds 4,567,798.31 TEL (2 decimals)
  for:
  - action
  - evidence-3
  - what
  - whose
- id: voucher
  call: '0xd3597a23737a48a29f8560525699267213a41af7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  is: '1000000000000000000'
  says: a spam airdrop token balance of 1
  for:
  - notes
- id: evmosia
  call: '0x525fc44cbe181c1108c209091b5eec5a5028190d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  is: '40000'
  says: a spam airdrop token balance of 40,000
  for:
  - notes
- id: nft1155
  call: '0x3cda14f624f763220479ab0490115a8bd6e42b05'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x1c8852f141e3eaa467ee522757448e870f95db8b'
  - '1'
  is: '1'
  says: a spam ERC-1155 airdrop, id 1
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Bytecode at the block: every recovery goes through one routine, STATICCALL(3072, 0x01) then INVALID on failure (0xc5-0xcf); both payouts and key setters use it; keys set, no pause."
  claims: "1540f27313f830615e46aa07e3d2ff4b320f84af5a2e3217fa51b22bc73641a3"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the wallet''s key holders, or a relayer they choose, send the signed payout (no caller check); the sender warms both recovered signer addresses with an access list, and the fixed 3,072 gas then covers the 3,000-gas warm recovery.'
related: []
---

## What happens

This wallet pays out only when two of its keys sign, one a co-signer; its keys are set and it ran a signed call in December 2024, so the path is live. Each signature check gets a fixed 3,072 gas, too little after EIP-8151, and no other function moves funds, so its 4,567,798.31 TEL stay locked.

## Evidence

- [Runtime bytecode](https://etherscan.io/address/0x1c8852f141e3eaa467ee522757448e870f95db8b#code) gives the ecrecover precompile a fixed 3,072 gas at its only signature check.
- [Its last signed call](https://etherscan.io/tx/0x62c3ddc2adef961df573148ae7ddaa93768b3081be2f79e513e56903f5c8caed), on 2024-12-04, was signed by two co-signer keys and added an owner key.
- [TEL's balanceOf](https://etherscan.io/token/0x467bccd9d29f223bce8043b84e8c8b282827790f?a=0x1c8852f141e3eaa467ee522757448e870f95db8b) gives this wallet 4,567,798.31 TEL; it holds no ETH.

## Reviewer notes

### Mechanism

Unverified code, 1,041 bytes, the same as the reviewed card's address 0x5ee190e8. The dispatcher has seven selectors and STOPs otherwise: two signed payouts (0x9d55b53f, a call to a signed destination with signed value and calldata, all gas; 0xf063042d, an ERC-20 transfer), three key setters that require msg.sender == this, and two getters. 0x9d55b53f hashes 0x1900, this address, calldata[0:0x64] and the signed data; it recovers the first signature and requires that address's storage slot (keyed by the raw address) to be non-zero, then the second and requires its slot to equal 3, checks a nonce word against slot 0 and an expiry, then makes the call. Both recoveries go through one routine: STATICCALL(3072, 0x01), and INVALID when the call fails. Under EIP-8151 a recovery costs 3,200 or 6,100 gas, so every payout and every key change (reachable only as a signed self-call) reverts. The last signed call (block 21,332,099) was a self-call to addOwner(0x33ab57b3…); its two signatures recover 0xc99ebd40… and 0xc8975db4…, both flag 3; 0x33ab57b3… is flag 1. All three are accounts with no code and nonce 0: a relayer (0xa64b7453…) sends the transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,168 addresses run this code.
- Ruled out: another exit: the dispatcher ends in STOP after its seven selectors; withdraw() and execute(address,uint256,bytes) selectors are absent; the code has no DELEGATECALL or SELFDESTRUCT and no proxy slot.
- Ruled out: holding nothing: TEL, the only priced-looking token it received, is still held; it also holds three spam airdrops (1 Airdrop Voucher, 40,000 Evmosia, one ERC-1155 id 1 of 0x3cda14f6…), worthless, read with balanceOf. It holds no ETH.
- Ruled out: a dormant path: keys are set, no pause exists in the code, and the last signed call succeeded on 2024-12-04.
- Ruled out: a list of every key: keys are slots named by address; the three shown are those of the last signed call. Others may exist; this does not change the rating.

### Questions

- A CRITICAL card waits for a reader of another model family before it is confirmed (SWARM.md): its facts are checked, its confirmation is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
