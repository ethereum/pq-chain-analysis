---
id: eternalstorageproxy-4c36d291-validator-signatures
format: 2
title: Gnosis bridge messages can be forged with four validators' ECDSA keys
status: confirmed
severity: MEDIUM
justification: Forging four validator keys releases bridged tokens; the fix is a contract upgrade by the bridge's
  Safe.
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316#code
  proxy_of: '0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316'
  copies: 1
  upgradeable: 'yes'
  admin: '0x42f38ec5a75accec50054671233dfac9c0e7a3f6'
value:
  usd: 39051812
  whose: users
  basis: escrow
activity: {}
impact: funds-loss
action: Upgrade the bridge through its Safe so that executing a message also needs a post-quantum check, not only
  the validators' ECDSA signatures.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  slot: '0x8'
  is: '0x000000000000000000000000098f51bdfb5d6d319dd4fdf06b64773d25bd1316'
  says: the proxy's implementation slot holds ForeignAMB 0x098f51bd
  for:
  - proxy_of
- id: impl-call
  call: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  fn: implementation()(address)
  is: '0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316'
  says: the proxy reports ForeignAMB 0x098f51bd as its implementation
  for:
  - proxy_of
- id: upgrade
  source: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  file: EternalStorageProxy.sol
  lines:
  - 300
  - 301
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner { _upgradeTo(version,
    implementation);
  says: the upgradeability owner can point the proxy at new code
  for:
  - action
  - justification
  - upgradeable
- id: upowner
  call: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  fn: upgradeabilityOwner()(address)
  is: '0x42f38ec5a75accec50054671233dfac9c0e7a3f6'
  says: the upgradeability owner is Safe 0x42f38ec5
  for:
  - action
  - justification
  - upgradeable
- id: safe-threshold
  call: '0x42f38ec5a75accec50054671233dfac9c0e7a3f6'
  fn: getThreshold()(uint256)
  is: 8
  says: the Safe needs 8 owner signatures
  for:
  - action
- id: ecdsa
  source: '0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316'
  file: Message.sol
  lines:
  - 123
  - 125
  has: address recoveredAddress = ecrecover(hash, v, r, s); require(_validatorContract.isValidator(recoveredAddress));
    require(!addressArrayContains(encounteredAddresses, recoveredAddress));
  says: each signature is recovered with ecrecover and must be a distinct listed validator
  for:
  - evidence-1
  - justification
  - what
- id: allow
  source: '0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316'
  file: BasicForeignAMB.sol
  line: 94
  has: Message.hasEnoughValidSignatures(_data, _signatures, validatorContract(), true);
  says: message execution is gated by the validator signature check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316'
  file: MessageProcessor.sol
  line: 235
  has: bool status = _contract.call.gas(_gas)(_data);
  says: the bridge calls the message's executor with the message's data
  for:
  - what
- id: hashi-on
  source: '0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316'
  file: BasicBridge.sol
  line: 29
  has: bool public constant HASHI_IS_ENABLED = true;
  says: Hashi is enabled, fixed in the code
  for:
  - what
- id: hashi-mgr
  call: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  fn: hashiManager()(address)
  is: '0x93f6eE78451AaCc1Db1db49a12aBfCc4662B9Cc9'
  says: a Hashi manager is set
  for:
  - what
- id: hashi-send
  source: '0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316'
  file: BasicBridge.sol
  lines:
  - 88
  - 89
  has: function _maybeSendDataWithHashi(bytes data) internal { if (HASHI_IS_ENABLED) {
  says: outgoing message data is also dispatched through Hashi
  for:
  - what
- id: hashi-record
  source: '0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316'
  file: BasicForeignAMB.sol
  lines:
  - 134
  - 137
  has: _validateHashiMessage(chainId, threshold, sender, adapters); bytes32 hashMsg = keccak256(abi.encodePacked(data));
    require(!isApprovedByHashi(hashMsg)); _setHashiApprovalForMessage(hashMsg, true);
  says: incoming Hashi messages are validated against the manager and recorded as approved
  for:
  - what
- id: hashi-adapter
  code: '0x9c63010f056e4692a44a510f2f5e8a44b94960bf'
  is: empty
  says: Hashi's only configured adapter has no code on Ethereum
  for:
  - notes
- id: hashi-threshold
  call: '0x93f6ee78451aacc1db1db49a12abfcc4662b9cc9'
  fn: threshold()(uint256)
  is: 1
  says: Hashi's manager requires only 1 of its adapters
  for:
  - notes
- id: hashi-off
  source: '0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316'
  file: BasicBridge.sol
  line: 30
  has: bool public constant HASHI_IS_MANDATORY = false;
  says: Hashi's approval is not required to execute a message, fixed in the code
  for:
  - what
- id: valset
  call: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  fn: validatorContract()(address)
  is: '0xed84a648b3c51432ad0fd1c2cd2c45677e9d4064'
  says: the bridge's validator contract is 0xed84a648
  for:
  - what
- id: valcount
  call: '0xed84a648b3c51432ad0fd1c2cd2c45677e9d4064'
  fn: validatorCount()(uint256)
  is: 7
  says: the validator contract lists 7 validators
  for:
  - evidence-1
  - what
- id: req
  call: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  fn: requiredSignatures()(uint256)
  is: 4
  says: 4 validator signatures are required
  for:
  - evidence-1
  - justification
  - what
- id: omni-bridge
  call: '0x88ad09518695c6c3712ac10a214be5109a655671'
  fn: bridgeContract()(address)
  is: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  says: the Omnibridge uses this address as its message bridge
  for:
  - evidence-2
  - what
  - whose
- id: omni-impl
  call: '0x88ad09518695c6c3712ac10a214be5109a655671'
  fn: implementation()(address)
  is: '0x8eb3b7d8498a6716904577b2579e1c313d48e347'
  says: the Omnibridge runs ForeignOmnibridge 0x8eb3b7d8
  for:
  - what
- id: omni-mediator
  source: '0x8eb3b7d8498a6716904577b2579e1c313d48e347'
  file: ForeignOmnibridge.sol
  lines:
  - 936
  - 939
  has: function _onlyMediator() internal view { IAMB bridge = bridgeContract(); require(msg.sender == address(bridge));
    require(bridge.messageSender() == mediatorContractOnOtherSide());
  says: the Omnibridge's handlers accept calls from the bridge carrying the other side's mediator
  for:
  - evidence-2
  - what
  - whose
- id: omni-release
  source: '0x8eb3b7d8498a6716904577b2579e1c313d48e347'
  file: ForeignOmnibridge.sol
  lines:
  - 2324
  - 2331
  has: function handleNativeTokens( address _token, address _recipient, uint256 _value ) external onlyMediator {
    _ackBridgedTokenDeploy(_token); _handleTokens(_token, true, _recipient, _value);
  says: a bridge message makes the Omnibridge hand native tokens to a recipient
  for:
  - justification
  - what
  - whose
- id: omni-gno
  call: '0x6810e776880c02933d47db1b9fc05908e5386b96'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88ad09518695c6c3712ac10a214be5109a655671'
  is: 1440871103541175045558250
  says: the Omnibridge holds about 1.44 million GNO
  for:
  - evidence-2
  - what
  - whose
- id: gno-symbol
  call: '0x6810e776880c02933d47db1b9fc05908e5386b96'
  fn: symbol()(string)
  is: GNO
  says: the token is GNO
  for:
  - evidence-2
  - what
- id: sigtx
  tx: '0xcfbb2d27a905b7e1e782651b35429fdbf8c040a32f2d2cfc3ff885932cb70943'
  to: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  ok: true
  says: a real executeSignatures transaction went to this bridge and succeeded
  for:
  - evidence-3
  - what
- id: sel
  selector: '0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316'
  fn: executeSignatures(bytes,bytes)
  says: the relay entry point that takes the signatures is in the running code
  for:
  - evidence-3
  - what
- id: omni-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88ad09518695c6c3712ac10a214be5109a655671'
  is: 12057234234986
  says: the Omnibridge holds about 12.1 million USDC
  for:
  - evidence-2
  - what
- id: usdc-symbol
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: symbol()(string)
  is: USDC
  says: the token is USDC
  for:
  - evidence-2
  - what
- id: r-limit-code
  source: '0x8eb3b7d8498a6716904577b2579e1c313d48e347'
  file: ForeignOmnibridge.sol
  lines:
  - 2978
  - 2979
  has: require(withinExecutionLimit(_token, _value)); addTotalExecutedPerDay(_token, getCurrentDay(), _value);
  says: every token release from a bridge message is capped by the execution limits
  for:
  - evidence-2
  - what
- id: r-limit-fn
  source: '0x8eb3b7d8498a6716904577b2579e1c313d48e347'
  file: ForeignOmnibridge.sol
  lines:
  - 1325
  - 1330
  has: function withinExecutionLimit(address _token, uint256 _amount) public view returns (bool) { uint256 nextLimit
    = totalExecutedPerDay(_token, getCurrentDay()).add(_amount); return executionDailyLimit(address(0)) > 0 && executionDailyLimit(_token)
    >= nextLimit && _amount <= executionMaxPerTx(_token);
  says: the limit is per token, per day and per message
  for:
  - what
- id: r-gno-daily
  call: '0x88ad09518695c6c3712ac10a214be5109a655671'
  fn: executionDailyLimit(address)(uint256)
  args:
  - '0x6810e776880c02933d47db1b9fc05908e5386b96'
  is: 36000000000000000000001
  says: at most about 36,000 GNO can be released per day
  for:
  - evidence-2
  - what
- id: r-gno-max
  call: '0x88ad09518695c6c3712ac10a214be5109a655671'
  fn: executionMaxPerTx(address)(uint256)
  args:
  - '0x6810e776880c02933d47db1b9fc05908e5386b96'
  is: 36000000000000000000000
  says: at most 36,000 GNO per message
  for:
  - what
- id: r-usdc-daily
  call: '0x88ad09518695c6c3712ac10a214be5109a655671'
  fn: executionDailyLimit(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 35000000000000
  says: 35M USDC per day, above the 12.1M held
  for:
  - evidence-2
  - what
- id: r-usdc-max
  call: '0x88ad09518695c6c3712ac10a214be5109a655671'
  fn: executionMaxPerTx(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 15000000000000
  says: 15M USDC per message, above the 12.1M held
  for:
  - what
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/366dd334dba1df144bba5d5442766ef2ae5e31e7/multisig-power/fork/second-escrows-gnosis.txt"
  says: "on a fork, four test validators' messages empty the Omnibridge's priced tokens, Gnosis's share of Hop and a DAI bridge; three are refused"
  for: [what, evidence-3, justification, notes]
- id: run-script
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/366dd334dba1df144bba5d5442766ef2ae5e31e7/multisig-power/fork/second-escrows-gnosis.py"
  says: "the script that made it"
  for: [notes]
- id: omni-wsteth
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x88ad09518695c6c3712ac10a214be5109a655671"]
  is: 10798112422546653516161
  says: "the Omnibridge holds 10,798 wstETH"
  for: [what, notes]
- id: omni-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x88ad09518695c6c3712ac10a214be5109a655671"]
  is: 2402582010083090764168
  says: "the Omnibridge holds 2,403 WETH"
  for: [what, notes]
- id: hop-eth
  call: "0x80466247e0e3d56f95a0910e52c82c374f7d65cd"
  fn: "ambBridge()(address)"
  is: "0x4C36d2919e407f0Cc2Ee3c993ccF8ac26d9CE64e"
  says: "Hop's ETH bridge takes its messages from Gnosis through this bridge"
  for: [notes]
- id: hop-usdc
  call: "0xd0bf9465e71a9011ac5b12a4a8cafac491283874"
  fn: "ambBridge()(address)"
  is: "0x4C36d2919e407f0Cc2Ee3c993ccF8ac26d9CE64e"
  says: "Hop's USDC bridge takes its messages from Gnosis through this bridge"
  for: [notes]
- id: hop-dai
  call: "0xc3d56808907f6a45042c7e81a8a7db72c5f7f9f6"
  fn: "ambBridge()(address)"
  is: "0x4C36d2919e407f0Cc2Ee3c993ccF8ac26d9CE64e"
  says: "Hop's DAI bridge takes its messages from Gnosis through this bridge"
  for: [notes]
- id: hop-usdt
  call: "0x8796860ca1677bf5d54ce5a348fe4b779a8212f3"
  fn: "ambBridge()(address)"
  is: "0x4C36d2919e407f0Cc2Ee3c993ccF8ac26d9CE64e"
  says: "Hop's USDT bridge takes its messages from Gnosis through this bridge"
  for: [notes]
- id: dai-bridge
  call: "0x95d4fae56f49c2fe6700a7135b6fb7a5aba5a450"
  fn: "bridgeContract()(address)"
  is: "0x4C36d2919e407f0Cc2Ee3c993ccF8ac26d9CE64e"
  says: "so does an older bridge that holds 38,079 DAI"
  for: [notes]
- id: omni-depositors
  source: "0x8eb3b7d8498a6716904577b2579e1c313d48e347"
  file: "ForeignOmnibridge.sol"
  line: 1121
  has: "token.safeTransferFrom(msg.sender, address(this), _value);"
  says: "a user who sends tokens to Gnosis pays them into the Omnibridge"
  for: [whose, notes]
- id: dai-depositors
  source: "0x12dd0632428e02cfba0fe834a6969fdc9c28219e"
  file: "ForeignMultiAMBErc20ToErc677.sol"
  line: 2088
  has: "token.transferFrom(msg.sender, to, _value);"
  says: "and the DAI into the older bridge"
  for: [whose, notes]
- id: hop-depositors
  source: "0x3666f603cc164936c1b87e207f36beba4ac5f18a"
  file: "contracts/bridges/L1_ERC20_Bridge.sol"
  line: 30
  has: "l1CanonicalToken.safeTransferFrom(from, address(this), amount);"
  says: "and USDC, DAI and USDT into Hop's bridges"
  for: [whose, notes]
- id: hop-eth-depositors
  source: "0xb8901acb165ed027e32754e0ffe830802919727f"
  file: "contracts/bridges/L1_ETH_Bridge.sol"
  line: 23
  has: "require(msg.value == amount,"
  says: "and ETH into Hop's ETH bridge"
  for: [whose, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
reviews:
- who: r-4c36d291, the row's refuter
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row (also its author)
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Kev''s first-study finding, MEDIUM (PQ-5): Gnosis''s ForeignAMB runs any message 4 of its 7 validators
    sign with ECDSA; Hashi is enabled but HASHI_IS_MANDATORY is fixed false; a forged message can release all 12.94M
    USDC from the Omnibridge in one message and GNO up to 36,000 a day; an 8-of-15 Safe can upgrade. Claude added
    the execution limits after a refuter; a fresh refuter agrees on the final card, as two did before on the rest.
    Claude read the sheet. A relay replay failing on its sender''s gas limit is noted for a possible row.'
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Omnibridge ($38.7M of priced tokens), Hop's Gnosis shares (chainBalance(100) = the run's 'owed') and the old DAI bridge match the run; each has a deposit check; $39,051,812 holds."
  claims: "9c5debb61beb6dec65dc5e1abe385817d459848dc5e2b17278ca12375521d08e"
related: []
---

## What happens

This bridge runs any message that 4 of its 7 validators sign with ECDSA. Four keys recovered from public signatures forge payouts of $39.1 million, mostly from the Omnibridge, within a day, and its GNO at 36,000 a day. Hashi records messages, but a message runs without its approval.

## Evidence

- [The signature check](https://etherscan.io/address/0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316#code) recovers each signature with ecrecover and needs 4 distinct listed validators out of 7.
- [The Omnibridge](https://etherscan.io/address/0x88ad09518695c6c3712ac10a214be5109a655671#code) takes its messages from this bridge and holds 1.44 million GNO and 12.1 million USDC, released within per-token daily limits.
- [A real transaction](https://etherscan.io/tx/0xcfbb2d27a905b7e1e782651b35429fdbf8c040a32f2d2cfc3ff885932cb70943) shows validator signatures in public. In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/366dd334dba1df144bba5d5442766ef2ae5e31e7/multisig-power/fork/second-escrows-gnosis.txt) four test keys empty the Omnibridge's priced tokens; three are refused.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy whose implementation (slot 8) is ForeignAMB 0x098f51bd. executeSignatures calls Message.hasEnoughValidSignatures (Message.sol 95-128): requiredSignatures() rounds of ecrecover, each recovered address must pass validatorContract().isValidator and be distinct. The validator contract 0xed84a648 lists 7 validators and requires 4. _executeMessage (108-124) requires Hashi's approval only if HASHI_IS_ENABLED && HASHI_IS_MANDATORY. HASHI_IS_ENABLED is true and hashiManager() returns a live manager (0x93f6ee78): outgoing data is dispatched through Hashi (BasicBridge.sol 88-92) and incoming Hashi messages are validated and recorded as approved (onMessage, BasicForeignAMB.sol 134-137); HASHI_IS_MANDATORY is the constant false (BasicBridge.sol 30), so that approval is never required to execute. processMessage then calls the executor with the message data (MessageProcessor.sol 235). The Omnibridge 0x88ad0951 (implementation 0x8eb3b7d8) names this AMB as bridgeContract(); its onlyMediator handlers accept calls from this AMB carrying the other side's mediator, and release tokens to the recipient; it holds 1.44M GNO and 12.1M USDC. Validator signatures are posted on Ethereum in relay calldata, so their public keys are public. upgradeTo is onlyUpgradeabilityOwner, Safe 0x42f38ec5; the Safe also owns the validator contract and the Omnibridge.

### Checks

- Header facts: this address alone, at block 26,740,000.
- Ruled out: an ERC-1271 or code-size path for validators: hasEnoughValidSignatures has none (Message.sol 111-127).
- Ruled out: a fix by setting: HASHI_IS_MANDATORY is a compile-time constant, so making Hashi required needs an upgrade; rotating validators to new keys does not help once old keys sign on-chain.
- Ruled out: Hashi already stopping a forged message without ECDSA: its only adapter has no code on Ethereum and its threshold is 1, so a required-Hashi upgrade needs a real adapter set first, not just flipping HASHI_IS_MANDATORY.
- proxy_of: the implementation sits in slot 8, not an EIP-1967 slot, so the tool doesn't read it.
- Value: $39.1 million, as escrow: the Omnibridge, $38.7 million (card eternalstorageproxy-88ad0951-validator-signatures); Gnosis's share of four Hop bridges, $0.30 million (their own cards and gnosissafe-1ec07855-admin-owner-keys count it too); and the older bridge 0x95d4fae5, $0.04 million (no card). No limit slows any of it past one day. This address itself holds $5. GNO has no price in the list: 1.44 million, 36,000 a day at most, so 41 days. TUSD and most of the stETH were refused and aren't counted. Whose money: users', who lock it to have it on Gnosis.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2027-01-01: value 5 to 39,051,812: what forged messages release, from a run, by the census's ruling on #209 (8274906180); the block moved to 26,740,000. MEDIUM stands.
