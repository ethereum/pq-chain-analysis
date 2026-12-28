---
id: contract-e2ca7fa2-fixed-signer
format: 2
title: NFTs2Me collection's fixed protocol-fee signer cannot be replaced
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, creators lose the fee waiver and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xe2ca7fa2100e2b70ec78f5baa112748241509326'
  name: "N2MERC721NS"
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xe2ca7fa2100e2b70ec78f5baa112748241509326#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: null
  admin: '0x152b7a45f03fc9b7b1fc85103873ffcc239681b5'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
unfixed: third-party
action: Keep signer 0x0000...cbc9 free of real code while its signatures are needed; a 7702 delegation still works.
evidence_level: source
checks:
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe2ca7fa2100e2b70ec78f5baa112748241509326'
  is: '1000000000000000'
  says: the collection holds 0.001 ETH
  for:
  - evidence-3
- id: clone
  bytecode: '0xe2ca7fa2100e2b70ec78f5baa112748241509326'
  has: 363d730000000000ba1808c68a4828261d14f36ccc07db5af4
  says: the clone delegates to the N2MERC721NS implementation
  for:
  - what
- id: signer-decl
  source: '0x0000000000ba1808c68a4828261d14f36ccc07db'
  file: Storage.sol
  line: 99
  has: address internal constant N2M_SIGNER = 0x00000000156D54b85de04c897356026a5ff2cBc9;
  says: the signer is a constant
  for:
  - what
  - evidence-2
  - justification
- id: recover
  source: '0x0000000000ba1808c68a4828261d14f36ccc07db'
  file: Common.sol
  line: 312
  has: if (signer != N2M_SIGNER) _revert(SignatureMismatch.selector);
  says: removeProtocolFee needs that signer
  for:
  - what
  - evidence-1
  - justification
  - action
- id: mint
  source: '0x0000000000ba1808c68a4828261d14f36ccc07db'
  file: NSMinting.sol
  line: 418
  has: if (signer != N2M_SIGNER && signer != owner()) _revert(SignatureMismatch.selector);
  says: signed mints accept the signer or the owner
  for:
  - what
  - evidence-1
- id: signer-code
  code: '0x00000000156d54b85de04c897356026a5ff2cbc9'
  is: empty
  says: the signer has no code
  for:
  - evidence-2
  - action
- id: signer-nonce
  nonce: '0x00000000156d54b85de04c897356026a5ff2cbc9'
  is: 0
  says: the signer has never sent a transaction
  for:
  - evidence-2
- id: fee
  call: '0xe2ca7fa2100e2b70ec78f5baa112748241509326'
  fn: protocolFee()(uint256)
  is: 500000000000000
  says: the collection still charges the protocol fee
  for:
  - evidence-3
  - what
- id: owner
  call: '0xe2ca7fa2100e2b70ec78f5baa112748241509326'
  fn: owner()(address)
  is: '0x152b7a45f03fc9b7b1fc85103873ffcc239681b5'
  says: the collection's owner
  for:
  - evidence-3
  - notes
- id: withdraw-owner
  call: '0xe2ca7fa2100e2b70ec78f5baa112748241509326'
  data: '0x3ccfd60b'
  says: withdraw succeeds from the owner
  for:
  - evidence-3
  - notes
  from: '0x152b7a45f03fc9b7b1fc85103873ffcc239681b5'
  is: 0x
- id: withdraw-other
  call: '0xe2ca7fa2100e2b70ec78f5baa112748241509326'
  data: '0x3ccfd60b'
  says: and is refused for anyone else
  for:
  - evidence-3
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: "who-sends"
  source: "0x0000000000ba1808c68a4828261d14f36ccc07db"
  file: "Common.sol"
  line: 296
  has: "function removeProtocolFee(bytes calldata signature, uint256 fee, address feeReceiver) external payable override {"
  says: "removeProtocolFee doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- who: skylenet:T-01a25beb-24ce-715d-b647-980772a81fba (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed path requires the fixed signer key; migrating that key to code stops the route. Checks re-read on chain match the card."
  claims: "b9a359ecd904374022635535b11c8c17794077aadc8a800497d185677c8171b5"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the fee waiver's constant signer (code-less, unused), the owner's alternative signature path and the owner-only withdraw exercised both ways are read in verified source"
  claims: "293d5330751d813531a48e4d78d136d0ae8a58b0d3c2a6e9c90a3229d22f9c72"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constant N2M signer in shared code (source check with its address, codeless, never sent); only the fee waiver is lost, no funds behind it; third-party holds (the `eip` ref is skipped, a record)"
  claims: "ab3674e89bb5e24ddea528dfc18d7da5710fc950a0f91e75bbf93fca4096fcd8"
related:
- contract-833bc44d-fixed-signer
---

## What happens

This NFTs2Me collection drops its protocol fee only with an ECDSA signature from a signer fixed in the shared code. If that signer's account takes real code, creators lose the waiver for good and can't make it vouch. Mints the owner signed and the owner's withdraw keep working.

## Evidence

- [removeProtocolFee](https://etherscan.io/address/0x0000000000ba1808c68a4828261d14f36ccc07db#code) recovers a signature and reverts unless it is the constant N2M_SIGNER; signed mints accept it or the owner.
- [N2M_SIGNER](https://etherscan.io/address/0x0000000000ba1808c68a4828261d14f36ccc07db#code) is a constant with no setter; the signer has no code and has never sent a transaction.
- The [collection](https://etherscan.io/address/0xe2ca7fa2100e2b70ec78f5baa112748241509326) still charges the protocol fee, holds 0.001 ETH, and withdraw succeeds for its owner only.

## Reviewer notes

### Mechanism

A minimal-proxy clone of N2MERC721NS 0x0000000000ba1808c68a4828261d14f36ccc07db (THE DED RASTAS, 62 of 474 minted). removeProtocolFee (Common.sol 297-312) recovers an eth-signed hash and requires N2M_SIGNER, a constant (Storage.sol 99). mintWhitelist (NSMinting.sol 418) accepts N2M_SIGNER or owner(). The owner 0x152b7a45f03fc9b7b1fc85103873ffcc239681b5 is an EOA with an EIP-7702 delegation. Amended text: creators need the key's signature and lose the fee waiver when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,590,000. The same code and signer are on file as contract-833bc44d-fixed-signer.
- Ruled out: locked funds: withdraw succeeds from the owner.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source and on-chain calls (task #557, row 96 of the post-snapshot proxy rows of #524).
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
