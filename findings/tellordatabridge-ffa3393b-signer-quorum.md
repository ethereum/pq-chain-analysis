---
id: tellordatabridge-ffa3393b-signer-quorum
format: 2
title: "Tellor's data bridge trusts forgeable signatures of its validators"
status: confirmed
severity: MEDIUM
justification: "Forged keys pass any withdrawal; two Tellor multisigs can move the token bridge to a new data bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  name: "TellorDataBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xffa3393be1e4b442fff6cd0df0794b0031e9cf65#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a data bridge that checks post-quantum signatures and move the token bridge to it."
evidence_level: source
checks:
- id: "team"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  line: 295
  has: "/// @title TellorDataBridge: Tellor Layer -> EVM, Oracle relay."
  says: "the verified source names it Tellor Layer's oracle relay"
  for: [what, notes]
- id: "signers"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [296, 299]
  has: "These signers are the validator set, who sign over every"
  says: "the source says the signers are Tellor Layer's validator set"
  for: [justification, notes]
- id: "ecdsa"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  line: 192
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "signatures are recovered with the ecrecover precompile"
  for: [evidence-1, what, justification, action, notes]
- id: "zero"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [193, 195]
  has: "return (address(0), RecoverError.InvalidSignature, bytes32(0));"
  says: "a recovery that returns the zero address is reported as an invalid signature"
  for: [what, notes]
- id: "match"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [559, 563]
  has: "return _signer == _recovered;"
  says: "a failed recovery reverts and a signature counts only when it recovers to the validator's address"
  for: [evidence-1, what, justification, action, notes]
- id: "mismatch"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [513, 515]
  has: "revert InvalidSignature();"
  says: "a supplied signature that does not match its validator reverts the whole check"
  for: [what, notes]
- id: "nil"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [509, 511]
  has: "if (_sigs[_i].r == 0 && _sigs[_i].s == 0 && _sigs[_i].v == 0) { continue;"
  says: "a validator whose signature is left empty is skipped and adds no power"
  for: [what, notes]
- id: "power"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [516, 524]
  has: "if (_cumulativePower < _powerThreshold) { revert InsufficientVotingPower();"
  says: "the powers of the validators that signed are summed and must reach the threshold"
  for: [evidence-1, what, notes]
- id: "checkpoint"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [458, 466]
  has: ") != lastValidatorSetCheckpoint ) { revert SuppliedValidatorSetInvalid();"
  says: "the supplied validator set must hash to the stored checkpoint"
  for: [what, notes]
- id: "stale"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [503, 505]
  has: "if (block.timestamp - (validatorTimestamp / MS_PER_SECOND) > unbondingPeriod) { revert StaleValidatorSet();"
  says: "every signature check reverts once the set is older than the unbonding period"
  for: [what, notes]
- id: "rotate"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [428, 434]
  has: "_checkValidatorSignatures( _currentValidatorSet, _sigs, _newCheckpoint, powerThreshold ); lastValidatorSetCheckpoint = _newCheckpoint;"
  says: "updateValidatorSet stores a new set's checkpoint once the current set has signed it"
  for: [evidence-3, what, justification, notes]
- id: "reset-guard"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [373, 378]
  has: "if (block.timestamp - (validatorTimestamp / MS_PER_SECOND) < unbondingPeriod) { revert ValidatorSetNotStale();"
  says: "only the guardian can reset the set, and only once it is stale"
  for: [evidence-3, notes]
- id: "reset"
  source: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  file: "TellorDataBridge.sol"
  lines: [382, 384]
  has: "lastValidatorSetCheckpoint = _validatorSetCheckpoint;"
  says: "the guardian's reset stores a new checkpoint without signatures"
  for: [evidence-3, notes]
- id: "initialized"
  call: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  fn: "initialized()(bool)"
  is: true
  says: "init has been called, so it cannot run again"
  for: [what, notes]
