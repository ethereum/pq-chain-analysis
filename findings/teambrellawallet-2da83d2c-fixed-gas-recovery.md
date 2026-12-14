---
id: teambrellawallet-2da83d2c-fixed-gas-recovery
format: 2
title: TeambrellaWallet's fixed 3,000-gas recovery stops signed payouts after EIP-8151
status: confirmed
severity: CRITICAL
justification: The 3,000 gas given to the signature check is a constant in the code, and the wallet has no proxy
  or upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  name: TeambrellaWallet
  code: verified
  code_url: https://etherscan.io/address/0x2da83d2cd165a654efd6fc980a03347d8090b18d#code
  copies: 182
  family: 283a98576d905e97411165cc1068d256
  upgradeable: 'no'
value:
  usd: 1053
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Pay out before EIP-8151; afterwards disband (three cosigners approve, owner calls disbandTo) or have the
  rescuer's owner enable rescue.
evidence_level: source
checks:
- id: gasbytes
  bytecode: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  has: 60006001610bb8f1
  says: the runtime code calls address 1 with a literal 3,000 (0x0bb8) gas
  for:
  - evidence-1
  - justification
  - what
- id: gas
  source: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  file: TeambrellaWallet.sol
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  line: 50
  for:
  - evidence-1
  - justification
  - what
- id: ecv
  source: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  file: TeambrellaWallet.sol
  has: return ret == true && addr == signer;
  says: a failed recovery call counts as a wrong signature
  line: 89
  for:
  - evidence-1
  - what
- id: thr
  source: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  file: TeambrellaWallet.sol
  has: signed = signed && ecverify(hash, sigCosigner2, m_cosigners[cosignersPos[2]]);
  says: with more than six cosigners, three must sign
  lines:
  - 105
  - 106
  for:
  - notes
- id: tr
  source: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  file: TeambrellaWallet.sol
  has: require (checkSignatures(hash, cosignersPos, sigCosigner0, sigCosigner1, sigCosigner2));
  says: transfer needs cosigner signatures
  line: 222
  for:
  - action
  - evidence-2
  - what
- id: tr2
  source: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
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
  source: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  file: TeambrellaWallet.sol
  has: require(checkSignatures(hash, cosignersPos, sigCosigner0, sigCosigner1, sigCosigner2));
  says: changeAllCosigners needs cosigner signatures
  line: 177
  for:
  - evidence-2
  - what
- id: chg2
  source: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  file: TeambrellaWallet.sol
  has: require(ecverify(hash, sigOwner, m_owner));
  says: changeAllCosigners2 needs cosigner and owner signatures
  lines:
  - 193
  - 194
  for:
  - evidence-2
  - what
- id: appr
  source: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  file: TeambrellaWallet.sol
  has: m_cosignersApprovedDisband.push(msg.sender);
  says: a cosigner approves a disband by calling it directly, with no signature
  lines:
  - 252
  - 264
  for:
  - action
  - evidence-3
  - what
- id: disb
  source: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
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
  source: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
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
  source: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  file: TeambrellaWallet.sol
  has: require(rescuer.canRescue(msg.sender));
  says: rescue lets the owner move the balance only if the rescuer contract approves it
  lines:
  - 281
  - 289
  for:
  - action
  - what
- id: no-upgrade
  selector: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
  - what
- id: no-proxy
  storage: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - what
- id: opnum
  storage: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000006'
  says: 'the operation counter is 6: five signed operations have run'
  for:
  - what
- id: owner
  storage: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  slot: '0x2'
  is: '0x000000000000000000000000b973ec3ba1158e814562bf9a57438433d2138bd1'
  says: the wallet's owner at the block
  for:
  - action
  - evidence-3
  - what
- id: ownercode
  code: '0xb973ec3ba1158e814562bf9a57438433d2138bd1'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - what
- id: ownernonce
  nonce: '0xb973ec3ba1158e814562bf9a57438433d2138bd1'
  is: 6
  says: the owner has sent 6 transactions
  for:
  - notes
- id: ncos
  storage: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000008'
  says: the wallet stores 8 cosigners
  for:
  - action
  - what
- id: nappr
  storage: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  slot: '0x4'
  is: 0
  says: no cosigner has approved a disband yet
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  is: '583757376000000000'
  says: the wallet holds 0.584 ETH
  for:
  - what
