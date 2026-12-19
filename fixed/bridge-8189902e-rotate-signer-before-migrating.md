---
id: bridge-8189902e-rotate-signer-before-migrating
format: 2
title: Bridge signers must be replaced before their accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code; the owner can replace that signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8189902e045dfaf100c4d1c7459d81126136aea0'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0xfbe4f5c6c464291d830bb4aa682525ebdfb73800#code
  proxy_of: '0xfbe4f5c6c464291d830bb4aa682525ebdfb73800'
  copies: 2
  family: 51e905f0d46e74fe28920e04750fdb15
  upgradeable: 'yes'
  admin: '0x21512ff48dc7d05b2e6961369a7e65ab3bf12520'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner replace a signer's key with removeSigners and addSigners before that signer's account takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfbe4f5c6c464291d830bb4aa682525ebdfb73800'
  file: contracts/utils/Signers.sol
  line: 225
  has: signers_[i] = signHash_.toEthSignedMessageHash().recover(signatures_[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0xfbe4f5c6c464291d830bb4aa682525ebdfb73800'
  file: contracts/utils/Signers.sol
  line: 243
  has: 'require(_signers.contains(signers_[i]), "Signers: invalid signer");'
  says: every recovered address must be in the stored signer set
  for:
  - evidence-1
  - what
- id: threshold
  source: '0xfbe4f5c6c464291d830bb4aa682525ebdfb73800'
  file: contracts/utils/Signers.sol
  line: 252
  has: 'require(signers_.length >= signaturesThreshold, "Signers: threshold is not met");'
  says: at least signaturesThreshold signatures are needed
  for:
  - what
- id: withdraw
  source: '0xfbe4f5c6c464291d830bb4aa682525ebdfb73800'
  file: contracts/bridge/Bridge.sol
  line: 142
  has: _checkSignatures(signHash_, signatures_);
  says: withdrawERC20 checks the signatures before releasing or minting
  for:
  - what
- id: thr
  call: '0x8189902e045dfaf100c4d1c7459d81126136aea0'
  fn: signaturesThreshold()(uint256)
  is: 4
  says: the threshold is 4
  for:
  - what
- id: signers
  call: '0x8189902e045dfaf100c4d1c7459d81126136aea0'
  fn: getSigners()(address[])
  is:
  - '0xd6bBe0C658033957E5D8E7d578Ff612a0d0b0656'
  - '0x60f5D2C94C402b3c14d6Fd190061973658679920'
  - '0x67241f52fD273D7D4d6E3e8DA9ECC8b8ca8e1b5D'
  - '0x26cb4EDb1d99E1022de65E0fE51bf22D4672d03D'
  - '0xdA557Fbf8A1b3a4780bc2ce996801c2Bdc078000'
  says: the stored signer set has 5 addresses
  for:
  - what
- id: add
  source: '0xfbe4f5c6c464291d830bb4aa682525ebdfb73800'
  file: contracts/utils/Signers.sol
  lines:
  - 122
  - 130
  has: _checkOwnerOrSignatures(functionData_, signatures_); _addSigners(signers_);
  says: addSigners adds signers after the owner-or-signatures check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0xfbe4f5c6c464291d830bb4aa682525ebdfb73800'
  file: contracts/utils/Signers.sol
  lines:
  - 145
  - 155
  has: _checkOwnerOrSignatures(functionData_, signatures_);
  says: removeSigners removes signers after the same check
  for:
  - action
  - evidence-2
  - what
- id: owncheck
  source: '0xfbe4f5c6c464291d830bb4aa682525ebdfb73800'
  file: contracts/utils/Signers.sol
  lines:
  - 259
  - 270
  has: '} else { require(msg.sender == owner(), "Ownable: caller is not the owner");'
  says: with signers mode off, the caller must be the owner
  for:
  - action
  - evidence-2
  - what
- id: mode
  call: '0x8189902e045dfaf100c4d1c7459d81126136aea0'
  fn: isSignersMode()(bool)
  is: false
  says: signers mode is off, so the owner acts without signatures
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x8189902e045dfaf100c4d1c7459d81126136aea0'
  fn: owner()(address)
  is: '0x21512Ff48dc7d05B2e6961369A7e65Ab3Bf12520'
  says: the owner is this address
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: tx
  tx: '0xd71bc73852ae3334791f27edf30f5c71cd95166f9d4a3af19154a51e8de1fd7f'
  to: '0x8189902e045dfaf100c4d1c7459d81126136aea0'
  ok: true
  says: the one call in the 90 days to the block succeeded
  for:
  - evidence-3
  - what
- id: xfer
  logs: '0x8189902e045dfaf100c4d1c7459d81126136aea0'
  topic: '0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0'
  from: 26032088
  to: 26032088
  count: 1
  has: 21512ff48dc7d05b2e6961369a7e65ab3bf12520
  says: that block holds one OwnershipTransferred event, to the current owner
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8189902e, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bridge signers must be replaced before their accounts move to real code. The bridge releases or mints
    assets when at least 4 of its 5 signers sign a withdrawal with ECDSA. A signer whose account takes real code
    stops counting; an EIP-7702 delegation keeps working. The owner can replace signers directly. In 90 days it
    received one call, an ownership transfer. Have the owner replace a signer''s key with removeSigners and addSigners
    before that signer''s account takes INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

The bridge releases or mints assets when at least 4 of its 5 signers sign a withdrawal with ECDSA. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner can replace signers directly. In 90 days it received one call, an ownership transfer.

## Evidence

- [_checkSignatures](https://etherscan.io/address/0xfbe4f5c6c464291d830bb4aa682525ebdfb73800#code) recovers each signature with ECDSA and requires every recovered address to be a stored signer.
- [addSigners and removeSigners](https://etherscan.io/address/0xfbe4f5c6c464291d830bb4aa682525ebdfb73800#code) let the owner change signers without signatures while signers mode is off.
- [The one call in 90 days](https://etherscan.io/tx/0xd71bc73852ae3334791f27edf30f5c71cd95166f9d4a3af19154a51e8de1fd7f) transferred ownership to the current owner.

## Reviewer notes

### Mechanism

Signers.sol _checkSignatures (lines 221-229) recovers each signature with OpenZeppelin ECDSA over the eth-signed hash; _checkCorrectSigners (239-253) requires each recovered address to be in the stored set, no duplicates, and at least signaturesThreshold signatures. The four withdraw functions in Bridge.sol call it before releasing or minting assets. There is no ERC-1271 path. Under EIP-8151 a signer whose account has real code recovers to nothing, so its signatures fail. With isSignersMode false, _checkOwnerOrSignatures (255-271) lets only the owner call addSigners/removeSigners (122-155) with no signature; the owner's own call is a direct call, not a recovery. At the block: threshold 4, 5 signers, all empty-code addresses; owner is an empty-code address that has sent no transaction; not paused; no pause manager; 0 ETH held. The study counts one more address with this code; its state was not read here.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with real code: _checkSignatures recovers with ECDSA only (Signers.sol 221-229).
- Ruled out: a fault that breaks with nobody migrating: no fixed gas amount, the recovery is a plain library call; the dossier shows no replay or recoveries.
- Ruled out: the owner being unable to rotate: owner() is an empty-code address, so it is not a dead contract, and addSigners/removeSigners need only msg.sender == owner() while signers mode is off.
- Ruled out: who holds the signer keys and the owner key, and which team runs this bridge: not shown by source or chain, so project and whose are left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
