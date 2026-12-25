---
id: router-7cab80b6-signer-quorum
format: 2
title: "ALBT bridge router mints and unlocks on two of three ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged member keys mint and unlock tokens; members can also sign new code, so two of them can fix it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4"
  name: "Router"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the members sign in code that checks post-quantum signatures, before their keys can be forged."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x0468531e2b17f03639dc5dac5eb9c534e576565c"
  file: "contracts/libraries/LibGovernance.sol"
  lines: [83, 84]
  has: "address signer = ECDSA.recover(_ethHash, _signatures[i]);"
  says: "each signature is recovered with ECDSA and the signer must be in the member set"
  for:
  - evidence-1
  - what
- id: "quorum"
  source: "0x0468531e2b17f03639dc5dac5eb9c534e576565c"
  file: "contracts/facets/RouterFacet.sol"
  lines: [51, 56]
  has: "require(_n > members / 2, \"Governance: Invalid number of signatures\");"
  says: "unlock and mint need signatures from more than half of the members"
  for:
  - evidence-1
  - what
- id: "unlock"
  source: "0x0468531e2b17f03639dc5dac5eb9c534e576565c"
  file: "contracts/facets/RouterFacet.sol"
  lines: [163, 165]
  has: "IERC20(_nativeToken).safeTransfer(_receiver, _amount);"
  says: "unlock releases locked tokens to the bridge user after the members' signatures are validated"
  for:
  - evidence-1
  - what
- id: "mint"
  source: "0x0468531e2b17f03639dc5dac5eb9c534e576565c"
  file: "contracts/facets/RouterFacet.sol"
  lines: [283, 289]
  has: "validateAndStoreTx(_nativeChain, ethHash, _signatures);"
  says: "mint validates the members' signatures before minting wrapped tokens"
  for:
  - evidence-1
  - what
- id: "rotate"
  source: "0x975a7574713e77e5f7ea990cee1f2941440a5619"
  file: "contracts/facets/GovernanceFacet.sol"
  lines: [34, 51]
  has: "LibGovernance.updateMember(_account, _status);"
  says: "updateMember adds or removes a member once a majority of members has signed"
  for:
  - evidence-2
- id: "route-rotate"
  call: "0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4"
  fn: "facetAddress(bytes4)(address)"
  args: ["0x9b6af648"]
  is: "0x975a7574713e77e5f7ea990cee1f2941440a5619"
  says: "updateMember runs GovernanceFacet at this diamond"
  for:
  - evidence-2
- id: "count"
  call: "0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4"
  fn: "membersCount()(uint256)"
  is: "3"
  says: "the member set has 3 members, so 2 signatures are needed"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "m0"
  call: "0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4"
  fn: "memberAt(uint256)(address)"
  args: ["0"]
  is: "0x3624a54f7295bda9799c2719db592cd31208263a"
  says: "the first member"
  for:
  - evidence-2
- id: "cut"
  source: "0x038b104e914a8b64d9d704cabb9c05c0dcf99a4c"
  file: "contracts/facets/DiamondCutFacet.sol"
  lines: [25, 28]
  has: "LibGovernance.validateSignatures(ethHash, _signatures);"
  says: "a code change (diamondCut) also needs a majority of member signatures"
  for:
  - justification
  - action
- id: "m1"
  call: "0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4"
  fn: "memberAt(uint256)(address)"
  args: [1]
  is: "0x6e5575c580325cb6c49f64cc4f86f51b917b85f4"
  says: "the second member"
  for:
  - notes
- id: "m2"
  call: "0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4"
  fn: "memberAt(uint256)(address)"
  args: [2]
  is: "0xc394c47ada834720f8acc11f50ce93827a2f6437"
  says: "the third member"
  for:
  - notes
- id: "m1-nonce"
  nonce: "0x6e5575c580325cb6c49f64cc4f86f51b917b85f4"
  is: 5
  says: "the second member is a key that has sent 5 transactions"
  for:
  - notes
  - justification
- id: "fee"
  call: "0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4"
  fn: "serviceFee()(uint256)"
  is: "115792089237316195423570985008687907853269984665640564039457584007913129639935"
  says: "the service fee is the largest uint256, so lock and burn cannot pay it"
  for:
  - notes
- id: "albt-supply"
  call: "0x00a8b738e453ffd858a7edf03bccfe20412f0eb0"
  fn: "totalSupply()(uint256)"
  is: "1000000000000000000000000000"
  says: "ALBT's whole supply is 1e27 units, below the service fee"
  for:
  - notes
- id: "albt-held"
  call: "0x00a8b738e453ffd858a7edf03bccfe20412f0eb0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4"]
  is: 0
  says: "the router holds no ALBT, so it cannot pay a removed member's fees"
  for:
  - evidence-2
- id: "usdc-held"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4"]
  is: 0
  says: "the router holds no USDC either; its last token transfers were in 2023"
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two of three member keys mint and release with ECDSA and no pause; the same majority signs diamond cuts, so a fix needs several parties: MEDIUM fits. Holdings and fee read as stated."
  claims: "d0aaef1cb0b711c8667397a66874b222431be4d5b75462a79dda3b6a2b5f96e7"
related:
- router-7cab80b6-rotate-signer-before-migrating
---

## What happens

This bridge mints and releases tokens when more than half of its three members sign with ECDSA. The same signatures change its members and its code. A quantum attacker who derives two keys can mint, unlock and take over the bridge.

## Evidence

- [unlock and mint](https://etherscan.io/address/0x0468531e2b17f03639dc5dac5eb9c534e576565c#code) need signatures from more than half of the members, each recovered with ECDSA and checked against the set.
- [updateMember](https://etherscan.io/address/0x975a7574713e77e5f7ea990cee1f2941440a5619#code) adds a member on a majority's signatures; removing one first pays its unclaimed ALBT fees, which the bridge lacks.

## Reviewer notes

### Mechanism

unlock and mint (RouterFacet) are guarded by onlyValidSignatures (more than half of membersCount, lines 51-56), then validateAndStoreTx calls LibGovernance.validateSignatures, which recovers each signature with ECDSA.recover and requires isMember (LibGovernance.sol lines 80-90); hashesUsed blocks replays. updateMember (GovernanceFacet), diamondCut (DiamondCutFacet), setServiceFee (FeeCalculatorFacet), setExternalFee/Address and the UtilityFacet token actions use the same majority check over the same governance.storage member set, with an administrative nonce. serviceFee is 2^256-1, larger than the ALBT supply of 1e27, so lock, burn and burnAndTransfer, which pull serviceFee in ALBT from the caller, revert; setServiceFee with a majority reopens them. The signed paths (unlock, mint, governance) have no pause or flag and are open. Rated MEDIUM (exposure rubric, step 3): the members can sign in new code (the diamond cut), which takes several parties.

### Checks

- eth_getCode at block 26,700,000: 4,279 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4: verified, name Router
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: the three members are keys without code (nonces 0, 5 and 0); serviceFee exceeds ALBT's supply; the router holds no ALBT, USDC, EJS, UDO, IXS, EWTB or LINK, the tokens it moved most, the last at block 16,933,205. Unlock can release only what is locked, today nothing; mint still creates wrapped tokens.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; added the member, fee and holding checks.
