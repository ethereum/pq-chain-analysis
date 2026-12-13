---
id: eternalstorageproxy-1715a3e4-validator-signatures
format: 2
title: PulseChain's Omnibridge pays out on five validators' forgeable ECDSA keys
status: confirmed
severity: MEDIUM
justification: Forging five bridge validator keys releases the tokens it holds; the fix is an upgrade of the message bridge.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x1715a3e4a142d8b698131108995174f37aeba10d"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1715a3e4a142d8b698131108995174f37aeba10d#code
  proxy_of: "0xb7df1e00ae030e966e635ede273625240546b873"
  copies: 1
  family:
  upgradeable: 'yes'
  admin: "0x610094ab29d1bf683719d2ce3495d8635a47bfc6"
value:
  usd: 31634814
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the message bridge so that a message also needs a post-quantum check, not only validators' ECDSA keys.
evidence_level: source
checks:
- id: impl
  call: '0x1715a3e4a142d8b698131108995174f37aeba10d'
  fn: implementation()(address)
  is: '0xb7df1e00ae030e966e635ede273625240546b873'
  says: the Omnibridge runs ForeignOmnibridge 0xb7df1e00
  for:
  - proxy_of
- id: upgrade
  source: '0x1715a3e4a142d8b698131108995174f37aeba10d'
  file: EternalStorageProxy.sol
  line: 415
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
  says: the upgradeability owner can point the proxy at new code
  for:
  - upgradeable
- id: upowner
  call: '0x1715a3e4a142d8b698131108995174f37aeba10d'
  fn: upgradeabilityOwner()(address)
  is: '0x13a9594a2696d3c35f9d6e4be6b332f699c57801'
  says: the upgradeability owner is 0x13a9594a
  for:
  - upgradeable
  - notes
- id: upowner-nonce
  nonce: '0x13a9594a2696d3c35f9d6e4be6b332f699c57801'
  is: 0
  says: that owner is a key that has never sent a transaction, so it is presumed live
  for:
  - notes
- id: bridge
  call: '0x1715a3e4a142d8b698131108995174f37aeba10d'
  fn: bridgeContract()(address)
  is: '0xd0764fae29e0a6a96ff685f71cfc685456d5636c'
  says: the Omnibridge takes its messages from PulseChain's message bridge 0xd0764fae
  for:
  - what
  - evidence-1