- id: appr-ok
  call: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  data: '0x3bf2b4cd'
  from: '0x2ffb32c50a4ac922c3deb26ba54ea8e393ca9666'
  is: 0x
  says: a cosigner's direct approveDisband call succeeds
  for:
  - action
  - evidence-3
  - what
- id: disband-needs
  call: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  fn: disbandTo(address)
  args:
  - '0xb973ec3ba1158e814562bf9a57438433d2138bd1'
  from: '0xb973ec3ba1158e814562bf9a57438433d2138bd1'
  reverts: true
  says: the owner's disbandTo reverts while too few cosigners have approved
  for:
  - what
- id: rescuer
  storage: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  slot: '0x5'
  is: '0x000000000000000000000000127c4605cfe96c4649a58ff6db7b216440c9efa2'
  says: the rescuer contract at the block
  for:
  - action
  - what
- id: canresc
  call: '0x127c4605cfe96c4649a58ff6db7b216440c9efa2'
  fn: canRescue(address)(bool)
  args:
  - '0xb973ec3ba1158e814562bf9a57438433d2138bd1'
  is: 'false'
  says: the rescuer does not allow rescue for the owner at the block
  for:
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
- id: resc-set-ok
  call: '0x127c4605cfe96c4649a58ff6db7b216440c9efa2'
  data: '0xa5a45785000000000000000000000000b973ec3ba1158e814562bf9a57438433d2138bd10000000000000000000000000000000000000000000000000000000000000001'
  from: '0x004900bb0666aa7d4e6eb4679e30189bc1d2c8f8'
  is: 0x
  says: the rescuer owner can enable rescue for this wallet's owner
  for:
  - action
  - what
- id: resc-set-others-revert
  call: '0x127c4605cfe96c4649a58ff6db7b216440c9efa2'
  data: '0xa5a45785000000000000000000000000b973ec3ba1158e814562bf9a57438433d2138bd10000000000000000000000000000000000000000000000000000000000000001'
  from: '0xb973ec3ba1158e814562bf9a57438433d2138bd1'
  reverts: true
  says: the wallet owner cannot enable it itself
  for:
  - action
- id: cos0
  call: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  fn: m_cosigners(uint256)(address)
  args:
  - '0'
  is: '0x2ffb32c50a4ac922c3deb26ba54ea8e393ca9666'
  says: cosigner 0
  for:
  - what
- id: cos0-eoa
  code: '0x2ffb32c50a4ac922c3deb26ba54ea8e393ca9666'
  is: empty
  says: cosigner 0 is an account with no code
  for:
  - what
- id: cos1
  call: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  fn: m_cosigners(uint256)(address)
  args:
  - '1'
  is: '0xcbaa20a12ebbd8833a225e9fa423ea5c36a5896d'
  says: cosigner 1
  for:
  - what
- id: cos1-eoa
  code: '0xcbaa20a12ebbd8833a225e9fa423ea5c36a5896d'
  is: empty
  says: cosigner 1 is an account with no code
  for:
  - what
- id: cos2
  call: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  fn: m_cosigners(uint256)(address)
  args:
  - '2'
  is: '0x5b3302c51d4336b8d565c12b78cba691a6c86497'
  says: cosigner 2
  for:
  - what
- id: cos2-eoa
  code: '0x5b3302c51d4336b8d565c12b78cba691a6c86497'
  is: empty
  says: cosigner 2 is an account with no code
  for:
  - what
- id: cos3
  call: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  fn: m_cosigners(uint256)(address)
  args:
  - '3'
  is: '0x097f6d51229f21afe204a672aee369c87ff70788'
  says: cosigner 3
  for:
  - what
- id: cos3-eoa
  code: '0x097f6d51229f21afe204a672aee369c87ff70788'
  is: empty
  says: cosigner 3 is an account with no code
  for:
  - what
- id: cos4
  call: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  fn: m_cosigners(uint256)(address)
  args:
  - '4'
  is: '0x8a011c1a9b38b3927a3663df98334f12f759014f'
  says: cosigner 4
  for:
  - what
