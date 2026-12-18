---
id: defpunkmain-30328ac5-rotate-signer-before-migrating
format: 2
title: DefpunkMain early-access signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30328ac5370326e5f9f6201f23263c223b1ff908'
  name: DefpunkMain
  code: verified
  code_url: https://etherscan.io/address/0x30328ac5370326e5f9f6201f23263c223b1ff908#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3bec31e0688046a5f5be8469763cabf0c5291045'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new whitelist signer with setWhitelistSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: rec
  source: '0x30328ac5370326e5f9f6201f23263c223b1ff908'
  file: contracts/DefpunkMain.sol
  line: 183
  has: address recoveredAddress = digest.recover(signature);
  says: earlyAccessMint recovers the approval signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x30328ac5370326e5f9f6201f23263c223b1ff908'
  file: contracts/DefpunkMain.sol
  line: 185
  has: recoveredAddress == address(whitelistSigner)
  says: the recovered address must equal the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x30328ac5370326e5f9f6201f23263c223b1ff908'
  file: contracts/DefpunkMain.sol
  lines:
  - 234
  - 236
  has: function setWhitelistSigner(address _whitelistSigner) external onlyOwner {
  says: setWhitelistSigner, owner only, stores a new whitelist signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x30328ac5370326e5f9f6201f23263c223b1ff908'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 42
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner admits only the owner as caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x30328ac5370326e5f9f6201f23263c223b1ff908'
  fn: owner()(address)
  is: '0x3bec31e0688046a5f5be8469763cabf0c5291045'
  says: owner() returns 0x3bec31e0688046a5f5be8469763cabf0c5291045
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x30328ac5370326e5f9f6201f23263c223b1ff908'
  fn: whitelistSigner()(address)
  is: '0x3bec31e0688046a5f5be8469763cabf0c5291045'
  says: whitelistSigner() returns the owner's address
  for:
  - action
  - evidence-2
  - what
- id: ownercode
  code: '0x3bec31e0688046a5f5be8469763cabf0c5291045'
  is: empty
  says: the owner and signer account has no code
  for:
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x3bec31e0688046a5f5be8469763cabf0c5291045'
  is: 39
  says: the owner and signer account has sent 39 transactions
  for:
  - notes
- id: early
  call: '0x30328ac5370326e5f9f6201f23263c223b1ff908'
  fn: earlyAccessMintSale()(bool)
  is: 'false'
  says: early access is off
  for:
  - what
- id: public
  call: '0x30328ac5370326e5f9f6201f23263c223b1ff908'
  fn: publicMintSale()(bool)
  is: 'true'
  says: the public sale is on
  for:
  - what
- id: paused
  call: '0x30328ac5370326e5f9f6201f23263c223b1ff908'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: pubfn
  source: '0x30328ac5370326e5f9f6201f23263c223b1ff908'
  file: contracts/DefpunkMain.sol
  lines:
  - 170
  - 172
  has: require(publicMintSale, "Public sale is not active");
  says: publicMint checks only the public sale flag and takes no signature
  for:
  - what
- id: reopen
  source: '0x30328ac5370326e5f9f6201f23263c223b1ff908'
  file: contracts/DefpunkMain.sol
  lines:
  - 215
  - 216
  has: earlyAccessMintSale = _earlyAccessMintSale;
  says: the owner's setSales turns early access back on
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
- who: r-30328ac5, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate: DefPunkMain early-access mint checks one stored whitelist signer (the
    owner); owner can setWhitelistSigner. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "f136be2e7c4cce49646a97c1865c4b59b625f26b6440af215ad41f99c2fd3777"
related: []
---

## What happens

Early-access mints need an approval signed by the whitelist signer, the owner's own account. If it takes real code, approvals fail until the owner sets a new signer; an EIP-7702 delegation keeps working. Early access is off at the block; the public sale needs no signature and is on.

## Evidence

- [earlyAccessMint](https://etherscan.io/address/0x30328ac5370326e5f9f6201f23263c223b1ff908#code) recovers the buyer's approval with ECDSA and requires the stored whitelist signer.
- [setWhitelistSigner](https://etherscan.io/address/0x30328ac5370326e5f9f6201f23263c223b1ff908#code) lets the owner store a new signer; today owner and signer are one account with no code.

## Reviewer notes

### Mechanism

earlyAccessMint (DefpunkMain.sol 178-190) is guarded by whenNotPaused and requires earlyAccessMintSale (179); it builds the EIP-712 digest of EarlyAccess(msg.sender) (182), recovers it with OpenZeppelin ECDSA.recover (183), whose ecrecover builtin forwards all gas, and requires a non-zero match with the stored whitelistSigner (185). _mint then requires tx.origin == msg.sender, supply and payment checks; an early-access buyer's first mint gets one extra token (119). setWhitelistSigner (234-239, onlyOwner) stores any non-zero address. At block 26,438,999: paused false, earlyAccessMintSale false, publicMintSale true, whitelistSigner = owner = treasury = 0x3bec31e0688046a5f5be8469763cabf0c5291045, an account with no code and nonce 39. The owner can reopen early access with setSales (215-220) and can still call setWhitelistSigner after its own account takes code, since onlyOwner checks msg.sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: earlyAccessMint calls only ECDSA.recover (183-185).
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin (ECDSA.sol 170), which forwards all gas.
- Ruled out: path closed for good: early access is off at the block, but the owner, a live account, can turn it back on with setSales.
- Ruled out: a direct path for the same act: publicMint needs no signature, but an early-access buyer's first mint gets an extra token that publicMint does not give.
- Ruled out: the dossier records no replays, recoveries or calls in the 90 days to the block for this address; none is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
