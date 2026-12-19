---
id: wrapperlocketh-50cb61af-rotate-signer-before-migrating
format: 2
title: 'Ethfinex ETH wrapper: add a signer before a signer''s account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the other signers keep signing and can add
  a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  name: WrapperLockEth
  project: ethfinex
  code: verified
  code_url: https://etherscan.io/address/0x50cb61afa3f023d17276dcfb35abf85c710d1cff#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7a3636a26594008e1275651527724ed09399b58b'
value:
  usd: 129741
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Before moving a signer's account to real code, add a replacement with addSigner from a current signer.
evidence_level: source
checks:
- id: ethfinex
  source: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  file: WrapperLockEth.sol
  line: 319
  has: Copyright Ethfinex Inc 2018
  says: the verified source is Ethfinex's
  for:
  - what
- id: ecdsa
  source: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  file: WrapperLockEth.sol
  lines:
  - 429
  - 434
  has: return isSigner[ecrecover(
  says: a signature counts only if ECDSA recovers an address marked as signer
  for:
  - evidence-1
  - justification
  - what
- id: lock-branch
  source: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  file: WrapperLockEth.sol
  lines:
  - 375
  - 378
  has: if (now > depositLock[msg.sender]) {
  says: after the depositor's lock ends, withdraw pays with no signature
  for:
  - evidence-1
  - what
- id: sig-branch
  source: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  file: WrapperLockEth.sol
  lines:
  - 380
  - 385
  has: require(isValidSignature(keccak256(msg.sender, address(this), signatureValidUntilBlock), v, r, s));
  says: before the lock ends, withdraw needs a signer's signature
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  file: WrapperLockEth.sol
  line: 385
  has: msg.sender.transfer(_value);
  says: withdraw pays the caller from the caller's own balance
  for:
  - evidence-3
  - whose
- id: deposit
  source: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  file: WrapperLockEth.sol
  line: 357
  has: balances[msg.sender] = balances[msg.sender].add(msg.value);
  says: a deposit is credited to the account that sends it
  for:
  - evidence-3
  - whose
- id: addsigner
  source: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  file: WrapperLockEth.sol
  lines:
  - 437
  - 440
  has: isSigner[_newSigner] = true;
  says: addSigner marks a new signer
  for:
  - action
  - evidence-2
  - justification
- id: addsigner-gate
  source: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  file: WrapperLockEth.sol
  line: 438
  has: require(isSigner[msg.sender]);
  says: any current signer may call addSigner
  for:
  - action
  - evidence-2
  - justification
- id: addsigner-61b9
  call: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  data: '0xeb12d61e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x61b9898c9b60a159fc91ae8026563cd226b7a0c1'
  is: 0x
  says: addSigner sent by signer 0x61b9...a0c1 succeeds at the block
  for:
  - action
  - justification
- id: addsigner-af8a
  call: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  data: '0xeb12d61e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xaf8ae6955d07776ab690e565ba6fbc79b8de3a5d'
  is: 0x
  says: addSigner sent by signer 0xaf8a...3a5d succeeds at the block
  for:
  - action
  - justification
- id: addsigner-14d0
  call: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  data: '0xeb12d61e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x14d06788090769f669427b6aea1c0240d2321f34'
  is: 0x
  says: addSigner sent by the deployer signer 0x14d0...1f34 succeeds at the block
  for:
  - action
- id: addsigner-owner
  call: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  data: '0xeb12d61e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x7a3636a26594008e1275651527724ed09399b58b'
  reverts: true
  says: the owner, not a signer, cannot add one
  for:
  - action
  - evidence-2
- id: owner
  call: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  fn: owner()(address)
  is: '0x7a3636a26594008e1275651527724ed09399b58b'
  says: the wrapper's owner
  for:
  - evidence-2
- id: owner-not-signer
  call: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  fn: isSigner(address)(bool)
  args:
  - '0x7a3636a26594008e1275651527724ed09399b58b'
  is: false
  says: the owner is not a signer
  for:
  - evidence-2
- id: signer-61b9
  call: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  fn: isSigner(address)(bool)
  args:
  - '0x61b9898c9b60a159fc91ae8026563cd226b7a0c1'
  is: true
  says: 0x61b9...a0c1 is a signer
  for:
  - evidence-2
  - justification
  - what
- id: code-61b9
  code: '0x61b9898c9b60a159fc91ae8026563cd226b7a0c1'
  is: empty
  says: that signer has no code
  for:
  - evidence-2
  - what
- id: nonce-61b9
  nonce: '0x61b9898c9b60a159fc91ae8026563cd226b7a0c1'
  is: 28954
  says: that signer has nonce 28954
  for:
  - notes
- id: signer-af8a
  call: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  fn: isSigner(address)(bool)
  args:
  - '0xaf8ae6955d07776ab690e565ba6fbc79b8de3a5d'
  is: true
  says: 0xaf8a...3a5d is a signer
  for:
  - evidence-2
  - justification
  - what
- id: code-af8a
  code: '0xaf8ae6955d07776ab690e565ba6fbc79b8de3a5d'
  is: empty
  says: that signer has no code
  for:
  - evidence-2
  - what
- id: nonce-af8a
  nonce: '0xaf8ae6955d07776ab690e565ba6fbc79b8de3a5d'
  is: 336601
  says: that signer has nonce 336601
  for:
  - notes
- id: signer-14d0
  call: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  fn: isSigner(address)(bool)
  args:
  - '0x14d06788090769f669427b6aea1c0240d2321f34'
  is: true
  says: the deployer 0x14d0...1f34 is a signer
  for:
  - justification
  - what
- id: code-14d0
  code: '0x14d06788090769f669427b6aea1c0240d2321f34'
  is: delegation
  says: that signer holds an EIP-7702 delegation, which still recovers
  for:
  - what
- id: signer-c1fc
  call: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  fn: isSigner(address)(bool)
  args:
  - '0xc1fcefe4acbe1f84bab3d3f8892b08d2ceed5b1b'
  is: true
  says: 0xc1fc...5b1b is a signer
  for:
  - justification
  - what
- id: code-c1fc
  code: '0xc1fcefe4acbe1f84bab3d3f8892b08d2ceed5b1b'
  is: empty
  says: that signer has no code
  for:
  - what
- id: zero-not-signer
  call: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  fn: isSigner(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: a recovery that gives no address does not count as a signer
  for:
  - what
- id: withdraw-expired
  call: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  fn: withdraw(uint256,uint8,bytes32,bytes32,uint256)(bool)
  args:
  - '1000000000000'
  - '0'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  from: '0x61b9898c9b60a159fc91ae8026563cd226b7a0c1'
  is: true
  says: a holder whose lock has ended withdraws with no signature
  for:
  - evidence-1
  - what
- id: lock-expired
  call: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  fn: depositLock(address)(uint256)
  args:
  - '0x61b9898c9b60a159fc91ae8026563cd226b7a0c1'
  is: '1577971417'
  says: that holder's lock ended in January 2020
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  is: '71896052681018702234'
  says: the wrapper holds 71.90 ETH
  for:
  - evidence-3
  - whose
- id: supply
  call: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  fn: totalSupply()(uint256)
  is: '71896052681018702234'
  says: depositors' balances total the ETH held
  for:
  - evidence-3
  - whose
- id: bal-61b9
  call: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  fn: balanceOf(address)(uint256)
  args:
  - '0x61b9898c9b60a159fc91ae8026563cd226b7a0c1'
  is: '170185274600347'
  says: that signer's own balance is negligible
  for:
  - whose
- id: bal-14d0
  call: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  fn: balanceOf(address)(uint256)
  args:
  - '0x14d06788090769f669427b6aea1c0240d2321f34'
  is: '11708100000002'
  says: the deployer signer's own balance is negligible
  for:
  - whose
- id: last-withdraw
  tx: '0x66d3b8f7aee99e8809751d5d9fe2a317acba9432da596504c733f31abb80281f'
  to: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  ok: true
  says: a withdraw with an empty signature succeeded at block 26,091,682
  for:
  - what
- id: last-signed-tx
  tx: '0xb1459dd1783892dd1ed569cf3482ded16e4a9c9adbb8389447a9bdbf9768f00d'
  to: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  ok: true
  says: a withdraw carrying a signature succeeded at block 10,333,956 (2020-06-25)
  for:
  - what
- id: last-signed-hash
  call: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  fn: keccak(address,address,uint256)(bytes32)
  args:
  - '0x686f6f69c4cfa632cfe7a80c4f734759033beee1'
  - '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  - '20000000'
  is: '0x8d21fad3da6143ac22204639e4f17aae2736fd2a57eae5da6980464640bb270b'
  says: the message that withdrawal's sender, wrapper and validity block hash to
  for:
  - what
- id: last-signed-recover
  call: '0x0000000000000000000000000000000000000001'
  data: '0x8d105bf7e58e2d011dd70f65dce2a053b7f62ce092d1bb569b512afa2722f074000000000000000000000000000000000000000000000000000000000000001b66dde118db843022c637f088d9cabd50315bb29dbcadc13333b03fff5a17d38121617bd451795ecaa0ee0f4ac975529807d9999ca320e77f29efcd18e0048068'
  is: '0x000000000000000000000000c1fcefe4acbe1f84bab3d3f8892b08d2ceed5b1b'
  says: that withdrawal's signature over the prefixed hash recovers signer 0xc1fc...5b1b
  for:
  - what
- id: last-signed-valid
  call: '0x50cb61afa3f023d17276dcfb35abf85c710d1cff'
  fn: isValidSignature(bytes32,uint8,bytes32,bytes32)(bool)
  args:
  - '0x8d21fad3da6143ac22204639e4f17aae2736fd2a57eae5da6980464640bb270b'
  - '27'
  - '0x66dde118db843022c637f088d9cabd50315bb29dbcadc13333b03fff5a17d381'
  - '0x21617bd451795ecaa0ee0f4ac975529807d9999ca320e77f29efcd18e0048068'
  is: true
  says: the wrapper accepts that signature as a signer's
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-50cb61af-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''The last signed exit was at block 10,333,956'' is not literally supported: withdraw
    emits no event, the study''s recovery table stops at block 24,700,000, and after that only the three latest
    calls were traced (one of the 4 calls in 90 days was not). Replace with: ''The last signed exit found was at
    block 10,333,956 (June 2020); the study''s recovery table shows none after it up to block 24,700,000, and the
    three latest calls carry none.'' (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WrapperLockEth (Ethfinex): before a deposit''s lock ends, withdraw pays only on a stored signer''s
    ECDSA signature (isSigner[ecrecover], no ERC-1271); after it, no signature. Four signers (three without code,
    one delegated); any signer can addSigner; the owner 0x7a36...b58b is not a signer and moves only ERC-20s. A
    migrated signer''s exits need another signer''s signature. Dormant: the last signed exit found was at 10,333,956
    (study table none after to 24,700,000; latest withdraws unsigned). 71.90 ETH of depositors. Re-rated LOW ->
    INFORMATIONAL PQ-17, liveness. Refuter objected twice (what-2; then ''last'' unsupported); the author fixed
    what-2 and added the dormancy, the reader reworded what-3 to ''last found'' and resubmitted ACCEPTED.'
related: []
---

## What happens

Ethfinex's ETH wrapper pays a deposit early only on a stored signer's ECDSA signature; after the lock, none is needed. A signer with real code is refused; exits it signed need another signer. Delegations keep working. The last signed exit found was at block 10,333,956 (June 2020).

## Evidence

- [withdraw](https://etherscan.io/address/0x50cb61afa3f023d17276dcfb35abf85c710d1cff#code) needs a stored signer's ECDSA signature only while the depositor's lock runs; after it, it pays with none.
- [addSigner](https://etherscan.io/address/0x50cb61afa3f023d17276dcfb35abf85c710d1cff#code) lets any signer add a key; signers 0x61b9898c…a0c1 and 0xaf8ae695…3a5d have no code, and the owner is not a signer.
- The [wrapper](https://etherscan.io/address/0x50cb61afa3f023d17276dcfb35abf85c710d1cff) holds 71.90 ETH, its depositors' total balance; withdraw pays only the caller, from its own balance.

## Reviewer notes

### Mechanism

withdraw (lines 363-388) pays msg.sender from its own balance. If now is past depositLock[msg.sender] (line 375) it pays with no signature (line 378). Otherwise it needs block.number < signatureValidUntilBlock and isValidSignature over keccak256(sender, wrapper, validUntil) (lines 380-381), which returns isSigner[ecrecover(prefixed hash, v, r, s)] (lines 429-434): ECDSA only, no ERC-1271. Under EIP-8151 a signer with real code recovers to zero, and isSigner[0] is false at the block, so its early releases revert while the other signers' still count; an EIP-7702 delegation still recovers. Every lock ends: deposit sets it to now plus at least one hour (lines 355-359), a trade credit to at least one hour (line 405). isSigner has no removal; addSigner (lines 437-440) lets any current signer mark a new key. The constructor made the deployer a signer (line 346). addSigner succeeds at the block from three of the four signers. The owner 0x7a3636a26594008e1275651527724ed09399b58b is not a signer: its addSigner reverts, and withdrawDifferentToken (lines 390-395) moves only ERC-20 balances, never the ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature only reads isSigner of the ecrecover result (lines 429-434).
- Ruled out: a lock that EIP-8151 makes permanent: every deposit's lock ends and withdraw then pays with no signature; a call from a holder whose lock ended in 2020 returns true at the block.
- Ruled out: an owner path: the owner is not a signer, cannot add one, and withdrawDifferentToken moves ERC-20 balances only; the ETH leaves only through withdraw.
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards all gas; no fixed gas amount.
- Ruled out: funds-locked: the 2,300-gas transfer in withdraw (lines 378, 385) pays the depositor, not the signer who would migrate.
- Ruled out: dormancy: the study's table has 2,562 recoveries here from block 8,174,519 to 10,333,956 and none after, up to block 24,700,000; the latest traced calls (withdraws at 26,049,633 and 26,091,682) carry an empty signature. Live signers could sign again, so the notice stays.
- Ruled out: the older card rated LOW; a key holder that must move its own account to code first is a migration notice, INFORMATIONAL, as on the filed card wrapperlocketh-aa7427d8. No copies are in the dossier.
- Ruled out: a lockout when one signer migrates: four signers exist (0x61b9...a0c1, 0xaf8a...3a5d and 0xc1fc...5b1b without code, 0x14d0...1f34 with a delegation); if one takes real code, only its signatures are refused and the others still count with no new key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
