---
id: router-7cab80b6-rotate-signer-before-migrating
format: 2
title: 'Bridged tokens lock if two of a bridge''s three members take real code'
status: confirmed
severity: HIGH
justification: 'Users can''t make a member vouch; if two move, releases stop for good unless the members sign an upgrade first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4'
  name: Router
  code: verified
  code_url: https://etherscan.io/address/0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Add a new key with majority-signed updateMember, and fund the old member's unclaimed ALBT fees before removing
  it.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0468531e2b17f03639dc5dac5eb9c534e576565c'
  file: contracts/libraries/LibGovernance.sol
  lines:
  - 83
  - 84
  has: address signer = ECDSA.recover(_ethHash, _signatures[i]);
  says: each signature is recovered with ECDSA and the signer must be in the member set
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x0468531e2b17f03639dc5dac5eb9c534e576565c'
  file: contracts/facets/RouterFacet.sol
  lines:
  - 51
  - 56
  has: 'require(_n > members / 2, "Governance: Invalid number of signatures");'
  says: unlock and mint need signatures from more than half of the members
  for:
  - evidence-1
  - what
- id: unlock
  source: '0x0468531e2b17f03639dc5dac5eb9c534e576565c'
  file: contracts/facets/RouterFacet.sol
  lines:
  - 163
  - 165
  has: IERC20(_nativeToken).safeTransfer(_receiver, _amount);
  says: unlock releases locked tokens to the bridge user after the members' signatures are validated
  for:
  - evidence-1
  - what
  - whose
- id: mint
  source: '0x0468531e2b17f03639dc5dac5eb9c534e576565c'
  file: contracts/facets/RouterFacet.sol
  lines:
  - 283
  - 289
  has: validateAndStoreTx(_nativeChain, ethHash, _signatures);
  says: mint validates the members' signatures before minting wrapped tokens
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x975a7574713e77e5f7ea990cee1f2941440a5619'
  file: contracts/facets/GovernanceFacet.sol
  lines:
  - 34
  - 51
  has: LibGovernance.updateMember(_account, _status);
  says: updateMember adds or removes a member once a majority of members has signed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cut
  source: '0x038b104e914a8b64d9d704cabb9c05c0dcf99a4c'
  file: contracts/facets/DiamondCutFacet.sol
  lines:
  - 25
  - 28
  has: LibGovernance.validateSignatures(ethHash, _signatures);
  says: a code change (diamondCut) also needs a majority of member signatures
  for:
  - what
- id: feeset
  source: '0x518b7df876f08d1848390cf5d54d99f29c170e50'
  file: contracts/facets/FeeCalculatorFacet.sol
  lines:
  - 39
  - 47
  has: fcs.serviceFee = _serviceFee;
  says: setServiceFee sets the service fee once a majority of members has signed
  for:
  - evidence-3
  - what
- id: lockfee
  source: '0x0468531e2b17f03639dc5dac5eb9c534e576565c'
  file: contracts/facets/RouterFacet.sol
  line: 105
  has: IERC20(rs.albtToken).safeTransferFrom(msg.sender, address(this), fcs.serviceFee);
  says: lock pulls the service fee in ALBT from the caller
  for:
  - evidence-3
- id: route-unlock
  call: '0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x997bca73'
  is: '0x0468531e2b17f03639dc5dac5eb9c534e576565c'
  says: unlock runs RouterFacet at this diamond
  for:
  - evidence-1
- id: route-mint
  call: '0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x323d85a2'
  is: '0x0468531e2b17f03639dc5dac5eb9c534e576565c'
  says: mint runs RouterFacet at this diamond
  for:
  - evidence-1
- id: route-rotate
  call: '0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x9b6af648'
  is: '0x975a7574713e77e5f7ea990cee1f2941440a5619'
  says: updateMember runs GovernanceFacet at this diamond
  for:
  - action
  - evidence-2
  - justification
- id: route-fee
  call: '0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x1a740795'
  is: '0x518b7df876f08d1848390cf5d54d99f29c170e50'
  says: setServiceFee runs FeeCalculatorFacet at this diamond
  for:
  - evidence-3
- id: count
  call: '0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4'
  fn: membersCount()(uint256)
  is: '3'
  says: the member set has 3 members, so 2 signatures are needed
  for:
  - evidence-2
  - what
- id: m0
  call: '0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4'
  fn: memberAt(uint256)(address)
  args:
  - '0'
  is: '0x3624a54f7295bda9799c2719db592cd31208263a'
  says: the first member
  for:
  - evidence-2
