---
id: diamond-62152c58-rotate-signer-before-migrating
format: 2
title: Reddio bridge stops releasing funds if an authority's account takes real code
status: candidate
severity: HIGH
justification: "If the signers' accounts take real code, users' money stays locked unless a new set or an upgrade comes first."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  name: Diamond
  project:
  code: verified
  code_url: https://etherscan.io/address/0x62152c58a868b3c80da53371fc683eb23acb4a93#code
  copies: 14
  family: "0xbad9f477142c7182dd831ce7b2ccee1156e5f6662f147ec27a04c6fb286930f2"
  upgradeable: 'yes'
  admin: '0x136b96499fefc977443db6b9e58a99d2b66afde1'
value:
  usd: 108
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Have the authorities sign a new set with updateAuthorities, or upgrade the diamond with diamondCut, before
  one moves to real code.
evidence_level: source
checks:
- id: fallback
  source: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  file: contracts/Diamond.sol
  lines:
  - 33
  - 40
  has: let result := delegatecall(gas(), facet, 0, calldatasize(), 0, 0)
  says: the diamond looks up the facet for the selector and delegatecalls it
  for:
  - what
- id: recover
  source: '0xa5b859bbe4cbaf9d6170c5beb081ce73e3cecc02'
  file: contracts/parentLayer/ParentStateVerifierFacet.sol
  line: 156
  has: return ecrecover(dataHash, v, r, s);
  says: each authority signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0xa5b859bbe4cbaf9d6170c5beb081ce73e3cecc02'
  file: contracts/parentLayer/ParentStateVerifierFacet.sol
  lines:
  - 92
  - 93
  has: uint requiredSignatures = (ss.authorities.length * ss.requiredSignaturesPercentage) / 100;
  says: the required count is the authority count times the percentage; with 3 and 100 it is 3
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xa5b859bbe4cbaf9d6170c5beb081ce73e3cecc02'
  file: contracts/parentLayer/ParentStateVerifierFacet.sol
  lines:
  - 95
  - 106
  has: if (isAuthority(signer) && !hasSigned(seenSigners, signer)) {
  says: each recovered signer must be a distinct stored authority, and the loop returns true at the quorum
  for:
  - evidence-1
  - what
- id: hash
  source: '0xa5b859bbe4cbaf9d6170c5beb081ce73e3cecc02'
  file: contracts/parentLayer/ParentStateVerifierFacet.sol
  line: 81
  has: bytes32 dataHash = keccak256(abi.encode(upwardMessages));
  says: the signed hash covers the upward messages array
  for:
  - evidence-1
  - what
- id: update-owner
  source: '0xa5b859bbe4cbaf9d6170c5beb081ce73e3cecc02'
  file: contracts/parentLayer/ParentStateVerifierFacet.sol
  lines:
  - 160
  - 163
  has: public onlyOwner{
  says: updateAuthorities is restricted to the diamond owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: update-quorum
  source: '0xa5b859bbe4cbaf9d6170c5beb081ce73e3cecc02'
  file: contracts/parentLayer/ParentStateVerifierFacet.sol
  lines:
  - 170
  - 176
  has: verifySignatures(messageHash, signaturesArray),
  says: updateAuthorities needs a valid quorum signature over its message from the current authorities
  for:
  - action
  - evidence-1
  - justification
  - what
- id: init
  source: '0xa5b859bbe4cbaf9d6170c5beb081ce73e3cecc02'
  file: contracts/parentLayer/ParentStateVerifierFacet.sol
  lines:
  - 41
  - 50
  has: require(!ss.initialized, "Already initialized");
  says: verifierInitialize can run only once
  for:
  - notes
- id: owner-gate
  source: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  file: contracts/libraries/LibDiamond.sol
  lines:
  - 70
  - 75
  has: msg.sender == diamondStorage().contractOwner,
  says: enforceIsContractOwner requires the caller to be the diamond owner
  for:
  - evidence-3
  - upgradeable
  - what
- id: cut-source
  source: '0x13f3b0f4a871aa925230d521f9e847d8e84e7623'
  file: contracts/common/DiamondCutFacet.sol
  lines:
  - 22
  - 29
  has: LibDiamond.enforceIsContractOwner();
  says: diamondCut is gated to the diamond owner
  for:
  - action
  - evidence-3
  - upgradeable
  - what
- id: timelock-src
  source: '0x990d2df7554efea5b3101a2f7e2df6f3ad15f310'
  file: contracts/timelock/TimelockController.sol
  line: 229
  has: '(bool success, bytes memory returndata) = target.call{value: value}(data);'
  says: the timelock executes a target call from the diamond's context
  for:
  - notes
- id: timelock-role
  source: '0x990d2df7554efea5b3101a2f7e2df6f3ad15f310'
  file: contracts/timelock/TimelockFacet.sol
  lines:
  - 99
  - 105
  has: external payable onlyRoleAdmin(AccessControlStorage.DEFAULT_ADMIN_ROLE) returns (bytes memory)
  says: only the admin role or the owner can execute a timelock call
  for:
  - notes
- id: timelock-delay
  call: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  fn: getMinDelay()(uint256)
  is: 0
  says: the timelock minimum delay is 0 at the block
  for:
  - notes
- id: auth-count
  storage: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  slot: '0x7a37bd6feb530f6a9e9b5cbeef5afe75a95fee498e536f9f4378a829480155b3'
  is: '0x3'
  says: the authorities array holds 3 addresses at the block
  for:
  - justification
  - what
- id: pct
  storage: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  slot: '0x7a37bd6feb530f6a9e9b5cbeef5afe75a95fee498e536f9f4378a829480155b4'
  is: '0x64'
  says: requiredSignaturesPercentage is 100 at the block
  for:
  - justification
  - what
- id: seq
  storage: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  slot: '0x7a37bd6feb530f6a9e9b5cbeef5afe75a95fee498e536f9f4378a829480155b5'
  is: '0x0'
  says: the authority set has never been updated (sequence 0)
  for:
  - notes
- id: init-slot
  storage: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  slot: '0x7a37bd6feb530f6a9e9b5cbeef5afe75a95fee498e536f9f4378a829480155b6'
  is: '0x1'
  says: initialized is true, so verifierInitialize cannot run again
  for:
  - notes
- id: auth0-slot
  storage: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  slot: '0xd466eabf12a15eae385950e48dffd82fcc5cef8cd889b0286e7edf0ad96a8174'
  is: '0x000000000000000000000000330c070c2e2fb49f6b3ab9771d85d6ceafe9d0cc'
  says: authority 0 in storage is 0x330c070c2e2fb49f6b3ab9771d85d6ceafe9d0cc
  for:
  - what
- id: auth1-slot
  storage: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  slot: '0xd466eabf12a15eae385950e48dffd82fcc5cef8cd889b0286e7edf0ad96a8175'
  is: '0x00000000000000000000000036dbc101818c7c450cbe320bd4fecf017be9fb5a'
  says: authority 1 in storage is 0x36dbc101818c7c450cbe320bd4fecf017be9fb5a
  for:
  - what
- id: auth2-slot
  storage: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  slot: '0xd466eabf12a15eae385950e48dffd82fcc5cef8cd889b0286e7edf0ad96a8176'
  is: '0x000000000000000000000000eaaa23cf9658e2ef2d7cff7c6262a7cbb731bd02'
  says: authority 2 in storage is 0xeaaa23cf9658e2ef2d7cff7c6262a7cbb731bd02
  for:
  - what
- id: auths
  call: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  fn: getAuthorities()(address[])
  is:
  - '0x330c070c2e2fb49f6b3ab9771d85d6ceafe9d0cc'
  - '0x36dbc101818c7c450cbe320bd4fecf017be9fb5a'
  - '0xeaaa23cf9658e2ef2d7cff7c6262a7cbb731bd02'
  says: getAuthorities returns the three authority addresses at the block
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  fn: pauseStatusBridge()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - notes
- id: owner
  call: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  fn: owner()(address)
  is: '0x136b96499fefc977443db6b9e58a99d2b66afde1'
  says: the diamond owner is 0x136b96499fefc977443db6b9e58a99d2b66afde1 at the block
  for:
  - action
  - evidence-3
  - upgradeable
  - what
- id: owner-code
  code: '0x136b96499fefc977443db6b9e58a99d2b66afde1'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x136b96499fefc977443db6b9e58a99d2b66afde1'
  is: 120
  says: the owner account has sent 120 transactions
  for:
  - notes
- id: auth0-code
  code: '0x330c070c2e2fb49f6b3ab9771d85d6ceafe9d0cc'
  is: empty
  says: authority 0x330c070c2e2fb49f6b3ab9771d85d6ceafe9d0cc has no code at the block
  for:
  - what
- id: auth1-code
  code: '0x36dbc101818c7c450cbe320bd4fecf017be9fb5a'
  is: empty
  says: authority 0x36dbc101818c7c450cbe320bd4fecf017be9fb5a has no code at the block
  for:
  - what
- id: auth2-code
  code: '0xeaaa23cf9658e2ef2d7cff7c6262a7cbb731bd02'
  is: empty
  says: authority 0xeaaa23cf9658e2ef2d7cff7c6262a7cbb731bd02 has no code at the block
  for:
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  is: 59519644855966467
  says: the diamond holds 0.0595 ETH at the block
  for:
  - evidence-2
  - whose
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  is: 540000
  says: the diamond holds 0.54 USDT at the block
  for:
  - evidence-2
  - whose
- id: verify-empty
  call: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  fn: verifyUpwardMessages((uint32,bytes,uint256)[],bytes[])(bool)
  args:
  - []
  - []
  is: false
  says: the verifier returns false when no authority signatures are given
  for:
  - notes
- id: receive-real
  call: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  fn: receiveUpwardMessages((uint32,bytes,uint256)[],bytes[])()
  args:
  - - - 0
      - '0x00000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000000cc0000000000000000000000000000000000000000000000000000000000000007'
      - 0
  - - '0x08fe8649807377bbc6cdec11fd04bd332ffd863855155e63ee146254b251107e67a2c871291854b96cbd7b1a44b89aa41c2996b78317ac9e6c49234ceffb6c031b'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Invalid signatures
  says: a message signed by a non-authority reverts Invalid signatures at the block
  for:
  - justification
  - what
- id: pay-eth
  call: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  fn: receiveUpwardMessages((uint32,bytes,uint256)[],bytes[])()
  args:
  - - - 0
      - '0x00000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000000cc0000000000000000000000000000000000000000000000000000000000000007'
      - 0
  - - '0x08fe8649807377bbc6cdec11fd04bd332ffd863855155e63ee146254b251107e67a2c871291854b96cbd7b1a44b89aa41c2996b78317ac9e6c49234ceffb6c031b'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x62152c58a868b3c80da53371fc683eb23acb4a93':
      stateDiff:
        '0x7a37bd6feb530f6a9e9b5cbeef5afe75a95fee498e536f9f4378a829480155b3': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xd466eabf12a15eae385950e48dffd82fcc5cef8cd889b0286e7edf0ad96a8174': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0x7a37bd6feb530f6a9e9b5cbeef5afe75a95fee498e536f9f4378a829480155b4': '0x0000000000000000000000000000000000000000000000000000000000000064'
    '0x00000000000000000000000000000000000000cc':
      code: '0x3460071415600957005b60006000fd'
  is: []
  says: with the authorities slot overridden to a test key, a random sender's message sends 7 wei to the recipient
    named in it
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: pay-erc20
  call: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  fn: receiveUpwardMessages((uint32,bytes,uint256)[],bytes[])()
  args:
  - - - 1
      - '0x00000000000000000000000000000000000000000000000000000000000000dd00000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000000cc0000000000000000000000000000000000000000000000000000000000000007'
      - 0
  - - '0xd9f24482c140b4a288cac4f687fa74cec8c5b31f0c6acd17e73b8e5a9058eb927d580c259cdd2a71cf6891412b54eaf94c76a6a74fb3bd2ac78e55040f54966b1c'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x62152c58a868b3c80da53371fc683eb23acb4a93':
      stateDiff:
        '0x7a37bd6feb530f6a9e9b5cbeef5afe75a95fee498e536f9f4378a829480155b3': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xd466eabf12a15eae385950e48dffd82fcc5cef8cd889b0286e7edf0ad96a8174': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0x7a37bd6feb530f6a9e9b5cbeef5afe75a95fee498e536f9f4378a829480155b4': '0x0000000000000000000000000000000000000000000000000000000000000064'
    '0x00000000000000000000000000000000000000dd':
      code: '0x6004357f00000000000000000000000000000000000000000000000000000000000000cc1415603d5760243560071415603d57600160005260206000f35b60006000fd'
  is: []
  says: with the authorities slot overridden to a test key, a random sender's message pays 7 units of a stub token
    to the recipient named in it
  for:
  - evidence-2
  - what
  - whose
- id: update-other
  call: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  fn: updateAuthorities((uint256,bytes),bytes[])()
  args:
  - - 1
    - 0x
  - []
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'LibDiamond: Must be contract owner'
  says: a non-owner's updateAuthorities reverts as not the owner
  for:
  - notes
- id: update-noquorum
  call: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  fn: updateAuthorities((uint256,bytes),bytes[])()
  args:
  - - 1
    - 0x
  - []
  from: '0x136b96499fefc977443db6b9e58a99d2b66afde1'
  reverts_with: Invalid signatures
  says: the owner's updateAuthorities without authority signatures reverts Invalid signatures
  for:
  - notes
- id: cut-owner
  call: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  fn: diamondCut((address,uint8,bytes4[])[],address,bytes)()
  args:
  - []
  - '0x0000000000000000000000000000000000000000'
  - 0x
  from: '0x136b96499fefc977443db6b9e58a99d2b66afde1'
  is: []
  says: the owner's diamondCut succeeds at the block
  for:
  - action
  - evidence-3
  - upgradeable
  - what
- id: cut-other
  call: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  fn: diamondCut((address,uint8,bytes4[])[],address,bytes)()
  args:
  - []
  - '0x0000000000000000000000000000000000000000'
  - 0x
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'LibDiamond: Must be contract owner'
  says: another caller's diamondCut reverts as not the owner
  for:
  - evidence-3
  - upgradeable
- id: verifier-facet
  call: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x569ed7aa'
  is: '0xa5b859bbe4cbaf9d6170c5beb081ce73e3cecc02'
  says: the diamond routes verifyUpwardMessages to the verified verifier facet 0xa5b859
  for:
  - evidence-1
  - what
- id: dispatch-facet
  call: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xb3ce8ad0'
  is: '0x4c2089f3d9a8c7c08a985ad0e26bde6c7a06eb53'
  says: the diamond routes receiveUpwardMessages to facet 0x4c2089
  for:
  - evidence-2
  - what
- id: processor-facet
  call: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x3dd777b1'
  is: '0x96cdc2c0e807c1e2724df082b022b723d63fba08'
  says: the diamond routes handleUpwardMessage to facet 0x96cdc2
  for:
  - evidence-2
  - what
- id: cut-facet
  call: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x1f931c1c'
  is: '0x13f3b0f4a871aa925230d521f9e847d8e84e7623'
  says: the diamond routes diamondCut to the verified facet 0x13f3b0
  for:
  - action
  - evidence-3
  - upgradeable
  - what
- id: no-1271
  selector: '0xa5b859bbe4cbaf9d6170c5beb081ce73e3cecc02'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the verifier facet has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  selector: '0xa5b859bbe4cbaf9d6170c5beb081ce73e3cecc02'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the verifier facet has no legacy ERC-1271 selector
  for:
  - notes
- id: dep-eth
  selector: '0x84d2d1f6a6862fd6cf57efa2be87021d8135a2e4'
  fn: depositETH(address,uint256,uint256)
  says: the token facet has a depositETH function
  for:
  - whose
- id: dep-erc20
  selector: '0x84d2d1f6a6862fd6cf57efa2be87021d8135a2e4'
  fn: depositERC20Token(address,address,uint256,uint256)
  says: the token facet has a depositERC20Token function
  for:
  - whose
- id: next-index
  call: '0x62152c58a868b3c80da53371fc683eb23acb4a93'
  fn: nextCrossDomainMessageIndex()(uint256)
  is: 146
  says: 146 downward messages have been queued, so the bridge is in use
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended text makes ecrecover return nothing for accounts with real code and lets only the account's
    own code vouch
  for:
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-62152c58, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: should be no-vouch, not third-party: the authority''s signature stops counting and someone
    other than the signer sends receiveUpwardMessages (permissionless: receive-real and pay-eth call it from 0x...aa);
    the card''s own reason says users waiting cannot make the authority vouch, and third-party needs a loser who
    is neither the sender nor the signer.; unfixed: the card needs a check naming who can send receiveUpwardMessages;
    what-3''s checks cover only updateAuthorities, diamondCut, owner  (the card was edited after this answer)'
- who: reader-194, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved: Reddio parent-layer diamond (EIP-2535) pays out ETH and tokens on upward messages three authorities
    sign with ECDSA; the authorities are stored and updateAuthorities replaces them (owner plus all three current
    signatures), so the root issue is rotate-signer-before-migrating (PQ-17), not fixed-signer. verifyUpwardMessages/verifySignatures
    (ParentStateVerifierFacet 81-157) recover each signer with ecrecover and require 3 distinct stored authorities;
    receiveUpwardMessages on facet 0x4c2089 checks the verifier and calls handleUpwardMessage on 0x96cdc2, which
    pays parentRecipient. At the block 3 authorities (no code), percentage 100, paused false, owner 0x136b...fde1
    live (nonce 120), 0.0595 ETH and 0.54 USDT held; the owner can diamondCut (onlyOwner) and the authorities can
    sign updateAuthorities. INFORMATIONAL migration notice, impact funds-locked, whose users, unfixed no-vouch under
    the lead''s interim on #209: a user or relayer sends receiveUpwardMessages (receive-real/pay-eth from 0x...aa,
    not an authority), so the authority''s code cannot run first to vouch. Corrected after the refuter r-62152c58
    objected: unfixed third-party -> no-vouch; added receive-real and pay-eth to what-3 and justification and a
    sender-gate ruled-out line; the issue was already rotate-signer-before-migrating in the draft. The card carries
    project reddio (team check) for the lead to confirm.'
- who: "reader-194"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The diamond recovers 3 stored authorities and pays recipients; updateAuthorities needs owner and their signatures; a non-authority sends receiveUpwardMessages, so no-vouch; no other card covers it."
  claims: "54c9b476e12cfa997556befb8d54fa84ee95ea24601a19c6187ffd5018c12055"
- who: "CPerezz:lead-01a252b1.TeamNames4199, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim about the mechanism still holds (unchanged, all re-run ok). The team name reddio rested only on a `ref` to a GitHub repository, never re-run; the verified facet source carries no identifying string, so nothing re-runnable names a team. contract.project is emptied and the open question is recorded; the card moves from confirmed to candidate."
  claims: "e0d18ff0ec2e407a42e72dfe7c93720434220261ee03c8141f99a4507b98a409"
- who: "skylenet:T-01a299c0-032d-778d-9797-c9c90956a155, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Users waiting for payouts lose them when an authority takes real code; the authority does not lose, so third-party holds under the lead's clarification on #4368 and PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "e266fa9ac377bc20adb807e00f0f067e58b8a9bcd5fd7496512992abdc22b845"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users lose; the live admin's upgrade, or a new signer set signed in time, prevents it. The checks were re-read at the card's block."
  claims: "c1511c731463e17a50988a74c10b6a0c6a616bf34693d45105dfab1f9e030bf1"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users' payouts lock; the live owner can upgrade with diamondCut to replace the authority check."
  claims: "c1511c731463e17a50988a74c10b6a0c6a616bf34693d45105dfab1f9e030bf1"
related: []
---

## What happens

The diamond pays out on messages three authorities sign. Real code at an authority stops recovery and payouts: users lose their payouts, the authority does not lose. A user or relayer sends receiveUpwardMessages, not the authority, so it cannot vouch; replacing it needs a signature or upgrade.

## Evidence

- [Verifier source](https://etherscan.io/address/0xa5b859bBE4cBAF9D6170C5BEB081ce73E3cecC02#code): ecrecover recovers each signer and all three must sign; updateAuthorities needs the same signatures.
- [The diamond](https://etherscan.io/address/0x62152c58a868b3c80da53371fc683eb23acb4a93#code) holds 0.06 ETH and 0.54 USDT and pays the recipients named in signed messages.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) stops recovery for real code; the owner can upgrade with diamondCut.

## Reviewer notes

### Mechanism

The address is an EIP-2535 diamond: its fallback (Diamond.sol 33-40) delegatecalls the facet for msg.sig. 0x569ed7aa routes to verified facet 0xa5b859, 0xb3ce8ad0 to 0x4c2089, 0x3dd777b1 to 0x96cdc2, 0x1f931c1c to 0x13f3b0. verifyUpwardMessages hashes abi.encode(upwardMessages) (81); verifySignatures (85-107) requires authorities.length * requiredSignaturesPercentage / 100 = 3 distinct authorities recovered with ecrecover (134-157). receiveUpwardMessages (0x4c2089 bytecode) requires the verifier's true and calls handleUpwardMessage; 0x96cdc2 pays parentRecipient (ETH by transfer, tokens by safeTransfer). updateAuthorities (160-186) is onlyOwner and needs the current authorities' signatures; verifierInitialize (35-51) reverts (initialized). diamondCut is onlyOwner (DiamondCutFacet.sol 22-29). At the block: 3 authorities (EOAs, no code), percentage 100, paused false, owner 0x136b...fde1 (EOA, nonce 120), 0.0595 ETH and 0.54 USDT. Under EIP-8151 ecrecover returns nothing for an account with real code, so a migrated authority's signature fails: users lose their payouts and the authority does not lose; a user or relayer sends receiveUpwardMessages (receive-real, pay-eth: sender 0x...aa), so the authority's account does not run there to vouch: unfixed third-party (#3442, #3437; #4368).

### Checks

- Ruled out: an ERC-1271 path: recoverSigner uses ecrecover only; no isValidSignature selector (0x1626ba7e, 0x20c13b0b).
- Ruled out: a setter bypassing current signatures: verifierInitialize reverts (initialized); updateAuthorities is onlyOwner and needs current signatures; only diamondCut replaces the facet.
- Ruled out: a fixed gas amount: recoverSigner calls ecrecover directly with no gas limit, so nothing fails on activation.
- Ruled out: a user path around the verifier: handleUpwardMessage/relayMessageWithProof require msg.sender == this; release goes only through receiveUpwardMessages; the owner can diamondCut or use the timelock.
- Ruled out: a dormant address: the bridge has queued 146 messages, holds 0.0595 ETH and 0.54 USDT, not paused.
- Ruled out: a signer set fixed in the code: the authorities are stored and updateAuthorities replaces them, so this is rotate-signer-before-migrating, not fixed-signer.
- Ruled out: a second copy: the dossier lists copies 1, no other address runs this code.
- Ruled out: a replay: the dossier has no use or scan data; the card rests on source and calls.
- Ruled out: a sender gate only the authority can pass: sender 0x...aa reaches the signature check (receive-real) and pays out (pay-eth).

### Questions

- which team runs it; the verified facet has no identifying string; the repo match is a `ref`, not re-run (#4199).

### History

- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: team name removed: nothing re-runnable names it (#4199).
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25).