- id: "unbonding"
  call: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  fn: "unbondingPeriod()(uint256)"
  is: 1814400
  says: "the unbonding period is 1,814,400 seconds, 21 days"
  for: [what, notes]
- id: "guardian"
  call: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  fn: "guardian()(address)"
  is: "0x39e419ba25196794b595b2a595ea8e527ddc9856"
  says: "the guardian at the block"
  for: [evidence-3, notes]
- id: "guardian-code"
  code: "0x39e419ba25196794b595b2a595ea8e527ddc9856"
  is: "contract"
  bytes: 9021
  says: "the guardian is a contract of 9,021 bytes"
  for: [evidence-3, notes]
- id: "guardian-src"
  source: "0x39e419ba25196794b595b2a595ea8e527ddc9856"
  file: "MultiSigWalletWithDailyLimit.sol"
  line: 412
  has: "contract MultiSigWalletWithDailyLimit is MultiSigWallet {"
  says: "the guardian's verified source is a multisig wallet"
  for: [evidence-3, notes]
- id: "fresh"
  call: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  fn: "guardianResetValidatorSet(uint256,uint256,bytes32)()"
  args: [1, 1, "0x0000000000000000000000000000000000000000000000000000000000000000"]
  from: "0x39e419ba25196794b595b2a595ea8e527ddc9856"
  reverts_with: "0x1c36ced2"
  says: "a reset by the guardian reverts ValidatorSetNotStale, so the set is younger than the unbonding period"
  for: [what, notes]
- id: "tb-author"
  source: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  file: "TokenBridgeV2.sol"
  line: 8
  has: "/// @author Tellor Inc."
  says: "the token bridge's verified source names Tellor Inc. as its author"
  for: [evidence-2, what, notes]
- id: "tb-withdraw"
  source: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  file: "TokenBridgeV2.sol"
  lines: [275, 284]
  has: "_verifyWithdraw(_attestData, _valset, _sigs, _withdrawId);"
  says: "the token bridge's withdrawFromLayer first verifies the withdrawal attestation"
  for: [evidence-2, what, notes]
- id: "tb-verify"
  source: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  file: "TokenBridgeV2.sol"
  line: 395
  has: "dataBridge.verifyOracleData(_attestData, _valset, _sigs);"
  says: "that verification is the data bridge's check of validator signatures"
  for: [evidence-2, what, notes]
- id: "tb-bridge"
  call: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  fn: "dataBridge()(address)"
  is: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  says: "the token bridge's data bridge at the block is this address"
  for: [evidence-2, what, notes]
- id: "recent"
  tx: "0xcc2c926ffcf14455079bf5667d1892883a1ade691410e5fd0e784810d959a998"
  to: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  ok: true
  says: "the validators signed a new set in block 26,615,138"
  for: [evidence-3, justification, notes]
- id: "threshold-now"
  call: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  fn: "powerThreshold()(uint256)"
  is: 52342
  says: "the stored power threshold is 52,342"
  for: [what, justification, action, notes]
- id: "valts"
  call: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  fn: "validatorTimestamp()(uint256)"
  is: 1797089830054
  says: "the stored validator timestamp is the one the last update set"
  for: [what, notes]
