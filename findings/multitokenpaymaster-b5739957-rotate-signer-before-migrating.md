---
id: multitokenpaymaster-b5739957-rotate-signer-before-migrating
format: 2
title: Token paymaster stops sponsoring if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account moves to real code, and the owner can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5739957afd931fedfb25fb18e2eabe3c69801c5'
  name: MultiTokenPaymaster
  code: verified
  code_url: https://etherscan.io/address/0xb5739957afd931fedfb25fb18e2eabe3c69801c5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x09fd4f6088f2025427ab1e89257a44747081ed59'
value:
  usd: 11
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the verifying signer with setVerifyingSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb5739957afd931fedfb25fb18e2eabe3c69801c5'
  file: contracts/oracle/MultiTokenPaymaster/MultiTokenPaymaster.sol
  line: 478
  has: if (verifyingSigner != _hash.recover(signature)) {
  says: the recovered address must equal the stored verifyingSigner
  for:
  - evidence-1
  - justification
  - what
- id: fail
  source: '0xb5739957afd931fedfb25fb18e2eabe3c69801c5'
  file: contracts/oracle/MultiTokenPaymaster/MultiTokenPaymaster.sol
  line: 482
  has: Helpers._packValidationData(true, validUntil, validAfter)
  says: a mismatch returns a signature failure to the EntryPoint
  for:
  - evidence-1
  - what
- id: lib
  source: '0xb5739957afd931fedfb25fb18e2eabe3c69801c5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with ecrecover only
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb5739957afd931fedfb25fb18e2eabe3c69801c5'
  file: contracts/oracle/MultiTokenPaymaster/MultiTokenPaymaster.sol
  lines:
  - 148
  - 156
  has: sstore(verifyingSigner.slot, _newVerifyingSigner)
  says: setVerifyingSigner, an owner-only function, writes a new verifying signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb5739957afd931fedfb25fb18e2eabe3c69801c5'
  fn: verifyingSigner()(address)
  is: '0x00f1a00bdb526b144f50d5de0c047a4bdabbd39a'
  says: the stored signer key at the block
  for:
  - what
- id: signercode
  code: '0x00f1a00bdb526b144f50d5de0c047a4bdabbd39a'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: owner
  call: '0xb5739957afd931fedfb25fb18e2eabe3c69801c5'
  fn: owner()(address)
  is: '0x09fd4f6088f2025427ab1e89257a44747081ed59'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x09fd4f6088f2025427ab1e89257a44747081ed59'
  is: delegation
  target: '0xb15bed8fc30d3e82672bf7cd75417b414983934b'
  says: the owner is an account with an EIP-7702 delegation, not a zero or dead address
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x09fd4f6088f2025427ab1e89257a44747081ed59'
  min: 346
  says: the owner account has sent transactions
  for:
  - evidence-2
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb5739957afd931fedfb25fb18e2eabe3c69801c5'
  is: '56539384402680902'
  says: the paymaster has 0.0565 ETH deposited at the EntryPoint to pay for operations
  for:
  - what
  - whose
- id: feerecv
  call: '0xb5739957afd931fedfb25fb18e2eabe3c69801c5'
  fn: feeReceiver()(address)
  is: '0xb5739957afd931fedfb25fb18e2eabe3c69801c5'
  says: collected token fees stay in the paymaster
  for:
  - whose
- id: sweep
  source: '0xb5739957afd931fedfb25fb18e2eabe3c69801c5'
  file: contracts/oracle/MultiTokenPaymaster/MultiTokenPaymaster.sol
  lines:
  - 245
  - 250
  has: public payable onlyOwner nonReentrant
  says: the owner withdraws tokens held by the paymaster
  for:
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb5739957afd931fedfb25fb18e2eabe3c69801c5'
  is: '11201203'
  says: the paymaster holds 11.2 USDT of collected fees
  for:
  - whose
- id: usedtx
  tx: '0x116e65cd98d388b7aeaf9e319c88dd62f0ecdfc4c4aea88f262141448c7ea5bc'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a bundle sent to the EntryPoint succeeded
  for:
  - evidence-3
- id: usedlog
  logs: '0xb5739957afd931fedfb25fb18e2eabe3c69801c5'
  topic: '0x7c405b9cef9e824a5cf31a09e7b8810d01d9db34ee384388f33b438608807e1a'
  from: 21786431
  to: 21786431
  min: 1
  says: the paymaster logged a TokenPaymasterOperation in that block, so a signed approval passed
  for:
  - evidence-3
- id: signernonce
  nonce: '0x00f1a00bdb526b144f50d5de0c047a4bdabbd39a'
  is: 0
  says: the signer account has never sent a transaction; it only signs
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0xb5739957afd931fedfb25fb18e2eabe3c69801c5"
  data: "0xf5cba98c000000000000000000000000abababababababababababababababababababab"
  from: "0x09fd4f6088f2025427ab1e89257a44747081ed59"
  is: "0x"
  says: the owner replaces the signer by a direct call (setVerifyingSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0xb5739957afd931fedfb25fb18e2eabe3c69801c5"
  data: "0xf5cba98c000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5739957, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultiTokenPaymaster (verified): validatePaymasterUserOp approves only when OpenZeppelin 4.9 ECDSA
    (ecrecover only, no ERC-1271) recovers the stored verifyingSigner, an account without code that never sent a
    transaction; the owner, a live account with a 7702 delegation and nonce 346, replaces it with setVerifyingSigner.
    Open path: no pause, 0.0565 ETH deposited at the EntryPoint. Re-rated from LOW to an INFORMATIONAL migration
    notice (PQ-17). whose is operator (fees collected in the paymaster, owner-only withdraw). Reader corrections
    after the pre-filing check: added a check of the signer''s nonce, and dropped the stake and zero-ETH claims,
    which no check read. Author and refuter agree.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecdsa/lib (line 478, OZ 4.9 ecrecover) and setter/owner/ownercode/ownernonce settle the signer check and owner rotation; deposit, signernonce and no pause in source show a dormant but open path."
  claims: "7946ba7c4971104ef25d81f938029841016684fbd9693c707a81775d2d479c7f"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "c72523dab33d9ba32e6d43a64464ce3449f2fc73c6ec9c18628eb45e852bde32"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "2715a9f662110bec01c7ea62d1451e59f55a349744054767e3455e585bf3f85f"
related: []
---

## What happens

This paymaster pays gas for user operations, charged in tokens, when its stored signer key approves each one with ECDSA. If that key's account moves to real code, sponsoring stops until the owner sets a new signer: the recovery runs before any code of the signer.

## Evidence

- [validatePaymasterUserOp](https://etherscan.io/address/0xb5739957afd931fedfb25fb18e2eabe3c69801c5#code) recovers the signature with ECDSA and fails the operation unless it is the stored signer.
- The [owner](https://etherscan.io/address/0x09fd4f6088f2025427ab1e89257a44747081ed59) can replace the signer with setVerifyingSigner.
- A [sponsored user operation](https://etherscan.io/tx/0x116e65cd98d388b7aeaf9e319c88dd62f0ecdfc4c4aea88f262141448c7ea5bc) charged its fee in USDT through this paymaster.

## Reviewer notes

### Mechanism

EntryPoint v0.6 (0x5ff1...2789, immutable entryPoint) calls validatePaymasterUserOp, which requires the EntryPoint as caller and runs _validatePaymasterUserOp (lines 428-521): it parses paymasterAndData, hashes the operation with getHash, applies toEthSignedMessageHash and compares OpenZeppelin 4.9 ECDSA.recover (plain ecrecover, no ERC-1271) with the stored verifyingSigner (line 478). On a mismatch it returns sigFailed, so the EntryPoint rejects the operation. setVerifyingSigner (lines 148-158, onlyOwner) replaces the key. At the block the signer 0x00f1...d39a has no code and nonce 0 (it only signs off chain); the owner 0x09fd...ed59 is an account with an EIP-7702 delegation and nonce 346, so it can still act. The path is open: the paymaster has 0.0565 ETH deposited at the EntryPoint, and the contract has no pause. Fees go to feeReceiver, which is the paymaster itself; it holds 11.2 USDT, which the owner can withdraw (withdrawERC20).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: line 478 uses ECDSA.recover only (OpenZeppelin 4.9, ecrecover at ECDSA.sol line 139).
- Ruled out: a fixed gas amount for the recovery: the library calls ecrecover with all gas, so nothing breaks with nobody migrating.
- Ruled out: an unset or contract key: verifyingSigner is 0x00f1...d39a, an account without code.
- Ruled out: an owner nobody can use: the owner is an EIP-7702-delegated account with nonce 346, not a zero or dead address.
- Ruled out: a closed path: the paymaster holds a deposit at the EntryPoint and has no pause; it was last seen sponsoring in the dossier's table in 2025, and no calls in the last 90 days are recorded, so it is dormant but open.
- Covered: the owner 0x09fd…ed59 replaces the signer by setVerifyingSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.
