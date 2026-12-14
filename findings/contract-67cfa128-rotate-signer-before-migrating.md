---
id: contract-67cfa128-rotate-signer-before-migrating
format: 2
title: Approved deposit signers stop counting once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer or the buyer moves that account to real code; the buyer can then approve a different
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a'
  code: bytecode
  code_url: https://etherscan.io/address/0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a#code
  proxy_of: '0xb35f87268ae12f97dfc508aef2045d102c6475ff'
  copies: 1
  upgradeable: 'yes'
  admin: '0x409062a018e3355f158f0d13df222e161df92d79'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve a replacement signer with a direct call before an approved signer's or your own account moves to
  real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xb35f87268ae12f97dfc508aef2045d102c6475ff'
  says: the implementation the proxy points to at the block is 0xb35f87268ae12f97dfc508aef2045d102c6475ff
  for:
  - proxy_of
- id: adminslot
  storage: '0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x409062a018e3355f158f0d13df222e161df92d79'
  says: the proxy's admin slot holds 0x409062a018e3355f158f0d13df222e161df92d79
  for:
  - admin
- id: admincode
  code: '0x409062a018e3355f158f0d13df222e161df92d79'
  is: delegation
  target: '0x612373d7003d694220f7800eeaf8e3924c0951d3'
  says: the admin account holds an EIP-7702 delegation to 0x612373d7003d694220f7800eeaf8e3924c0951d3
  for:
  - admin
- id: adminlive
  nonce: '0x409062a018e3355f158f0d13df222e161df92d79'
  min: 1
  says: the admin key has sent transactions (244) and is live
  for:
  - admin
- id: govcall
  call: '0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a'
  fn: getGovernance()(address)
  is: '0xe347b09bf389751ed1c190118ae7803cc3e6869e'
  says: the stored governance address is 0xe347b09bf389751ed1c190118ae7803cc3e6869e
  for:
  - notes
- id: govcode
  code: '0xe347b09bf389751ed1c190118ae7803cc3e6869e'
  is: empty
  says: the governance address is an EOA with no code
  for:
  - notes
- id: govlive
  nonce: '0xe347b09bf389751ed1c190118ae7803cc3e6869e'
  min: 1
  says: the governance key has sent transactions (45) and is live
  for:
  - notes
- id: noemerg
  storage: '0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a'
  slot: '0x3'
  is: 0
  says: no emergency admin is set and the pause flag stored beside it is clear
  for:
  - notes
- id: wethslot
  storage: '0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a'
  slot: '0x4'
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the deposit token stored in slot 4 is WETH
  for:
  - notes
- id: portalslot
  storage: '0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a'
  slot: '0x5'
  is: '0x49048044d57e1c92a77f79988d21fa8faf74e97e'
  says: the deposit portal stored in slot 5 is 0x49048044d57e1c92a77f79988d21fa8faf74e97e
  for:
  - evidence-2
- id: portalimpl
  storage: '0x49048044d57e1c92a77f79988d21fa8faf74e97e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x3863ab7f64b733cff85c8ff44a86601c568ca70'
  says: the stored portal is a proxy over implementation 0x03863ab7f64b733cff85c8ff44a86601c568ca70
  for:
  - notes
- id: portalver
  call: '0x49048044d57e1c92a77f79988d21fa8faf74e97e'
  fn: version()(string)
  is: 6.0.1
  says: the stored portal reports version 6.0.2
  for:
  - notes
- id: vercode
  code: '0x226f01fd8203132856fce11dbe3b1908764aee43'
  is: contract
  says: the fixed verifier the deposit path delegatecalls to is a deployed contract
  for:
  - notes
- id: verds
  call: '0x226f01fd8203132856fce11dbe3b1908764aee43'
  fn: getDomainSeperator(address)(bytes32)
  args:
  - '0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a'
  is: '0xf9f5044e16cf51cda6daebcdb20e4f37bcd0266d8d50a4aaa60f7458cf441b1f'
  says: the verifier builds an EIP-712 domain for this proxy and returns it
  for:
  - notes