- id: "update-set"
  call: "0xffa3393be1e4b442fff6cd0df0794b0031e9cf65"
  data: "0x84330d4c5b2c29f16778e966eef1f320268148db683299c5bf100eca2a86ee11379b4d85000000000000000000000000000000000000000000000000000000000000cc76000000000000000000000000000000000000000000000000000001a26ae6a4a600000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000005800000000000000000000000000000000000000000000000000000000000000013000000000000000000000000f78f451f40c986c281dafbe32529042fa68c592d0000000000000000000000000000000000000000000000000000000000003d70000000000000000000000000bd1c18a9616e5d28dcf952f76459262a8fb070170000000000000000000000000000000000000000000000000000000000003a4b00000000000000000000000052410a1b9170e7fdbdc9fd9141f88737fa960c3200000000000000000000000000000000000000000000000000000000000035e9000000000000000000000000e6a6b27b3ff0fa4ec1d7317148df60240f13145a0000000000000000000000000000000000000000000000000000000000001fb2000000000000000000000000f2aeb70b9870042e18580fa2adedd393f764a22d00000000000000000000000000000000000000000000000000000000000017840000000000000000000000005df545ac3d3585fd6805d1b996137009b06c5a1f0000000000000000000000000000000000000000000000000000000000000b8d0000000000000000000000001e454484e6001e6a1e1f8b06678d3943e6f617560000000000000000000000000000000000000000000000000000000000000a510000000000000000000000004af781723f538e873f147c3ec248c22c048a642a00000000000000000000000000000000000000000000000000000000000008f1000000000000000000000000a445eb2b223fade735689b4055180ebceab150e1000000000000000000000000000000000000000000000000000000000000084a000000000000000000000000ccac38dffe8a3cc62a65bb05bd525f16a42c2ffc00000000000000000000000000000000000000000000000000000000000007f6000000000000000000000000fbe07e5f2cecdd7335e1e7b9b7ad9bc0462b107200000000000000000000000000000000000000000000000000000000000007e80000000000000000000000004fb7d3e424f9dc5042ffd968112d49414277c3c500000000000000000000000000000000000000000000000000000000000007be0000000000000000000000003ddff24de13013140bf82a4c2e77264a402f8b4e000000000000000000000000000000000000000000000000000000000000070e000000000000000000000000b10105669e63dae6691d5275414b5ce0ebd5bbeb0000000000000000000000000000000000000000000000000000000000000235000000000000000000000000fc5ec94ede19879eaae752ae47baf818b17ca011000000000000000000000000000000000000000000000000000000000000000b0000000000000000000000005d87e3d5b3cd16362bce31910eae9c931626cccc0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bcb449aece19f01d55fce79cdc7632a878f9f3940000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c4df73b10edc2fefc117fece171b3dfd41e70dd60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f1329504e53826142a78d0220f0c3a39d119b14100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000013000000000000000000000000000000000000000000000000000000000000001cda336d035f56147f9fe7872b9fca13f9b32831821a7d4f41c1d41390e0d3dc5a6730bd7b7664bd2c7ff356c1bd69c3fde7471b1d5977cb5d386823504d5405dd000000000000000000000000000000000000000000000000000000000000001cf0251d63a4f4f1f67c0f89b80f41d89498a6206ddeab7f77968e9b69cd9362ed18a4a5bbd37c647a3d2d5bb8ce366aead0456d7d63bac9dd3d892a216dd41057000000000000000000000000000000000000000000000000000000000000001bddd5aaaa3361047d82866765c1ce59000d7e64531affc907337df28281d62b791e37d625cf7a6334d693db1843e03248f19cd3587a4f5220c5c0ad047f7b109f000000000000000000000000000000000000000000000000000000000000001c9e0ff5ff7d9ecc3bf482e72b38a3b391e0a6f05ca301b2baf8805ab17b674877557abc3e0da93309f9a791d2e512cacf6566ec8970fe80ccbfe1769a303f5ea2000000000000000000000000000000000000000000000000000000000000001bb621b584c59ac0e7a7540d775b6f5c1c8fae13566bd8e15c4adcfeb4490227c919b82f8643702d78d2ca1672247e89bd5ca42f06aac114f20f86cb6a9aed039e000000000000000000000000000000000000000000000000000000000000001c2523ceda35fc3f8e6c897f31e884073979630164d1accea8a89588097052147a4e559260df97494092ae7bfc7a1588f4a598fcf2e0849d11a58c2e9c4c420457000000000000000000000000000000000000000000000000000000000000001c5bb0606861db20b431cc51fd8d0019e90846a08f4e43435de1fbb6576470f34c328764786ff76ba41d448ec90ad43115d758bd61aecae7f5a9e4fd041d3e95f6000000000000000000000000000000000000000000000000000000000000001c57f447499d23036bb5580714187643e499323dec0ac5ae6bc97ec0d0c81277db37d032627120b4ea469e5116d8f7eb55d1551865ef6f5fa6be903756b4c055ba000000000000000000000000000000000000000000000000000000000000001cdaa40f7c875fa42f55e97e38b8191d9249790610beef5a2cbb65ac5f5831b7b60b7e3a971f83f97a429684ef7f5fb75f0d8a25b26e95a50338aa3a8ac2fd57ad000000000000000000000000000000000000000000000000000000000000001b073cea75467498cf6779b48a185a1540dc82635bd1eb88bda8463f5caf04bbb02e036bcd6a242cf1fcd70aeff1b6bfb79b15eaed711f6795ea9d4201c6c6fa54000000000000000000000000000000000000000000000000000000000000001caf2be7e74791aff15d79e56b7c119036357a0f23a147d8aa5865c3bdecffa15e615d5691ab3c25953d291c6aebad4ba758e8d6f6e3d887533ae7447ee3a7f24e000000000000000000000000000000000000000000000000000000000000001c7583a9636fe551f124acc6f8258533947c0a7d4a7141c0be22493eff94e3471d5d2a9fd1f9f9bdf759560a5320f7bec56abe0100eb0cdaa06a8f3cf967a758b1000000000000000000000000000000000000000000000000000000000000001cfe4e64b4385a68c065622e5e8df9bc7c7ef178c03518ac0805a53e3b75424a833c290671bb5b0203b5bef5c543961c8e4f62759b54d31079cc7522aa83c789f7000000000000000000000000000000000000000000000000000000000000001ccfe4883e267695a245cad39d81b3cc058b087a9a1aad6e77cc93a595315f72de07066ce67446267283db91e0c282e447e648fda2cf7cb6c8546dc3fbe8d82c4c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001cc63a577a9f98074e44ac021f5832b3fa6ff0510ad20accb9fd0fa51aade41b500feb4c8a6b51fc66a942b2aa416d96a48bc2f0d2b3de71be5f05d4adf631d4a8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b2eee6a593244335216552f7b13810889b80203a6e29190e2d7f636bab3bf050e6b1ad2f3495529bcec35279946b301aab1a12195ef81bb3956baca20e9a986e7000000000000000000000000000000000000000000000000000000000000001cf1477855459ed0d642e35865876b2002d1a72fe2391c8eb4160629f49b0709310ddc6c2415e8f1c16d7b08d84a8b6f8ac0fdfcd44ad8d9ea2b5e6952ce54e1e9"
  at: 26615137
  from: "0xfe2952ad10262c6b466070ca34dbb7fa54b882e3"
  is: "0x"
  says: "the last update accepts a 19-validator set of 77,025 power at threshold 52,342"
  for: [evidence-3, justification, notes]
