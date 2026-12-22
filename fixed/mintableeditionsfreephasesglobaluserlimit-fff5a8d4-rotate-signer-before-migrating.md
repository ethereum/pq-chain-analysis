---
id: mintableeditionsfreephasesglobaluserlimit-fff5a8d4-rotate-signer-before-migrating
format: 2
title: Mint allowlist signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the allowlist key moves to real code; the admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfff5a8d4e06207ccab75576bd6c1971eda1fe284'
  name: MintableEditionsFreePhasesGlobalUserLimit
  code: verified
  code_url: https://etherscan.io/address/0xab65cc7498707db06a8d889476ea0ba1300848df#code
  proxy_of: '0xab65cc7498707db06a8d889476ea0ba1300848df'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5be6258ef0909206bee8a1bb30d7213c23f1e900'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the allowlist signer with setAllowlistSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: init
  storage: '0xfff5a8d4e06207ccab75576bd6c1971eda1fe284'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized
  for:
  - notes
- id: src-bypass
  source: '0xab65cc7498707db06a8d889476ea0ba1300848df'
  file: MintableEditionsFreePhasesGlobalUserLimit.sol
  lines:
  - 2420
  - 2422
  has: 'require(requiredSigner != address(0), "ME-17: invalid phase id");'
  says: a caller without the admin role needs the phase's allowlist signer to be set
  for:
  - evidence-1
  - what
- id: src-match
  source: '0xab65cc7498707db06a8d889476ea0ba1300848df'
  file: MintableEditionsFreePhasesGlobalUserLimit.sol
  line: 2478
  has: 'require(_requiredSigner == _getMessageSigner(_data, _signature), "ME-14: invalid signature");'
  says: the recovered address must equal the phase's allowlist signer
  for:
  - evidence-1
  - justification
  - what
