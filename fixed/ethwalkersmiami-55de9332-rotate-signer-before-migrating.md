---
id: ethwalkersmiami-55de9332-rotate-signer-before-migrating
format: 2
title: Mint signatures checked against stored signers the owner can change
status: confirmed
severity: INFORMATIONAL
justification: The owner sets the signers and sale times; the signed mints compare an ECDSA-recovered address with
  a stored signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  name: ETHWalkersMiami
  code: verified
  code_url: https://etherscan.io/address/0x55de93324c0864b07d94209c5cda7ab4c5c6e78b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf5616caba2d9f71c0fe46e6523470cc2f7506148'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  file: contracts/ETHWalkersMiami.sol
  line: 15
  has: contract ETHWalkersMiami is
  says: the contract declaration
  for:
  - name
- id: fn1
  source: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  file: contracts/ETHWalkersMiami.sol
  line: 96
  has: function allowlistETHWalkersMiami(
  says: the allowlist mint function header, with the pause guard on the same line
  for:
  - evidence-1
  - what
- id: rec1
  source: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  file: contracts/ETHWalkersMiami.sol
  line: 103
  has: address claimSigner = ECDSA.recover(digest, signature);
  says: the allowlist mint recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp1
  source: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  file: contracts/ETHWalkersMiami.sol
  line: 104
  has: claimSigner == whitelistSigner
  says: the recovered address is compared with whitelistSigner
  for:
  - evidence-1
  - justification
  - what
- id: fn2
  source: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  file: contracts/ETHWalkersMiami.sol
  line: 128
  has: function mintS1PlayerFreeMints(
  says: the free-mint function header, with the pause guard on the same line
  for:
  - evidence-2
  - what
- id: rec2
  source: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  file: contracts/ETHWalkersMiami.sol
  line: 134
  has: address claimSigner = ECDSA.recover(digest, signature);
  says: the free mint recovers the signer with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: cmp2
  source: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  file: contracts/ETHWalkersMiami.sol
  line: 137
  has: claimSigner == S1SurvivorSigner
  says: the recovered address is compared with S1SurvivorSigner
  for:
  - evidence-2
  - justification
  - what
- id: cmp3
  source: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  file: contracts/ETHWalkersMiami.sol
  line: 143
  has: claimSigner == S1PlayerSigner
  says: the recovered address is compared with S1PlayerSigner
  for:
  - evidence-2
  - justification
  - what
- id: win1
  source: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  file: contracts/ETHWalkersMiami.sol
  line: 97
  has: block.timestamp <= endSale
  says: the allowlist mint requires the block time to be at or before endSale
  for:
  - what
- id: win2
  source: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  file: contracts/ETHWalkersMiami.sol
  line: 129
  has: block.timestamp <= endSale
  says: the free mint requires the block time to be at or before endSale
  for:
  - what
- id: set1
  source: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  file: contracts/ETHWalkersMiami.sol
  line: 73
  has: function setWLSignerAddress(address signer) public onlyOwner {
  says: the owner sets whitelistSigner
  for:
  - justification
- id: set2
  source: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  file: contracts/ETHWalkersMiami.sol
  line: 77
  has: function setPlayerSignerAddress(address signer) public onlyOwner {
  says: the owner sets S1PlayerSigner
  for:
  - notes
- id: set3
  source: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  file: contracts/ETHWalkersMiami.sol
  line: 81
  has: function setSurvivorSignerAddress(address signer) public onlyOwner {
  says: the owner sets S1SurvivorSigner
  for:
  - notes
- id: sett
  source: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  file: contracts/ETHWalkersMiami.sol
  line: 51
  has: function setSaleTimes(uint[] memory _newTimes) external onlyOwner {
  says: the owner sets the sale times
  for:
  - justification
- id: sig1
  call: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  fn: whitelistSigner()(address)
  is: '0xcccccccccccccccccccccccccccccccccccccccc'
  says: whitelistSigner reads the 0xcccc address
  for:
  - what
- id: sig2
  call: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  fn: S1PlayerSigner()(address)
  is: '0xcccccccccccccccccccccccccccccccccccccccc'
  says: S1PlayerSigner reads the 0xcccc address
  for:
  - what
- id: sig3
  call: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  fn: S1SurvivorSigner()(address)
  is: '0xcccccccccccccccccccccccccccccccccccccccc'
  says: S1SurvivorSigner reads the 0xcccc address
  for:
  - what
- id: scode
  code: '0xcccccccccccccccccccccccccccccccccccccccc'
  is: empty
  says: the stored signer address has no code
  for:
  - what
- id: snonce
  nonce: '0xcccccccccccccccccccccccccccccccccccccccc'
  is: 0
  says: the stored signer address has sent no transaction
  for:
  - what
- id: end
  call: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  fn: endSale()(uint256)
  is: '0'
  says: endSale reads 0
  for:
  - what
- id: paused
  call: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  fn: paused()(bool)
  is: 'false'
  says: paused reads false
  for:
  - notes
- id: owner
  call: '0x55de93324c0864b07d94209c5cda7ab4c5c6e78b'
  fn: owner()(address)
  is: '0xf5616caba2d9f71c0fe46e6523470cc2f7506148'
  says: the owner reads the address below
  for:
  - notes
- id: ocode
  code: '0xf5616caba2d9f71c0fe46e6523470cc2f7506148'
  is: empty
  says: the owner address has no code
  for:
  - notes
- id: ononce
  nonce: '0xf5616caba2d9f71c0fe46e6523470cc2f7506148'
  is: 86
  says: the owner address has sent 86 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-55de9332, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The owner sets the signers and sale times; the signed mints compare an ECDSA-recovered
    address with a stored signer.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ECDSA.recover and signer compares at lines 103-104, 134-143; endSale reads 0 with both mints requiring timestamp <= endSale; owner setters at lines 51-81 are onlyOwner."
  claims: "dda93687586d1576538b30c9672ff82ce3708dad7c291badb17501d432fc5ea6"
related: []
---

## What happens

The allowlist and free-mint functions recover a signer with ECDSA and compare it with a stored signer address. The stored signers read an address with no code that has sent no transaction. The sale end time reads 0, and both mints require the block time at or before it.

## Evidence

- [allowlistETHWalkersMiami](https://etherscan.io/address/0x55de93324c0864b07d94209c5cda7ab4c5c6e78b#code) recovers the signer with ECDSA and compares it with whitelistSigner.
- [mintS1PlayerFreeMints](https://etherscan.io/address/0x55de93324c0864b07d94209c5cda7ab4c5c6e78b#code) compares the recovered address with S1SurvivorSigner or S1PlayerSigner.

## Reviewer notes

### Mechanism

rec1 and rec2 recover with ECDSA; cmp1, cmp2 and cmp3 compare with the stored signers read in sig1, sig2 and sig3 (scode, snonce). win1 and win2 require the block time at or before the value read in end; paused reads false. set1 and sett are guarded by onlyOwner; owner, ocode and ononce read the owner account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fn1 and fn2 carry the pause guard; paused reads false.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
