---
id: intraversegalaxypass-618ee64b-rotate-signer-before-migrating
format: 2
title: Mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Minting works until the signer's account takes real code; the owner can then replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x618ee64b2dea89a92454439513722c0355fcd24c'
  name: IntraverseGalaxyPass
  code: verified
  code_url: https://etherscan.io/address/0x618ee64b2dea89a92454439513722c0355fcd24c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf178d4d68ce6676eee27cf71a95b322bf00dfd1a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the signer with setSigner, while paused, before the signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x618ee64b2dea89a92454439513722c0355fcd24c'
  file: contracts/IntraverseGalaxyPass.sol
  line: 108
  has: return hash.toEthSignedMessageHash().recover(signature) == signer;
  says: the signature is recovered with ECDSA and compared with the given signer
  for:
  - evidence-1
  - justification
  - what
- id: use
  source: '0x618ee64b2dea89a92454439513722c0355fcd24c'
  file: contracts/IntraverseGalaxyPass.sol
  lines:
  - 65
  - 70
  has: _signer,
  says: mint passes the stored signer to that check
  for:
  - what
- id: setter
  source: '0x618ee64b2dea89a92454439513722c0355fcd24c'
  file: contracts/IntraverseGalaxyPass.sol
  line: 129
  has: function setSigner(address _newSigner) external onlyOwner whenPaused {
  says: setSigner is owner-only and needs the contract paused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x618ee64b2dea89a92454439513722c0355fcd24c'
  slot: '0xd'
  is: '0x00000000000000000000000085eca2e938e67fbb8b1a7fe0b8557351776840cc'
  says: the stored signer is 0x85eca2e938e67fbb8b1a7fe0b8557351776840cc
  for:
  - justification
  - what
- id: signercode
  code: '0x85eca2e938e67fbb8b1a7fe0b8557351776840cc'
  is: empty
  says: the signer account has no code
  for:
  - justification
  - what
- id: signernonce
  nonce: '0x85eca2e938e67fbb8b1a7fe0b8557351776840cc'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: owner
  call: '0x618ee64b2dea89a92454439513722c0355fcd24c'
  fn: owner()(address)
  is: '0xf178D4D68Ce6676EEe27cf71A95b322bF00dFd1A'
  says: the owner is 0xf178d4d68ce6676eee27cf71a95b322bf00dfd1a
  for:
  - action
  - evidence-2
  - what
- id: ownercode
  code: '0xf178d4d68ce6676eee27cf71a95b322bf00dfd1a'
  is: empty
  says: the owner account has no code
  for:
  - action
  - what
- id: paused
  call: '0x618ee64b2dea89a92454439513722c0355fcd24c'
  fn: paused()(bool)
  is: false
  says: minting is not paused
  for:
  - what
- id: minted
  call: '0x618ee64b2dea89a92454439513722c0355fcd24c'
  fn: minted()(uint256)
  is: 322
  says: 322 are minted
  for:
  - what
- id: maxsupply
  call: '0x618ee64b2dea89a92454439513722c0355fcd24c'
  fn: maxSupply()(uint256)
  is: 555
  says: the supply limit is 555
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x618ee64b, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: the mint signer is one stored address checked by ECDSA recovery only; the
    owner can replace it with setSigner only while the contract is paused; live at the block; refuter agreed, no
    objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (IntraverseGalaxyPass.sol:55-76) is whenNotPaused with ECDSA recover vs _signer (line 108); paused=false, minted 322<555, signer has no code; setSigner is onlyOwner whenPaused (line 129)."
  claims: "d35333687f41332fb0a8032069aa3085368c7bec21d0bf0715f47aaaddbad30e"
related: []
---

## What happens

Minting needs a signature from one stored signer, recovered with ECDSA. That signer's account has no real code and has sent nothing; minting is open, 322 of 555 minted. If it took real code its signatures would stop counting; the owner can set a new signer, only while paused.

## Evidence

- [isSignatureValid](https://etherscan.io/address/0x618ee64b2dea89a92454439513722c0355fcd24c#code) recovers the signature with ECDSA and compares it with the signer it is given.
- [setSigner](https://etherscan.io/address/0x618ee64b2dea89a92454439513722c0355fcd24c#code) is owner-only and runs only while the contract is paused.

## Reviewer notes

### Mechanism

use shows mint passes the stored signer to the check; recover shows the check is ECDSA recovery compared with that address; signer reads the stored signer; setter shows the owner-only, paused-only replacement; owner and ownercode read the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: recover shows the check is recovery only.
- Ruled out: path closed: paused is false and minted is below maxsupply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
