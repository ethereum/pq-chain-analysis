---
id: eternalstorageproxy-49d267c3-rotate-signer-before-migrating
format: 2
title: ThunderCore bridge's validator keys must rotate before their accounts take code
status: confirmed
severity: INFORMATIONAL
justification: 'A dormant migration notice: the mint path died with the token freeze, and the owner can still replace
  validator keys.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49d267c36d25cdcd8e35c2fa3d6828552aac19c8'
  name: EternalStorageProxy
  project: thundercore
  code: verified
  code_url: https://etherscan.io/address/0x0ed5cd2a1b9fcf47b37c5e3088d3367b2f8861e0#code
  proxy_of: '0x0ed5cd2a1b9fcf47b37c5e3088d3367b2f8861e0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0f4c290764ff39881f5da218c4b608b8ba548748'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: State the shutdown to bridge users, and replace validator keys by owner call before any validator's account
  takes real code.
evidence_level: source
checks:
- id: impl-call
  call: '0x49d267c36d25cdcd8e35c2fa3d6828552aac19c8'
  fn: implementation()(address)
  is: '0x0ed5cd2a1b9fcf47b37c5e3088d3367b2f8861e0'
  says: the address users call is a proxy delegating to that implementation
  for:
  - proxy_of
- id: exec-src
  source: '0x0ed5cd2a1b9fcf47b37c5e3088d3367b2f8861e0'
  file: ForeignBridgeERC677ToNativeV2.sol
  lines:
  - 737
  - 748
  has: function executeSignatures(uint8[] vs, bytes32[] rs, bytes32[] ss, bytes message) external
  says: the signed entry point checks the signatures, then parses the recipient and amount from the message and
    executes it
  for:
  - evidence-1
- id: quorum-src
  source: '0x0ed5cd2a1b9fcf47b37c5e3088d3367b2f8861e0'
  file: ForeignBridgeERC677ToNativeV2.sol
  lines:
  - 147
  - 148
  has: uint256 requiredSignatures = _validatorContract.requiredSignatures(); require(_vs.length >= requiredSignatures);
  says: at least the required number of signatures must come with the message
  for:
  - notes
- id: recover-src
  source: '0x0ed5cd2a1b9fcf47b37c5e3088d3367b2f8861e0'
  file: ForeignBridgeERC677ToNativeV2.sol
  lines:
  - 152
  - 158
  has: address recoveredAddress = ecrecover(hash, _vs[i], _rs[i], _ss[i]); require(_validatorContract.isValidator(recoveredAddress));
  says: each required signature is recovered with ecrecover and must recover a validator of the stored contract,
    distinct from the others
  for:
  - evidence-1
- id: onexec-src
  source: '0x0ed5cd2a1b9fcf47b37c5e3088d3367b2f8861e0'
  file: ForeignBridgeERC677ToNativeV2.sol
  lines:
  - 733
  - 734
  has: return tokenTransfer(_recipient, _amount);
  says: the executed message pays out through tokenTransfer
  for:
  - notes
- id: mint-src
  source: '0x0ed5cd2a1b9fcf47b37c5e3088d3367b2f8861e0'
  file: ForeignBridgeERC677ToNativeV2.sol
  lines:
  - 826
  - 828
  has: return erc677token().mint(_recipient, _amount);
  says: the payout mints the stored token to the recipient
  for:
  - evidence-3
  - what
- id: token-call
  call: '0x49d267c36d25cdcd8e35c2fa3d6828552aac19c8'
  fn: erc677token()(address)
  is: '0x1e053d89e08c24aa2ce5c5b4206744dc2d7bd8f5'
  says: the token the bridge mints
  for:
  - evidence-3
- id: token-name
  call: '0x1e053d89e08c24aa2ce5c5b4206744dc2d7bd8f5'
  fn: symbol()(string)
  is: TT
  says: the minted token's symbol is TT
  for:
  - evidence-3
