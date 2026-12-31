---
id: eternalstorageproxy-88ad0951-validator-signatures
format: 2
title: Gnosis's Omnibridge pays out on four validators' forgeable ECDSA keys
status: confirmed
severity: MEDIUM
justification: Forging four bridge validator keys releases the tokens it holds; the fix is an upgrade by the bridge's Safe.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x88ad09518695c6c3712ac10a214be5109a655671"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x88ad09518695c6c3712ac10a214be5109a655671#code
  proxy_of: "0x8eb3b7d8498a6716904577b2579e1c313d48e347"
  copies: 1
  family:
  upgradeable: 'yes'
  admin: "0x42f38ec5a75accec50054671233dfac9c0e7a3f6"
value:
  usd: 42819258
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the message bridge through its Safe so that a message also needs a post-quantum check, not only validators' ECDSA keys.
evidence_level: source
checks:
- id: impl
  call: '0x88ad09518695c6c3712ac10a214be5109a655671'
  fn: implementation()(address)
  is: '0x8eb3b7d8498a6716904577b2579e1c313d48e347'
  says: the Omnibridge runs ForeignOmnibridge 0x8eb3b7d8
  for:
  - proxy_of
- id: upgrade
  source: '0x88ad09518695c6c3712ac10a214be5109a655671'
  file: EternalStorageProxy.sol
  line: 300
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
  says: the upgradeability owner can point the proxy at new code
  for:
  - upgradeable
  - action
  - justification
- id: upowner
  call: '0x88ad09518695c6c3712ac10a214be5109a655671'
  fn: upgradeabilityOwner()(address)
  is: '0x42f38ec5a75accec50054671233dfac9c0e7a3f6'
  says: the upgradeability owner is Safe 0x42f38ec5, which also owns the message bridge
  for:
  - upgradeable
  - action
- id: safe-threshold
  call: '0x42f38ec5a75accec50054671233dfac9c0e7a3f6'
  fn: getThreshold()(uint256)
  is: 8
  says: the Safe needs 8 owner signatures
  for:
  - notes
- id: bridge
  call: '0x88ad09518695c6c3712ac10a214be5109a655671'
  fn: bridgeContract()(address)
  is: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  says: the Omnibridge takes its messages from Gnosis's message bridge 0x4c36d291
  for:
  - what
  - evidence-1