- id: buyweth
  call: '0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a'
  data: '0xd6d5a2580000000000000000000000000000000000000000000000000000000000000084000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Use WETH
  says: the deposit function runs its checks and enforces the stored WETH token (a minimal order reverts with 'Use
    WETH')
  for:
  - notes
- id: setterok
  call: '0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a'
  data: '0x34dfa04f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  is: 0x
  says: 'the consent setter completes for the buyer''s own address without any signature: a direct call sets the
    approval'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: settergate
  call: '0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a'
  data: '0x34dfa04f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: User isn't sender
  says: a direct call from any other address than the buyer's own reverts, so only the buyer changes its list
  for:
  - action
  - evidence-1
  - what
- id: noncedead
  call: '0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a'
  data: '0x34dfa04f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afe9627'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: NonceErr
  says: 'the setter''s signature branch reverts with a nonce error at the block: every stored nonce reads zero and
    only this branch raises one'
  for:
  - notes
- id: noncegetter
  call: '0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a'
  fn: getSigNonce(address)(uint256)
  args:
  - '0xe347b09bf389751ed1c190118ae7803cc3e6869e'
  is: 0
  says: the stored signature nonce for the governance address reads zero
  for:
  - notes
- id: approv0
  call: '0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a'
  data: '0xd0ff4f85000000000000000000000000b9c3919c84fc0fd33c5851552ae1bd7f7240cc92000000000000000000000000b9c3919c84fc0fd33c5851552ae1bd7f7240cc92'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the approval list reads false for the study's recovered address 0xb9c3919c... against itself
  for:
  - evidence-3
- id: approv1
  call: '0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a'
  data: '0xd0ff4f85000000000000000000000000b9c3919c84fc0fd33c5851552ae1bd7f7240cc92000000000000000000000000e347b09bf389751ed1c190118ae7803cc3e6869e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the approval list reads false for the recovered address against the stored governance address
  for:
  - evidence-3
- id: approv2
  call: '0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a'
  data: '0xd0ff4f85000000000000000000000000e347b09bf389751ed1c190118ae7803cc3e6869e000000000000000000000000b9c3919c84fc0fd33c5851552ae1bd7f7240cc92'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the approval list reads false for the governance address against the recovered address
  for:
  - evidence-3
- id: buystr
  bytecode: '0xb35f87268ae12f97dfc508aef2045d102c6475ff'
  has: '0x427579207369676e6572206e6f7420617070726f766564'
  says: the deposit path carries the approval gate ('Buy signer not approved')
  for:
  - evidence-2
  - justification
  - what
- id: buyver
  bytecode: '0xb35f87268ae12f97dfc508aef2045d102c6475ff'
  has: '0x73226f01fd8203132856fce11dbe3b1908764aee43'
  says: the deposit path recovers the order's signer through the fixed verifier 0x226f01fd8203132856fce11dbe3b1908764aee43
  for:
  - what
- id: buytransfer
  bytecode: '0xb35f87268ae12f97dfc508aef2045d102c6475ff'
  has: '0x6323b872dd'
  says: the deposit path pulls the order's amount from the buyer with transferFrom
  for:
  - evidence-2
  - whose
- id: buywithdraw
  bytecode: '0xb35f87268ae12f97dfc508aef2045d102c6475ff'
  has: '0x632e1a7d4d'
  says: the pulled WETH is unwrapped with withdraw
  for:
  - evidence-2
- id: buydeposit
  bytecode: '0xb35f87268ae12f97dfc508aef2045d102c6475ff'
  has: '0x63e9e05c42'
  says: the unwrapped ETH is deposited through the portal's depositTransaction
  for:
  - evidence-2
- id: no1271
  bytecode: '0xb35f87268ae12f97dfc508aef2045d102c6475ff'
  has: '0x1626ba7e'
  absent: true
  says: the implementation's runtime code has no ERC-1271 signature check
  for:
  - what
- id: mapwrite
  bytecode: '0xb35f87268ae12f97dfc508aef2045d102c6475ff'
  has: '0x60066020908152604080832089851680855290835292819020805460ff1916891515908117909155'
  says: the consent setter writes the approval bool through the nested mapping keyed at slot 6
  for:
  - evidence-1
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a'
  is: 360000000000000
  says: the deposit helper holds 0.00036 ETH
  for:
  - evidence-3
  - whose
- id: wethbal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a'
  is: 0
  says: the deposit helper holds no WETH
  for:
  - evidence-3
  - whose
- id: oldimpl
  storage: '0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  at: 18848342
  is: '0x348a9ebab8de2456b1f208693e32093226c08313'
  says: at block 18,848,342, the last block the study saw this address used, the proxy ran a different implementation
  for:
  - notes
- id: failedtx
  tx: '0x97ecd9fd9fd440f11727fa71e03d6e39d8ba3b8681d2a1dbd31618f31488f96d'
  to: '0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a'
  ok: false
  says: the example transaction the study recorded for this address failed
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-67cfa128, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A WETH deposit helper behind a transparent proxy: the deposit path delegatecalls a stateless fixed
    verifier, recovers the order''s signer with the precompile, and requires that signer to be the buyer or an approved
    signer kept in this proxy''s own storage. The approved-signer list is written by a consent setter that any buyer
    calls directly, unsigned, so the key that signs deposits is replaceable by a direct call and the row''s root
    issue is the rotation one, not the upgrade-only one the study claimed: PQ-17 migration notice, INFORMATIONAL,
    impact liveness. The proxy''s admin is a live EOA with an EIP-7702 delegation and can replace the implementation;
    the study''s recovery leads and its failed example transaction belong to a previous implementation (the slot
    read differently at block 18,848,342). The card stays a candidate: the implementation''s code is unverified
    (bytecode-level reads). Corrections after the author''s runs were lost to outages: three consent-setter checks
    carried a short from address (0xaa) that the node refuses, rewritten full-width; an orphan ref check (a Sourcify
    URL without a commit hash) backing no sentence was removed; a Multicall3 call address lowercased; the reviewer
    notes were tightened under the character cap without changing any claim. The refuter re-read the bytecode paths,
    replayed the setter and getter behavior at the block, and agreed.'
- who: "reader-54"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim re-ran at the block: setter, getter, storage slots, bytecode markers and the admin delegation match; no other finding covers this address"
  claims: "6ee26c690d8e5d5d3c645963cd6112ad1feb76716794339f458dc22c1165bb8d"
related: []
---

## What happens

A deposit goes through only with a signature recovering to the order's buyer or an approved signer. The buyer replaces approved signers with a direct call, no upgrade needed. If a signer's or the buyer's account takes real code, its signatures stop until the buyer approves a replacement.

## Evidence

- [The consent setter](https://etherscan.io/address/0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a#code) writes approved signers into a stored list only the buyer's own address may change, by direct call.
- [The deposit path](https://etherscan.io/address/0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a#code) runs on a signature, pulls the buyer's WETH and deposits it unwrapped through the stored portal.
- At the block the [approval getter](https://etherscan.io/address/0x67cfa12859f18df8e7b2d3b2209e629cc5623b4a#code) read false for the study's recovered addresses, and the deposit helper held 0.00036 ETH and no WETH.

## Reviewer notes

### Mechanism

The proxy forwards to implementation 0xb35f87268ae12f97dfc508aef2045d102c6475ff (unverified runtime code) with nine selectors. The deposit function delegatecalls a stateless fixed verifier 0x226f01fd8203132856fce11dbe3b1908764aee43 (EIP-712 only) and recovers the order's signer with the precompile. It requires the signer to equal the order's buyer or approvals[buyer][signer] (slot 6), pulls WETH, unwraps it, and calls depositTransaction on the portal at slot 5. The consent setter (selector 0x34dfa04f) takes the buyer's address in its fourth word: with the branch word (eighth) zero it requires the caller to be that buyer and writes the bool through keccak(keccak(buyer, 6), signer); the eighth word nonzero means a signed consent, which checks a deadline and a per-buyer nonce that reads zero for every address at the block and is raised only by this dead branch, so a direct call is the working path. Governance (slot 2) controls only the pause and its own address; the emergency admin (slot 3) is unset. The proxy's admin, a live EOA with an EIP-7702 delegation, can replace the implementation. The study's recovery leads belong to the previous implementation (the slot read differently at block 18,848,342).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: both ERC-1271 selectors (0x1626ba7e, 0x20c13b0b) are absent from the runtime code; the deposit path recovers with the precompile only.
- Ruled out: A fixed 3,000-gas recovery (PQ-14): the code hands the precompile all remaining gas, and the dossier lists no replay for this family.
- Ruled out: The trusted keys living in the verifier: the fixed verifier computes the EIP-712 digest and reads no storage; the approval list lives in this proxy's storage.
- Ruled out: Governance or the emergency admin replacing an approval: only the consent setter writes the approval mapping; governance controls the pause and its own address.
- Ruled out: A signed shortcut beside a direct call (PQ-19): the deposit always requires a signature, so there is no direct deposit to fall back on; the stored-key case is the approved-signer list, which a direct call does reach.
- Ruled out: A signature another party holds and this contract checks later (PQ-15): the order's signature is recovered and consumed in the same call that pulls the WETH.
- Ruled out: The address not being in use: the study saw it called (a failed example transaction and 34 recovery leads, December 2023), its paths are open, and it holds dust.

### Questions

- Whether any approvals were ever set in the registry needs event logs: the pairs checked at the block all read false.
- The transaction that installed the current implementation was not read; the implementation slot differs between block 18,848,342 and the finding's block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
