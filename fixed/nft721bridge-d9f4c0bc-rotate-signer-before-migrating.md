---
id: nft721bridge-d9f4c0bc-rotate-signer-before-migrating
format: 2
title: NFT bridge claims stop if approvers move their accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless approvers move to real code; the owner can replace them with setApprovers first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9f4c0bc48e51bb897189bae6c0f187260a87015'
  name: NFT721Bridge
  code: verified
  code_url: https://etherscan.io/address/0xb1712e96ce29cb18adc24511600b57e18d389cbc#code
  proxy_of: '0xb1712e96ce29cb18adc24511600b57e18d389cbc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x03e73eca5936cc4d4eb2a2a7dd0644f97e58424d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any approver key with setApprovers before that approver's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb1712e96ce29cb18adc24511600b57e18d389cbc'
  file: contracts/generic/NFT721Bridge.sol
  line: 220
  has: address signer = ecrecover(
  says: each claim signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: approver
  source: '0xb1712e96ce29cb18adc24511600b57e18d389cbc'
  file: contracts/generic/NFT721Bridge.sol
  line: 236
  has: if (approverMap[signer]) {
  says: only a recovered address in the stored approver map counts
  for:
  - evidence-1
  - what
- id: quorum
  source: '0xb1712e96ce29cb18adc24511600b57e18d389cbc'
  file: contracts/generic/NFT721Bridge.sol
  line: 242
  has: return successSigner >= minApprovers;
  says: the claim needs at least minApprovers stored approver signatures
  for:
  - evidence-1
  - what
- id: claim
  source: '0xb1712e96ce29cb18adc24511600b57e18d389cbc'
  file: contracts/generic/NFT721Bridge.sol
  line: 279
  has: require(verifySignatures(r, s, v, _msgHash), "!invalid signatures");
  says: a claim is rejected unless verifySignatures passes
  for:
  - evidence-1
  - what
- id: minapprovers
  call: '0xd9f4c0bc48e51bb897189bae6c0f187260a87015'
  fn: minApprovers()(uint256)
  is: 6
  says: six approver signatures are required at the block
  for:
  - evidence-1
  - justification
  - what
- id: approvers
  call: '0xd9f4c0bc48e51bb897189bae6c0f187260a87015'
  fn: getBridgeApprovers()(address[])
  is:
  - '0x8e03b2f204a64E3AC0A627C16A2eB64962eD1Cb0'
  - '0xd5D61992B9cEEEB0b2fBeaa3F796eD515A42f029'
  - '0xb86DBF025E873F5AdC87C20f95627352C7762070'
  - '0x45Ff52d6529A9EE855C1B2c4C0A90b1c13Bb32A9'
  - '0x581e803a18d7F2B280E954050E1722eE8DF81df8'
  - '0x0b733C3Af0D9376cfca9D6c1Dc5f26e2D1778e0a'
  - '0xFCDd3d5447030aD57d613978bdAf40BC8B13CC6F'
  - '0x4DfeCcc8eA948986776429aDeC30540A45705015'
  says: eight approvers are stored at the block
  for:
  - evidence-3
  - what
- id: rotate
  source: '0xb1712e96ce29cb18adc24511600b57e18d389cbc'
  file: contracts/generic/NFT721Bridge.sol
  lines:
  - 106
  - 129
  has: function setApprovers(
  says: setApprovers adds or removes addresses in the approver list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xb1712e96ce29cb18adc24511600b57e18d389cbc'
  file: contracts/generic/NFT721Bridge.sol
  lines:
  - 106
  - 109
  has: public onlyOwner
  says: setApprovers can only be called by the owner
  for:
  - action
  - evidence-2
- id: owner
  call: '0xd9f4c0bc48e51bb897189bae6c0f187260a87015'
  fn: owner()(address)
  is: '0x03e73eCA5936CC4d4eB2a2a7dd0644F97e58424d'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x03e73eca5936cc4d4eb2a2a7dd0644f97e58424d'
  is: empty
  says: the owner is an account with no code at the block
  for:
  - action
  - evidence-2
- id: ownernonce
  nonce: '0x03e73eca5936cc4d4eb2a2a7dd0644f97e58424d'
  is: 79
  says: the owner account has sent 79 transactions
  for:
  - action
  - evidence-2
- id: upgrade
  source: '0xb1712e96ce29cb18adc24511600b57e18d389cbc'
  file: contracts/lib/DTOUpgradeableBase.sol
  line: 18
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can also upgrade the implementation
  for:
  - notes
- id: a1
  code: '0x8e03b2f204a64e3ac0a627c16a2eb64962ed1cb0'
  is: empty
  says: approver 1 has no code at the block
  for:
  - evidence-3
- id: a2
  code: '0xd5d61992b9ceeeb0b2fbeaa3f796ed515a42f029'
  is: empty
  says: approver 2 has no code at the block
  for:
  - evidence-3
- id: a3
  code: '0xb86dbf025e873f5adc87c20f95627352c7762070'
  is: empty
  says: approver 3 has no code at the block
  for:
  - evidence-3
- id: a4
  code: '0x45ff52d6529a9ee855c1b2c4c0a90b1c13bb32a9'
  is: empty
  says: approver 4 has no code at the block
  for:
  - evidence-3
- id: a5
  code: '0x581e803a18d7f2b280e954050e1722ee8df81df8'
  is: empty
  says: approver 5 has no code at the block
  for:
  - evidence-3
- id: a6
  code: '0x0b733c3af0d9376cfca9d6c1dc5f26e2d1778e0a'
  is: empty
  says: approver 6 has no code at the block
  for:
  - evidence-3
- id: a7
  code: '0xfcdd3d5447030ad57d613978bdaf40bc8b13cc6f'
  is: empty
  says: approver 7 has no code at the block
  for:
  - evidence-3
- id: a8
  code: '0x4dfeccc8ea948986776429adec30540a45705015'
  is: empty
  says: approver 8 has no code at the block
  for:
  - evidence-3
- id: no1271
  selector: '0xb1712e96ce29cb18adc24511600b57e18d389cbc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: no1271old
  selector: '0xb1712e96ce29cb18adc24511600b57e18d389cbc'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - notes
- id: index
  call: '0xd9f4c0bc48e51bb897189bae6c0f187260a87015'
  fn: index()(uint256)
  is: 0
  says: no bridge request has incremented the index
  for:
  - what
- id: indexinc
  source: '0xb1712e96ce29cb18adc24511600b57e18d389cbc'
  file: contracts/generic/NFT721Bridge.sol
  line: 184
  has: index++;
  says: requestMultiNFT721Bridge increments index on each request
  for:
  - what
- id: onlyownermod
  source: '0xb1712e96ce29cb18adc24511600b57e18d389cbc'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 48
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be the owner
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-d9f4c0bc, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): the NFT bridge accepts claims signed by 6 of
    8 stored approver keys, so an approver that takes real code stops counting until the owner replaces it with
    setApprovers or upgrades. At block 26,438,999 all eight approvers have no code (signed path live), the owner
    is a live EOA, no bridge request has been processed (index() 0), and there is no ERC-1271 path. Refuter agreed;
    no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimMultiNFT721Token recovers with ecrecover and needs 6 of 8 stored approvers; all approvers code-less; setApprovers onlyOwner; no ERC-1271"
  claims: "ff708df6011d12ac087eadf935841569eeed5db349cebba3d791de0616304115"
related: []
---

## What happens

Claims on this NFT bridge need ECDSA signatures from six of its eight stored approver keys. If three or more approvers move their accounts to real code first, claims stop until the owner replaces them. An EIP-7702 delegation keeps working. No bridge request has been processed yet.

## Evidence

- The [verified source](https://etherscan.io/address/0xb1712e96ce29cb18adc24511600b57e18d389cbc#code) recovers each claim signature with ecrecover, counts only stored approvers and requires six.
- The [owner](https://etherscan.io/address/0x03e73eCA5936CC4d4eB2a2a7dd0644F97e58424d) can replace approvers with setApprovers.
- The [bridge](https://etherscan.io/address/0xd9f4c0bc48e51bb897189bae6c0f187260a87015) lists eight approvers; all eight are accounts with no code at the block.

## Reviewer notes

### Mechanism

claimMultiNFT721Token builds _msgHash from the claim fields and requires verifySignatures(r, s, v, _msgHash) (NFT721Bridge.sol line 279). verifySignatures (lines 204-243) requires minApprovers >= 2 and bridgeApprovers.length >= minApprovers, recovers each signature with ecrecover (line 220), requires strictly increasing recovered addresses, counts a recovered address only when approverMap[signer] is true (line 236), and returns successSigner >= minApprovers (line 242). At block 26,438,999 minApprovers is 6 and getBridgeApprovers returns eight accounts with no code. setApprovers (lines 106-129, onlyOwner) adds or removes addresses in bridgeApprovers and approverMap; owner() is 0x03e73eCA5936CC4d4eB2a2a7dd0644F97e58424d, an EOA with nonce 79. The proxy 0xd9f4c0bc48e51bb897189bae6c0f187260a87015 points to implementation 0xb1712e96ce29cb18adc24511600b57e18d389cbc through the EIP-1967 slot; _authorizeUpgrade is onlyOwner (DTOUpgradeableBase.sol line 18), so the owner can also upgrade. The signed path is live at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: verifySignatures calls ecrecover directly with all gas (NFT721Bridge.sol line 220); no fixed gas amount is given, so not fixed-gas-recovery.
- Ruled out: signature rechecked later: verifySignatures is called in the same claimMultiNFT721Token call that mints or transfers the NFTs (line 279); not signature-rechecked.
- Ruled out: direct path: claimMultiNFT721Token is the only function in the verified source that calls verifySignatures, and an approver has no direct on-chain approval function; not signed-shortcut-lost or own-signature-only-exit.
- Ruled out: ERC-1271: verifySignatures only calls ecrecover and reads approverMap; neither isValidSignature selector is in the implementation's runtime code.
- Ruled out: upgrade-only: the approver set is stored and replaceable with setApprovers, so not signer-upgrade-only or fixed-signer.
- Ruled out: address in use: the proxy is initialized (owner, eight approvers and minApprovers set) and is the one proxy the reader table lists running implementation 0xb1712e96ce29cb18adc24511600b57e18d389cbc.
- Ruled out: activity: index() is 0 and requestMultiNFT721Bridge increments it in both branches, so no bridge request has been processed on this chain at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
