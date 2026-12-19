---
id: onlyfunlab-af2f1746-rotate-signer-before-migrating
format: 2
title: Mint signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mint signatures stop working only if the signer moves to real code; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf2f174620556ee80a6e11e3ebb2003c75bc568b'
  name: OnlyFunLab
  code: verified
  code_url: https://etherscan.io/address/0xaf2f174620556ee80a6e11e3ebb2003c75bc568b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x00007c6f86425e5c7a53c1e7c3d79dc1708f0a17'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer key with setSignerAddress before that key's account moves to real code.
evidence_level: source
checks:
- id: gate
  source: '0xaf2f174620556ee80a6e11e3ebb2003c75bc568b'
  file: src/OnlyFunLab.sol
  line: 127
  has: if (!verifySignature(signature_, "Public")) revert InvalidSignature();
  says: publicMint reverts unless the signature checks out
  for:
  - what
- id: verify
  source: '0xaf2f174620556ee80a6e11e3ebb2003c75bc568b'
  file: src/OnlyFunLab.sol
  line: 163
  has: signerAddress ==
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xaf2f174620556ee80a6e11e3ebb2003c75bc568b'
  file: src/OnlyFunLab.sol
  line: 169
  has: ).recover(signature_);
  says: the address is recovered from the signature with ECDSA
  for:
  - evidence-1
  - what
- id: zero
  source: '0xaf2f174620556ee80a6e11e3ebb2003c75bc568b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 153
  has: if (signer == address(0)) {
  says: a recovery that returns nothing is treated as an invalid signature, which reverts
  for:
  - what
- id: rotate
  source: '0xaf2f174620556ee80a6e11e3ebb2003c75bc568b'
  file: src/OnlyFunLab.sol
  line: 220
  has: function setSignerAddress(address signerAddress_) public onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xaf2f174620556ee80a6e11e3ebb2003c75bc568b'
  fn: owner()(address)
  is: '0x00007c6f86425e5c7a53c1e7c3d79dc1708f0a17'
  says: the owner who can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x00007c6f86425e5c7a53c1e7c3d79dc1708f0a17'
  is: empty
  says: the owner's account has no code, so it can send the call
  for:
  - evidence-2
- id: closed
  call: '0xaf2f174620556ee80a6e11e3ebb2003c75bc568b'
  fn: saleState()(uint8)
  is: '0'
  says: the sale state is Closed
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
- who: r-af2f1746, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: card does not name the signer address (0x08cade...) nor that 176 of 369 are unminted; minor, not
    a wrong fact'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mint signer must rotate its key before its account takes real code. OnlyFunLab sells NFTs to buyers
    who bring a mint signature from its signer key; sales are closed now. If the signer''s account moves to real
    code, its signatures stop working and sale minting stops until the owner sets a new signer. An EIP-7702 delegation
    keeps working. Replace the signer key with setSignerAddress before that key''s account moves to real code. INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

OnlyFunLab sells NFTs to buyers who bring a mint signature from its signer key; sales are closed now. If the signer's account moves to real code, its signatures stop working and sale minting stops until the owner sets a new signer. An EIP-7702 delegation keeps working.

## Evidence

- [verifySignature](https://etherscan.io/address/0xaf2f174620556ee80a6e11e3ebb2003c75bc568b#code) recovers the signer from each mint signature and compares it with the stored signer.
- [setSignerAddress](https://etherscan.io/address/0xaf2f174620556ee80a6e11e3ebb2003c75bc568b#code) lets the owner replace the signer; the owner is an account without real code.

## Reviewer notes

### Mechanism

publicMint and whitelistMint (lines 108-135) call verifySignature (158-170), which hashes the sender and sale name, recovers the signer with OpenZeppelin ECDSA and compares it with the stored signerAddress. ECDSA.recover reverts when ecrecover returns zero. setSignerAddress (line 220) is onlyOwner and replaces the key. At the block the sale state is Closed, the signer is an account with no code and no transactions, and the owner is an account with no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: verifySignature has none (lines 158-170).
- Ruled out: a direct path: the owner can mint with airdropToMany (lines 137-149) without a signature, so the owner is not locked out; buyers are.
- Ruled out: dormant: sale state is Closed at the block, and the owner can reopen it with setSaleState (line 203).
- Ruled out: own gas or other breakage under the change: no recovery in the two latest calls (a setApprovalForAll and a transferFrom); the contract holds no funds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