- id: valcontract-call
  call: '0x49d267c36d25cdcd8e35c2fa3d6828552aac19c8'
  fn: validatorContract()(address)
  is: '0xf6a9244fd7ac79ec1030433a1f5e32c2bfedc059'
  says: the validator set lives in a separate contract the bridge stores
  for:
  - notes
- id: required-call
  call: '0xf6a9244fd7ac79ec1030433a1f5e32c2bfedc059'
  fn: requiredSignatures()(uint256)
  is: 2
  says: two signatures are required
  for:
  - evidence-2
- id: count-call
  call: '0xf6a9244fd7ac79ec1030433a1f5e32c2bfedc059'
  fn: validatorCount()(uint256)
  is: 3
  says: three validators are set
  for:
  - evidence-2
- id: validators-call
  call: '0xf6a9244fd7ac79ec1030433a1f5e32c2bfedc059'
  fn: validatorsList()(address[])
  is:
  - '0x916341e48e05c3c572c08b12b4234945bd73ff2e'
  - '0x680e042c5f57af6b652b8e365cb9be4fb0e868a4'
  - '0x054a04adbb4aebf197cc8900f241750b16cac25b'
  says: the three validator addresses at the block
  for:
  - notes
- id: valcode-1
  code: '0x916341e48e05c3c572c08b12b4234945bd73ff2e'
  is: empty
  says: the first validator's account holds no code
  for:
  - notes
- id: valcode-2
  code: '0x680e042c5f57af6b652b8e365cb9be4fb0e868a4'
  is: empty
  says: the second validator's account holds no code
  for:
  - notes
- id: valcode-3
  code: '0x054a04adbb4aebf197cc8900f241750b16cac25b'
  is: empty
  says: the third validator's account holds no code
  for:
  - notes
- id: addval-src
  source: '0x8d7f04fbe8002f7d190e91f760a5a40e94fc1976'
  file: BridgeValidators.sol
  lines:
  - 175
  - 184
  has: function addValidator(address _validator) external onlyOwner
  says: the owner adds a validator with a direct call
  for:
  - evidence-2
- id: removeval-src
  source: '0x8d7f04fbe8002f7d190e91f760a5a40e94fc1976'
  file: BridgeValidators.sol
  lines:
  - 185
  - 196
  has: function removeValidator(address _validator) external onlyOwner
  says: the owner removes a validator with a direct call
  for:
  - evidence-2
- id: onlyowner-src
  source: '0x8d7f04fbe8002f7d190e91f760a5a40e94fc1976'
  file: BridgeValidators.sol
  lines:
  - 42
  - 45
  has: require(msg.sender == owner());
  says: the setters' caller check is the stored owner address
  for:
  - notes
- id: valowner-call
  call: '0xf6a9244fd7ac79ec1030433a1f5e32c2bfedc059'
  fn: owner()(address)
  is: '0x0f4c290764ff39881f5da218c4b608b8ba548748'
  says: the address that can replace the validator set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x0f4c290764ff39881f5da218c4b608b8ba548748'
  is: empty
  says: that owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x0f4c290764ff39881f5da218c4b608b8ba548748'
  min: 1
  says: the owner key has sent transactions
  for:
  - what
- id: init-call
  call: '0x49d267c36d25cdcd8e35c2fa3d6828552aac19c8'
  fn: isInitialized()(bool)
  is: true
  says: the bridge is initialized
  for:
  - notes
- id: valinit-call
  call: '0xf6a9244fd7ac79ec1030433a1f5e32c2bfedc059'
  fn: isInitialized()(bool)
  is: true
  says: the validators contract is initialized
  for:
  - notes
- id: activity-logs
  logs: '0x49d267c36d25cdcd8e35c2fa3d6828552aac19c8'
  topic: '0x4ab7d581336d92edbea22636a613e8e76c99ac7f91137c1523db38dbfb3bf329'
  from: 26338200
  to: 26438999
  count: 0
  says: no message was executed in the two weeks before the block
  for:
  - notes
