---
id: teambrellawallet-da3c13ea-fixed-gas-recovery
format: 2
title: TeambrellaWallet's fixed 3,000-gas recovery stops signed payouts after EIP-8151
status: candidate
severity: CRITICAL
justification: The 3,000 gas given to the signature check is a constant in the code, and the wallet has no proxy
  or upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  name: TeambrellaWallet
  code: verified
  code_url: https://etherscan.io/address/0xda3c13eaa3d19d27e25553a1fc67b751398b2840#code
  copies: 400
  family: 1b2c32515b31c3ed06bd9188714e765e
  upgradeable: 'no'
value:
  usd: 558
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Pay out with transfer before EIP-8151; afterwards only a disband (three cosigners approve, the owner calls
  disbandTo) moves the ETH.
evidence_level: source
checks:
- id: gasbytes
  bytecode: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  has: 60006001610bb8f1
  says: the runtime code calls address 1 with a literal 3,000 (0x0bb8) gas
  for:
  - evidence-1
  - justification
  - what
- id: s-transfer
  selector: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  fn: transfer(uint256,address[],uint256[],uint256[3],bytes,bytes,bytes)
  says: the wallet has transfer, its cosigner-signed payout
  for:
  - notes
- id: s-change
  selector: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  fn: changeAllCosigners(uint256,address[],uint256[3],bytes,bytes,bytes)
  says: the wallet has changeAllCosigners, its cosigner-signed key change
  for:
  - notes
- id: s-approve
  selector: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  fn: approveDisband()
  says: approveDisband takes no argument, so it checks no signature
  for:
  - notes
- id: s-disband
  selector: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  fn: disbandTo(address)
  says: disbandTo takes only the destination, so it checks no signature
  for:
  - notes
- id: no-upgrade
  selector: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
  - what
- id: no-proxy
  storage: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - what
- id: owner
  storage: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  slot: '0x2'
  is: '0x000000000000000000000000d8aa9174a3a970ea5821e0d0257661202d34c9ce'
  says: the wallet's owner at the block
  for:
  - action
  - evidence-3
  - what
- id: ownercode
  code: '0xd8aa9174a3a970ea5821e0d0257661202d34c9ce'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - what
- id: ownernonce
  nonce: '0xd8aa9174a3a970ea5821e0d0257661202d34c9ce'
  is: 16
  says: the owner has sent 16 transactions
  for:
  - notes
- id: ncos
  storage: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000008'
  says: the wallet stores 8 cosigners
  for:
  - action
  - what
- id: nappr
  storage: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  slot: '0x4'
  is: 0
  says: no cosigner has approved a disband yet
  for:
  - what
- id: cos0
  code: '0x70189fa8ef8c12c662e69fd5ffc498c22526a4af'
  is: empty
  says: the first stored cosigner is an account with no code
  for:
  - notes
- id: appr-ok
  call: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  data: '0x3bf2b4cd'
  from: '0x70189fa8ef8c12c662e69fd5ffc498c22526a4af'
  is: 0x
  says: a cosigner's direct approveDisband call succeeds
  for:
  - evidence-3
  - what
- id: disband-needs
  call: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  fn: disbandTo(address)
  args:
  - '0xd8aa9174a3a970ea5821e0d0257661202d34c9ce'
  from: '0xd8aa9174a3a970ea5821e0d0257661202d34c9ce'
  reverts: true
  says: the owner's disbandTo reverts while fewer than three cosigners have approved
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  is: '309325420000000000'
  says: the wallet holds 0.309 ETH
  for:
  - what
- id: opnum
  storage: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000011'
  says: the wallet's operation counter at the block
  for:
  - notes
- id: gas
  source: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  file: TeambrellaWallet.sol
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  line: 44
  for:
  - evidence-1
  - justification
  - what
- id: ecv
  source: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  file: TeambrellaWallet.sol
  has: return ret == true && addr == signer;
  says: a failed recovery call counts as a wrong signature
  line: 83
  for:
  - evidence-1
  - what
- id: tr
  source: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  file: TeambrellaWallet.sol
  has: require (checkSignatures(hash, cosignersPos, sigCosigner0, sigCosigner1, sigCosigner2));
  says: transfer needs cosigner signatures
  line: 215
  for:
  - action
  - evidence-2
  - what
- id: tr2
  source: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  file: TeambrellaWallet.sol
  has: require(ecverify(hash, sigOwner, m_owner));
  says: transfer2 needs cosigner and owner signatures
  lines:
  - 232
  - 233
  for:
  - evidence-2
  - what
- id: chg
  source: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  file: TeambrellaWallet.sol
  has: require(checkSignatures(hash, cosignersPos, sigCosigner0, sigCosigner1, sigCosigner2));
  says: changeAllCosigners needs cosigner signatures
  lines:
  - 170
  - 170
  for:
  - evidence-2
  - what
