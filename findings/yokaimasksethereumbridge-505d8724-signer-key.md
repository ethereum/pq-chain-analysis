---
id: yokaimasksethereumbridge-505d8724-signer-key
format: 2
title: Yokai Masks bridge releases and mints masks on one signer's ECDSA signature
status: confirmed
severity: MEDIUM
justification: One forged key takes the locked mask and mints 2,271; an owner contract with a post-quantum check can prevent it.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x505d87246304e528424b1cb02744550ba004ec5c"
  name: "YokaiMasksEthereumBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x505d87246304e528424b1cb02744550ba004ec5c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1bf939215e8722c7cb5b3adb4dfff8c8f0a59ebd"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Hand ownership to a contract that checks a post-quantum signature and approves a one-time signer for each payout.
evidence_level: source
checks:
- id: recover
  source: '0x505d87246304e528424b1cb02744550ba004ec5c'
  file: contracts/YokaiEthereumBridge.sol
  line: 162
  has: return ecrecover(message, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: match
  source: '0x505d87246304e528424b1cb02744550ba004ec5c'
  file: contracts/YokaiEthereumBridge.sol
  line: 99
  has: require(recoverSigner(message, _signature) == signerAddress, 'Wrong signature');
  says: claimMask requires the stored signer
  for:
  - what
  - evidence-1
- id: release
  source: '0x505d87246304e528424b1cb02744550ba004ec5c'
  file: contracts/YokaiEthereumBridge.sol
  line: 108
  has: IYokaiMasks(yokaiMasksContract).safeTransferFrom(address(this), msg.sender, _mintIndex);
  says: a signed claim sends the locked mask to the caller; nothing else in the bridge moves a mask out
  for:
  - what
  - evidence-2
  - justification
- id: lock
  source: '0x505d87246304e528424b1cb02744550ba004ec5c'
  file: contracts/YokaiEthereumBridge.sol
  line: 86
  has: IYokaiMasks(yokaiMasksContract).safeTransferFrom(msg.sender, address(this), _mintIndex);
  says: users lock their masks here to bridge them
  for:
  - whose
  - evidence-2
- id: held
  call: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x505d87246304e528424b1cb02744550ba004ec5c'
  is: 1
  says: the bridge holds one Yokai mask
  for:
  - what
  - notes
- id: setter
  source: '0x505d87246304e528424b1cb02744550ba004ec5c'
  file: contracts/YokaiEthereumBridge.sol
  line: 191
  has: function setSigner(address payable _signerAddress) external onlyOwner {
  says: the owner replaces the signer, with another ECDSA key
  for:
  - evidence-3
  - notes
- id: noupgrade
  source: '0x505d87246304e528424b1cb02744550ba004ec5c'
  file: contracts/YokaiEthereumBridge.sol
  line: 17
  has: contract YokaiMasksEthereumBridge is IERC721Receiver, Ownable, ReentrancyGuard {
  says: the bridge inherits no upgrade mechanism
  for:
  - action
  - evidence-3
  - justification
- id: maskbridge
  call: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  fn: bridgeContract()(address)
  is: '0x505d87246304e528424b1cb02744550ba004ec5c'
  says: Yokai Masks 0xff4245b8 lets only 0x505d8724 mint from a bridge
  for:
  - what
- id: maskmint
  source: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  file: contracts/YokaiMasksEthereum.sol
  line: 128
  has: require(msg.sender == bridgeContract, "Not bridge");
  says: mintMaskFromBridge accepts only the stored bridge
  for:
  - what
- id: mintbranch
  source: '0x505d87246304e528424b1cb02744550ba004ec5c'
  file: contracts/YokaiEthereumBridge.sol
  line: 110
  has: IYokaiMasks(yokaiMasksContract).mintMaskFromBridge(msg.sender, _mintIndex);
  says: a claim for a mask the bridge does not hold mints it
  for:
  - what
  - evidence-2
  - justification
- id: maxsupply
  call: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  fn: MAX_MASK_SUPPLY()(uint256)
  is: '3001'
  says: the masks' cap is 3,001
  for:
  - justification
- id: supply
  call: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  fn: totalSupply()(uint256)
  is: '730'
  says: 730 masks exist at the block, so 2,271 more can be minted
  for:
  - justification
- id: setbridge
  source: '0xff4245b8fd43f75476608a94768ebb29bb678c2c'
  file: contracts/YokaiMasksEthereum.sol
  line: 157
  has: function setBridgeContract(address _address) external onlyOwner {
  says: the masks' owner can name another bridge as minter
  for:
  - action
  - notes
- id: handover
  call: '0x505d87246304e528424b1cb02744550ba004ec5c'
  fn: transferOwnership(address)()
  args:
  - '0xca11bde05977b3631167028862be2a173976ca11'
  from: '0x1bf939215e8722c7cb5b3adb4dfff8c8f0a59ebd'
  is: ''
  says: the owner can hand its role to a contract
  for:
  - justification
  - action
  - notes
- id: owner-key
  nonce: '0x1bf939215e8722c7cb5b3adb4dfff8c8f0a59ebd'
  min: 1
  says: the owner has sent transactions, so its public key is known
  for:
  - notes
sources:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-75f5-7758-8658-351f94a2aa31, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimMask's ecrecover against stored signerAddress, release and mint branches match source (lines 99/108/110/162); node read cap 3001, supply 730, bridge holds 1 mask"
  claims: "c932edafa54c1eaeb5b337b37ee56771627f72c680bda07cb07810ca4a900a98"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimMask requires stored signer's ecrecover (99,162), sends the locked mask or mints under cap 3001 (730 minted); no upgrade; owner one-time-signer route per #5330"
  claims: "b85bdaef2a518f74c0ad013ff8103fef522ad9f0717f7e1cdfad8991fb2eda1b"
related: []
---

## What happens

Users lock Yokai Masks NFTs here to bridge them, and claimMask sends a mask to its caller when one stored signer signs the caller, mask and nonce with ECDSA, minting it if it does not exist. A quantum attacker who derives the signer key can claim the locked mask and mint new masks up to the cap.

## Evidence

- [claimMask](https://etherscan.io/address/0x505d87246304e528424b1cb02744550ba004ec5c#code) recovers the signature with ecrecover and requires the stored signer.
- It then [sends the locked mask](https://etherscan.io/address/0x505d87246304e528424b1cb02744550ba004ec5c#code) to the caller, or mints it; sendMaskToBridge locks users' masks here.
- The [bridge](https://etherscan.io/address/0x505d87246304e528424b1cb02744550ba004ec5c#code) has no upgrade; setSigner installs only another ECDSA key.

## Reviewer notes

### Mechanism

claimMask (YokaiEthereumBridge.sol) hashes caller, mask index and nonce, requires recoverSigner (ecrecover, line 162) to equal signerAddress (99) and an unused nonce, then transfers the mask from the bridge to the caller (108) when the bridge holds it, and otherwise calls mintMaskFromBridge (110). Yokai Masks 0xff4245b8 mints only for its bridgeContract, which is this bridge, and only below MAX_MASK_SUPPLY 3,001; 730 exist at the block, so 2,271 more can be minted. Its owner, the bridge's owner 0x1bf93921, can point bridgeContract at a new bridge (setBridgeContract). sendMaskToBridge (86) locks users' masks. setSigner (191) is onlyOwner; there is no upgrade. It holds one mask at the block. Rated MEDIUM (exposure rubric, step 3; the owner, 2026-12-26, #5330): no upgrade, but the owner can make the check unforgeable with a new contract.

The fix: the owner hands its role to a contract that first checks a post-quantum signature, then approves a made-up ECDSA signer for one payout and removes it. Nobody holds that signer's key. Run on a fork at block 26,700,000: in one transaction it set a made-up signer, took the locked mask, passed it on and cleared the signer. The post-quantum check itself was run on paradoxbridgeeth-7dfb4c9d. It helps only while the owner still controls its key: 0x1bf93921 is a key-held account with 34 transactions, so its public key is known, and a forger who recovers it first takes the role.

### Checks

- eth_getCode at block 26,600,000: 5,191 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x1bf939215e8722c7cb5b3adb4dfff8c8f0a59ebd
- Sourcify/Blockscout for 0x505d87246304e528424b1cb02744550ba004ec5c: verified, name YokaiMasksEthereumBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Project left empty: no check names the team.
- Run on a fork at block 26,700,000: the owner's and a stranger's calls moved nothing. With a test key as signer, one signature took locked mask 336; the same signature was refused before that key was the signer.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked by a second reader (task #1578): the mint branch added (this bridge is the masks' minter, 2,271 left under the cap); MEDIUM kept, confirmed.
- 2026-12-26: read again for R1; MEDIUM kept by the owner's answer (#5330): the one-time-signer route is a fix. Exits, a signed payout and the route run on a fork.