- id: cos4-eoa
  code: '0x8a011c1a9b38b3927a3663df98334f12f759014f'
  is: empty
  says: cosigner 4 is an account with no code
  for:
  - what
- id: cos5
  call: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  fn: m_cosigners(uint256)(address)
  args:
  - '5'
  is: '0x48c306aaf20e65c3125d89d2cebf1faa1227bd8b'
  says: cosigner 5
  for:
  - what
- id: cos5-eoa
  code: '0x48c306aaf20e65c3125d89d2cebf1faa1227bd8b'
  is: empty
  says: cosigner 5 is an account with no code
  for:
  - what
- id: cos6
  call: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  fn: m_cosigners(uint256)(address)
  args:
  - '6'
  is: '0x4b744d0f44eb34c461cb804d3156e02ee28f577c'
  says: cosigner 6
  for:
  - what
- id: cos6-eoa
  code: '0x4b744d0f44eb34c461cb804d3156e02ee28f577c'
  is: empty
  says: cosigner 6 is an account with no code
  for:
  - what
- id: cos7
  call: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  fn: m_cosigners(uint256)(address)
  args:
  - '7'
  is: '0x3546d06d55c13ea56545838b8703f34aadf1787d'
  says: cosigner 7
  for:
  - what
- id: cos7-eoa
  code: '0x3546d06d55c13ea56545838b8703f34aadf1787d'
  is: empty
  says: cosigner 7 is an account with no code
  for:
  - what
- id: lasttx
  tx: '0x1c1ee115f6784a9ed55a90b34a41ea9ac06dbbbcddd3c906fb6d98b811cd36d3'
  to: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  ok: true
  says: the owner's transfer (selector 0x91f34dbd) with opNum 5 succeeded at block 6,930,890 (2018-12-22)
  for:
  - what
- id: s-transfer
  selector: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  fn: transfer(uint256,address[],uint256[],uint256[3],bytes,bytes,bytes)
  says: 0x91f34dbd is transfer, the cosigner-signed payout
  for:
  - what
- id: no-pause
  selector: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - action
  - justification
- id: assign
  source: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  file: TeambrellaWallet.sol
  lines:
  - 158
  - 165
  has: m_owner = newOwner;
  says: assignOwner only sets the owner and cosigners, and only while no cosigner is stored
  for:
  - action
  - justification
- id: dep-owner
  tx: '0x612a4a250e4077a1e088819d6d4aae8bfaa7a9a0035ca6992a2ff9f52f8beef5'
  to: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  ok: true
  says: a plain ETH transfer to the wallet on 2018-11-09, the first of its two deposits
  for:
  - whose
- id: dep-other
  tx: '0xc02832c8af0f55493fc966628a0759a6b1ad16535f78a6f16952f5dc3489e4d4'
  to: '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  ok: true
  says: a plain ETH transfer to the wallet on 2018-11-11, the second of its two deposits
  for:
  - whose
- id: dfly
  call: '0x70a6d0d1561ba98711e935a76b1c167c612978a2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2da83d2cd165a654efd6fc980a03347d8090b18d'
  is: '97515790'
  says: the wallet holds 0.09751579 DFLY (9 decimals)
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: call(3000, 1, ...) at TeambrellaWallet.sol:50 is below even the 3,200-gas warm cost; transfer/changeAllCosigners (177,193,222,239) need it; path live (opNum 6, 8 EOA cosigners)"
  claims: "5798b5a134e296d22343dda6e6e48d8ae4aeb0de1c970213c9a8a471c371d1b8"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: call(3000, 1, ...) at line 50 is a literal below the 3,200-gas warm cost; every signed payout and cosigner change passes through it, and no upgrade, owner change or pause reaches the constant."
  claims: "26d1b8666886f0ca4c0581f67c42c00285d1f160fd6d128137b7206bc1a1f226"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: call(3000, 1, ...) at line 50 is a literal below the 3,200-gas warm cost; every signed payout and cosigner change passes through it, and no upgrade, owner change or pause reaches the constant."
  claims: "c3de2ad216efcf23978d07fc530125309f884b953595a287878ce93f11e6e5bf"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: call(3000, 1, ...) at TeambrellaWallet.sol:50 gates transfer and changeAllCosigners; disband and rescue move only ETH, and no function moves DFLY"
  claims: "5b550029854520799cf23776f78b6c875fdad22f57dd624710e62219b32290f8"
