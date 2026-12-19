---
id: beazt-d8f7f1d1-rotate-signer-before-migrating
format: 2
title: Beazt whitelist signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Both signed paths ask a stored key that the owner can replace; it fails only if that key's account
  takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8f7f1d14610b4d9ade59c778b08baf38c677abf'
  name: Beazt
  code: verified
  code_url: https://etherscan.io/address/0xd8f7f1d14610b4d9ade59c778b08baf38c677abf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x891b250b1d661fa408a7e6949647fa27adf21abe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the whitelist signer with setWhitelistSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xd8f7f1d14610b4d9ade59c778b08baf38c677abf'
  file: contracts/Beazt.sol
  line: 9
  has: contract Beazt is Ownable, EIP712, ERC721A {
  says: the contract is named Beazt
  for:
  - name
- id: mint
  source: '0xd8f7f1d14610b4d9ade59c778b08baf38c677abf'
  file: contracts/Beazt.sol
  has: getSigner(msg.sender, _signedQty, _nonce, _signature) ==
  says: the whitelist modifier compares the recovered signer with the stored whitelistSigner
  lines:
  - 45
  - 49
  for:
  - evidence-1
  - justification
  - what
- id: human
  source: '0xd8f7f1d14610b4d9ade59c778b08baf38c677abf'
  file: contracts/Beazt.sol
  has: getSigner2(_tokenId, true, _signature) == whitelistSigner
  says: the onlyHuman modifier compares the recovered signer with the stored whitelistSigner
  lines:
  - 53
  - 57
  for:
  - justification
  - what
- id: recover
  source: '0xd8f7f1d14610b4d9ade59c778b08baf38c677abf'
  file: contracts/Beazt.sol
  line: 176
  has: return ECDSA.recover(digest, _signature);
  says: getSigner recovers the signature with ECDSA
  for:
  - evidence-1
  - what
- id: ecrec
  source: '0xd8f7f1d14610b4d9ade59c778b08baf38c677abf'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover
  for:
  - what
- id: setter
  source: '0xd8f7f1d14610b4d9ade59c778b08baf38c677abf'
  file: contracts/Beazt.sol
  has: function setWhitelistSigner(address _address) external onlyOwner
  says: setWhitelistSigner replaces the stored signer and is owner-only
  lines:
  - 161
  - 163
  for:
  - action
  - justification
- id: onlyowner
  source: '0xd8f7f1d14610b4d9ade59c778b08baf38c677abf'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be owner()
  lines:
  - 41
  - 43
  for:
  - action
  - justification
- id: mintfn
  source: '0xd8f7f1d14610b4d9ade59c778b08baf38c677abf'
  file: contracts/Beazt.sol
  has: isSenderWhitelisted(_signedQty, _nonce, _signature)
  says: privateSalesMint is guarded by the whitelist modifier and the private-sales modifier
  lines:
  - 81
  - 90
  for:
  - what
- id: trainfn
  source: '0xd8f7f1d14610b4d9ade59c778b08baf38c677abf'
  file: contracts/Beazt.sol
  has: onlyHuman(_tokenId, _signature)
  says: train is guarded by onlyHuman and then requires canTrain
  lines:
  - 117
  - 121
  for:
  - what
- id: privmod
  source: '0xd8f7f1d14610b4d9ade59c778b08baf38c677abf'
  file: contracts/Beazt.sol
  has: block.timestamp <= privateSalesEndTime;
  says: the private sale is active only between its start and end times
  lines:
  - 63
  - 68
  for:
  - what
- id: settime
  source: '0xd8f7f1d14610b4d9ade59c778b08baf38c677abf'
  file: contracts/Beazt.sol
  has: function setPrivateSalesTime(uint256 _startTime, uint256 _endTime)
  says: the owner sets the private sale times
  lines:
  - 140
  - 147
  for:
  - what
- id: setcan
  source: '0xd8f7f1d14610b4d9ade59c778b08baf38c677abf'
  file: contracts/Beazt.sol
  has: function setCanTrain(bool _canTrain) external onlyOwner
  says: the owner sets canTrain
  lines:
  - 157
  - 159
  for:
  - what
- id: signer
  call: '0xd8f7f1d14610b4d9ade59c778b08baf38c677abf'
  fn: whitelistSigner()(address)
  is: '0x4f747009acD8252371327d228d0271F1FB5711BB'
  says: the stored whitelist signer
  for:
  - what
- id: owner
  call: '0xd8f7f1d14610b4d9ade59c778b08baf38c677abf'
  fn: owner()(address)
  is: '0x891B250b1d661fA408a7e6949647fA27Adf21Abe'
  says: the contract owner
  for:
  - action
  - justification
- id: ownercode
  code: '0x891b250b1d661fa408a7e6949647fa27adf21abe'
  is: empty
  says: the owner account has no code
  for:
  - action
- id: signercode
  code: '0x4f747009acd8252371327d228d0271f1fb5711bb'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signernonce
  nonce: '0x4f747009acd8252371327d228d0271f1fb5711bb'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: active
  call: '0xd8f7f1d14610b4d9ade59c778b08baf38c677abf'
  fn: isPrivateSalesActivated()(bool)
  is: false
  says: the private sale is not active at the block
  for:
  - what
- id: start
  call: '0xd8f7f1d14610b4d9ade59c778b08baf38c677abf'
  fn: privateSalesStartTime()(uint256)
  is: '2208963600'
  says: the private sale start time
  for:
  - what
- id: end
  call: '0xd8f7f1d14610b4d9ade59c778b08baf38c677abf'
  fn: privateSalesEndTime()(uint256)
  is: '2208963600'
  says: the private sale end time
  for:
  - what
- id: cantrain
  call: '0xd8f7f1d14610b4d9ade59c778b08baf38c677abf'
  fn: canTrain()(bool)
  is: false
  says: canTrain is false at the block
  for:
  - what
- id: nm
  call: '0xd8f7f1d14610b4d9ade59c778b08baf38c677abf'
  fn: name()(string)
  is: Beazt
  says: name() returns Beazt
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xd8f7f1d1, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: two functions trust one stored whitelist signer checked by ECDSA only; both
    sales are closed at the block and the owner can reopen them and replace the signer; refuter agreed, no objections.'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both modifiers compare getSigner (ECDSA.recover, Beazt.sol:176) with whitelistSigner; setWhitelistSigner is onlyOwner; sale and train closed (isPrivateSalesActivated false, canTrain false)"
  claims: "e9a004fd17c7be90477af8abd99ea878a0f56c38290513fd8e3ab7b33dce8b15"
related: []
---

## What happens

Two functions trust one stored whitelist signer, recovered with ECDSA. The private sale and training are both closed at the block; the owner can reopen them. If the signer account takes real code, its signatures stop counting.

## Evidence

- [getSigner](https://etherscan.io/address/0xd8f7f1d14610b4d9ade59c778b08baf38c677abf#code) recovers the signature with ECDSA and the sale modifier compares it with the stored signer.

## Reviewer notes

### Mechanism

mint and human: both modifiers compare the recovered address with whitelistSigner; recover and ecrec: recovery is ECDSA; setter and onlyowner: owner replaces the signer; active, start, end, cantrain: both paths are closed at the block; settime and setcan: the owner can reopen them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signercode and signernonce: the signer is an account with no code that has sent no transaction.
- Ruled out: ownercode: the owner is an account with no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
