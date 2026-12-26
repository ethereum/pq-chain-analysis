---
id: diamond-62152c58-signer-quorum
format: 2
title: "Reddio bridge pays out on its three authorities' forgeable ECDSA signatures"
status: confirmed
severity: MEDIUM
justification: "Three forged keys release users' deposits; the diamond's owner can replace the code."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x62152c58a868b3c80da53371fc683eb23acb4a93"
  name: "Diamond"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x62152c58a868b3c80da53371fc683eb23acb4a93#code
  proxy_of:
  copies: 14
  family: "0xbad9f477142c7182dd831ce7b2ccee1156e5f6662f147ec27a04c6fb286930f2"
  upgradeable: "yes"
  admin: "0x136b96499fefc977443db6b9e58a99d2b66afde1"
value:
  usd: 93
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Replace the verifier with one that checks post-quantum authority signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0xa5b859bbe4cbaf9d6170c5beb081ce73e3cecc02"
  file: "contracts/parentLayer/ParentStateVerifierFacet.sol"
  line: 156
  has: "return ecrecover(dataHash, v, r, s);"
  says: "each authority signature is recovered with ecrecover"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "quorum"
  source: "0xa5b859bbe4cbaf9d6170c5beb081ce73e3cecc02"
  file: "contracts/parentLayer/ParentStateVerifierFacet.sol"
  lines: [92, 93]
  has: "uint requiredSignatures = (ss.authorities.length * ss.requiredSignaturesPercentage) / 100;"
  says: "the required count is the authority count times the percentage; with 3 and 100 it is 3"
  for:
  - what
  - evidence-1
- id: "verify"
  source: "0xa5b859bbe4cbaf9d6170c5beb081ce73e3cecc02"
  file: "contracts/parentLayer/ParentStateVerifierFacet.sol"
  lines: [95, 106]
  has: "if (isAuthority(signer) && !hasSigned(seenSigners, signer)) {"
  says: "each recovered signer must be a distinct stored authority, and the loop returns true at the quorum"
  for:
  - what
  - evidence-1
- id: "hash"
  source: "0xa5b859bbe4cbaf9d6170c5beb081ce73e3cecc02"
  file: "contracts/parentLayer/ParentStateVerifierFacet.sol"
  line: 81
  has: "bytes32 dataHash = keccak256(abi.encode(upwardMessages));"
  says: "the signed hash covers the upward messages array"
  for:
  - notes
- id: "update-quorum"
  source: "0xa5b859bbe4cbaf9d6170c5beb081ce73e3cecc02"
  file: "contracts/parentLayer/ParentStateVerifierFacet.sol"
  lines: [170, 176]
  has: "verifySignatures(messageHash, signaturesArray),"
  says: "updateAuthorities needs a valid quorum signature over its message from the current authorities"
  for:
  - notes
- id: "cut-source"
  source: "0x13f3b0f4a871aa925230d521f9e847d8e84e7623"
  file: "contracts/common/DiamondCutFacet.sol"
  lines: [22, 29]
  has: "LibDiamond.enforceIsContractOwner();"
  says: "diamondCut is gated to the diamond owner"
  for:
  - evidence-3
  - justification
  - upgradeable
  - action
- id: "auth-count"
  storage: "0x62152c58a868b3c80da53371fc683eb23acb4a93"
  slot: "0x7a37bd6feb530f6a9e9b5cbeef5afe75a95fee498e536f9f4378a829480155b3"
  is: "0x3"
  says: "the authorities array holds 3 addresses at the block"
  for:
  - what
  - evidence-1
  - justification
- id: "pct"
  storage: "0x62152c58a868b3c80da53371fc683eb23acb4a93"
  slot: "0x7a37bd6feb530f6a9e9b5cbeef5afe75a95fee498e536f9f4378a829480155b4"
  is: "0x64"
  says: "requiredSignaturesPercentage is 100 at the block"
  for:
  - evidence-1
- id: "auths"
  call: "0x62152c58a868b3c80da53371fc683eb23acb4a93"
  fn: "getAuthorities()(address[])"
  is: ["0x330c070c2e2fb49f6b3ab9771d85d6ceafe9d0cc", "0x36dbc101818c7c450cbe320bd4fecf017be9fb5a", "0xeaaa23cf9658e2ef2d7cff7c6262a7cbb731bd02"]
  says: "getAuthorities returns the three authority addresses at the block"
  for:
  - what
  - evidence-1