- who: "skylenet:T-01a26539-eecd-71bf-a9a1-6366c9a4b260, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A fixed 3,000-gas recovery that reverts on failure, no proxy or upgrade; disband and rescue need no signature and DFLY reads 0.09751579 at 9 decimals."
  claims: "7d406b71d35b391fc389ff4a9bfa04d749060422280cf6ac59364e0fa9bc9a86"
related: []
---

## What happens

Payouts and cosigner changes need cosigner signatures recovered with a fixed 3,000 gas, so under EIP-8151 they revert. Its 0.584 ETH can still leave by a disband (three cosigners approve, the owner sends) or by rescue, once the rescuer's owner enables it; its 0.0975 DFLY cannot leave at all.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x2da83d2cd165a654efd6fc980a03347d8090b18d#code) calls the precompile with a fixed 3,000 gas; ecverify treats a failed call as a wrong signature.
- [transfer and changeAllCosigners](https://etherscan.io/address/0x2da83d2cd165a654efd6fc980a03347d8090b18d#code) and their variants all require those signatures.
- [approveDisband and disbandTo](https://etherscan.io/address/0x2da83d2cd165a654efd6fc980a03347d8090b18d#code) need no signature: three cosigners approve, then the owner sends the balance.

## Reviewer notes

### Mechanism

safer_ecrecover (lines 31-55) calls the precompile with call(3000, 1, ...) at line 50; ecverify (line 89) requires the call to succeed and the address to match the stored cosigner or owner. transfer (222), transfer2 (239-240), changeAllCosigners (177) and changeAllCosigners2 (193-194) all require these checks; with 8 cosigners stored, three must sign (105-106). Under EIP-8151 a recovery costs up to 6,100 gas, so every call fails and these functions revert for any signature. State at the block: owner 0xb973...8bd1 (no code, 6 transactions), eight cosigners all without code, operation counter 6, no pause or window in the code, so the signed path is live. Exits without a signature: disbandTo (266-279) lets the owner send the whole balance once more than two cosigners have called approveDisband (252-264), which checks only the caller; none has approved yet (slot 4 is 0). rescue (281-289) lets the owner send the balance once the rescuer (slot 5, 0x127c...efa2) approves; it answers false for the owner now, but its owner-only setter 0xa5a45785 is open to its owner 0x0049...c8f8, a live account with no code (73 transactions). The wallet holds 0.584 ETH. The last signed operation is transfer (0x91f34dbd, opNum 5) at block 6,930,890; it set the counter to 6, so none ran after it.

### Checks

- Header facts: this address alone, at block 26,438,999; 182 addresses run this code.
- Ruled out: an update path for the gas: the EIP-1967 slot is empty, the code has no upgradeTo and no pause, and the 3,000 is a literal in the runtime; assignOwner (158-165) only sets the owner and cosigners, and changeAllCosigners only replaces cosigners, so neither reaches the constant.
- Ruled out: funds locked: approveDisband and disbandTo check callers, not signatures, and all nine accounts have no code.
- Ruled out: rescue as a fix: it only moves the ETH out; the signed functions stay dead.
- Ruled out: a different code: same runtime (code hash 0x2d7ef7cc...) as the card on 0x4fe25c67; its own state is read here.
- Whose: the ETH came in two plain transfers, 0.4026 ETH from the owner 0xb973… on 2018-11-09 and 0.2111 ETH from 0xAeDe87F2… on 2018-11-11. Part is the owner's, part another account's, so `whose` is mixed.
- DFLY: it also holds 0.09751579 DFLY (0x70a6d0d1…78a2), unpriced. No function moves ERC-20 tokens (realtransfer, disbandTo and rescue send ETH), so it has no way out.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: confirmed by a reader of another model family (DeepSeek); the fixed 3,000 gas holds, and the two ETH sources settle `whose` as mixed.
- 2026-12-11: corrected after lane reader-66's finding (#1764): it also holds 0.09751579 DFLY, which no function moves.
- 2026-12-11: rule #1764 (lead, #1471): its one token already has a balanceOf check; no claim changed; checked again and confirmed by another model family (DeepSeek).
