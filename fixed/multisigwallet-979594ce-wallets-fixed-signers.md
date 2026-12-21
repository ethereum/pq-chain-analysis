---
id: multisigwallet-979594ce-wallets-fixed-signers
format: 2
title: Threshold multisig wallet whose fixed signers lock it if two take real code
status: confirmed
severity: INFORMATIONAL
justification: A signer moving to real code stops counting; nothing can replace a signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x979594ce68c551f98e72a43adfb4b419b6fdd5d3'
  name: MultisigWallet
  code: verified
  code_url: https://etherscan.io/address/0x6688494d143b740709fcd4ae01b9f63e4cae1fed#code
  proxy_of: '0x6688494d143b740709fcd4ae01b9f63e4cae1fed'
  copies: 14
  family: 122cbca81e55c3ea1b751dee44424e7f
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw the wallet's assets to a signer before a second signer moves its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6688494d143b740709fcd4ae01b9f63e4cae1fed'
  file: src/MultisigWallet.sol
  line: 311
  has: address recovered = ECDSA.recover(digest, signatures_[i].v, signatures_[i].r, signatures_[i].s);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x6688494d143b740709fcd4ae01b9f63e4cae1fed'
  file: src/MultisigWallet.sol
  lines:
  - 317
  - 321
  has: if (validSignatures == signerThreshold) {
  says: recovered registered signers are counted up to the threshold
  for:
  - evidence-1
  - justification
  - what
- id: onlysigner
  source: '0x6688494d143b740709fcd4ae01b9f63e4cae1fed'
  file: src/MultisigWallet.sol
  line: 39
  has: if (!multisigWalletFactory.isSigner(address(this), msg.sender)) {
  says: the caller must be a signer
  for:
  - what
- id: recipient
  source: '0x6688494d143b740709fcd4ae01b9f63e4cae1fed'
  file: src/MultisigWallet.sol
  line: 86
  has: if (!multisigWalletFactory.isSigner(address(this), recipient_)) {
  says: withdrawals go only to a signer
  for:
  - action
  - whose
- id: threshold
  call: '0x979594ce68c551f98e72a43adfb4b419b6fdd5d3'
  fn: getSignerThreshold()(uint256)
  args: []
  is: '2'
  says: two signatures are required
  for:
  - action
  - justification
  - what
- id: signers
  call: '0x979594ce68c551f98e72a43adfb4b419b6fdd5d3'
  fn: getSigners()(address[])
  args: []
  is:
  - '0x483b1fbb5b2aac4f89c04cb08e091c8e65ab9ea7'
  - '0x6433cc935b75de66befa4f751274d6db97f02512'
  - '0xf91e42e2ad775bec8357efd8c99b7ad1966e8555'
  says: the wallet has three signers
  for:
  - action
  - justification
  - what
  - whose
- id: s1
  code: '0x483b1fbb5b2aac4f89c04cb08e091c8e65ab9ea7'
  is: empty
  says: signer 1 has no code
  for:
  - notes
- id: s2
  code: '0x6433cc935b75de66befa4f751274d6db97f02512'
  is: empty
  says: signer 2 has no code
  for:
  - notes
- id: s3
  code: '0xf91e42e2ad775bec8357efd8c99b7ad1966e8555'
  is: empty
  says: signer 3 has no code
  for:
  - notes
- id: no-add
  selector: '0xc298327ccdb7fe5f7e3b160bc263eed1b3ca76da'
  fn: addSigner(address,address)
  absent: true
  says: the factory has no addSigner
  for:
  - justification
  - what
- id: no-remove
  selector: '0xc298327ccdb7fe5f7e3b160bc263eed1b3ca76da'
  fn: removeSigner(address,address)
  absent: true
  says: the factory has no removeSigner
  for:
  - justification
  - what
- id: no-set
  selector: '0xc298327ccdb7fe5f7e3b160bc263eed1b3ca76da'
  fn: setSigners(address,address[])
  absent: true
  says: the factory has no setSigners
  for:
  - justification
  - what
- id: no-update
  selector: '0xc298327ccdb7fe5f7e3b160bc263eed1b3ca76da'
  fn: updateSigners(address,address[],uint256)
  absent: true
  says: the factory has no updateSigners
  for:
  - justification
  - what
- id: fac-noproxy
  storage: '0xc298327ccdb7fe5f7e3b160bc263eed1b3ca76da'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the factory has no EIP-1967 implementation slot set
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x979594ce68c551f98e72a43adfb4b419b6fdd5d3'
  is: '160224741904645'
  says: the wallet holds about 0.00016 ETH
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
- who: r-979594ce, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Minimal-clone 2-of-3 multisig (14 copies): the factory has no function to change signers, so it
    is a fixed signer set, not a rotatable key: moved to wallets-fixed-signers, PQ-17, INFORMATIONAL. Only recovered
    signatures count toward the threshold (the calling signer does not), so PQ-19 does not apply; two signers taking
    real code lock its 0.00016 ETH. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose and one of them sends the transaction (onlySigner checks msg.sender, not a signature, src/MultisigWallet.sol:38-44); it first calls each migrated signer's wallet, which vouches for the signature _validateSignatures recovers with ECDSA.recover (line 311) and counts by isSigner (line 317). Recipients are signers (line 86) and native value leaves by sendValue with all gas (line 102), so nothing else locks."
related: []
---

## What happens

This 2-of-3 wallet pays out only when two of its signers sign with ECDSA; a signer must also send the call. A signer that moves its account to real code stops counting (an EIP-7702 delegation keeps working); the signer set cannot be changed, so two such signers lock it. It holds about 0.00016 ETH.

## Evidence

- [_validateSignatures](https://etherscan.io/address/0x6688494d143b740709fcd4ae01b9f63e4cae1fed#code) recovers each signature with ECDSA and counts those of registered signers up to the threshold.

## Reviewer notes

### Mechanism

withdrawToken, withdrawNFT721, withdrawNFT1155 and withdrawBatchNFT1155 (MultisigWallet.sol) require the caller to be a signer (onlySigner, lines 38-44), the recipient to be a signer, and then call _validateSignatures (lines 302-329): each signature is recovered with OpenZeppelin ECDSA (line 311) and counted when the factory's isSigner says so (line 317), until signerThreshold valid ones (line 320). The caller's own call does not count as an approval. The signer list and threshold live in the factory 0xc298327c…; its runtime code dispatches only createMultisigWallet and views and emit helpers, with no function to add, remove or replace a signer; the wallet is a 45-byte clone and the factory is not a proxy. At the block the wallet has 3 signers (all without code) and threshold 2.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: PQ-19 (a direct call instead of the signature): onlySigner only gates the caller; the threshold still counts only recovered signatures (lines 310-328).
- Ruled out: An ERC-1271 path: _validateSignatures has none (lines 302-329).
- Ruled out: A signer setter: the factory's dispatch table holds createMultisigWallet, signerThreshold, isSigner, getSigners, getMultisigWallet, multisigWallets, multisigWalletImplementation, constants and the emit helpers only.
- Ruled out: Other copies: 13 more addresses run this code with their own signers and holdings; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
