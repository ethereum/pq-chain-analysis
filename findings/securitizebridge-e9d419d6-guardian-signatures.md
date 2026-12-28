---
id: securitizebridge-e9d419d6-guardian-signatures
format: 2
title: Securitize's Wormhole bridge mints BUIDL on forgeable guardian signatures
status: confirmed
severity: MEDIUM
justification: Forged guardian signatures mint any amount of BUIDL; the owner or Wormhole's guardians must upgrade to fix it.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xe9d419d61935bb511dd6b59c495ca16d5e084e76"
  name: "SecuritizeBridge"
  project: securitize
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe9d419d61935bb511dd6b59c495ca16d5e084e76#code
  proxy_of: "0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e"
  copies: 4
  family: '0xeb715e4edcc11411eb55489c33c9263939fa50c0abe394b1b8c8a197ef1de9a5'
  upgradeable: "yes"
  admin: "0xe01605f6b6dc593b7d2917f4a0940db2a625b09e"
value:
  usd: 166709035
  whose: users
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade this bridge to a post-quantum verifier once one exists, or move Wormhole's guardians to post-quantum keys.
evidence_level: source
checks:
- id: verify
  source: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  file: contracts/bridge/SecuritizeBridge.sol
  line: 330
  has: (IWormhole.VM memory vm, bool valid, ) = _wormholeCore.parseAndVerifyVM(_encodedVM);
  says: the bridge has Wormhole's core bridge verify the VAA's guardian signatures
  for:
  - what
  - evidence-1
  - justification
- id: register
  source: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  file: contracts/bridge/SecuritizeBridge.sol
  line: 378
  has: registryService.updateInvestor(investorId, investorId, country, investorWallets, attributeIds, attributeValues, attributeExpirations);
  says: a same-wallet message registers the destination wallet before minting
  for:
  - what
  - evidence-2
- id: mint
  source: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  file: contracts/bridge/SecuritizeBridge.sol
  line: 397
  has: _dsToken.issueTokens(destinationWallet, value);
  says: the bridge then mints the DS token to the destination wallet
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: token
  call: '0xe9d419d61935bb511dd6b59c495ca16d5e084e76'
  fn: dsToken()(address)
  is: '0x7712c34205737192402172409a8f7ccef8aa2aec'
  says: the bridge mints BUIDL, BlackRock's money-market token
  for:
  - what
  - evidence-2
- id: supply
  call: '0x7712c34205737192402172409a8f7ccef8aa2aec'
  fn: totalSupply()(uint256)
  is: '166709034737549'
  says: BUIDL's supply is 166,709,034.74 tokens at the block
  for:
  - whose
  - notes