- id: "tb-state"
  call: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  fn: "bridgeState()(uint8)"
  is: 0
  says: "the token bridge is unpaused at the block"
  for: [what, notes]
- id: "tb-init"
  call: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  fn: "initialized()(bool)"
  is: true
  says: "the token bridge is initialized"
  for: [what, notes]
- id: "tb-token"
  call: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  fn: "token()(address)"
  is: "0x88df592f8eb5d7bd38bfef7deb0fbc02cf3778a0"
  says: "the token bridge moves TRB"
  for: [what, whose, notes]
- id: "tb-symbol"
  call: "0x88df592f8eb5d7bd38bfef7deb0fbc02cf3778a0"
  fn: "symbol()(string)"
  is: "TRB"
  says: "the bridged token is TRB"
  for: [what, whose, notes]
- id: "tb-decimals"
  call: "0x88df592f8eb5d7bd38bfef7deb0fbc02cf3778a0"
  fn: "decimals()(uint8)"
  is: 18
  says: "TRB has 18 decimals"
  for: [what, notes]
- id: "tb-balance"
  call: "0x88df592f8eb5d7bd38bfef7deb0fbc02cf3778a0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6ec401744008f4b018ed9a36f76e6629799ee50e"]
  is: "99368189291538019785140"
  says: "the token bridge holds 99,368.19 TRB"
  for: [what, whose, notes]