- id: "paused"
  call: "0x62152c58a868b3c80da53371fc683eb23acb4a93"
  fn: "pauseStatusBridge()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for:
  - notes
- id: "owner"
  call: "0x62152c58a868b3c80da53371fc683eb23acb4a93"
  fn: "owner()(address)"
  is: "0x136b96499fefc977443db6b9e58a99d2b66afde1"
  says: "the diamond owner is 0x136b96499fefc977443db6b9e58a99d2b66afde1 at the block"
  for:
  - evidence-3
  - justification
  - admin
- id: "receive-real"
  call: "0x62152c58a868b3c80da53371fc683eb23acb4a93"
  fn: "receiveUpwardMessages((uint32,bytes,uint256)[],bytes[])()"
  args: [[[0, "0x00000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000000cc0000000000000000000000000000000000000000000000000000000000000007", 0]], ["0x08fe8649807377bbc6cdec11fd04bd332ffd863855155e63ee146254b251107e67a2c871291854b96cbd7b1a44b89aa41c2996b78317ac9e6c49234ceffb6c031b"]]
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "Invalid signatures"
  says: "a message signed by a non-authority reverts Invalid signatures at the block"
  for:
  - what
  - evidence-2
- id: "pay-eth"
  call: "0x62152c58a868b3c80da53371fc683eb23acb4a93"
  fn: "receiveUpwardMessages((uint32,bytes,uint256)[],bytes[])()"
  args: [[[0, "0x00000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000000cc0000000000000000000000000000000000000000000000000000000000000007", 0]], ["0x08fe8649807377bbc6cdec11fd04bd332ffd863855155e63ee146254b251107e67a2c871291854b96cbd7b1a44b89aa41c2996b78317ac9e6c49234ceffb6c031b"]]
  from: "0x00000000000000000000000000000000000000aa"
  override: {"0x62152c58a868b3c80da53371fc683eb23acb4a93": {"stateDiff": {"0x7a37bd6feb530f6a9e9b5cbeef5afe75a95fee498e536f9f4378a829480155b3": "0x0000000000000000000000000000000000000000000000000000000000000001", "0xd466eabf12a15eae385950e48dffd82fcc5cef8cd889b0286e7edf0ad96a8174": "0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266", "0x7a37bd6feb530f6a9e9b5cbeef5afe75a95fee498e536f9f4378a829480155b4": "0x0000000000000000000000000000000000000000000000000000000000000064"}}, "0x00000000000000000000000000000000000000cc": {"code": "0x3460071415600957005b60006000fd"}}
  is: []
  says: "with the authorities slot overridden to a test key, a random sender's message sends 7 wei to the recipient named in it"
  for:
  - what
  - evidence-2
- id: "pay-erc20"
  call: "0x62152c58a868b3c80da53371fc683eb23acb4a93"
  fn: "receiveUpwardMessages((uint32,bytes,uint256)[],bytes[])()"
  args: [[[1, "0x00000000000000000000000000000000000000000000000000000000000000dd00000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000000cc0000000000000000000000000000000000000000000000000000000000000007", 0]], ["0xd9f24482c140b4a288cac4f687fa74cec8c5b31f0c6acd17e73b8e5a9058eb927d580c259cdd2a71cf6891412b54eaf94c76a6a74fb3bd2ac78e55040f54966b1c"]]
  from: "0x00000000000000000000000000000000000000aa"
  override: {"0x62152c58a868b3c80da53371fc683eb23acb4a93": {"stateDiff": {"0x7a37bd6feb530f6a9e9b5cbeef5afe75a95fee498e536f9f4378a829480155b3": "0x0000000000000000000000000000000000000000000000000000000000000001", "0xd466eabf12a15eae385950e48dffd82fcc5cef8cd889b0286e7edf0ad96a8174": "0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266", "0x7a37bd6feb530f6a9e9b5cbeef5afe75a95fee498e536f9f4378a829480155b4": "0x0000000000000000000000000000000000000000000000000000000000000064"}}, "0x00000000000000000000000000000000000000dd": {"code": "0x6004357f00000000000000000000000000000000000000000000000000000000000000cc1415603d5760243560071415603d57600160005260206000f35b60006000fd"}}
  is: []
  says: "with the authorities slot overridden to a test key, a random sender's message pays 7 units of a stub token to the recipient named in it"
  for:
  - what
  - evidence-2
