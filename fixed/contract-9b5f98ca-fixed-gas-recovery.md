---
id: contract-9b5f98ca-fixed-gas-recovery
format: 2
title: A two-key wallet holding TEL loses every payout for good under EIP-8151
status: candidate
severity: CRITICAL
justification: Each recovery gets a fixed 3,072 gas, below its new price; the wallet has no proxy or upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  code: bytecode
  code_url: https://etherscan.io/address/0x9b5f98ca631ccf920d87452dd49a18adf81e79d1#code
  copies: 1168
  family: cb74eed3c5a8d79fc97559dd179a9eb0
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Sign a transfer of the 1,000,000 TEL and the old TEL to a new wallet before EIP-8151 activates; this code
  cannot change.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  has: 60206000608060006001610c00fa15156100d057fe
  says: the precompile is called with a fixed 3,072 gas, and a failed call ends in INVALID
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  has: 63f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb811461009857005b
  says: the dispatcher lists two payouts, three owner setters and two getters, and the fallback stops
  for:
  - justification
  - what
- id: owner-check
  bytecode: '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  has: '805415811517'
  says: the first recovered signer's storage flag must be non-zero
  for:
  - what
- id: priv-check
  bytecode: '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  has: '90506003815414158115'
  says: the second recovered signer's storage flag must equal 3
  for:
  - what
- id: execute
  bytecode: '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  has: 6024356044356000808a61010684865af1
  says: after both recoveries, 0x9d55b53f calls the signed destination with the signed value and data
  for:
  - what
- id: token-out
  bytecode: '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  has: 63a9059cbb6000528160205282604052602060006044601c6000855af1
  says: 0xf063042d sends tokens with an ERC-20 transfer call
  for:
  - action
  - what
- id: addowner
  bytecode: '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  has: '600435600081541415303314151715'
  says: adding an owner requires the caller to be this wallet
  for:
  - what
- id: rmowner
  bytecode: '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  has: '600435600181541415303314151715'
  says: removing an owner requires the caller to be this wallet
  for:
  - what
- id: no-proxy
  storage: '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-withdraw
  selector: '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  fn: withdraw()
  absent: true
  says: no withdraw()
  for:
  - notes
- id: no-anyerc20
  selector: '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  fn: transferAnyERC20Token(address,uint256)
  absent: true
  says: no transferAnyERC20Token
  for:
  - notes
- id: no-sweep
  selector: '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  fn: sweep(address)
  absent: true
  says: no sweep(address)
  for:
  - notes
- id: no-transferown
  selector: '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  fn: transferOwnership(address)
  absent: true
  says: no transferOwnership
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: tel
  call: '0x467bccd9d29f223bce8043b84e8c8b282827790f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  is: '100000000'
  says: the wallet holds 1,000,000 TEL (2 decimals)
  for:
  - action
  - what
  - whose
- id: tel-old
  call: '0x85e076361cc813a908ff672f9bad1541474402b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  is: '100000000'
  says: the wallet holds 1,000,000 of the old TEL token (2 decimals)
  for:
  - action
  - what
  - whose
- id: spam
  call: '0xd3597a23737a48a29f8560525699267213a41af7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  is: '1000000000000000000'
  says: the wallet shows 1 unit of an unpriced airdrop-voucher token
  for:
  - notes
- id: tx
  tx: '0x30ba4699f27e282c378267a4535c71ba6967a35c33389e1daf56fa82f16032d1'
  to: '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  ok: true
  says: the wallet's signed self-call adding an owner succeeded
  for:
  - evidence-2
- id: rec1
  call: '0x0000000000000000000000000000000000000001'
  data: '0x31ec03ffc2f71edc9d93b64bc66c3465689ced180dcfc15c312a7661f147e790000000000000000000000000000000000000000000000000000000000000001bac91ba26ba99ff8980554ca8f4660c0979d86eef936cbf9a7c8f1fe2ea4b561772c77d1018d48eb7616bfcb15851860353d8505598a7c48ced33f7994cea436b'
  is: '0x000000000000000000000000b89cc224664306d626ac172ff97f6c715d2a0d44'
  says: the first signature of that call recovers 0xb89cc224...
  for:
  - evidence-2
- id: rec2
  call: '0x0000000000000000000000000000000000000001'
  data: '0x31ec03ffc2f71edc9d93b64bc66c3465689ced180dcfc15c312a7661f147e790000000000000000000000000000000000000000000000000000000000000001b1218d59c6803ca59c0e88c6e3c744405904f5ef8fad9076481910bfec578de771c1d0665807b16b6cfa01c5cbcc013ace6b12cd78cf90f6e5b06f1badc71043f'
  is: '0x000000000000000000000000c4d0512999d5f0d292b52d17791a9bffd49cf013'
  says: the second signature of that call recovers 0xc4d05129...
  for:
  - evidence-2
