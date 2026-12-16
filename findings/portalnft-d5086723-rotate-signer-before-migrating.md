---
id: portalnft-d5086723-rotate-signer-before-migrating
format: 2
title: Voucher signer must rotate its key before moving its account to real code
status: confirmed
severity: INFORMATIONAL
justification: A voucher is checked with ECDSA against the bouncer role; the owner can add a bouncer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd50867235f581571aff942bb3433abcac6618d54'
  name: PortalNft
  code: verified
  code_url: https://etherscan.io/address/0xd50867235f581571aff942bb3433abcac6618d54#code
  copies: 1
  upgradeable: 'no'
  admin: '0xae3eace7d708881d1f439ee41d733297f38a328e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xd50867235f581571aff942bb3433abcac6618d54'
  file: contracts/PortalNft.sol
  line: 31
  has: contract PortalNft is ERC1155Bouncer {
  says: the contract declaration
  for:
  - name
- id: vm
  source: '0xd50867235f581571aff942bb3433abcac6618d54'
  file: contracts/PortalNft.sol
  line: 113
  has: function voucherMint(NFTVoucher calldata voucher, uint numberOfTokens) external payable whenNotPaused {
  says: voucherMint takes a voucher and carries the whenNotPaused guard
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xd50867235f581571aff942bb3433abcac6618d54'
  file: contracts/utils/OffchainBouncer.sol
  lines:
  - 44
  - 47
  has: return ECDSA.recover(digest, voucher.signature);
  says: the whole of _verify returns the ECDSA recovery of the voucher signature
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xd50867235f581571aff942bb3433abcac6618d54'
  file: contracts/PortalNft.sol
  line: 116
  has: require(hasRole(BOUNCER_ROLE, signer), "signature invalid");
  says: the recovered signer must hold the bouncer role
  for:
  - evidence-1
  - justification
  - what
- id: addb
  source: '0xd50867235f581571aff942bb3433abcac6618d54'
  file: contracts/utils/OffchainBouncer.sol
  line: 25
  has: function addBouncer(address bouncer_) external onlyOwner {
  says: addBouncer is guarded by onlyOwner
  for:
  - justification
- id: owner
  call: '0xd50867235f581571aff942bb3433abcac6618d54'
  fn: owner()(address)
  is: '0xAE3eACE7d708881D1f439Ee41d733297f38a328e'
  says: the owner at the block
  for:
  - justification
- id: paused
  call: '0xd50867235f581571aff942bb3433abcac6618d54'
  fn: paused()(bool)
  is: true
  says: paused() reads true
  for:
  - what
- id: grant
  logs: '0xd50867235f581571aff942bb3433abcac6618d54'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xe4115595bf7ae7cb05bc1951822961d8747bf58987ea2e3c7e4c3ff109c676a5'
  - '0x0000000000000000000000005ff5b84613452cad1d8b2e309a9d65b6271567b6'
  from: 14007971
  to: 14007971
  count: 1
  says: one RoleGranted log of the bouncer role to this account in block 14,007,971
  for:
  - what
- id: hasrole
  call: '0xd50867235f581571aff942bb3433abcac6618d54'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe4115595bf7ae7cb05bc1951822961d8747bf58987ea2e3c7e4c3ff109c676a5'
  - '0x5ff5b84613452cad1d8b2e309a9d65b6271567b6'
  is: true
  says: the account still holds the bouncer role at the block
  for:
  - what
- id: hcode
  code: '0x5ff5b84613452cad1d8b2e309a9d65b6271567b6'
  is: empty
  says: the account has no code
  for:
  - what
- id: hnonce
  nonce: '0x5ff5b84613452cad1d8b2e309a9d65b6271567b6'
  is: 0
  says: the account has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xd5086723, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A voucher is checked with ECDSA against the bouncer role; the owner can
    add a bouncer.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: voucherMint (PortalNft.sol:113-116) recovers signer via ECDSA.recover (OffchainBouncer.sol:46), needs BOUNCER_ROLE; paused() reads true; bouncer 0x5ff5... has no code, nonce 0."
  claims: "d2aadf7b5241aed910c20367274eea8a2e6dea84964ff7cdb0feb1157dd00b0b"
related: []
---

## What happens

voucherMint recovers a voucher's signer with ECDSA and requires that signer to hold the bouncer role. A bouncer read from the role logs has no code and has sent no transaction. voucherMint is blocked while paused; paused() reads true.

## Evidence

- [voucherMint](https://etherscan.io/address/0xd50867235f581571aff942bb3433abcac6618d54#code) recovers the voucher signer with ECDSA and requires the bouncer role.

## Reviewer notes

### Mechanism

vm shows voucherMint taking a voucher and the pause guard; ecdsa shows the signer recovered with ECDSA; role shows the role requirement; addb and owner show the owner-guarded setter and the owner read; grant, hasrole, hcode, hnonce read one bouncer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Check ecdsa covers all of _verify, which returns the ECDSA recovery.
- Ruled out: Not read: a complete list of bouncers; only the first grant of the role was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
