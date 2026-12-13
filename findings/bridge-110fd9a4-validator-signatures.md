---
id: bridge-110fd9a4-validator-signatures
format: 2
title: Root Network bridge delivers messages on its validators' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: A forged validator quorum empties Root's three pegs; the owner can point them at a new post-quantum bridge.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x110fd9a44a056cb418d07f7d9957d0303f0020e4"
  name: "Bridge"
  project: root-network
  label:
  code: verified
  code_url: https://etherscan.io/address/0x110fd9a44a056cb418d07f7d9957d0303f0020e4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0e17c1a78d2a77298df58e5956b33376a1b9f4c2"
value:
  usd: 8891
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a bridge that checks post-quantum signatures and point the three Root pegs at it.
evidence_level: source
checks:
- id: recover
  source: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  file: contracts/Bridge.sol
  lines:
  - 175
  - 178
  has: digest.recover(proof.v[i], proof.r[i], proof.s[i])
  says: each supplied signature is recovered with ECDSA and must equal the validator at its index
  for:
  - what
  - evidence-1
- id: threshold
  source: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  file: contracts/Bridge.sol
  line: 167
  has: uint acceptanceTreshold = ((_validators.length * thresholdPercent) /
  says: the signatures needed are a share of the validator set, set by thresholdPercent
  for:
  - what
  - evidence-1
- id: pct
  call: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  fn: thresholdPercent()(uint256)
  is: '60'
  says: the share is 60 percent
  for:
  - what
  - evidence-1
- id: update
  source: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  file: contracts/Bridge.sol
  lines:
  - 193
  - 203
  has: function onMessageReceived(address source, bytes calldata message)
  says: a verified message from the pallet installs a new validator set
  for:
  - evidence-3
  - notes
- id: force
  source: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  file: contracts/Bridge.sol
  lines:
  - 244
  - 247
  has: function forceActiveValidatorSet(
  says: the owner can install a new active validator set
  for:
  - evidence-3
  - notes
- id: owner
  call: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  fn: owner()(address)
  is: '0x0e17c1a78d2a77298df58e5956b33376a1b9f4c2'
  says: the owner of the contract
  for:
  - evidence-3
  - notes
- id: fees
  call: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  fn: accumulatedMessageFees()(uint256)
  is: '5994400000000000481'
  says: all of it is accumulated message fees
  for:
  - whose
  - notes
- id: team
  source: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  file: contracts/Bridge.sol
  line: 12
  has: /// @author Root Network
  says: the source names Root Network as its author
  for:
  - project
  - what
- id: deliver
  source: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  file: contracts/Bridge.sol
  line: 125
  has: IBridgeReceiver(destination).onMessageReceived(source, appMessage);
  says: a verified message is delivered to the destination it names
  for:
  - what
  - evidence-2
- id: no-proxy
  storage: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - evidence-3
- id: active
  call: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  fn: active()(bool)
  is: true
  says: the bridge is active, so receiveMessage delivers verified messages
  for:
  - notes
- id: active-gate
  source: '0x110fd9a44a056cb418d07f7d9957d0303f0020e4'
  file: contracts/Bridge.sol
  line: 148
  has: 'require(active, "Bridge: bridge inactive");'
  says: message verification runs only while the owner keeps the bridge active
  for:
  - notes
- id: peg20-bridge
  call: '0xe9410b5aa32b270154c37752ecc0607c8c7abc5f'
  fn: bridge()(address)
  is: '0x110fd9a44a056cb418D07F7d9957D0303F0020e4'
  says: the ERC20Peg acts on messages from this bridge
  for:
  - what
  - evidence-2
  - justification
- id: peg20-recv
  source: '0xe9410b5aa32b270154c37752ecc0607c8c7abc5f'
  file: contracts/ERC20Peg.sol
  lines:
  - 65
  - 72
  has: _withdraw(tokenAddress, amount, recipient);
  says: a message from the bridge, claiming the peg pallet as source, pays the token, amount and recipient it names
  for:
  - what
  - evidence-2
  - justification
- id: peg20-pay
  source: '0xe9410b5aa32b270154c37752ecc0607c8c7abc5f'
  file: contracts/ERC20Peg.sol
  line: 85
  has: SafeERC20.safeTransfer(IERC20(_tokenAddress), _recipient, _amount);
  says: the peg sends the tokens users deposited
  for:
  - what
  - evidence-2
- id: peg20-deposit
  source: '0xe9410b5aa32b270154c37752ecc0607c8c7abc5f'
  file: contracts/ERC20Peg.sol
  line: 54
  has: IERC20(_tokenAddress).safeTransferFrom(msg.sender, address(this), _amount);
  says: users deposit the tokens the peg holds
  for:
  - notes
- id: peg20-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe9410b5aa32b270154c37752ecc0607c8c7abc5f'
  is: 19443557628363562832
  says: the ERC20Peg holds 19.44 ETH
  for:
  - what
  - evidence-2
- id: peg20-wd
  call: '0xe9410b5aa32b270154c37752ecc0607c8c7abc5f'
  fn: withdrawalsActive()(bool)
  is: true
  says: the ERC20Peg's withdrawals are on
  for:
  - what
  - notes
- id: rtp-bridge
  call: '0x7556085e8e6a1dabbc528fbca2c7699fa5ee6e11'
  fn: bridge()(address)
  is: '0x110fd9a44a056cb418D07F7d9957D0303F0020e4'
  says: the RootTokenPeg acts on messages from this bridge
  for:
  - what
  - notes
- id: rtp-pay
  source: '0x7556085e8e6a1dabbc528fbca2c7699fa5ee6e11'
  file: RootTokenPeg.sol
  line: 1265
  has: SafeERC20.safeTransfer(IERC20(_tokenAddress), _recipient, _amount);
  says: a message pays out ROOT from the RootTokenPeg
  for:
  - what
  - notes
- id: rtp-root
  call: '0xa3d4bee77b05d4a0c943877558ce21a763c4fa29'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7556085e8e6a1dabbc528fbca2c7699fa5ee6e11'
  is: 4064577205250876
  says: the RootTokenPeg holds 4,064,577,205.250876 ROOT, a third of the 12 billion supply
  for:
  - what
  - notes
- id: rtp-wd
  call: '0x7556085e8e6a1dabbc528fbca2c7699fa5ee6e11'
  fn: withdrawalsActive()(bool)
  is: true
  says: the RootTokenPeg's withdrawals are on
  for:
  - notes
- id: nft-bridge
  call: '0xc90eda4c3af49717dfceb4cb237a05ee4dfe3c4d'
  fn: bridge()(address)
  is: '0x110fd9a44a056cb418D07F7d9957D0303F0020e4'
  says: the ERC721Peg acts on messages from this bridge
  for:
  - what
  - notes
- id: nft-pay
  source: '0xc90eda4c3af49717dfceb4cb237a05ee4dfe3c4d'
  file: contracts/ERC721Peg.sol
  line: 96
  has: IERC721(tokenAddress).safeTransferFrom(address(this), _recipient, tokenIds[j]);
  says: a message releases NFTs locked in the ERC721Peg
  for:
  - notes
- id: peg-setbridge
  source: '0xe9410b5aa32b270154c37752ecc0607c8c7abc5f'
  file: contracts/ERC20Peg.sol
  line: 118
  has: 'function setBridgeAddress(IBridge _bridge) external onlyOwner {'
  says: the peg owner can point a peg at another bridge
  for:
  - evidence-3
  - action
  - justification
- id: peg20-owner
  call: '0xe9410b5aa32b270154c37752ecc0607c8c7abc5f'
  fn: owner()(address)
  is: '0x0e17c1a78d2a77298df58e5956b33376a1b9f4c2'
  says: the ERC20Peg's owner is the bridge's owner
  for:
  - evidence-3
  - justification
- id: owner-nonce
  nonce: '0x0e17c1a78d2a77298df58e5956b33376a1b9f4c2'
  is: 237
  says: that owner is an account that has sent 237 transactions
  for:
  - evidence-3
  - justification
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyMessage recovers ECDSA against 60% of validators; the three pegs trust this bridge, have withdrawals on and pay what a message names"
  claims: "2dfc58fd9905fe72ab3891338b7202d1850c1d92f43722411fd0510322f76432"
related: []
---

## What happens

Root Network's bridge delivers a message from the Root chain once 60 percent of its validators sign it with ECDSA. Its three pegs pay out on such messages; they hold 19.44 ETH and tokens, 4.06 billion ROOT and NFTs. A quantum attacker with enough validator keys can forge withdrawals from all.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0x110fd9a44a056cb418d07f7d9957d0303f0020e4#code) recovers each signature with ECDSA against the validator at its index and needs 60 percent of the set.
- [ERC20Peg.onMessageReceived](https://etherscan.io/address/0xe9410b5aa32b270154c37752ecc0607c8c7abc5f#code) pays the token, amount and recipient in a bridged message; the RootTokenPeg and ERC721Peg do the same.
- The bridge has no upgrade, but the [pegs' owner](https://etherscan.io/address/0xe9410b5aa32b270154c37752ecc0607c8c7abc5f#code), an active account, can point them at another bridge.

## Reviewer notes

### Mechanism

receiveMessage (Bridge.sol 101-126) checks the fee, calls _verifyMessage (140-189), which requires the supplied validator list to hash to the stored digest of the claimed set and each non-omitted signature to recover to the validator at its index, floor(len x 60 / 100) at least, then calls onMessageReceived on the destination. The validator set changes by a verified message from the pallet (onMessageReceived, 193-204) or by the owner (forceActiveValidatorSet, 244-254), always to ECDSA keys. Verification requires the owner-set active flag, which is on at the block (setActive, 310-313). The receivers, from the bridge's MessageReceived logs (destination indexed), are the ERC20Peg 0xe9410b5a, the RootTokenPeg 0x7556085e and the ERC721Peg 0xc90eda4c. Each accepts a message only from this bridge and with the peg pallet as source, which the signed message itself names, then pays the token, amount and recipient it carries; withdrawals are on in all three. The ERC20Peg holds 19.44 ETH and five priced tokens ($65,649), the RootTokenPeg 4.06 billion ROOT, the ERC721Peg locked NFTs. The pegs' owner (0x0e17c1a7, also the bridge's owner, nonce 237) can setBridgeAddress on each. Rated MEDIUM (exposure rubric, step 3): pooled user funds can be taken by forging the committee; the fix is a new bridge with post-quantum verification that the owner points the pegs at.

### Checks

- eth_getCode at block 26,600,000: 16,256 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x0e17c1a78d2a77298df58e5956b33376a1b9f4c2
- Sourcify/Blockscout for 0x110fd9a44a056cb418d07f7d9957d0303f0020e4: verified, name Bridge
- value at block 26,600,000: 5.99 ETH + 1 priced token = $8,891
- The ETH held, 5.99 ETH at block 26,438,999, is accumulated message fees, which only the owner withdraws.
- Receivers read from MessageReceived logs over the bridge's history (XATU, address-filtered): ERC20Peg (4,144 messages, last block 25,592,439), RootTokenPeg (10,313, last 25,628,911), ERC721Peg (490, last 23,697,953); pegs' holdings and flags read at block 26,600,000.
- MessageReceived logs (destination indexed), five 1,000-block windows from 26,595,001 to 26,600,000: no events.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked for #1543: active flag read; no MessageReceived in the last 5,000 blocks; left a candidate with a narrower question.
- 2026-12-11: reviewed for #1599 (parithosh:01a257ba-645f): receivers identified as the three Root pegs; rated MEDIUM; question closed.