- id: src-recover
  source: '0xab65cc7498707db06a8d889476ea0ba1300848df'
  file: MintableEditionsFreePhasesGlobalUserLimit.sol
  line: 2508
  has: return ecrecover(_hash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: src-set
  source: '0xab65cc7498707db06a8d889476ea0ba1300848df'
  file: MintableEditionsFreePhasesGlobalUserLimit.sol
  lines:
  - 2347
  - 2353
  has: phases_[_phaseId].allowlistSigner = _signer;
  says: setAllowlistSigner, admin only, replaces a phase's signer
  for:
  - action
  - evidence-2
  - justification
- id: src-maxset
  source: '0xab65cc7498707db06a8d889476ea0ba1300848df'
  file: MintableEditionsFreePhasesGlobalUserLimit.sol
  line: 2273
  has: function setMaxSupplies(AssetAmount[] calldata _maxSupplies) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin can change max supplies
  for:
  - what
- id: phase2
  call: '0xfff5a8d4e06207ccab75576bd6c1971eda1fe284'
  fn: phases_(uint256)(uint256,uint256,address)
  args:
  - 2
  is:
  - 0
  - 0
  - '0x21D28865Ac8682e58e3FD17C3438729b10757D8f'
  says: phase 2 has no start or end and an allowlist signer
  for:
  - what
- id: phase3
  call: '0xfff5a8d4e06207ccab75576bd6c1971eda1fe284'
  fn: phases_(uint256)(uint256,uint256,address)
  args:
  - 3
  is:
  - 0
  - 0
  - '0x21D28865Ac8682e58e3FD17C3438729b10757D8f'
  says: phase 3 has no start or end and the same signer
  for:
  - what
- id: max1
  call: '0xfff5a8d4e06207ccab75576bd6c1971eda1fe284'
  fn: maxSupply_(uint256)(uint256)
  args:
  - 1
  is: 601
  says: asset 1 has max supply 601
  for:
  - what
- id: supply1
  call: '0xfff5a8d4e06207ccab75576bd6c1971eda1fe284'
  fn: totalSupply(uint256)(uint256)
  args:
  - 1
  is: 600
  says: 600 of asset 1 are minted
  for:
  - what
- id: signer-code
  code: '0x21d28865ac8682e58e3fd17c3438729b10757d8f'
  is: empty
  says: the allowlist signer has no code
  for:
  - notes
- id: admin-role
  call: '0xfff5a8d4e06207ccab75576bd6c1971eda1fe284'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x6e299370dadda3c9e7bf7f1152d06523a9524de2'
  is: true
  says: this account holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: admin-code
  code: '0x6e299370dadda3c9e7bf7f1152d06523a9524de2'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-2
  - justification
- id: admin-nonce
  nonce: '0x6e299370dadda3c9e7bf7f1152d06523a9524de2'
  min: 1
  says: the admin has sent transactions
  for:
  - notes
- id: no1271
  bytecode: '0xab65cc7498707db06a8d889476ea0ba1300848df'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the implementation
  for:
  - what
- id: no1271oz
  bytecode: '0xab65cc7498707db06a8d889476ea0ba1300848df'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the implementation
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
- who: r-fff5a8d4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Initialized proxy (row added for the locked implementation 0xab65cc74) running verified MintableEditionsFreePhasesGlobalUserLimit:
    mint phases 2 and 3 never end and accept signatures from the allowlist key 0x21d2... (no code), checked with
    ECDSA. The admin role, held by a live account with no code, can replace it with setAllowlistSigner. The path
    is open but nearly used up (1 of 601 tokens of asset 1 left; the admin can raise caps). Migration notice under
    PQ-17, INFORMATIONAL (re-rated from the study''s LOW). No ERC-1271 selector in either form. The refuter agreed
    on every part; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs ecrecover==phase allowlistSigner for non-admins (lines 2420-2422, 2478, 2508); phases 2-3 open with no end, 600 of 601 minted; admin EOA can call setAllowlistSigner (2347-2353)"
  claims: "87693b1c81bfff6ecf8adc7cbe7870e0e0b09d8c22c4d4ea01d23baf4546f12b"
related: []
---

## What happens

Phases 2 and 3 of this edition mint to anyone with a message signed by one allowlist key, checked with ECDSA. They never end; 1 of 601 tokens is left and the admin can add more. If that key's account takes real code, its signatures fail and only the admin mints. An EIP-7702 delegation still works.

## Evidence

- [mint](https://etherscan.io/address/0xab65cc7498707db06a8d889476ea0ba1300848df#code) requires the phase's allowlist signer to equal the address ecrecover returns, unless the caller is an admin.
- [setAllowlistSigner](https://etherscan.io/address/0xab65cc7498707db06a8d889476ea0ba1300848df#code) lets the admin role replace a phase's signer; an externally owned account holds that role.

## Reviewer notes

### Mechanism

The proxy runs MintableEditionsFreePhasesGlobalUserLimit v1.1 and is initialized (slot 0 is 1). mint checks the phase window (line 2418); a caller without DEFAULT_ADMIN_ROLE needs a non-zero phase allowlistSigner (2420-2422) and a signature whose ecrecover result equals it (2478, 2508), over an eth_sign hash of chain id, this address, phase, recipient, ids, amounts and data. Phases 2 and 3 hold signer 0x21d28865ac8682e58e3fd17c3438729b10757d8f with start and end zero, so they are always open; phases 0, 1 and 4 to 12 have no signer. Asset 1 has max supply 601 and supply 600, with 3 per user; setMaxSupplies (admin) can raise caps. setAllowlistSigner and setPhases (admin only, lines 2347-2353, 2288) replace the signer. DEFAULT_ADMIN_ROLE is held by 0x6e299370dadda3c9e7bf7f1152d06523a9524de2, an EOA with 340 transactions, granted at deployment; the role's admin is itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither the proxy nor the implementation code contains 0x1626ba7e or 0x0b135d3f.
- Ruled out: an unused address: the proxy is initialized and its phases and supply are set; the implementation itself is locked by its constructor.
- Ruled out: a closed path: phases 2 and 3 have no end time and one token of asset 1 remains; the admin can also raise the cap.
- Ruled out: a gas amount fixed in code: _recover uses Solidity's ecrecover, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