- id: "tb-limit"
  call: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  fn: "withdrawLimit()(uint256)"
  is: "4955915348626900989257"
  says: "the 12-hour withdraw limit is 4,955.92 TRB"
  for: [what, notes]
- id: "tb-deposit"
  source: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  file: "TokenBridgeV2.sol"
  line: 196
  has: "require(token.transferFrom(msg.sender, address(this), _amount), \"TokenBridgeV2: transferFrom failed\");"
  says: "deposits pull TRB from the sender into the token bridge"
  for: [whose, notes]
- id: "tb-pay"
  source: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  file: "TokenBridgeV2.sol"
  line: 307
  has: "require(token.transfer(_recipient, _amountConverted), \"TokenBridgeV2: transfer failed\");"
  says: "a withdrawal pays the attested recipient from the bridge's balance"
  for: [what, whose, notes]
- id: "tb-switch"
  source: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  file: "TokenBridgeV2.sol"
  lines: [253, 260]
  has: "dataBridge = ITellorDataBridge(_dataBridge);"
  says: "the token bridge can be pointed at another data bridge, while it is paused"
  for: [justification, action, notes]
- id: "tb-switcher"
  call: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  fn: "roles(bytes32)(address)"
  args: ["0x61c08974f3a485abfc299d4c7dcc59a1882e543488d02e2473a15673c23a2664"]
  is: "0xf1406561d1ef6dada0d3358f95316473c84dc493"
  says: "the account that may switch the data bridge"
  for: [justification, action, notes]
- id: "switcher-two"
  call: "0xf1406561d1ef6dada0d3358f95316473c84dc493"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that account is a Safe that needs two signatures"
  for: [justification, notes]
- id: "tb-pauser"
  call: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  fn: "roles(bytes32)(address)"
  args: ["0x690597348f9f63f9d676e186a36839353bdf4aa10f7bd2aee1ba79870c614215"]
  is: "0x650dab21c95bff6ef9b77053485cdda2b3daae89"
  says: "the account that approves a pause"
  for: [justification, notes]
- id: "pauser-two"
  call: "0x650dab21c95bff6ef9b77053485cdda2b3daae89"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that account is a Safe that needs two signatures"
  for: [justification, notes]
- id: "tb-five-percent"
  source: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  file: "TokenBridgeV2.sol"
  line: 36
  has: "WITHDRAW_LIMIT_DENOMINATOR = 100e18 / 5e18"
  says: "the withdraw limit is 5% of what the bridge holds"
  for: [what, justification, notes]
- id: "tb-twelve-hours"
  source: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  file: "TokenBridgeV2.sol"
  line: 363
  has: "if (block.timestamp - withdrawLimitUpdateTime > TWELVE_HOUR_CONSTANT) {"
  says: "the limit opens again every 12 hours"
  for: [what, notes]
- id: "tb-paused"
  source: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  file: "TokenBridgeV2.sol"
  line: 281
  has: "bridgeState != BridgeState.PAUSED"
  says: "no withdrawal passes while the bridge is paused"
  for: [what, notes]
- id: "tb-reverify"
  source: "0x6ec401744008f4b018ed9a36f76e6629799ee50e"
  file: "TokenBridgeV2.sol"
  line: 164
  has: "_withdrawDetails.lastVerifiedTime > lastPauseTimestamp"
  says: "a withdrawal recorded before a pause pays nothing more until it is verified again"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-rated HIGH: the fixed code's validators (19 at the last update) can sign withdrawals out of the token bridge; threshold 52,342."
  claims: "ee61ac24ff7c2cbe57115f590a18d7542a1668d39d2eb00cd04e78bb40e8a14f"
