---
id: universemachine-a04c6bd6-rotate-signer-before-migrating
format: 2
title: Allow-list mints stop if the mint signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa04c6bd65e4352b30dcc6b0f21cf58adecc52781'
  name: UniverseMachine
  code: verified
  code_url: https://etherscan.io/address/0xa04c6bd65e4352b30dcc6b0f21cf58adecc52781#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfdc91fe3f9fc29a8c53d2bbb7db39a29b2639736'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Add a new mint signer with addSigner and remove the old one before the signer's account takes real code.
evidence_level: source
checks:
- id: mint
  source: '0xa04c6bd65e4352b30dcc6b0f21cf58adecc52781'
  file: contracts/TUM/UniverseMachine.sol
  lines:
  - 296
  - 305
  has: signers.requireValidSignature(
  says: mintWithSignature checks the buyer's signed allow-list message against the signer set before minting
  for:
  - evidence-1
  - what
- id: recover
  source: '0xa04c6bd65e4352b30dcc6b0f21cf58adecc52781'
  file: '@divergencetech/ethier/contracts/crypto/SignatureChecker.sol'
  line: 78
  has: return signers.contains(ECDSA.recover(message, signature));
  says: the signature is recovered with ECDSA and the recovered address must be in the stored set
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0xa04c6bd65e4352b30dcc6b0f21cf58adecc52781'
  file: contracts/TUM/UniverseMachine.sol
  line: 272
  has: function addSigner(address signer) external onlyOwner {
  says: the owner can add a signer
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0xa04c6bd65e4352b30dcc6b0f21cf58adecc52781'
  file: contracts/TUM/UniverseMachine.sol
  line: 279
  has: function removeSigner(address signer) external onlyOwner {
  says: the owner can remove a signer
  for:
  - action
  - evidence-2
- id: owner
  call: '0xa04c6bd65e4352b30dcc6b0f21cf58adecc52781'
  fn: owner()(address)
  is: '0xfdc91fe3f9fc29a8c53d2bbb7db39a29b2639736'
  says: the owner who can change the signer set
  for:
  - action
  - evidence-2
  - justification
- id: ownerlive
  nonce: '0xfdc91fe3f9fc29a8c53d2bbb7db39a29b2639736'
  is: 475
  says: the owner account has sent 475 transactions, so it is a live key
  for:
  - justification
- id: signerset
  storage: '0xa04c6bd65e4352b30dcc6b0f21cf58adecc52781'
  slot: '0x1a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the signer set holds one address
  for:
  - what
- id: signer
  storage: '0xa04c6bd65e4352b30dcc6b0f21cf58adecc52781'
  slot: '0x057c384a7d1c54f3a1b2e5e67b2617b8224fdfd1ea7234eea573a6ff665ff63e'
  is: '0x00000000000000000000000010dfa45511a1daee666013e1473c6ef1e5210df2'
  says: the one signer in the set is 0x10dfa45511a1daee666013e1473c6ef1e5210df2
  for:
  - what
- id: signercode
  code: '0x10dfa45511a1daee666013e1473c6ef1e5210df2'
  is: empty
  says: the signer account has no code yet, so its signatures still count
  for:
  - what
- id: paused
  call: '0xa04c6bd65e4352b30dcc6b0f21cf58adecc52781'
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - what
- id: sold
  call: '0xa04c6bd65e4352b30dcc6b0f21cf58adecc52781'
  fn: totalSold()(uint256)
  is: 275
  says: 275 tokens are sold
  for:
  - what
- id: config
  call: '0xa04c6bd65e4352b30dcc6b0f21cf58adecc52781'
  fn: sellerConfig()(uint256,uint256,uint256,uint248,bool,bool,bool)
  is:
  - 1000
  - 0
  - 0
  - 0
  - false
  - true
  - true
  says: total inventory is 1,000 and locked
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-a04c6bd6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; Universe Machine mintWithSignature needs the one stored signer,
    which the live owner can swap (addSigner/removeSigner). Live: not paused, 275 of 1,000. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithSignature recovers with ECDSA against the signer set, owner add/removeSigner; state stated: open, 275 of 1,000 sold"
  claims: "72ce7a1f68d89600c73180e441c2c04b8157d544e19ba8a02c4645b39a2997e4"
related: []
---

## What happens

This NFT sale mints allow-list tokens when a signer in a stored set signs the buyer's address with ECDSA. The sale is open: not paused, 275 of 1,000 sold. If the signer's account takes real code, these mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0xa04c6bd65e4352b30dcc6b0f21cf58adecc52781#code) recovers the signature with ECDSA and requires a signer from the stored set.
- The [owner](https://etherscan.io/address/0xfdc91fe3f9fc29a8c53d2bbb7db39a29b2639736) can add and remove signers with addSigner and removeSigner.

## Reviewer notes

### Mechanism

mintWithSignature (UniverseMachine.sol, lines 296-305) builds the message from msg.sender and uint16(1), marks it used and calls SignatureChecker.requireValidSignature, which requires signers.contains(ECDSA.recover(message, signature)) (SignatureChecker.sol, line 78). The signer set is an EnumerableSet at slot 26: length 1, value 0x10dfa45511a1daee666013e1473c6ef1e5210df2, an account with no code and nonce 0 at the block (never sent a transaction, presumed live). addSigner and removeSigner (lines 272-281) are onlyOwner; the owner 0xfdc9...9736 is an account with no code and nonce 475. The purchase then runs Seller._purchase, which is whenNotPaused and caps at totalInventory (1,000, locked) minus totalSold (275); paused() is false, so the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: SignatureChecker uses ECDSA.recover only (line 78).
- Ruled out: a closed path: paused() is false, totalSold is 275 of a locked inventory of 1,000, and the signer set holds one key.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA.recover, a plain staticcall with all gas; the dossier lists no replays.
- Ruled out: a second way to mint: mintPublic accepts calls only from the public minter contract 0x4ba7b9228bd7bb1c60ffcdac551a8d70f939da74 at the public price; that minter was not read, so the card does not claim it is the same act.
- Ruled out: the contract holds no ETH or tokens at the block (value 0); payments go to the beneficiary, so whose money is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
