---
id: teambrellawallet-4fe25c67-fixed-gas-recovery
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
  address: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  name: TeambrellaWallet
  code: verified
  code_url: https://etherscan.io/address/0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2#code
  copies: 182
  family: 283a98576d905e97411165cc1068d256
  upgradeable: 'no'
value:
  usd: 2777
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Pay out before EIP-8151; afterwards disband (three cosigners approve, owner calls disbandTo) or have the
  rescuer's owner enable rescue.
evidence_level: source
checks:
- id: gasbytes
  bytecode: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  has: 60006001610bb8f1
  says: the runtime code calls address 1 with a literal 3,000 (0x0bb8) gas
  for:
  - evidence-1
  - justification
  - what
- id: s-transfer
  selector: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  fn: transfer(uint256,address[],uint256[],uint256[3],bytes,bytes,bytes)
  says: the wallet has transfer, its cosigner-signed payout
  for:
  - notes
- id: s-change
  selector: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  fn: changeAllCosigners(uint256,address[],uint256[3],bytes,bytes,bytes)
  says: the wallet has changeAllCosigners, its cosigner-signed key change
  for:
  - notes
- id: s-approve
  selector: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  fn: approveDisband()
  says: approveDisband takes no argument, so it checks no signature
  for:
  - notes
- id: s-disband
  selector: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  fn: disbandTo(address)
  says: disbandTo takes only the destination, so it checks no signature
  for:
  - notes
- id: no-upgrade
  selector: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
  - what
- id: no-proxy
  storage: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - what
- id: owner
  storage: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  slot: '0x2'
  is: '0x0000000000000000000000004d8b06a2271b5ec9a4ad04c475ed7114a6ffcb33'
  says: the wallet's owner at the block
  for:
  - action
  - evidence-3
  - what
- id: ownercode
  code: '0x4d8b06a2271b5ec9a4ad04c475ed7114a6ffcb33'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - what
- id: ncos
  storage: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000008'
  says: the wallet stores 8 cosigners
  for:
  - action
  - what
- id: nappr
  storage: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  slot: '0x4'
  is: 0
  says: no cosigner has approved a disband yet
  for:
  - what
- id: cos0
  code: '0x33809a76e8a7d7debb7d3c2a8f9ac55b394e076a'
  is: empty
  says: the first stored cosigner is an account with no code
  for:
  - notes
- id: appr-ok
  call: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  data: '0x3bf2b4cd'
  from: '0x33809a76e8a7d7debb7d3c2a8f9ac55b394e076a'
  is: 0x
  says: a cosigner's direct approveDisband call succeeds
  for:
  - action
  - evidence-3
  - what
- id: disband-needs
  call: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  fn: disbandTo(address)
  args:
  - '0x4d8b06a2271b5ec9a4ad04c475ed7114a6ffcb33'
  from: '0x4d8b06a2271b5ec9a4ad04c475ed7114a6ffcb33'
  reverts: true
  says: the owner's disbandTo reverts while too few cosigners have approved
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  is: '1538741330000000000'
  says: the wallet holds 1.539 ETH
  for:
  - what
- id: opnum
  storage: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000000000000000000f'
  says: the wallet's operation counter at the block
  for:
  - notes
- id: ownernonce
  nonce: '0x4d8b06a2271b5ec9a4ad04c475ed7114a6ffcb33'
  is: 13
  says: the owner has sent 13 transactions
  for:
  - notes
- id: s-tr2
  selector: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  fn: transfer2(uint256,address[],uint256[],bytes,bytes,bytes,bytes)
  says: the wallet also has transfer2
  for:
  - notes
- id: gas
  source: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  file: TeambrellaWallet.sol
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  line: 50
  for:
  - evidence-1
  - justification
  - what
- id: ecv
  source: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  file: TeambrellaWallet.sol
  has: return ret == true && addr == signer;
  says: a failed recovery call counts as a wrong signature
  line: 89
  for:
  - evidence-1
  - what
