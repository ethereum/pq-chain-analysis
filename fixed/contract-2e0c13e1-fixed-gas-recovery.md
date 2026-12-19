---
id: contract-2e0c13e1-fixed-gas-recovery
format: 2
title: A two-key wallet's token payouts fail for good under EIP-8151
status: candidate
severity: CRITICAL
justification: The precompile gets a fixed 3,072 gas, below EIP-8151's price; no proxy or setter can change it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e0c13e1172316ea887027fc32e8ed84128f0333'
  code: bytecode
  code_url: https://etherscan.io/address/0x2e0c13e1172316ea887027fc32e8ed84128f0333#code
  copies: 1168
  family: cb74eed3c5a8d79fc97559dd179a9eb0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Have the owner and co-signer keys sign the 1,283,389.63 TEL out to a new wallet before EIP-8151 activates;
  this code cannot be upgraded.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x2e0c13e1172316ea887027fc32e8ed84128f0333'
  has: 6001610c00fa
  says: the precompile is called with a fixed 3,072 gas
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x2e0c13e1172316ea887027fc32e8ed84128f0333'
  has: 63f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb811461009857005b
  says: the dispatcher lists two payouts, three owner setters and two getters, and stops on any other selector
  for:
  - justification
  - what
- id: owner-check
  bytecode: '0x2e0c13e1172316ea887027fc32e8ed84128f0333'
  has: '805415811517'
  says: the first recovered signer's storage flag must be non-zero
  for:
  - evidence-2
  - what
- id: priv-check
  bytecode: '0x2e0c13e1172316ea887027fc32e8ed84128f0333'
  has: '90506003815414158115'
  says: the second recovered signer's storage flag must equal 3
  for:
  - evidence-2
  - what
- id: selfcall
  bytecode: '0x2e0c13e1172316ea887027fc32e8ed84128f0333'
  has: 6024356044356000808a61010684865af1
  says: 0x9d55b53f calls the signed destination with the signed value and data, forwarding all gas
  for:
  - evidence-2
  - what
- id: erc20
  bytecode: '0x2e0c13e1172316ea887027fc32e8ed84128f0333'
  has: 63a9059cbb6000528160205282604052602060006044601c6000855af1
  says: 0xf063042d moves tokens with an ERC-20 transfer call
  for:
  - evidence-2
  - what
- id: addowner
  bytecode: '0x2e0c13e1172316ea887027fc32e8ed84128f0333'
  has: '600435600081541415303314151715'
  says: adding an owner requires an empty slot and the caller to be this contract
  for:
  - what
- id: rmowner
  bytecode: '0x2e0c13e1172316ea887027fc32e8ed84128f0333'
  has: '600435600181541415303314151715'
  says: removing an owner requires flag 1 and the caller to be this contract
  for:
  - what
- id: no-proxy
  storage: '0x2e0c13e1172316ea887027fc32e8ed84128f0333'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: s-withdraw
  selector: '0x2e0c13e1172316ea887027fc32e8ed84128f0333'
  fn: withdraw()
  absent: true
  says: no withdraw()
  for:
  - notes
- id: s-withdrawtoken
  selector: '0x2e0c13e1172316ea887027fc32e8ed84128f0333'
  fn: withdrawToken(address,uint256)
  absent: true
  says: no withdrawToken
  for:
  - notes
- id: s-anyerc20
  selector: '0x2e0c13e1172316ea887027fc32e8ed84128f0333'
  fn: transferAnyERC20Token(address,uint256)
  absent: true
  says: no transferAnyERC20Token
  for:
  - notes
- id: s-sweep
  selector: '0x2e0c13e1172316ea887027fc32e8ed84128f0333'
  fn: sweep(address)
  absent: true
  says: no sweep
  for:
  - notes
- id: tel
  call: '0x467bccd9d29f223bce8043b84e8c8b282827790f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2e0c13e1172316ea887027fc32e8ed84128f0333'
  is: '128338963'
  says: the wallet holds 128,338,963 TEL base units
  for:
  - action
  - what
- id: teldec
  call: '0x467bccd9d29f223bce8043b84e8c8b282827790f'
  fn: decimals()(uint8)
  is: '2'
  says: TEL has 2 decimals, so the balance is 1,283,389.63 TEL
  for:
  - action
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2e0c13e1172316ea887027fc32e8ed84128f0333'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: tx
  tx: '0x2d881ecde1c1cc4dd9eb754ae738403f9a262400d13fe64e028e22e709b18b50'
  to: '0x2e0c13e1172316ea887027fc32e8ed84128f0333'
  ok: true
  says: the latest signed payout (0xf063042d, TEL) succeeded
  for:
  - evidence-3
- id: rec1
  call: '0x0000000000000000000000000000000000000001'
  data: '0x80136e1950f61e794bb4e5d1f1941626cf0dc5e940d82f6a20e010a5c82f345a000000000000000000000000000000000000000000000000000000000000001bb94e3e76b4a6b92736de51fdff6d9724b83200735f4b9c6ca57414d5404cfc31755ef4a809e530c504bfe418732daeb3dec637305587c88110ac19fc2bceaa2c'
  is: '0x0000000000000000000000001883b8869b8e94538fca79d2da4999127a330fc4'
  says: the first signature of that payout recovers 0x1883b886…
  for:
  - evidence-3