- id: trust
  call: '0x7712c34205737192402172409a8f7ccef8aa2aec'
  fn: issueTokens(address,uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0xe9d419d61935bb511dd6b59c495ca16d5e084e76'
  reverts_with: Wallet not in registry service
  says: the bridge passes BUIDL's trust check; the only remaining gate is the registry the bridge itself updates
  for:
  - what
  - evidence-2
  - notes
- id: core
  call: '0xe9d419d61935bb511dd6b59c495ca16d5e084e76'
  fn: wormholeCore()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the bridge verifies with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: paused
  call: '0xe9d419d61935bb511dd6b59c495ca16d5e084e76'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused; the owner can pause and unpause it
  for:
  - what
  - notes
- id: upgrade
  source: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  file: contracts/utils/BaseContract.sol
  line: 38
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the bridge
  for:
  - upgradeable
  - admin
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the core bridge recovers each guardian signature with ECDSA
  for:
  - what
  - evidence-3
  - justification
- id: quorum
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Messages.sol
  lines:
  - 54
  - 56
  has: if (vm.signatures.length < quorum(guardianSet.keys.length)){ return (false, "no quorum");
  says: a message needs a quorum of guardian signatures
  for:
  - what
  - evidence-3
  - justification
- id: project
  source: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  file: contracts/bridge/SecuritizeBridge.sol
  line: 2
  has: Copyright 2026 Securitize Inc. All rights reserved.
  says: the verified source names Securitize as the author
  for:
  - project
- id: forged-mint
  call: '0xe9d419d61935bb511dd6b59c495ca16d5e084e76'
  data: '0x53c6f0dc000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000000770712d7465737400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000255530000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000bad'
  override:
    '0x98f3c9e6e3face36baad05fe09d375ef1464288b':
      code: '0x608060405234801561000f575f80fd5b5060043610610034575f3560e01c80639a8a059214610038578063c0fd8bde1461004c575b5f80fd5b604051600281526020015b60405180910390f35b61005f61005a36600461014d565b61006e565b6040516100439392919061025f565b60408051610160810182525f808252602080830182905282840182905260a0830182905260c08301829052606060e084018190526101008401839052610120840181905261014084018390526017818501527330b31a3a456a6da1f229e283c5b8347a4241eddf60808501528451601f870183900483028101830190955285855292939192919086908690819084018382808284375f9201919091525050505060e08401526040516101239086908690610372565b60408051918290039091206101408501528051602081019091525f81529295600195509293505050565b5f806020838503121561015e575f80fd5b823567ffffffffffffffff80821115610175575f80fd5b818501915085601f830112610188575f80fd5b813581811115610196575f80fd5b8660208285010111156101a7575f80fd5b60209290920196919550909350505050565b5f81518084525f5b818110156101dd576020818501810151868301820152016101c1565b505f602082860101526020601f19601f83011685010191505092915050565b5f815180845260208085019450602084015f5b8381101561025457815180518852838101518489015260408082015160ff908116918a019190915260609182015116908801526080909601959082019060010161020f565b509495945050505050565b6060815261027360608201855160ff169052565b5f602085015161028b608084018263ffffffff169052565b50604085015163ffffffff811660a084015250606085015161ffff811660c084015250608085015160e083015260a08501516101006102d58185018367ffffffffffffffff169052565b60c087015191506101206102ed8186018460ff169052565b60e08801519250610160610140818188015261030d6101c08801866101b9565b938a015163ffffffff1687830152828a0151605f198886030161018089015293945061033985856101fc565b908a01516101a08801528815156020880152935061035692505050565b828103604084015261036881856101b9565b9695505050505050565b818382375f910190815291905056'
  is: 0x
  says: with the core's signature check stubbed, a message from the Arbitrum peer registers wallet 0x…aa and mints it 1,000,000,000
    BUIDL
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - notes
- id: forged-mint-unsigned
  call: '0xe9d419d61935bb511dd6b59c495ca16d5e084e76'
  data: '0x53c6f0dc000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000000770712d7465737400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000255530000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000bad'
  reverts_with: VM version incompatible
  says: the real core bridge refuses the same message without guardian signatures
  for:
  - what
  - notes
- id: emitter
  call: '0xe9d419d61935bb511dd6b59c495ca16d5e084e76'
  fn: emitterAddresses(uint16)(bytes32)
  args:
  - 23
  is: '0x00000000000000000000000030b31a3a456a6da1f229e283c5b8347a4241eddf'
  says: a peer emitter is configured on Arbitrum (and on BSC, Polygon, Avalanche and Optimism), so the receive path is live
  for:
  - what
  - notes
- id: core-chain
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: chainId()(uint16)
  is: 2
  says: the core bridge's chain id is 2, the target chain a message must name
  for:
  - notes
- id: core-set
  source: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  file: contracts/bridge/SecuritizeBridge.sol
  line: 189
  has: wormholeCore = IWormhole(_wormholeCore);
  says: the core bridge address is assigned in initialize, the only assignment in the source; an upgrade changes the verifier
  for:
  - notes
  - action
- id: withdraw
  source: '0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e'
  file: contracts/bridge/SecuritizeBridge.sol
  line: 403
  has: function withdrawETH(address payable _to) external nonReentrant addressNotZero(_to) onlyOwner {
  says: the owner's withdrawETH sends out the bridge's ETH; the bridge has no token withdrawal
  for:
  - notes
- id: owner
  call: '0xe9d419d61935bb511dd6b59c495ca16d5e084e76'
  fn: owner()(address)
  is: '0xe01605f6b6dc593b7d2917f4a0940db2a625b09e'
  says: the bridge's owner, who can upgrade, pause and set peers, is 0xe01605f6
  for:
  - admin
  - action
  - notes
- id: owner-key
  code: '0xe01605f6b6dc593b7d2917f4a0940db2a625b09e'
  is: empty
  says: the owner is a key, not a contract
  for:
  - notes
- id: owner-nonce
  nonce: '0xe01605f6b6dc593b7d2917f4a0940db2a625b09e'
  is: 16
  says: the owner key has sent 16 transactions
  for:
  - notes
- id: name
  call: '0x7712c34205737192402172409a8f7ccef8aa2aec'
  fn: name()(string)
  is: BlackRock USD Institutional Digital Liquidity Fund
  says: the token the bridge mints is BlackRock's BUIDL fund token
  for:
  - what
  - evidence-2
- id: held-buidl
  call: '0x7712c34205737192402172409a8f7ccef8aa2aec'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe9d419d61935bb511dd6b59c495ca16d5e084e76'
  is: 0
  says: the bridge holds no BUIDL; it burns on send and mints on receive
  for:
  - notes
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe9d419d61935bb511dd6b59c495ca16d5e084e76'
  is: 0
  says: the bridge holds no ETH
  for:
  - notes
- id: gset
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: 7
  says: guardian set 7 is current
  for:
  - evidence-3
- id: quorum19
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: 13
  says: a message needs 13 of 19 guardian signatures
  for:
  - what
  - evidence-3
- id: gset-keys
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - 7
  is:
  - - '0x5893B5A76c3f739645648885bDCcC06cd70a3Cd3'
    - '0xfF6CB952589BDE862c25Ef4392132fb9D4A42157'
    - '0x114De8460193bdf3A2fCf81f86a09765F4762fD1'
    - '0x107A0086b32d7A0977926A205131d8731D39cbEB'
    - '0x8C82B2fd82FaeD2711d59AF0F2499D16e726f6b2'
    - '0x42579bFFbCF4276E290aB8E4C162bd4052b97970'
    - '0x938f104AEb5581293216ce97d771e0CB721221B1'
    - '0xF3ea0AD4FFB5a178AE4EBc21861651B25BdcbB91'
    - '0x9D16870160e703324D057c3361c34C5beFBa2c34'
    - '0x000aC0076727b35FBea2dAc28fEE5cCB0fEA768e'
    - '0xAF45Ced136b9D9e24903464AE889F5C8a723FC14'
    - '0xf93124b7c738843CBB89E864c862c38cddCccF95'
    - '0xD2CC37A4dc036a8D232b48f62cDD4731412f4890'
    - '0xDA798F6896A3331F64b48c12D1D57Fd9cbe70811'
    - '0xaE565927Bb8dB25CD8Bf3e7BB663D70023e4Ea78'
    - '0x3F851Ad586A47ceF8d04748f33ab0D71395f06b4'
    - '0x178e21ad2E77AE06711549CFBB1f9c7a9d8096e8'
    - '0x7899cEAB1DC961Dae9defDB7A4f521269a5448FC'
    - '0x61D9800f9FCb4160FB0C6cf3A0902592bAC2B434'
  - 0
  says: guardian set 7 holds 19 keys and does not expire
  for:
  - what
  - evidence-3
sources:
- who: "skylenet:T-01a26b1f-e691-7094-b843-f2f6cc3060ec"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeVAAv1 (SecuritizeBridge.sol 328-398) mints on parseAndVerifyVM; stubbed-core call succeeds, real one reverts; live: paused false, emitters set, guardian set 7 needs 13 of 19 ECDSA"
  claims: "58130c44f1c7321513e3fa08503f1de0588deb6525f2694ff82ad98fc1e23521"
related:
- wormhole-98f3c9e6-guardian-signatures
---

## What happens

Securitize's Wormhole bridge mints BUIDL when Wormhole's core bridge accepts a transfer message from a configured peer, and the core bridge accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can register its own wallet and mint it any amount of BUIDL.

## Evidence

- [executeVAAv1](https://etherscan.io/address/0x6e4887c9c62fd11c7baf083884ad1885cf4f7c7e#code) has the core bridge verify a message, registers the wallet it names and calls issueTokens, with no cap.
- With the signature check stubbed out, a message mints 1,000,000,000 [BUIDL](https://etherscan.io/token/0x7712c34205737192402172409a8f7ccef8aa2aec) to a new wallet; the whole supply is 166,709,034.74.
- The [core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.

## Reviewer notes

### Mechanism

executeVAAv1 (SecuritizeBridge.sol 328-400, whenNotPaused) calls wormholeCore.parseAndVerifyVM (330), requires the emitter to equal emitterAddresses[sourceChain] (338-340), decodes the payload, requires its target chain to be the core's chainId (355), and marks the VAA hash consumed (358-359). When source and destination wallet match, it calls registryService.updateInvestor (378) with the investor id, country and attributes from the payload, registering the wallet; otherwise the wallet must already belong to that investor. It then calls dsToken.issueTokens(destinationWallet, value) (397). No amount cap or rate limit is on the path. The core bridge accepts a message signed by 13 of the 19 keys of guardian set 7 (Messages.sol 54-56, 93). A forger signs a message as a configured peer (Arbitrum, BSC, Polygon, Avalanche or Optimism) naming its own wallet and any amount. wormholeCore is assigned only in initialize (line 189), so the verifier changes only by an upgrade (BaseContract 38, onlyOwner). The owner key can pause the bridge, which stops receipt, and can upgrade it to a post-quantum verifier once one exists; the core bridge itself is upgraded only by guardian messages (see its card).

### Checks

- Proxy at block 26,600,000: 170 bytes; EIP-1967 implementation 0x6e4887c9; admin slot empty; UUPS upgrade gated by onlyOwner. owner() is 0xe01605f6, an account with no code and nonce 16, so a live key.
- Guards read at the block: paused() false; emitterAddresses set for chains 4, 5, 6, 23 and 24 (2, 1, 10, 30 and others tried are empty); core chainId 2; guardian set 7, quorum(19) = 13.
- End to end: an eth_call of executeVAAv1 with the core bridge's code replaced by a stub that returns valid for an Arbitrum-peer message succeeds, registering wallet 0x…aa and minting 10^15 base units (1,000,000,000 BUIDL). The same calldata against the real core reverts "VM version incompatible". A stubbed message to a different, unregistered wallet reverts DestinationWalletNotWhitelisted, so the bridge's own checks run. The registry's updateInvestor from the bridge returns true; from any other caller it reverts "Insufficient trust level". This closes the registry question.
- Holdings (#1764): the bridge holds 0 ETH and 0 BUIDL; it burns on send and mints on receive, and withdrawETH (owner) is its only exit. The value is BUIDL's supply, market-cap basis, an upper bound on what dilution reaches; a forged mint is not capped by it.
- Sourcify: ERC1967Proxy over SecuritizeBridge.
- Rated MEDIUM like the other Wormhole consumers: the owner can upgrade the bridge, or the guardians the core bridge.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-12: checked for #2178 against verified source: read every guard at the block, simulated a forged mint with the core stubbed, resolved the registry question, corrected the note that the core address had a setter, and kept MEDIUM.