- id: m1
  call: '0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4'
  fn: memberAt(uint256)(address)
  args:
  - '1'
  is: '0x6e5575c580325cb6c49f64cc4f86f51b917b85f4'
  says: the second member
  for:
  - evidence-2
- id: m2
  call: '0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4'
  fn: memberAt(uint256)(address)
  args:
  - '2'
  is: '0xc394c47ada834720f8acc11f50ce93827a2f6437'
  says: the third member
  for:
  - evidence-2
- id: c0
  code: '0x3624a54f7295bda9799c2719db592cd31208263a'
  is: empty
  says: the first member has no code
  for:
  - notes
- id: c1
  code: '0x6e5575c580325cb6c49f64cc4f86f51b917b85f4'
  is: empty
  says: the second member has no code
  for:
  - notes
- id: c2
  code: '0xc394c47ada834720f8acc11f50ce93827a2f6437'
  is: empty
  says: the third member has no code
  for:
  - notes
- id: n1
  nonce: '0x6e5575c580325cb6c49f64cc4f86f51b917b85f4'
  is: 5
  says: the second member has sent transactions
  for:
  - notes
- id: fee
  call: '0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4'
  fn: serviceFee()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the service fee is 2^256-1
  for:
  - evidence-3
- id: supply
  call: '0x00a8b738e453ffd858a7edf03bccfe20412f0eb0'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the ALBT supply is far below the service fee, so nobody can pay it
  for:
  - evidence-3
- id: albt
  call: '0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4'
  fn: albtToken()(address)
  is: '0x00a8b738e453ffd858a7edf03bccfe20412f0eb0'
  says: the fee token is ALBT
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4'
  is: '0'
  says: the bridge holds no ETH
  for:
  - notes
- id: albtbal
  call: '0x00a8b738e453ffd858a7edf03bccfe20412f0eb0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4'
  is: '0'
  says: the bridge holds no ALBT
  for:
  - notes
- id: c-remove-pays
  source: '0x975a7574713e77e5f7ea990cee1f2941440a5619'
  file: contracts/facets/GovernanceFacet.sol
  lines:
  - 44
  - 46
  has: IERC20(rs.albtToken).safeTransfer(_account, claimableFees);
  says: removing a member first transfers its unclaimed ALBT fees from the bridge
  for:
  - action
  - evidence-2
- id: c-claimed1
  call: '0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4'
  fn: claimedRewardsPerAccount(address)(uint256)
  args:
  - '0x6e5575c580325cb6c49f64cc4f86f51b917b85f4'
  is: '0'
  says: the second member has claimed nothing, so its removal would pay it a positive amount
  for:
  - action
  - evidence-2
- id: c-albt0
  call: '0x00a8b738e453ffd858a7edf03bccfe20412f0eb0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4'
  is: '0'
  says: the bridge holds no ALBT
  for:
  - action
  - evidence-2
- id: c-albt-reverts
  call: '0x00a8b738e453ffd858a7edf03bccfe20412f0eb0'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x6e5575c580325cb6c49f64cc4f86f51b917b85f4'
  - '1'
  from: '0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4'
  reverts_with: 'ERC20: transfer amount exceeds balance'
  says: an ALBT transfer from the bridge reverts, so the removal's fee payment reverts
  for:
  - action
  - evidence-2
- id: "who-sends"
  source: "0x0468531e2b17f03639dc5dac5eb9c534e576565c"
  file: "contracts/facets/RouterFacet.sol"
  lines: [146, 156]
  has: "onlyValidSignatures(_signatures.length)"
  says: "unlock has no gate on its sender, only on the number of signatures"
  for:
  - what
  - justification
  - notes
- id: "x-usdc-held"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7cab80b6facd52a0f3e044d8bfc43d0ad6d258f4"]
  is: 0
  says: "the router holds no USDC either; its last token transfers were in 2023"
  at: 26700000
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-7cab80b6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: removing an old member key reverts while the bridge holds 0 ALBT, because removal first
    pays that member''s positive unclaimed ALBT fees; the card should say to add the new key by majority-signed
    updateMember and fund the bridge with the member''s unclaimed fees before removing the old key; evidence-2:
    updateMember adds a member on a majority''s signatures, but removing one also needs the bridge to hold the member''s
    unclaimed ALBT fees, which it does not at the block (the card was edited after this answer)'