- id: chg2
  source: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  file: TeambrellaWallet.sol
  has: require(ecverify(hash, sigOwner, m_owner));
  says: changeAllCosigners2 needs cosigner and owner signatures
  lines:
  - 186
  - 187
  for:
  - evidence-2
  - what
- id: thr
  source: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  file: TeambrellaWallet.sol
  has: signed = signed && ecverify(hash, sigCosigner2, m_cosigners[cosignersPos[2]]);
  says: with more than six cosigners, three must sign
  lines:
  - 99
  - 100
  for:
  - notes
- id: appr
  source: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  file: TeambrellaWallet.sol
  has: m_cosignersApprovedDisband.push(msg.sender);
  says: a cosigner approves a disband by calling it directly
  lines:
  - 252
  - 254
  for:
  - action
  - evidence-3
  - what
- id: disb
  source: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  file: TeambrellaWallet.sol
  has: to.transfer(this.balance);
  says: the owner sends the whole balance anywhere once enough cosigners approved
  lines:
  - 259
  - 271
  for:
  - action
  - evidence-3
  - what
- id: disbthr
  source: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  file: TeambrellaWallet.sol
  has: require(approved > 2);
  says: with more than six cosigners, three approvals are needed
  lines:
  - 263
  - 264
  for:
  - action
  - evidence-3
  - what
- id: s-tr2
  selector: '0xda3c13eaa3d19d27e25553a1fc67b751398b2840'
  fn: transfer2(uint256,address[],uint256[],bytes,bytes,bytes,bytes)
  says: the wallet also has transfer2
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
- who: r-da3c13ea, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: TeambrellaWallet: the four signed functions (payouts, cosigner changes) recover with a fixed
    3,000 gas and die under EIP-8151; no update path (assignOwner is dead with 8 cosigners); the 0.309 ETH still
    leaves by the signature-free disband. Re-rated MEDIUM to CRITICAL by the PQ-14 rule. Refuter agreed.'
related: []
---

## What happens

This Teambrella wallet pays out and changes cosigners only on cosigner signatures recovered with a fixed 3,000 gas. Under EIP-8151 every recovery fails, so those functions revert. Its 0.309 ETH can still leave: three of eight cosigners approve a disband by direct call, then the owner sends it.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xda3c13eaa3d19d27e25553a1fc67b751398b2840#code) calls the precompile with a fixed 3,000 gas; ecverify treats a failed call as a wrong signature.
- [transfer and changeAllCosigners](https://etherscan.io/address/0xda3c13eaa3d19d27e25553a1fc67b751398b2840#code) and their variants all require those signatures.
- [approveDisband and disbandTo](https://etherscan.io/address/0xda3c13eaa3d19d27e25553a1fc67b751398b2840#code) need no signature: three cosigners approve, then the owner sends the balance.

## Reviewer notes

### Mechanism

safer_ecrecover (lines 25-49) calls the precompile with call(3000, 1, ...) at line 44, the only call to address 1 in the runtime. ecverify (line 83) requires the call to succeed and the address to match the stored cosigner or owner. transfer (line 215), transfer2 (lines 232-233), changeAllCosigners (line 170) and changeAllCosigners2 (lines 186-187) all require those checks; with 8 cosigners stored (slot 3) three must sign (lines 99-100). Under EIP-8151 a recovery costs up to 6,100 gas, so each call fails and these four functions revert for every signature. The only other ETH exit is disbandTo (lines 259-271): the owner (slot 2, 0xd8aa...c9ce, no code, 16 transactions) sends the whole balance anywhere once more than two cosigners have called approveDisband (lines 245-257), which checks only that the caller is a stored cosigner. No approval is recorded at the block (slot 4 is 0), and disbandTo from the owner reverts now. assignOwner works only while no cosigners are set.

### Checks

- Header facts: this address alone, at block 26,438,999; 400 addresses run this code.
- Ruled out: an update path for the gas: the EIP-1967 slot is empty, the code has no upgradeTo, and the 3,000 is a literal.
- Ruled out: funds locked: approveDisband and disbandTo check callers, not signatures, so a live owner and three of the eight cosigners can still empty the wallet.
- Ruled out: an ERC-1271 path for cosigners with code: ecverify compares the recovered address only.

### Questions

- Whose is the 0.309 ETH: the team's pooled cover or one member's deposit? Which addresses sent ETH to 0xda3c13eaa3d19d27e25553a1fc67b751398b2840, and who is owner 0xd8aa9174a3a970ea5821e0d0257661202d34c9ce (Teambrella's service or the team member)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
