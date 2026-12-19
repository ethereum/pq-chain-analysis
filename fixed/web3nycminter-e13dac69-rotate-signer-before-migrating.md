---
id: web3nycminter-e13dac69-rotate-signer-before-migrating
format: 2
title: 'Web3NYCMinter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Both mints are off. If an admin turns one on, a signer with real code stops it; the signer can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe13dac69e52274793861a674c34604aa13032897'
  name: Web3NYCMinter
  code: verified
  code_url: https://etherscan.io/address/0xe13dac69e52274793861a674c34604aa13032897#code
  copies: 2
  family: 03d92e49d862c38a70777b3808387529
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe13dac69e52274793861a674c34604aa13032897'
  file: contracts/nycMinter.sol
  line: 59
  has: return (_hash(msg.sender, tokenId, price).recover(signature) == signerAddress);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe13dac69e52274793861a674c34604aa13032897'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe13dac69e52274793861a674c34604aa13032897'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe13dac69e52274793861a674c34604aa13032897'
  file: contracts/nycMinter.sol
  line: 50
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe13dac69e52274793861a674c34604aa13032897'
  fn: signerAddress()(address)
  is: '0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8'
  says: The signer it keeps in storage is 0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard
  source: '0xe13dac69e52274793861a674c34604aa13032897'
  file: 'contracts/nycMinter.sol'
  line: 65
  has: 'require(presaleIsActive, "sale not live");'
  says: 'presaleMint needs the presale active before the signatures are checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-1
  call: '0xe13dac69e52274793861a674c34604aa13032897'
  fn: 'presaleIsActive()(bool)'
  is: 'false'
  says: 'The presale is off at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: reopen-setter
  source: '0xe13dac69e52274793861a674c34604aa13032897'
  file: 'contracts/nycMinter.sol'
  line: 42
  has: 'function flipPresaleState() external onlyRole(DEFAULT_ADMIN_ROLE) {'
  says: 'An admin can turn the presale on'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: party
  call: '0xe13dac69e52274793861a674c34604aa13032897'
  fn: 'hasRole(bytes32,address)(bool)'
  is: 'true'
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x071f0c44c0f34ad827c95b57703c660582458496'
  says: 'This account holds the role that reopens the path and replaces the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: party-code
  code: '0x071f0c44c0f34ad827c95b57703c660582458496'
  is: empty
  says: 'The account has no code'
  for:
  - evidence-3
  - notes
- id: party-nonce
  nonce: '0x071f0c44c0f34ad827c95b57703c660582458496'
  min: 83
  says: 'The account''s transaction count at the block'
  for:
  - notes
- id: guard-public
  source: '0xe13dac69e52274793861a674c34604aa13032897'
  file: 'contracts/nycMinter.sol'
  line: 80
  has: 'require(saleIsActive, "sale not live");'
  says: 'publicMint, also signed, needs the sale active'
  for:
  - what
  - evidence-1
  - notes
- id: state-public
  call: '0xe13dac69e52274793861a674c34604aa13032897'
  fn: 'saleIsActive()(bool)'
  is: 'false'
  says: 'The sale is off at the block'
  for:
  - what
  - evidence-3
  - notes
- id: setter-public
  source: '0xe13dac69e52274793861a674c34604aa13032897'
  file: 'contracts/nycMinter.sol'
  line: 38
  has: 'function flipSaleState() external onlyRole(DEFAULT_ADMIN_ROLE) {'
  says: 'An admin can turn the sale on'
  for:
  - what
  - evidence-2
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (nycMinter.sol:59) compares an ECDSA recovery with stored signerAddress, setSignerAddress (line 50) replaces it, and signer 0x7e47\u202642c8 has no code; no 1271 selector."
  claims: "1bf6aec09536b477fe3435f2ef6fdfa9c1c1079f1f495232fab5bba4a529b383"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleIsActive and saleIsActive false; admin 0x071f (EOA) holds the role for flipPresaleState/flipSaleState/setSignerAddress; signer is an EOA, no 1271"
  claims: "edb41e681ed0650958616aab9c67e605a6280ad27b341bf3d0de05503ddc1e51"
related: []
---

## What happens

Web3NYCMinter's presaleMint and publicMint are dormant: both flags are off. An admin can turn either on; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. An admin can replace the signer first.

## Evidence

- [presaleMint and publicMint](https://etherscan.io/address/0xe13dac69e52274793861a674c34604aa13032897#code) each need their flag on, then check an ECDSA signature against the stored signer.
- [flipPresaleState, flipSaleState and setSignerAddress](https://etherscan.io/address/0xe13dac69e52274793861a674c34604aa13032897#code) reopen the mints and replace the signer; only an admin can call them.
- Both flags are off; an admin is [0x071f…8496](https://etherscan.io/address/0x071f0c44c0f34ad827c95b57703c660582458496), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/nycMinter.sol, line 58) recovers a signer on line 59 and tests it on line 59 against the signer it keeps in storage (signerAddress() returns 0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/nycMinter.sol, line 50) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleIsActive and saleIsActive are false; presaleMint (line 65) and publicMint (line 80) need them. One admin read, an account without code that has sent transactions, can flip them (lines 42, 38); other role holders were not listed.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states both mint flags that are off and an admin's flipPresaleState and flipSaleState that reopen them; migration notice and rating stand.