- id: "cut-owner"
  call: "0x62152c58a868b3c80da53371fc683eb23acb4a93"
  fn: "diamondCut((address,uint8,bytes4[])[],address,bytes)()"
  args: [[], "0x0000000000000000000000000000000000000000", "0x"]
  from: "0x136b96499fefc977443db6b9e58a99d2b66afde1"
  is: []
  says: "the owner's diamondCut succeeds at the block"
  for:
  - evidence-3
  - justification
- id: "cut-other"
  call: "0x62152c58a868b3c80da53371fc683eb23acb4a93"
  fn: "diamondCut((address,uint8,bytes4[])[],address,bytes)()"
  args: [[], "0x0000000000000000000000000000000000000000", "0x"]
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "LibDiamond: Must be contract owner"
  says: "another caller's diamondCut reverts as not the owner"
  for:
  - evidence-3
- id: "eth-bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x62152c58a868b3c80da53371fc683eb23acb4a93"]
  is: 59519644855966467
  says: "the diamond holds 0.0595 ETH at the block"
  for:
  - what
  - whose
- id: "usdt-bal"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x62152c58a868b3c80da53371fc683eb23acb4a93"]
  is: 540000
  says: "the diamond holds 0.54 USDT at the block"
  for:
  - what
  - whose
- id: "dep-eth"
  selector: "0x84d2d1f6a6862fd6cf57efa2be87021d8135a2e4"
  fn: "depositETH(address,uint256,uint256)"
  says: "the token facet has a depositETH function"
  for:
  - whose
- id: "dep-erc20"
  selector: "0x84d2d1f6a6862fd6cf57efa2be87021d8135a2e4"
  fn: "depositERC20Token(address,address,uint256,uint256)"
  says: "the token facet has a depositERC20Token function"
  for:
  - whose
- id: "update-owner"
  source: "0xa5b859bbe4cbaf9d6170c5beb081ce73e3cecc02"
  file: "contracts/parentLayer/ParentStateVerifierFacet.sol"
  lines: [160, 163]
  has: ") public onlyOwner{"
  says: "updateAuthorities is also the owner's"
  for:
  - notes
- id: "owner-key"
  code: "0x136b96499fefc977443db6b9e58a99d2b66afde1"
  is: empty
  says: "the owner is one key account"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa0c-fe38-727a-b2a4-cbbf3fbd287f, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the verifier needs all three ecrecover'd authorities (ParentStateVerifierFacet.sol:92-156); the test-key calls pay ETH and a stub token; not paused; the owner's diamondCut passes"
  claims: "89d366791065afdbcfadd92b8e87b53ef823a4fa08914286c7a6c51faa1033c7"
related:
- diamond-62152c58-rotate-signer-before-migrating
---

## What happens

This bridge holds ETH and tokens users deposited for the Reddio chain. It pays out on messages that all three of its authorities sign with ECDSA. A quantum attacker who derives the three keys can sign messages that pay everything to any address.

## Evidence

- [The verifier](https://etherscan.io/address/0xa5b859bbe4cbaf9d6170c5beb081ce73e3cecc02#code) recovers each signature with ecrecover and needs every one of the three authorities.
- With a test key put in the authorities' place, a [signed message](https://etherscan.io/address/0x62152c58a868b3c80da53371fc683eb23acb4a93) pays ETH and tokens out.
- The [owner](https://etherscan.io/address/0x136b96499fefc977443db6b9e58a99d2b66afde1) can replace any part of the bridge's code.

## Reviewer notes

### Mechanism

receiveUpwardMessages asks verifyUpwardMessages (authorities.length * requiredSignaturesPercentage / 100 = 3 distinct authorities) and calls handleUpwardMessage, which pays. updateAuthorities needs the owner and the current authorities' signatures. diamondCut is the owner's, one account. Rated MEDIUM (exposure rubric, step 3): an upgrade by the owner.

### Checks

- eth_getCode at block 26,700,000: 538 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x136b96499fefc977443db6b9e58a99d2b66afde1
- Sourcify for 0x62152c58a868b3c80da53371fc683eb23acb4a93: verified, name Diamond
- value at block 26,700,000: 0.06 ETH + 1 priced token = $93
- Ruled out: a pause in force: pauseStatusBridge() is false.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards on receiveUpwardMessages at the block: pauseStatusBridge false and all three authorities' signatures; the test-key calls show the pay path runs for a random sender. The path is live.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: guards and the owner read; MEDIUM kept (step 3: the owner's diamondCut).