- id: mediator
  source: '0x8eb3b7d8498a6716904577b2579e1c313d48e347'
  file: ForeignOmnibridge.sol
  lines:
  - 936
  - 939
  has: function _onlyMediator() internal view { IAMB bridge = bridgeContract(); require(msg.sender == address(bridge));
    require(bridge.messageSender() == mediatorContractOnOtherSide());
  says: its handlers accept only calls from the message bridge that carry the partner mediator on Gnosis Chain
  for:
  - what
  - evidence-1
- id: release
  source: '0x8eb3b7d8498a6716904577b2579e1c313d48e347'
  file: ForeignOmnibridge.sol
  lines:
  - 2324
  - 2331
  has: function handleNativeTokens( address _token, address _recipient, uint256 _value ) external onlyMediator {
    _ackBridgedTokenDeploy(_token); _handleTokens(_token, true, _recipient, _value);
  says: such a message makes the Omnibridge hand native tokens to the recipient it names
  for:
  - what
  - evidence-1
  - justification
- id: limit
  source: '0x8eb3b7d8498a6716904577b2579e1c313d48e347'
  file: ForeignOmnibridge.sol
  line: 2978
  has: require(withinExecutionLimit(_token, _value));
  says: every release is capped by the token's execution limits
  for:
  - notes
- id: ecdsa
  source: '0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316'
  file: Message.sol
  lines:
  - 123
  - 125
  has: address recoveredAddress = ecrecover(hash, v, r, s); require(_validatorContract.isValidator(recoveredAddress));
    require(!addressArrayContains(encounteredAddresses, recoveredAddress));
  says: the message bridge recovers each signature with ecrecover and needs distinct listed validators
  for:
  - what
  - evidence-2
  - justification
- id: amb-impl
  call: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  fn: implementation()(address)
  is: '0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316'
  says: the message bridge runs ForeignAMB 0x098f51bd
  for:
  - evidence-2
- id: req
  call: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  fn: requiredSignatures()(uint256)
  is: 4
  says: the message bridge needs 4 validator signatures
  for:
  - what
  - evidence-2
  - justification
- id: valcount
  call: '0xed84a648b3c51432ad0fd1c2cd2c45677e9d4064'
  fn: validatorCount()(uint256)
  is: 7
  says: its validator contract lists 7 validators
  for:
  - what
  - evidence-2
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88ad09518695c6c3712ac10a214be5109a655671'
  is: 12716440415356
  says: the Omnibridge holds about 12.7 million USDC
  for:
  - what
  - evidence-3
- id: gno
  call: '0x6810e776880c02933d47db1b9fc05908e5386b96'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88ad09518695c6c3712ac10a214be5109a655671'
  is: 1441370830537342810523851
  says: the Omnibridge holds about 1.44 million GNO
  for:
  - what
  - evidence-3
- id: usdc-max
  call: '0x88ad09518695c6c3712ac10a214be5109a655671'
  fn: executionMaxPerTx(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 15000000000000
  says: up to 15 million USDC can leave in one message, more than it holds
  for:
  - evidence-3
  - notes
- id: chain100
  call: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  fn: destinationChainId()(uint256)
  is: 100
  says: the message bridge's other side is chain 100
  for:
  - what
- id: chain100-name
  ref: https://github.com/ethereum-lists/chains/blob/54c599bfd40a6df6812fc4d130bde2d9162a7f47/_data/chains/eip155-100.json
  says: the public chain list names chain 100 Gnosis
  for:
  - what
- id: second-need
  call: "0x42f38ec5a75accec50054671233dfac9c0e7a3f6"
  fn: "getThreshold()(uint256)"
  is: 8
  says: "the Safe behind the second route needs 8 of its owners"
  for: [evidence-3, notes]
- id: second-1
  call: "0x88ad09518695c6c3712ac10a214be5109a655671"
  fn: "upgradeabilityOwner()(address)"
  is: "0x42f38ec5a75accec50054671233dfac9c0e7a3f6"
  says: "the bridge obeys the Safe"
  for: [evidence-3, notes]
- id: second-power
  call: "0x88ad09518695c6c3712ac10a214be5109a655671"
  from: "0x42f38ec5a75accec50054671233dfac9c0e7a3f6"
  data: "0x3ad06d160000000000000000000000000000000000000000000000000000000000000007000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: "the Safe can replace the bridge's code at once"
  for: [evidence-3, notes]
- id: second-stranger
  call: "0x88ad09518695c6c3712ac10a214be5109a655671"
  from: "0x9999999999999999999999999999999999999999"
  data: "0x3ad06d160000000000000000000000000000000000000000000000000000000000000007000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: second-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/1fa1138554aef44da6b2c6e8c268f9926d674ed1/multisig-power/fork/no-wait.txt"
  says: "the run on a fork: the forged owner keys take what the contract holds"
  for: [evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: handleNativeTokens is onlyMediator behind ForeignAMB, which recovers 4 of 7 validators; executionMaxPerTx exceeds the USDC held"
  claims: "8d256e17bdc459c75f2c6df413336130f1ea123e928494aac9387893324b9dd5"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds. Only the new line, second-* checks, related and History changed vs main; the 8-of-15 Safe owns the proxy directly, second-power ok, stranger refused; no wait or timelock."
  claims: "336c738a1e371a6a5e16e34e8ede3a9cecee32a49c9fb4ead02bbb869f5347ea"
related:
- gnosissafe-42f38ec5-admin-owner-keys
- eternalstorageproxy-4c36d291-validator-signatures
---

## What happens

This Omnibridge holds the tokens users bridge from Ethereum to Gnosis Chain and releases them on a message from its partner on Gnosis. The message bridge runs any message that 4 of its 7 validators sign with ECDSA, so a quantum attacker who derives four keys can release what it holds.

## Evidence

- The [Omnibridge](https://etherscan.io/address/0x8eb3b7d8498a6716904577b2579e1c313d48e347#code) pays native tokens to the recipient a message names, if the message comes through [Gnosis's message bridge](https://etherscan.io/address/0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e).
- The [message bridge](https://etherscan.io/address/0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316#code) recovers each signature with ecrecover and needs 4 distinct validators out of 7.
- The Omnibridge holds about 12.7 million [USDC](https://etherscan.io/token/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x88ad09518695c6c3712ac10a214be5109a655671) and 1.44 million GNO; up to 15 million USDC can leave in one message. Eight forged keys of its upgrade Safe replace the code at once.

## Reviewer notes

### Mechanism

handleNativeTokens and handleNativeTokensAndCall are onlyMediator: msg.sender must be bridgeContract() (ForeignAMB proxy 0x4c36d291) and the AMB's messageSender() must be the mediator on Gnosis Chain. The AMB calls the Omnibridge inside executeSignatures after Message.hasEnoughValidSignatures recovers requiredSignatures() (4) distinct validators of 7 with ecrecover; Hashi is enabled on the AMB but not mandatory (see its card). _handleTokens then releases the token to the recipient within executionDailyLimit and executionMaxPerTx per token. A forged message from the Gnosis-side mediator therefore pays out whatever the limits allow, which for USDC exceeds the balance. Both proxies are upgraded by the 8-signature Safe 0x42f38ec5.

### Checks

- eth_getCode at block 26,600,000: 992 bytes; EternalStorageProxy keeps the implementation in its own slot, read through implementation().
- owner() and upgradeabilityOwner() at block 26,600,000: Safe 0x42f38ec5 (threshold 8, read at the block).
- Sourcify/Blockscout for 0x88ad09518695c6c3712ac10a214be5109a655671: verified, name EternalStorageProxy
- value at block 26,600,000: 0.00 ETH + 29 priced tokens = $42,819,258
- The verifier itself is carded (eternalstorageproxy-4c36d291); this entry covers the contract holding the money, as the Snowbridge agent and Polygon predicates do.
- Rated MEDIUM like the message bridge: the fix is an upgrade by a known Safe plus validators moving to post-quantum keys.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: checked for #1403 against verified source; added the reads of the guards and names noted in Checks.
- 2026-12-30: a second route added (#209): the forged owners of Safe 0x42f38ec5 reach the same money. Rating unchanged: the owners can swap their keys.