- id: k1
  storage: '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  slot: '0x000000000000000000000000b89cc224664306d626ac172ff97f6c715d2a0d44'
  is: 3
  says: 0xb89cc224... is a flag-3 key at the block
  for:
  - action
  - evidence-2
  - what
  - whose
- id: k2
  storage: '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  slot: '0x000000000000000000000000c4d0512999d5f0d292b52d17791a9bffd49cf013'
  is: 3
  says: 0xc4d05129... is a flag-3 key at the block
  for:
  - action
  - evidence-2
  - what
  - whose
- id: k3
  storage: '0x9b5f98ca631ccf920d87452dd49a18adf81e79d1'
  slot: '0x0000000000000000000000008e5caaafae3d69c321f66611902c7ede0091ee90'
  is: 1
  says: 0x8e5caaaf... is an owner key (flag 1) at the block
  for:
  - notes
- id: c1
  code: '0xb89cc224664306d626ac172ff97f6c715d2a0d44'
  is: empty
  says: key 0xb89cc224... has no code
  for:
  - notes
- id: c2
  code: '0xc4d0512999d5f0d292b52d17791a9bffd49cf013'
  is: empty
  says: key 0xc4d05129... has no code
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
  note: "tools/verify_card.py, another model, from --prepare: STATICCALL(0x0c00=3072, 0x01) then INVALID is the only recovery (code 0x00c5); keys k1/k2 flag 3, no proxy, no other exit, slot-0 guard leaves the path live"
  claims: "fe5aa56431e0d3d59d9f8570fc622edc4ebbc2f828a2d2c2b5945266f74bc75a"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the wallet''s key holders, or a relayer they choose, send the signed payout (no caller check); the sender warms both recovered signer addresses with an access list, and the fixed 3,072 gas then covers the 3,000-gas warm recovery.'
related: []
---

## What happens

This wallet moves ETH or tokens only when an owner and a co-signer key both sign. It holds 1,000,000 TEL, 1,000,000 old TEL and no ETH. The path is live: both keys are set. Each recovery gets a fixed 3,072 gas, so every payout and key change fails for good.

## Evidence

- [Runtime bytecode](https://etherscan.io/address/0x9b5f98ca631ccf920d87452dd49a18adf81e79d1#code) gives the ecrecover precompile a fixed 3,072 gas and stops when the call fails.
- [Its one signed call](https://etherscan.io/tx/0x30ba4699f27e282c378267a4535c71ba6967a35c33389e1daf56fa82f16032d1) was signed by its two co-signer keys, which are still set.

## Reviewer notes

### Mechanism

Unverified code, same runtime as the filed copy 0x5ee190e8 (code hash 0x08b41737...). Seven selectors: two payouts (0x9d55b53f, a call with value and data to a signed destination; 0xf063042d, an ERC-20 transfer of a signed amount), three setters (0x7065cb48 add owner, 0x173825d9 remove owner, 0x7fb372b0 move the flag-3 key) and two getters. Each payout recovers a first signer whose storage flag (slot = raw address) must be non-zero and a second whose flag must be 3, through one STATICCALL(3072, 0x01) followed by INVALID when it fails. The new warm price is 3,200, so both payouts revert for everyone. The setters require msg.sender == this, reachable only through 0x9d55b53f targeting the wallet itself, behind the same recovery. A guard on slot 0 checks the wallet's id bits, a per-lane counter and a per-message expiry; nothing in it closes the path, so the path is live at the block. The fallback does nothing. The one call made to this wallet (block 7,320,932) was a self-call to add owner 0x8e5caaaf..., signed by 0xb89cc224... and 0xc4d05129..., both flag 3 at the block, with no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,168 addresses run this code.
- Ruled out: another exit for ETH or tokens: the dispatcher lists only the seven selectors above; withdraw(), transferAnyERC20Token(address,uint256), sweep(address) and transferOwnership(address) are absent.
- Ruled out: assets beyond those named: ETH is 0; balanceOf reads TEL (0x467bccd9) 1,000,000 and old TEL (0x85e07636) 1,000,000; an unpriced spam 'Airdrop Voucher' token (0xd3597a23) also shows 1 unit; no ERC-721 or ERC-1155 transfers are listed.
- Ruled out: an update path: the EIP-1967 implementation slot is empty and the dispatcher has no upgrade function.
- Ruled out: a closed path: both co-signer keys and an owner key (0x8e5caaaf..., flag 1) are set at the block.

### Questions

- A CRITICAL card waits for a reader of another model family before it is confirmed (SWARM.md): its facts are checked, its confirmation is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