- id: tr
  source: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  file: TeambrellaWallet.sol
  has: require (checkSignatures(hash, cosignersPos, sigCosigner0, sigCosigner1, sigCosigner2));
  says: transfer needs cosigner signatures
  line: 222
  for:
  - action
  - evidence-2
  - what
- id: tr2
  source: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  file: TeambrellaWallet.sol
  has: require(ecverify(hash, sigOwner, m_owner));
  says: transfer2 needs cosigner and owner signatures
  lines:
  - 239
  - 240
  for:
  - evidence-2
  - what
- id: chg
  source: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  file: TeambrellaWallet.sol
  has: require(checkSignatures(hash, cosignersPos, sigCosigner0, sigCosigner1, sigCosigner2));
  says: changeAllCosigners needs cosigner signatures
  line: 177
  for:
  - evidence-2
  - what
- id: chg2
  source: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  file: TeambrellaWallet.sol
  has: require(ecverify(hash, sigOwner, m_owner));
  says: changeAllCosigners2 needs cosigner and owner signatures
  lines:
  - 193
  - 194
  for:
  - evidence-2
  - what
- id: thr
  source: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  file: TeambrellaWallet.sol
  has: signed = signed && ecverify(hash, sigCosigner2, m_cosigners[cosignersPos[2]]);
  says: with more than six cosigners, three must sign
  lines:
  - 105
  - 106
  for:
  - notes
- id: appr
  source: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  file: TeambrellaWallet.sol
  has: m_cosignersApprovedDisband.push(msg.sender);
  says: a cosigner approves a disband by calling it directly
  lines:
  - 252
  - 264
  for:
  - action
  - evidence-3
  - what
- id: disb
  source: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  file: TeambrellaWallet.sol
  has: to.transfer(address(this).balance);
  says: the owner sends the whole balance anywhere once enough cosigners approved
  lines:
  - 266
  - 279
  for:
  - action
  - evidence-3
  - what
- id: disbthr
  source: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  file: TeambrellaWallet.sol
  has: require(approved > 2);
  says: with more than six cosigners, three approvals are needed
  lines:
  - 270
  - 271
  for:
  - action
  - evidence-3
  - what
- id: resc
  source: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  file: TeambrellaWallet.sol
  has: require(rescuer.canRescue(msg.sender));
  says: rescue lets the owner move the balance only if the rescuer contract approves it
  lines:
  - 281
  - 289
  for:
  - action
  - what
- id: rescuer
  storage: '0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2'
  slot: '0x5'
  is: '0x000000000000000000000000127c4605cfe96c4649a58ff6db7b216440c9efa2'
  says: the rescuer contract at the block
  for:
  - action
  - what
- id: resc-setter
  bytecode: '0x127c4605cfe96c4649a58ff6db7b216440c9efa2'
  has: 600054600160a060020a0316331461012d
  says: the rescuer's 0xa5a45785 setter checks caller == stored owner
  for:
  - action
  - what
- id: resc-owner
  storage: '0x127c4605cfe96c4649a58ff6db7b216440c9efa2'
  slot: '0x0'
  is: '0x000000000000000000000000004900bb0666aa7d4e6eb4679e30189bc1d2c8f8'
  says: rescuer owner
  for:
  - action
  - what
- id: resc-owner-eoa
  code: '0x004900bb0666aa7d4e6eb4679e30189bc1d2c8f8'
  is: empty
  says: rescuer owner has no code
  for:
  - action
  - what
- id: resc-owner-nonce
  nonce: '0x004900bb0666aa7d4e6eb4679e30189bc1d2c8f8'
  is: 73
  says: rescuer owner has sent 73 transactions
  for:
  - action
  - what
- id: resc-set-ok
  call: '0x127c4605cfe96c4649a58ff6db7b216440c9efa2'
  data: '0xa5a457850000000000000000000000004d8b06a2271b5ec9a4ad04c475ed7114a6ffcb330000000000000000000000000000000000000000000000000000000000000001'
  from: '0x004900bb0666aa7d4e6eb4679e30189bc1d2c8f8'
  is: 0x
  says: the rescuer owner can enable rescue for the wallet owner
  for:
  - action
  - what