- who: "skylenet:T-01a2b168-96db-72f0-b387-4a2e4c8b45e4, DeepSeek"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The token bridge's UPDATE_DATA_BRIDGE Safe (2 signatures) can point it at a new data bridge while paused, so the fix is a setting by a few parties; the 5% limit and pause checks hold."
  claims: "819eb0712e42680d65fd9954392e076e9679e7da5fcd858513f326abb03b309b"
related:
- tellordatabridge-ffa3393b-rotate-signer-before-migrating
---

## What happens

Tellor's token bridge pays withdrawals that this contract says enough validators signed with ECDSA. With their keys, a quantum attacker takes 4,955 of its 99,368 TRB at once and 43,026 within five days, until two Tellor multisigs pause the bridge and give it a new data bridge.

## Evidence

- [_verifySig](https://etherscan.io/address/0xffa3393be1e4b442fff6cd0df0794b0031e9cf65#code) recovers each validator signature with ecrecover and counts it only when it equals that validator's address.
- Tellor's [token bridge](https://etherscan.io/address/0x6ec401744008f4b018ed9a36f76e6629799ee50e#code) verifies withdrawals through this contract.
- [updateValidatorSet](https://etherscan.io/tx/0xcc2c926ffcf14455079bf5667d1892883a1ade691410e5fd0e784810d959a998) installed the current set from 19 validators of 77,025 power; the stored threshold is 52,342.

## Reviewer notes

### Mechanism

verifyOracleData (449-487) and updateValidatorSet (395-442) require the given set to hash to the stored checkpoint, then _checkValidatorSignatures (496-525) recovers each signature with ecrecover over a sha256 digest and adds the power of each match up to powerThreshold. A set signed with forged keys also replaces the validators. No proxy and no owner. The guardian resets the set only once it is stale. The signed path is live: the token bridge is unpaused and initialized, the stored threshold is 52,342, and the set that signed the last update (block 26,615,138) held 19 validators with powers summing 77,025. The token bridge can leave this contract: updateDataBridge (TokenBridgeV2.sol 253-260) takes a new data bridge from Safe 0xf1406561 (2 signatures) while the bridge is paused, and Safe 0x650dab21 (2 signatures) approves a pause that anyone proposes with 10,000 TRB. Rated MEDIUM (exposure rubric, step 3): a few parties move the bridge to a new verifier.

### Checks

- eth_getCode at block 26,700,000: 3,681 bytes
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xffa3393be1e4b442fff6cd0df0794b0031e9cf65: verified, name TellorDataBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- the token bridge 0x6ec4 holds 99,368.19 TRB at the block (18 decimals, unpriced in tools/tokens.json, so value.usd stays 0; basis escrow, whose users); its 12-hour withdraw limit is 4,955.92 TRB
- Run on a fork at the block with a test key as the whole set (the real set refuses it): one forged withdrawal of everything pays 5% of the balance every 12 hours: 4,955 TRB at once, 14,174 after a day, 43,026 after five.
- Then a pause stops it. 0xf1406561 switches the data bridge (a stranger is refused), and after the 21-day pause the unpaid rest and a new forgery are both refused.
- The code sets no wait between proposal, approval and switch, but the switch must come within 19 days of the pause; without it, the forgery works again once anyone unpauses after 21 days.
- Ruled out: one signature being enough: the summed power is checked.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: re-rated MEDIUM to HIGH (step 3: the code is fixed and 19 independent validators can sign withdrawals out).
- 2026-12-26: re-rated HIGH to MEDIUM (exposure rubric, step 3): the owner of the contract that trusts this one can replace it, tested on a fork; the card on the token bridge already said so.
