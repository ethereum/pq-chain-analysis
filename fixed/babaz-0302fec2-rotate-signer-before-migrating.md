---
id: babaz-0302fec2-rotate-signer-before-migrating
format: 2
title: Whitelist signer key must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Whitelist signatures stop matching once the signer takes real code; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0302fec23b942a2c5ecdf928d9895054d220a116'
  name: BabaZ
  code: verified
  code_url: https://etherscan.io/address/0x0302fec23b942a2c5ecdf928d9895054d220a116#code
  copies: 1
  upgradeable: 'no'
  admin: '0x01a43083b8d768d2d0ca73d0c742ef7bd5f5d094'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setWhitelistSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x0302fec23b942a2c5ecdf928d9895054d220a116'
  file: contracts/BabaZ.sol
  line: 63
  has: contract BabaZ is
  says: the contract is named BabaZ
  for:
  - name
- id: presale
  source: '0x0302fec23b942a2c5ecdf928d9895054d220a116'
  file: contracts/BabaZ.sol
  lines:
  - 102
  - 110
  has: isSenderWhitelisted( _signature )
  says: preSalesMint takes the whitelist modifier with the signature
  for:
  - what
- id: modifier
  source: '0x0302fec23b942a2c5ecdf928d9895054d220a116'
  file: contracts/Whitelist.sol
  lines:
  - 34
  - 42
  has: getSigner(_signature) == whitelistSigner
  says: the modifier requires the recovered signer to equal whitelistSigner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0302fec23b942a2c5ecdf928d9895054d220a116'
  file: contracts/Whitelist.sol
  lines:
  - 50
  - 60
  has: return digest.recover(signature);
  says: getSigner recovers the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0302fec23b942a2c5ecdf928d9895054d220a116'
  file: contracts/Whitelist.sol
  lines:
  - 45
  - 47
  has: function setWhitelistSigner(address _address) external onlyOwner
  says: setWhitelistSigner is guarded by onlyOwner
  for:
  - action
  - justification
  - what
- id: active
  source: '0x0302fec23b942a2c5ecdf928d9895054d220a116'
  file: contracts/PreSalesActivation.sol
  lines:
  - 23
  - 29
  has: function isPreSalesActivated() public view returns (bool)
  says: isPreSalesActivated gates the pre-sale on its start and end times
  for:
  - what
- id: settime
  source: '0x0302fec23b942a2c5ecdf928d9895054d220a116'
  file: contracts/PreSalesActivation.sol
  lines:
  - 32
  - 35
  has: function setPreSalesTime(uint256 _startTime, uint256 _endTime)
  says: setPreSalesTime is guarded by onlyOwner
  for:
  - what
- id: activeread
  call: '0x0302fec23b942a2c5ecdf928d9895054d220a116'
  fn: isPreSalesActivated()(bool)
  is: false
  says: isPreSalesActivated reads false at the block
  for:
  - what
- id: owner
  call: '0x0302fec23b942a2c5ecdf928d9895054d220a116'
  fn: owner()(address)
  is: '0x01a43083B8D768D2D0ca73d0c742Ef7bD5f5D094'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x0302fec23b942a2c5ecdf928d9895054d220a116'
  fn: whitelistSigner()(address)
  is: '0xb9f249C113bEEe24b713415fD68fc31406B5Df33'
  says: the whitelist signer at the block
  for:
  - what
- id: scode
  code: '0xb9f249c113beee24b713415fd68fc31406b5df33'
  is: empty
  says: the signer address holds no code
  for:
  - what
- id: snonce
  nonce: '0xb9f249c113beee24b713415fd68fc31406b5df33'
  is: 0
  says: the signer address has sent no transactions
  for:
  - notes
- id: ocode
  code: '0x01a43083b8d768d2d0ca73d0c742ef7bd5f5d094'
  is: empty
  says: the owner address holds no code
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x0302fec2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Whitelist signatures stop matching once the signer takes real code; the
    owner can replace the key first.; the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preSalesMint modifier compares ECDSA getSigner to whitelistSigner (Whitelist.sol:34-42, 50-60); setter is onlyOwner; isPreSalesActivated reads false; signer has no code."
  claims: "b62728ba6796bcbf767b42164f54bfc0da5ea6ce3c51e724da00eb26c4cf4d98"
related: []
---

## What happens

preSalesMint accepts a signature that recovers to whitelistSigner. The owner can replace whitelistSigner; the current signer address holds no code. isPreSalesActivated reads false; the owner can set new pre-sale times.

## Evidence

- [getSigner](https://etherscan.io/address/0x0302fec23b942a2c5ecdf928d9895054d220a116#code) recovers the signature with ECDSA; the preSalesMint modifier compares it with whitelistSigner.

## Reviewer notes

### Mechanism

presale shows preSalesMint takes the whitelist modifier; modifier compares the recovered address with whitelistSigner; recover shows the ECDSA recovery. setter shows setWhitelistSigner guarded by onlyOwner, and owner reads the owner. signer and scode read the current signer and its code; snonce its transaction count. active and activeread show the pre-sale gate and its value; settime shows the owner-guarded time setter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: modifier shows the whitelist check compares getSigner(_signature) with whitelistSigner in lines 34-42; recover shows getSigner's lines 50-60.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