- id: resc-set-others-revert
  call: '0x127c4605cfe96c4649a58ff6db7b216440c9efa2'
  data: '0xa5a457850000000000000000000000004d8b06a2271b5ec9a4ad04c475ed7114a6ffcb330000000000000000000000000000000000000000000000000000000000000001'
  from: '0x4d8b06a2271b5ec9a4ad04c475ed7114a6ffcb33'
  reverts: true
  says: only the rescuer owner can
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-4fe25c67-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: TeambrellaWallet: the fixed 3,000-gas signature check has no update path, so signed payouts and
    cosigner changes stop under EIP-8151; the 1.539 ETH still leaves by a disband (three cosigners approve, the
    owner sends) or by rescue once the rescuer''s live owner enables it. Re-rated MEDIUM to CRITICAL by the PQ-14
    rule. The first refuter''s objection (the rescue exit) was applied by the author; a second round agreed.'
related: []
---

## What happens

Payouts and cosigner changes need cosigner signatures recovered with a fixed 3,000 gas. Under EIP-8151 every recovery fails, so those functions revert. Its 1.539 ETH can still leave by a disband (three cosigners approve, the owner sends) or by rescue, once the rescuer's owner enables it.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2#code) calls the precompile with a fixed 3,000 gas; ecverify treats a failed call as a wrong signature.
- [transfer and changeAllCosigners](https://etherscan.io/address/0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2#code) and their variants all require those signatures.
- [approveDisband and disbandTo](https://etherscan.io/address/0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2#code) need no signature: three cosigners approve, then the owner sends the balance.

## Reviewer notes

### Mechanism

safer_ecrecover (lines 31-55) calls the precompile with call(3000, 1, ...) at line 50, the only call to address 1 in the runtime. ecverify (line 89) requires the call to succeed and the address to match the stored cosigner or owner. transfer (line 222), transfer2 (lines 239-240), changeAllCosigners (line 177) and changeAllCosigners2 (lines 193-194) all require those checks; with 8 cosigners stored (slot 3) three must sign (lines 105-106). Under EIP-8151 a recovery costs up to 6,100 gas, so each call fails and these four functions revert for every signature. The ETH exits without a signature: disbandTo (lines 266-279) lets the owner (slot 2, 0x4d8b...cb33, no code, 13 transactions) send the whole balance anywhere once more than two cosigners have called approveDisband (lines 252-264), which checks only the caller; no approval is recorded yet (slot 4 is 0). rescue (lines 281-289) lets the owner alone send the whole balance once the rescuer contract (slot 5) approves it; it answers false for the owner at the block, but its owner-only setter 0xa5a45785 is open to its owner 0x0049...c8f8, a live account with no code (73 transactions), which can turn it on. The wallet holds 1.539 ETH and its counter is at 15.

### Checks

- Header facts: this address alone, at block 26,438,999; 182 addresses run this code.
- Ruled out: an update path for the gas: the EIP-1967 slot is empty, the code has no upgradeTo, and the 3,000 is a literal.
- Ruled out: funds locked: approveDisband and disbandTo check callers, not signatures, so the owner and three of the eight cosigners (all accounts with no code) can still empty the wallet.
- Ruled out: an ERC-1271 path for cosigners with code: ecverify compares the recovered address only.
- Ruled out: rescue as an update path for the gas: it only moves the balance out; the signed functions stay dead.

### Questions

- Whose is the 1.539 ETH: the team's pooled cover or one member's deposit? Which addresses sent ETH to 0x4fe25c676fe5e0324a5ec7f5446af9c0a633d7a2, and who is owner 0x4d8b06a2271b5ec9a4ad04c475ed7114a6ffcb33 (Teambrella's service or the team member)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