- id: mediator
  source: '0xb7df1e00ae030e966e635ede273625240546b873'
  file: ForeignOmnibridge.sol
  lines:
  - 936
  - 939
  has: function _onlyMediator() internal view { IAMB bridge = bridgeContract(); require(msg.sender == address(bridge));
    require(bridge.messageSender() == mediatorContractOnOtherSide());
  says: its handlers accept only calls from the message bridge that carry the partner mediator on PulseChain
  for:
  - what
  - evidence-1
- id: release
  source: '0xb7df1e00ae030e966e635ede273625240546b873'
  file: ForeignOmnibridge.sol
  lines:
  - 2312
  - 2319
  has: function handleNativeTokens( address _token, address _recipient, uint256 _value ) external onlyMediator {
    _ackBridgedTokenDeploy(_token); _handleTokens(_token, true, _recipient, _value);
  says: such a message makes the Omnibridge hand native tokens to the recipient it names
  for:
  - what
  - evidence-1
  - justification
- id: limit
  source: '0xb7df1e00ae030e966e635ede273625240546b873'
  file: ForeignOmnibridge.sol
  line: 2932
  has: require(withinExecutionLimit(_token, _value));
  says: every release is capped by the token's execution limits
  for:
  - notes
- id: ecdsa
  source: '0xe98699957d3504acd57fff861e4b77b57eb02467'
  file: ForeignAMB.sol
  line: 134
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: the message bridge recovers each signature with ecrecover
  for:
  - what
  - evidence-2
  - justification
- id: isval
  source: '0xe98699957d3504acd57fff861e4b77b57eb02467'
  file: ForeignAMB.sol
  line: 135
  has: require(_validatorContract.isValidator(recoveredAddress));
  says: each recovered signer must be a listed validator
  for:
  - evidence-2
- id: amb-impl
  call: '0xd0764fae29e0a6a96ff685f71cfc685456d5636c'
  fn: implementation()(address)
  is: '0xe98699957d3504acd57fff861e4b77b57eb02467'
  says: the message bridge runs ForeignAMB 0xe9869995
  for:
  - evidence-2
- id: amb-upowner
  call: '0xd0764fae29e0a6a96ff685f71cfc685456d5636c'
  fn: upgradeabilityOwner()(address)
  is: '0xdf5d165a7eb95d26355c56d53799b7da1240e585'
  says: the message bridge is upgraded by 0xdf5d165a
  for:
  - action
  - justification
- id: req
  call: '0xd0764fae29e0a6a96ff685f71cfc685456d5636c'
  fn: requiredSignatures()(uint256)
  is: 5
  says: the message bridge needs 5 validator signatures
  for:
  - what
  - evidence-2
  - justification
- id: valcount
  call: '0x2fa878ab3f87cc1c9737fc071108f904c0b0c95d'
  fn: validatorCount()(uint256)
  is: 8
  says: its validator contract lists 8 validators
  for:
  - what
  - evidence-2
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1715a3e4a142d8b698131108995174f37aeba10d'
  is: 4139746261781717453783
  says: the Omnibridge holds about 4,140 WETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1715a3e4a142d8b698131108995174f37aeba10d'
  is: 10692003253661
  says: the Omnibridge holds about 10.7 million USDC
  for:
  - evidence-3
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1715a3e4a142d8b698131108995174f37aeba10d'
  is: 9924278721127179983896429
  says: the Omnibridge holds about 9.9 million DAI
  for:
  - evidence-3
- id: chain369
  call: '0xd0764fae29e0a6a96ff685f71cfc685456d5636c'
  fn: destinationChainId()(uint256)
  is: 369
  says: the message bridge's other side is chain 369
  for:
  - what
- id: chain369-name
  ref: https://github.com/ethereum-lists/chains/blob/54c599bfd40a6df6812fc4d130bde2d9162a7f47/_data/chains/eip155-369.json
  says: the public chain list names chain 369 PulseChain
  for:
  - what
sources:
- who: "skylenet:T-01a26074-f07d-72b8-b09c-487647808bac"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: handleNativeTokens is onlyMediator behind ForeignAMB, which recovers 5 of 8 validators with ecrecover; destinationChainId 369 names PulseChain"
  claims: "1dafc503581597615332c8abd3f4a4caa0648747d2755075ce5c370b8c564bc4"
related:
- eternalstorageproxy-d0764fae-validator-signatures
---

## What happens

This Omnibridge holds the tokens users bridge from Ethereum to PulseChain and releases them on a message from its partner on PulseChain. The message bridge runs any message that 5 of its 8 validators sign with ECDSA, so a quantum attacker who derives five keys can release what it holds.

## Evidence

- The [Omnibridge](https://etherscan.io/address/0xb7df1e00ae030e966e635ede273625240546b873#code) pays native tokens to the recipient a message names, if the message comes through [PulseChain's message bridge](https://etherscan.io/address/0xd0764fae29e0a6a96ff685f71cfc685456d5636c).
- The [message bridge](https://etherscan.io/address/0xe98699957d3504acd57fff861e4b77b57eb02467#code) recovers each signature with ecrecover and needs 5 distinct validators out of 8.
- The Omnibridge holds about 4,140 [WETH](https://etherscan.io/token/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2?a=0x1715a3e4a142d8b698131108995174f37aeba10d), 10.7 million USDC and 9.9 million DAI.

## Reviewer notes

### Mechanism

handleNativeTokens is onlyMediator: msg.sender must be bridgeContract() (ForeignAMB proxy 0xd0764fae) and the AMB's messageSender() must be the mediator on PulseChain. The AMB calls the Omnibridge inside executeSignatures after Message.hasEnoughValidSignatures recovers requiredSignatures() (5) distinct validators of 8 with ecrecover. _handleTokens then releases the token to the recipient within its execution limits (line 2932). The message bridge's card read the daily limits for USDC, USDT, DAI and WETH as far above the balances. The Omnibridge is upgraded by 0x13a9594a, a key that has never sent a transaction; the message bridge by 0xdf5d165a.

### Checks

- eth_getCode at block 26,600,000: 1,222 bytes; EternalStorageProxy keeps the implementation in its own slot, read through implementation().
- owner() at block 26,600,000: 0x610094ab29d1bf683719d2ce3495d8635a47bfc6
- Sourcify/Blockscout for 0x1715a3e4a142d8b698131108995174f37aeba10d: verified, name EternalStorageProxy
- value at block 26,600,000: 0.00 ETH + 40 priced tokens = $31,634,814
- The verifier itself is carded (eternalstorageproxy-d0764fae); this entry covers the contract holding the money.
- Rated MEDIUM like the message bridge: the fix is an upgrade by a known key plus validators moving to post-quantum keys.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: checked for #1403 against verified source; added the reads of the guards and names noted in Checks.