- who: reader-17, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Bridge router diamond (verified facets): unlock and mint need ECDSA signatures from more than half
    of the 3 members (no ERC-1271); a majority can add a member with updateMember, so the key is replaceable: moved
    to rotate-signer-before-migrating. Service fee 2^256-1 blocks lock and burn; a majority can lower it. Refuter
    objected that removing a member first pays its unclaimed ALBT fees and the bridge holds no ALBT, so removal
    reverts: action and evidence corrected by the reader (add the new key, fund the old member''s fees, then remove),
    with checks added. PQ-17, INFORMATIONAL.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bridge router diamond (verified facets): unlock and mint need ECDSA signatures from more than half of the 3 members (no ERC-1271); a majority can add a member with updateMember, so the key is repla..."
  claims: "46e14a78dea79b46f9b38c0a5384d17ed8778a560d7bbc6317b4714e2b058b66"
- who: "skylenet:T-01a2bd96-b4b4-77f2-bdcd-5038629a1be2, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unlock, mint and member changes need 2 of the 3 code-less members; two with code leave one, and no owner or admin path exists."
  claims: "dbae34605ad92264e5d8e0a38ccbd21f4de2c2eef1146f36ecb5971dba2ec5c5"
related: []
---

## What happens

This bridge mints and releases tokens when more than half of its 3 members sign with ECDSA; members also sign changes to members and code. If two members' accounts take real code, nothing can be signed again, and what users bridged locks. Users can't make a member vouch; a 7702 delegation works.

## Evidence

- [unlock and mint](https://etherscan.io/address/0x0468531e2b17f03639dc5dac5eb9c534e576565c#code) need signatures from more than half of the members, each recovered with ECDSA and checked against the set.
- [updateMember](https://etherscan.io/address/0x975a7574713e77e5f7ea990cee1f2941440a5619#code) adds a member on a majority's signatures; removing one first pays its unclaimed ALBT fees, which the bridge lacks.
- The [service fee](https://etherscan.io/address/0x518b7df876f08d1848390cf5d54d99f29c170e50#code) is the largest possible number, so lock and burn cannot be paid; a majority can lower it.

## Reviewer notes

### Mechanism

Router is a diamond with no owner: every selector is delegated to a facet. unlock and mint (RouterFacet) are guarded by onlyValidSignatures (more than half of membersCount, lines 51-56), then validateAndStoreTx calls LibGovernance.validateSignatures, which recovers each signature with ECDSA.recover and requires isMember (LibGovernance.sol lines 80-90); hashesUsed blocks replays. updateMember (GovernanceFacet), diamondCut (DiamondCutFacet), setServiceFee (FeeCalculatorFacet), setExternalFee/Address and the UtilityFacet token actions use the same majority check over the same governance.storage member set, with an administrative nonce. At block 26,438,999 the set has 3 members (2 signatures needed), none with code; 0x6e55...85f4 has nonce 5, the other two nonce 0. serviceFee is 2^256-1, larger than the ALBT supply of 1e27, so lock, burn and burnAndTransfer, which pull serviceFee in ALBT from the caller, revert; setServiceFee with a majority reopens them. The signed paths (unlock, mint, governance) have no pause or flag and are open. If one member moves to real code, the other two still form a majority and can replace it with updateMember; if two do, no majority can sign again and there is no other admin path. unlock and mint take any sender, who brings the members' signatures. The one who loses can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Rated HIGH, like bridgeimplementation-3ee18b22: others' funds would lock for good, and only an upgrade or a new member that they sign first prevents it. It holds no USDC or ALBT at the block, which doesn't set the rating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for members with code: validateSignatures only calls ECDSA.recover and isMember (LibGovernance.sol lines 80-90).
- Ruled out: a fixed signer set (the row's old root issue): updateMember adds and removes members on a majority's signatures, so the root issue is rotation, not a fixed signer.
- Ruled out: an owner or admin path around the signatures: owner() and admin() give no answer, and diamondCut itself requires a majority of member signatures (DiamondCutFacet lines 20-29).
- Ruled out: holdings: 0 ETH and 0 ALBT at the block; tokens outside the priced list were not enumerated (needs logs).
- Ruled out: the facet 0xe99cdb16ae35f67806b1b954c37cfddfd014761a (one selector, 0xbcc2363c) has no verified source and was not judged.
- Ruled out: copies: the dossier lists none; the facets are shared code, but this diamond's state (members, fees) is its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: someone other than the signer loses and can't make it vouch (#6011).