- id: rec2
  call: '0x0000000000000000000000000000000000000001'
  data: '0xb388422912b0e2aacbc5dc824242970db49660731770303030f04862290accb1000000000000000000000000000000000000000000000000000000000000001b0e255f5a0403ad2b4afffb441fcc29b20569699ef4011529c83f282d2aed3620699dff922d6cf55244abcdb9ef0b013219afeb35f7b59c3133149b6e7b3f613d'
  is: '0x0000000000000000000000000fbccfa3cccd8c3bc4ec497be31fb9ccb1b8f743'
  says: the second signature of that payout recovers 0x0fbccfa3…
  for:
  - evidence-3
- id: k1
  storage: '0x2e0c13e1172316ea887027fc32e8ed84128f0333'
  slot: '0x0000000000000000000000001883b8869b8e94538fca79d2da4999127a330fc4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x1883b886… is a stored owner key (flag 1)
  for:
  - action
  - evidence-3
  - what
- id: k2
  storage: '0x2e0c13e1172316ea887027fc32e8ed84128f0333'
  slot: '0x0000000000000000000000000fbccfa3cccd8c3bc4ec497be31fb9ccb1b8f743'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0x0fbccfa3… is the stored co-signer key (flag 3)
  for:
  - action
  - evidence-3
  - what
- id: c1
  code: '0x1883b8869b8e94538fca79d2da4999127a330fc4'
  is: empty
  says: the owner key has no code
  for:
  - action
- id: c2
  code: '0x0fbccfa3cccd8c3bc4ec497be31fb9ccb1b8f743'
  is: empty
  says: the co-signer key has no code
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
  note: "tools/verify_card.py, another model, from --prepare: Fixed 3,072 gas STATICCALL to 0x01 (6001610c00fa) in 1,041-byte code, no proxy or sweep; keys hold flags 1 and 3, no code, slot 0 set at the block: path live"
  claims: "252c72022401e457f62bc251ab066256cfb2ef7bf868ba515204989f3d2ee928"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the wallet''s key holders, or a relayer they choose, send the signed payout (no caller check); the sender warms both recovered signer addresses with an access list, and the fixed 3,072 gas then covers the 3,000-gas warm recovery.'
related: []
---

## What happens

This wallet holds 1,283,389.63 TEL and no ETH. Its signed path is live: each payout needs a stored owner key and co-signer key to sign, and both are set. Each signature gets a fixed 3,072 gas at the precompile, so under EIP-8151 every payout fails, as do the key setters, run only via a payout.

## Evidence

- [Runtime bytecode](https://etherscan.io/address/0x2e0c13e1172316ea887027fc32e8ed84128f0333#code) gives the ecrecover precompile a fixed 3,072 gas at a STATICCALL.
- [Both payouts](https://etherscan.io/address/0x2e0c13e1172316ea887027fc32e8ed84128f0333#code) need one recovered signer with an owner flag and a second with flag 3 before value moves.
- [The TEL payout](https://etherscan.io/tx/0x2d881ecde1c1cc4dd9eb754ae738403f9a262400d13fe64e028e22e709b18b50) was signed by 0x1883b886… (owner) and 0x0fbccfa3… (flag 3).

## Reviewer notes

### Mechanism

Unverified code, the same 1,041 bytes as the filed card on 0x5ee190e8. Dispatcher: payouts 0xf063042d (ERC-20 transfer) and 0x9d55b53f (call to a signed destination with all gas), setters 0x7065cb48, 0x173825d9, 0x7fb372b0, getters 0x2f54bf6e, 0xc19d93fb; unknown selectors STOP. Each payout hashes 0x1900, this address and the calldata, recovers a first signer whose slot (keyed by the raw address) must be non-zero, then a second whose slot must be 3, through one helper doing STATICCALL(3072, 0x01) and INVALID on failure. Then slot 0 (wallet id, per-lane sequence, expiry in the signed word) is checked and updated, and value moves. The setters require msg.sender == this, so they run only through 0x9d55b53f after the same recoveries. Under EIP-8151 a recovery costs more than 3,072, so all of it stops. Today the path is live: slot 0 is set, the owner key 0x1883b886 (flag 1) and the co-signer 0x0fbccfa3 (flag 3) recovered from the latest payout hold their flags at the block, have no code and have sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,168 addresses run this code.
- Ruled out: another exit for the TEL: the dispatcher has no sweep or owner withdrawal (withdraw, withdrawToken, transferAnyERC20Token, sweep absent); token transfer and the generic call both sit after the two recoveries.
- Ruled out: a proxy or upgrade: the EIP-1967 slot is empty and the code has no DELEGATECALL.
- Ruled out: other assets: the token-transfer lead lists only TEL; no ERC-721 or ERC-1155 transfers to this address; ETH balance 0.
- Ruled out: an optional third signature in 0xf063042d (when word 0xa4 is non-zero) uses the same fixed-gas helper; the latest payout did not use it.
- Ruled out: other copies of this code (1,168) are their own rows; this card is this address only.

### Questions

- A CRITICAL card waits for a reader of another model family before it is confirmed (SWARM.md): its facts are checked, its confirmation is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
