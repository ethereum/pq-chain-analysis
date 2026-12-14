---
id: allone-10c64dfd-rotate-signer-before-migrating
format: 2
title: All One stops taking seal vouchers if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the voucher key's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10c64dfd5490899a15661954720306bbf2fd46bf'
  name: AllOne
  code: verified
  code_url: https://etherscan.io/address/0x10c64dfd5490899a15661954720306bbf2fd46bf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x02b165144c45f30452ccbbda356de42316b89626'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 118
impact: liveness
action: Set a new voucher key with setSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x10c64dfd5490899a15661954720306bbf2fd46bf'
  file: src/AllOne.sol
  line: 195
  has: if (msg.sender != owner() && ECDSA.recover(_digest(a, keccak256(record)), signature) != signer) revert BadSignature();
  says: seal accepts a caller other than the owner only when the voucher recovers with ECDSA to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: site
  source: '0x10c64dfd5490899a15661954720306bbf2fd46bf'
  file: src/AllOne.sol
  line: 40
  has: The site decides who may seal, on which terms, and signs a voucher over every argument
  says: the voucher is the site's signature
  for:
  - what
- id: rotate
  source: '0x10c64dfd5490899a15661954720306bbf2fd46bf'
  file: src/AllOne.sol
  lines:
  - 338
  - 339
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner replaces the stored signer with setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x10c64dfd5490899a15661954720306bbf2fd46bf'
  fn: owner()(address)
  is: '0x02b165144c45f30452ccbbda356de42316b89626'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x02b165144c45f30452ccbbda356de42316b89626'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x02b165144c45f30452ccbbda356de42316b89626'
  min: 2035
  says: the owner has sent 2,035 transactions, so it is live
  for:
  - evidence-2
- id: signer
  call: '0x10c64dfd5490899a15661954720306bbf2fd46bf'
  fn: signer()(address)
  is: '0x0dc156627ac71472d79dae02e8c4cafdab4eeae7'
  says: the stored voucher key is set
  for:
  - action
- id: signercode
  code: '0x0dc156627ac71472d79dae02e8c4cafdab4eeae7'
  is: empty
  says: the signer's account has no code yet
  for:
  - notes
- id: signernonce
  nonce: '0x0dc156627ac71472d79dae02e8c4cafdab4eeae7'
  is: 0
  says: the signer has never sent a transaction; it signs off chain
  for:
  - notes
- id: locked
  call: '0x10c64dfd5490899a15661954720306bbf2fd46bf'
  fn: canvasesLocked()(bool)
  is: false
  says: the canvas count is not locked
  for:
  - notes
- id: pending
  call: '0x10c64dfd5490899a15661954720306bbf2fd46bf'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: paused
  call: '0x10c64dfd5490899a15661954720306bbf2fd46bf'
  fn: paused()(bool)
  is: false
  says: sealing is not paused
  for:
  - what
- id: canvases
  call: '0x10c64dfd5490899a15661954720306bbf2fd46bf'
  fn: canvases()(uint256)
  is: 100
  says: canvases 1 to 100 can be sealed
  for:
  - what
- id: c51
  call: '0x10c64dfd5490899a15661954720306bbf2fd46bf'
  fn: ownerOf(uint256)(address)
  args:
  - 51
  reverts_with: '0x7e2732890000000000000000000000000000000000000000000000000000000000000033'
  says: canvas 51 has no painting yet, so it can still be sealed
  for:
  - what
- id: held
  call: '0x0a12ec2889dd4f523ce433a760e07f08ea9c64b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x10c64dfd5490899a15661954720306bbf2fd46bf'
  is: 368
  says: the contract holds 368 Debits that sealers put into their paintings
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-10c64dfd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. All One 0x10c64dfd seals a canvas for a buyer only with a voucher whose
    signature recovers to the stored signer (AllOne.sol line 195), and the owner, a live account, can replace that
    key with setSigner or seal without a voucher: PQ-17, INFORMATIONAL. Sealing is live at the block (not paused,
    canvas 51 of 100 unsealed). The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: seal (src/AllOne.sol:195) lets a non-owner in only if ECDSA.recover equals the stored signer, and setSigner (338-341, onlyOwner) replaces it; owner live (7702, nonce 2,035), sealing open"
  claims: "40fceaedf8c28e325f98e4c1146f3d8ffb42efa06e427ca7d9aa700b6650a2ca"
- who: "skylenet:T-01a2634b-b3f1-7685-a800-e7ef96381b10, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: seal accepts only the owner or a voucher recovering to the stored signer (AllOne.sol:195); setSigner is owner-only and the owner is live (7702 delegation, 2,035 txs); sealing open and canvases unlocked"
  claims: "40fceaedf8c28e325f98e4c1146f3d8ffb42efa06e427ca7d9aa700b6650a2ca"
related: []
---

## What happens

Buyers seal a canvas and mint its painting with a voucher the site signs with ECDSA; the owner seals without one. Sealing is open: not paused, and canvas 51 of 100 is unsealed. If the signer's account takes real code, vouchers fail until the owner sets a new signer.

## Evidence

- [seal](https://etherscan.io/address/0x10c64dfd5490899a15661954720306bbf2fd46bf#code) accepts a caller other than the owner only if the voucher recovers to the stored signer.
- The [owner](https://etherscan.io/address/0x02b165144c45f30452ccbbda356de42316b89626), an account with an EIP-7702 delegation, can replace the signer with setSigner.

## Reviewer notes

### Mechanism

seal (src/AllOne.sol, lines 174-224) checks paused, the canvas number against canvases, that the canvas is unsealed, the voucher deadline, that the voucher key is unused, the layer, record and Debit counts and the payment, then at line 195 requires msg.sender == owner() or an EIP-712 Seal digest that ECDSA.recover maps to the stored signer. It then takes the sealer's Debits with Debits.safeTransferFrom (line 214, which needs the sealer's ownership and approval) and mints the painting. setSigner (lines 338-341, onlyOwner) replaces the signer. At block 26,438,999 the signer is 0x0dc1...eae7, an account with no code and nonce 0 (an off-chain signing key); the owner 0x02b1...9626 has an EIP-7702 delegation and nonce 2,035, so it is live; pendingOwner is unset. setCanvases can raise the canvas count until lockCanvases, which has not been called.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: line 195 calls ECDSA.recover only.
- Ruled out: a rated signature-rechecked issue: a voucher is used by its holder in the same seal call that pays and mints; nothing was given against it beforehand, and the deadline bounds it.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which calls the precompile with all gas.
- Ruled out: the owner's own seals: the owner passes by msg.sender, so its account taking real code does not affect them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