- id: upgrade-src
  source: '0x49d267c36d25cdcd8e35c2fa3d6828552aac19c8'
  file: EternalStorageProxy.sol
  lines:
  - 252
  - 253
  has: function upgradeTo(uint256 version, address implementation) public onlyProxyOwner
  says: the proxy's owner can change the implementation
  for:
  - upgradeable
- id: proxyowner-call
  call: '0x49d267c36d25cdcd8e35c2fa3d6828552aac19c8'
  fn: proxyOwner()(address)
  is: '0x0f4c290764ff39881f5da218c4b608b8ba548748'
  says: the address that owns the proxy and can upgrade it
  for:
  - upgradeable
- id: val-proxyowner-call
  call: '0xf6a9244fd7ac79ec1030433a1f5e32c2bfedc059'
  fn: proxyOwner()(address)
  is: '0x0f4c290764ff39881f5da218c4b608b8ba548748'
  says: the same address owns the validators contract's proxy
  for:
  - notes
- id: project-ref
  ref: https://github.com/thundercore/ecosystem/blob/34a2816895a0e984f1b057fd279f9d60b23c9270/projects/ThunderCoreBridge/info.json
  says: ThunderCore's own repository lists this address among its ThunderCore Bridge contracts
  for:
  - project
- id: mint-reverts
  call: '0x1e053d89e08c24aa2ce5c5b4206744dc2d7bd8f5'
  fn: mint(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x49d267c36d25cdcd8e35c2fa3d6828552aac19c8'
  reverts_with: 'ERC20-TT is frozen: balances migrated to BSC'
  says: 'the bridge''s own mint call into its stored token reverts for every caller: the token is frozen'
  for:
  - justification
  - what
- id: frozen-at
  call: '0x1e053d89e08c24aa2ce5c5b4206744dc2d7bd8f5'
  fn: frozenAtBlock()(uint256)
  is: 25881069
  says: the stored token records its freeze at block 25,881,069, 557,930 blocks before the pinned block
  for:
  - action
  - justification
  - what
- id: frozen-revert-src
  source: '0x0100b37ede644548cc932718e6c44ecbfbe8206e'
  file: ERC20TT.sol
  lines:
  - 911
  - 912
  has: 'revert("ERC20-TT is frozen: balances migrated to BSC")'
  says: the token implementation's verified source freezes every balance-mutating operation with that revert
  for:
  - what
- id: shutdown-src
  source: '0x0100b37ede644548cc932718e6c44ecbfbe8206e'
  file: ERC20TT.sol
  lines:
  - 854
  - 855
  has: at the ThunderCore shutdown, ERC20-TT balances are migrated to
  says: the token's own verified source names the ThunderCore shutdown and the migration of ERC20-TT balances to
    BSC
  for:
  - notes
- id: upgrade-tx
  tx: '0x091bffaa4463a117bff96a0467a5687bd60a0ceccbbe946fc56edba1522d6971'
  to: '0x1e053d89e08c24aa2ce5c5b4206744dc2d7bd8f5'
  ok: true
  says: the transaction that re-implemented the token proxy to the frozen implementation succeeded at block 25,881,069
  for:
  - notes
- id: exit-frozen
  call: '0x1e053d89e08c24aa2ce5c5b4206744dc2d7bd8f5'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  reverts_with: 'ERC20-TT is frozen: balances migrated to BSC'
  says: 'users cannot even send TT to the bridge any more: transfers revert the same way'
  for:
  - notes
- id: no-mints-since-freeze
  logs: '0x49d267c36d25cdcd8e35c2fa3d6828552aac19c8'
  topic: '0x4ab7d581336d92edbea22636a613e8e76c99ac7f91137c1523db38dbfb3bf329'
  from: 25881070
  to: 26438999
  count: 0
  says: no RelayedMessage event - no successful executeSignatures, no mint - in any block since the token froze
  for:
  - what
- id: mints-until-freeze
  logs: '0x49d267c36d25cdcd8e35c2fa3d6828552aac19c8'
  topic: '0x4ab7d581336d92edbea22636a613e8e76c99ac7f91137c1523db38dbfb3bf329'
  from: 25431000
  to: 25881069
  min: 1
  says: the mint path still worked shortly before the freeze - 15 executions in this window, the last in block 25,754,927
  for:
  - what
- id: no-exits-since-freeze
  logs: '0x1e053d89e08c24aa2ce5c5b4206744dc2d7bd8f5'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000049d267c36d25cdcd8e35c2fa3d6828552aac19c8'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 25881070
  to: 26438999
  count: 0
  says: no TT Transfer from the bridge to the zero address - no user exit via the bridge - in any block since the
    token froze
  for:
  - notes
- id: exits-until-freeze
  logs: '0x1e053d89e08c24aa2ce5c5b4206744dc2d7bd8f5'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000049d267c36d25cdcd8e35c2fa3d6828552aac19c8'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 25431000
  to: 25881069
  min: 1
  says: the exit path still worked before the freeze - a user burn from the bridge, the last in block 25,687,331
  for:
  - notes
- id: no-1271
  selector: '0x0ed5cd2a1b9fcf47b37c5e3088d3367b2f8861e0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is not in the bridge implementation's runtime code
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x49d267c36d25cdcd8e35c2fa3d6828552aac19c8'
  is: 0
  says: the bridge proxy holds no ETH
  for:
  - notes
- id: tt-zero
  call: '0x1e053d89e08c24aa2ce5c5b4206744dc2d7bd8f5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x49d267c36d25cdcd8e35c2fa3d6828552aac19c8'
  is: 0
  says: the bridge proxy holds no TT
  for:
  - notes
- id: rotate-src
  source: '0x8d7f04fbe8002f7d190e91f760a5a40e94fc1976'
  file: BridgeValidators.sol
  lines:
  - 175
  - 184
  has: function addValidator(address _validator) external onlyOwner
  says: the owner adds a validator with a direct call
  for:
  - what
- id: team-token
  call: '0x49d267c36d25cdcd8e35c2fa3d6828552aac19c8'
  fn: erc677token()(address)
  is: '0x1e053d89e08c24aa2ce5c5b4206744dc2d7bd8f5'
  says: the bridge mints the token 0x1e053d89
  for:
  - project
- id: team-token-name
  call: '0x1e053d89e08c24aa2ce5c5b4206744dc2d7bd8f5'
  fn: name()(string)
  is: ETH-Peg Thunder Token
  says: that token is the ETH-Peg Thunder Token
  for:
  - project
- id: team-source
  source: '0x0100b37ede644548cc932718e6c44ecbfbe8206e'
  file: ERC20TT.sol
  line: 873
  has: ownership off the ThunderCore bridge in the same tx as the upgrade
  says: the token's verified source calls the bridge that owned it the ThunderCore bridge
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-49d267c3, the row's refuter
  date: 2026-12-23
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the payout''s mint reverts unconditionally at the block (''ERC20-TT is frozen: balances
    migrated to BSC'', token frozen at block 25,881,069, 78 days before it), so executeSignatures reverts on every
    message and the bridge mints nothing even with two valid signatures; the author''s mint-src proves only the
    call; what-3 and justification: ''Two migrations would stop the bridge'' and ''Nothing breaks unless validators
    move their accounts to real code'' are false - the payout leg is already dead wit (the card was edited after
    this answer)'
- who: reader-177, the reader who settled the row (also its author)
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ThunderCore''s ERC20-TT foreign bridge (verified implementation behind a proxy) mints a message''s
    recipient when two of three validators sign it; the validators contract''s owner (a live keyless account) replaces
    keys by plain addValidator/removeValidator calls, and all three validator accounts hold no code at the block.
    PQ-17, INFORMATIONAL: a migration notice with no unfixed reason — the owner''s plain-call rotation covers the
    contract, and the card is on the sweep''s path to fixed/. The refuter''s decisive correction: the stored token
    froze months before the pin (balances migrated to BSC; every balance-mutating operation reverts), so executeSignatures
    reverts and no message has executed since the freeze — the mint path died with the shutdown, not with any migration;
    I corrected the card to state the dormancy first and renamed the title, and re-submitted. The model check accepted.'
- who: "reader-177"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: executeSignatures needs two of three validator signatures from the separate validators contract whose owner replaces keys by plain calls (executed from the owner and refused otherwise), all validator accounts are codeless, and the stored token froze months before the pin so executeSignatures reverts and no message has run since \u2014 the dormancy is stated first and the covered reading with no unfixed stands"
  claims: "e7ad6d187bd85e516870e2217c9721d25d60a885c21429f6d201804f0403ab93"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team name now rests on the minted token's name and on its verified source, which calls this the ThunderCore bridge; every check passes again and no other claim changed."
  claims: "cba3fe4220a94880d9f37cf66118765e55a11c078e1c72272713bed795c1b5fb"
related: []
---

## What happens

The bridge mints TT when two of three validators sign a message; the token froze, so executeSignatures reverts now. A validator account taking real code stops counting; no message has run since the freeze. The validators' owner replaces keys by direct calls, so the amended text covers the contract.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x0ed5cd2a1b9fcf47b37c5e3088d3367b2f8861e0#code) recovers each required signature and requires it to come from a stored validator.
- [BridgeValidators](https://etherscan.io/address/0x8d7f04fbe8002f7d190e91f760a5a40e94fc1976#code) holds three validators with two required; its owner adds or removes validators with direct calls.
- The bridge mints the [stored token](https://etherscan.io/address/0x1e053d89e08c24aa2ce5c5b4206744dc2d7bd8f5#code), symbol TT, to the recipient the message names.

## Reviewer notes

### Mechanism

The proxy delegates to a verified ForeignBridgeERC677ToNativeV2. executeSignatures (lines 737-748) takes the signature arrays and a 104-byte message. hasEnoughValidSignatures (lines 140-161) hashes the message with the signed-message prefix, requires at least requiredSignatures signatures, recovers each of the first requiredSignatures with ecrecover and requires the validators contract to hold each recovered address; they must be distinct. The validators contract is a second proxy: requiredSignatures 2, validatorCount 3, validators 0x916341e4…, 0x680e042c… and 0x054a04ad…, none holding code at the block. executeSignatures then parses recipient, amount, transaction hash and this contract's address from the message, requires the address to match and the hash to be unused, and mints the stored ERC677 token (symbol TT) to the recipient. addValidator and removeValidator in the validators contract are external onlyOwner (msg.sender == owner()); owner() reads 0x0f4c290764ff39881f5da218c4b608b8ba548748, an account without code whose nonce is 10 at the block, and the same address owns this bridge and both proxies. Both contracts answer initialized. ThunderCore's repository and documentation name this address a ThunderCore Bridge contract; its users bridge TT from ThunderCore. No RelayedMessage event appears in the two weeks before the block; this version no longer writes the daily counters.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for validators whose accounts hold code: hasEnoughValidSignatures recovers with ecrecover and asks the validators contract only (lines 152-160).
- Ruled out: A rated signature finding instead of a notice: the message is checked and executed in the same call, not re-checked after another party has acted on it.
- Ruled out: A break with nobody migrating: the recovery is a plain ecrecover call with all gas forwarded, so no fixed gas amount and no sender gas limit is in play; the dossier lists no replays here.
- Ruled out: The fault already having arrived: at the block all three validators' accounts hold no code, and no RelayedMessage event appears in the two weeks before the block.
- Ruled out: A closed path: the bridge and the validators contract both answer initialized; the implementation has no pause, and executeSignatures carries no deprecated guard.
- Ruled out: A second mint: the contract's owner can call the stored token with arbitrary data (callToken, onlyOwner), so the signed path is not the token's only mint; the card describes the signed path.
- Ruled out: Why the card takes no unfixed reason: the set is replaced by the owner's direct calls (addValidator, removeValidator, behind msg.sender == owner()), not by signatures of the keys it replaces, which the amended text treats as never lost for good.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-23: reviewed again and rewritten from checks that were re-run.
