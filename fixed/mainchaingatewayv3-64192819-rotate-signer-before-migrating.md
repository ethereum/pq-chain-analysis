---
id: mainchaingatewayv3-64192819-rotate-signer-before-migrating
format: 2
title: Ronin bridge operators must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only once operators take real code; the admin Safe can replace them through the bridge manager.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64192819ac13ef72bf6b5ae239ac672b43a9af08'
  name: MainchainGatewayV3
  label: 'Axie Infinity: Ronin Bridge V2'
  code: verified
  code_url: https://etherscan.io/address/0x5019d41b0737e39b51fd6da4859f3e27579e4e69#code
  proxy_of: '0x5019d41b0737e39b51fd6da4859f3e27579e4e69'
  copies: 2
  family: 2660d36cc9f0c28c56d755455401268a
  upgradeable: 'yes'
  admin: '0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb'
value:
  usd: 1125533
  whose: users
  basis: held
activity:
  txs_90d: 3292
impact: liveness
action: From admin Safe 0x51f6...b26e, replace a migrating operator via the manager's functionDelegateCall (remove/addBridgeOperators).
evidence_level: executed
checks:
- id: rec
  source: '0x5019d41b0737e39b51fd6da4859f3e27579e4e69'
  file: src/mainchain/MainchainGatewayV3.sol
  line: 284
  has: 'signer = ECDSA.recover({ hash: receiptDigest, v: sig.v, r: sig.r, s: sig.s });'
  says: submitWithdrawal recovers each operator signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: weight
  source: '0x5019d41b0737e39b51fd6da4859f3e27579e4e69'
  file: src/mainchain/MainchainGatewayV3.sol
  lines:
  - 289
  - 290
  has: uint256 w = _getWeight(signer); if (w == 0) revert ErrInvalidSigner(signer, w, sig);
  says: the recovered address must be an operator with a stored weight, else the withdrawal reverts
  for:
  - evidence-1
  - what
- id: sum
  source: '0x5019d41b0737e39b51fd6da4859f3e27579e4e69'
  file: src/mainchain/MainchainGatewayV3.sol
  lines:
  - 292
  - 299
  has: if (!passed) revert ErrQueryForInsufficientVoteWeight();
  says: the weights of the signers are added until the minimum weight is reached, else the withdrawal reverts
  for:
  - evidence-1
  - what
- id: zero
  source: '0x5019d41b0737e39b51fd6da4859f3e27579e4e69'
  file: dependencies/@openzeppelin-4.7.3/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 157
  - 159
  has: if (signer == address(0)) {
  says: ECDSA.recover rejects an empty recovery, which is what EIP-8151 returns for an account with real code
  for:
  - justification
  - what
- id: ht-src
  source: '0x5019d41b0737e39b51fd6da4859f3e27579e4e69'
  file: src/mainchain/MainchainGatewayV3.sol
  lines:
  - 371
  - 372
  has: _weight = _highTierVoteWeight(_totalWeight);
  says: an ERC-20 withdrawal at or above the token's high-tier amount needs the high-tier weight
  for:
  - what
- id: min
  call: '0x64192819ac13ef72bf6b5ae239ac672b43a9af08'
  fn: minimumVoteWeight()(uint256)
  is: '1540'
  says: a normal withdrawal needs operator weight 1,540
  for:
  - what
- id: thr
  call: '0x64192819ac13ef72bf6b5ae239ac672b43a9af08'
  fn: getThreshold()(uint256,uint256)
  is:
  - '70'
  - '100'
  says: the normal threshold is 70% of the operators' weight
  for:
  - what
- id: ct-ok
  call: '0x64192819ac13ef72bf6b5ae239ac672b43a9af08'
  fn: checkThreshold(uint256)(bool)
  args:
  - '1540'
  is: true
  says: weight 1,540 meets 70% of the gateway's total operator weight
  for:
  - what
- id: ct-no
  call: '0x64192819ac13ef72bf6b5ae239ac672b43a9af08'
  fn: checkThreshold(uint256)(bool)
  args:
  - '1539'
  is: false
  says: 'weight 1,539 does not: the gateway''s total operator weight is 2,200'
  for:
  - what
- id: ht
  call: '0x64192819ac13ef72bf6b5ae239ac672b43a9af08'
  fn: getHighTierVoteWeightThreshold()(uint256,uint256)
  is:
  - '90'
  - '100'
  says: large withdrawals need 90% of the operators' weight
  for:
  - what
- id: ht-usdc
  call: '0x64192819ac13ef72bf6b5ae239ac672b43a9af08'
  fn: highTierThreshold(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '1000000000000'
  says: for USDC, withdrawals of 1,000,000 USDC or more are high tier
  for:
  - notes
- id: ops
  call: '0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb'
  fn: getBridgeOperators()(address[])
  is:
  - '0xc23F2907Bc11848B5d5cEdBB835e915D7b760d99'
  - '0x4b3844A29CFA5824F53e2137Edb6dc2b54501BeA'
  - '0x4a4217d8751a027D853785824eF40522c512A3Fe'
  - '0x32cB6da260726BB2192c4085B857aFD945A215Cb'
  - '0xA91D05b7c6e684F43E8Fe0c25B3c4Bb1747A2a9E'
  - '0xe38aFbE7738b6Ec4280A6bCa1176c1C1A928A19C'
  - '0xE795F18F2F5DF5a666994e839b98263Dba86C902'
  - '0xf4682B9263d1ba9bd9Db09dA125708607d1eDd3a'
  - '0xF0c48B7F020BB61e6A3500AbC4b4954Bde7A2039'
  - '0x063105D0E7215B703909a7274FE38393302F3134'
  - '0xD9d5b3E58fa693B468a20C716793B18A1195380a'
  - '0xff30Ed09E3AE60D39Bce1727ee3292fD76A6FAce'
  - '0x8c4AD2DC12AdB9aD115e37EE9aD2e00E343EDf85'
  - '0x73f5B22312B7B2B3B1Cd179fC62269aB369c8206'
  - '0x5e04DC8156ce222289d52487dbAdCb01C8c990f9'
  - '0x772112C7e5dD4ed663e844e79d77c1569a2E88ce'
  - '0xEC5c90401F95F8c49b1E133E94F09D85b21d96a4'
  - '0x332253265e36689D9830E57112CD1aaDB1A773f9'
  - '0x236aF2FFdb611B14e3042A982d13EdA1627d9C96'
  - '0x54C8C42F07007D43c3049bEF6f10eA68687d43ef'
  - '0x66225AcC78Be789C57a11C9a18F051C779d678B5'
  - '0x564DcB855Eb360826f27D1Eb9c57cbbe6C76F50F'
  says: the bridge manager lists 22 bridge operators
  for:
  - what
- id: mgr-total
  call: '0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb'
  fn: getTotalWeight()(uint256)
  is: '2200'
  says: the operators' total weight in the bridge manager is 2,200
  for:
  - what
- id: restricted
  call: '0x64192819ac13ef72bf6b5ae239ac672b43a9af08'
  fn: restricted(bytes4,uint8)(bool)
  args:
  - '0x4d0d6673'
  - '0'
  is: false
  says: submitWithdrawal is not restricted for ERC-20 at the block
  for:
  - notes
- id: paused
  call: '0x64192819ac13ef72bf6b5ae239ac672b43a9af08'
  fn: paused()(bool)
  is: false
  says: the gateway is not paused
  for:
  - notes
- id: rtx
  tx: '0xd687a99ba7cdf0f57dc7cedf0cf3676c43983d30c2956f120e8b2e6e3167f568'
  to: '0xca11bde05977b3631167028862be2a173976ca11'
  ok: true
  says: a real batch through Multicall3 of four submitWithdrawal calls to this gateway (allowFailure false), block
    26,341,524
  for:
  - evidence-2
- id: r-today
  replay: '0xd687a99ba7cdf0f57dc7cedf0cf3676c43983d30c2956f120e8b2e6e3167f568'
  run: today
  ok: true
  says: the batch passes as sent on the fork engine
  for:
  - evidence-2
- id: r-8151
  replay: '0xd687a99ba7cdf0f57dc7cedf0cf3676c43983d30c2956f120e8b2e6e3167f568'
  run: eip8151
  ok: true
  says: it passes under EIP-8151 alone
  for:
  - evidence-2
  - justification
- id: r-code
  replay: '0xd687a99ba7cdf0f57dc7cedf0cf3676c43983d30c2956f120e8b2e6e3167f568'
  run: eip8151_signer_code
  ok: false
  says: it reverts under EIP-8151 with real code at operator 0x063105d0
  for:
  - evidence-2
  - justification
  - what
- id: r-deleg
  replay: '0xd687a99ba7cdf0f57dc7cedf0cf3676c43983d30c2956f120e8b2e6e3167f568'
  run: eip8151_signer_delegated
  ok: true
  says: it passes with an EIP-7702 delegation at that operator
  for:
  - what
- id: r2-8151
  replay: '0x23c6088040d044baa4337910d900be2d28bcf729ae451b8cc5ac71337a2e920b'
  run: eip8151
  ok: true
  says: a second real withdrawal batch also passes under EIP-8151 alone
  for:
  - notes
- id: mgr
  call: '0x64192819ac13ef72bf6b5ae239ac672b43a9af08'
  fn: getContract(uint8)(address)
  args:
  - '11'
  is: '0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb'
  says: the gateway's BRIDGE_MANAGER is 0x2cf3cfb1
  for:
  - notes
- id: cb-add
  source: '0x5019d41b0737e39b51fd6da4859f3e27579e4e69'
  file: src/mainchain/MainchainGatewayV3.sol
  lines:
  - 451
  - 467
  has: _operatorWeight[operators[i]] = weights[i];
  says: the bridge manager sets each operator's weight here through onBridgeOperatorsAdded
  for:
  - evidence-3
- id: cb-rem
  source: '0x5019d41b0737e39b51fd6da4859f3e27579e4e69'
  file: src/mainchain/MainchainGatewayV3.sol
  lines:
  - 477
  - 489
  has: delete _operatorWeight[operators[i]];
  says: the bridge manager removes operators here through onBridgeOperatorsRemoved
  for:
  - evidence-3
- id: cbonly
  source: '0x5019d41b0737e39b51fd6da4859f3e27579e4e69'
  file: src/mainchain/MainchainGatewayV3.sol
  line: 455
  has: ) external onlyContract(ContractType.BRIDGE_MANAGER) returns (bytes4) {
  says: only the bridge manager can change the operator set here
  for:
  - evidence-3
- id: cbreg
  call: '0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb'
  fn: getCallbackRegisters()(address[])
  is:
  - '0x64192819ac13ef72bf6b5ae239ac672b43a9af08'
  says: the bridge manager notifies this gateway when operators change
  for:
  - action
  - evidence-3
- id: add
  source: '0x0ac26945032143f6196d4bb5ae03592bfaf822fd'
  file: src/extensions/bridge-operator-governance/BridgeManager.sol
  line: 216
  has: function addBridgeOperators(uint96[] calldata voteWeights, address[] calldata governors, address[] calldata
    bridgeOperators) external onlyProxyAdmin {
  says: the bridge manager's proxy admin adds operators
  for:
  - action
  - evidence-3
  - justification
- id: remove
  source: '0x0ac26945032143f6196d4bb5ae03592bfaf822fd'
  file: src/extensions/bridge-operator-governance/BridgeManager.sol
  line: 223
  has: function removeBridgeOperators(address[] calldata bridgeOperators) external onlyProxyAdmin {
  says: the bridge manager's proxy admin removes operators
  for:
  - action
  - evidence-3
  - justification
- id: notify
  source: '0x0ac26945032143f6196d4bb5ae03592bfaf822fd'
  file: src/extensions/bridge-operator-governance/BridgeManager.sol
  line: 286
  has: _notifyRegisters(IBridgeManagerCallback.onBridgeOperatorsAdded.selector, abi.encode(newOperators, voteWeights,
    addeds));
  says: adding operators notifies the registered gateways
  for:
  - action
  - evidence-3
- id: notify-rem
  source: '0x0ac26945032143f6196d4bb5ae03592bfaf822fd'
  file: src/extensions/bridge-operator-governance/BridgeManager.sol
  line: 351
  has: _notifyRegisters(IBridgeManagerCallback.onBridgeOperatorsRemoved.selector, abi.encode(removingOperators,
    removeds));
  says: removing operators notifies the registered gateways
  for:
  - action
  - evidence-3
- id: mgr-impl
  storage: '0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000ac26945032143f6196d4bb5ae03592bfaf822fd'
  says: the bridge manager runs the MainchainBridgeManager code at 0x0ac26945
  for:
  - notes
- id: mgr-admin
  storage: '0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000051f6696ae42c6c40ca9f5955eca2aaab1cefb26e'
  says: the bridge manager's proxy admin is 0x51f6696a
  for:
  - action
  - justification
- id: mgr-fdc
  selector: '0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb'
  fn: functionDelegateCall(bytes)
  says: the manager's proxy lets its admin run the manager's own functions (functionDelegateCall)
  for:
  - action
- id: safe-ver
  call: '0x51f6696ae42c6c40ca9f5955eca2aaab1cefb26e'
  fn: VERSION()(string)
  is: 1.3.0
  says: the admin 0x51f6696a is a Safe 1.3.0
  for:
  - action
- id: safe-thr
  call: '0x51f6696ae42c6c40ca9f5955eca2aaab1cefb26e'
  fn: getThreshold()(uint256)
  is: '3'
  says: the Safe needs 3 owner approvals
  for:
  - action
  - justification
- id: safe-own
  call: '0x51f6696ae42c6c40ca9f5955eca2aaab1cefb26e'
  fn: getOwners()(address[])
  is:
  - '0x4BFEc2a63B72c67e6c3f599fCc40E1d42AE519ff'
  - '0x0182147F7aC923BF8024C953acA2225C91206485'
  - '0xC93f43dbbf0a1346D9E0d623B68d78891b131Bf9'
  - '0xFE1a01580d7Cd7EC333DDC087b2c4DE3226f6031'
  - '0xCfD1C43CdB2bD66c7B66a7aBe66Fb6BE497d7f86'
  says: the Safe has five owners
  for:
  - notes
- id: safe-nonce
  call: '0x51f6696ae42c6c40ca9f5955eca2aaab1cefb26e'
  fn: nonce()(uint256)
  is: '12'
  says: 'the Safe has executed 12 transactions: it is live'
  for:
  - action
  - justification
- id: gw-admin
  storage: '0x64192819ac13ef72bf6b5ae239ac672b43a9af08'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000002cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb'
  says: the gateway's proxy admin is the bridge manager, which can upgrade it
  for:
  - notes
- id: payout
  source: '0x5019d41b0737e39b51fd6da4859f3e27579e4e69'
  file: src/mainchain/MainchainGatewayV3.sol
  line: 310
  has: receipt.info.handleAssetOut(payable(receipt.mainchain.addr), tokenAddr, wrappedNativeToken);
  says: a withdrawal pays the user named in the receipt
  for:
  - whose
- id: deposit
  source: '0x5019d41b0737e39b51fd6da4859f3e27579e4e69'
  file: src/mainchain/MainchainGatewayV3.sol
  line: 344
  has: _request.info.handleAssetIn(_requester, _request.tokenAddr);
  says: deposits take users' tokens into the gateway
  for:
  - whose
- id: op1
  code: '0xc23f2907bc11848b5d5cedbb835e915d7b760d99'
  is: empty
  says: operator 0xc23f2907 has no code at the block
  for:
  - justification
- id: op2
  code: '0x4b3844a29cfa5824f53e2137edb6dc2b54501bea'
  is: empty
  says: operator 0x4b3844a2 has no code at the block
  for:
  - justification
- id: op3
  code: '0x4a4217d8751a027d853785824ef40522c512a3fe'
  is: empty
  says: operator 0x4a4217d8 has no code at the block
  for:
  - justification
- id: op4
  code: '0x32cb6da260726bb2192c4085b857afd945a215cb'
  is: empty
  says: operator 0x32cb6da2 has no code at the block
  for:
  - justification
- id: op5
  code: '0xa91d05b7c6e684f43e8fe0c25b3c4bb1747a2a9e'
  is: empty
  says: operator 0xa91d05b7 has no code at the block
  for:
  - justification
- id: op6
  code: '0xe38afbe7738b6ec4280a6bca1176c1c1a928a19c'
  is: empty
  says: operator 0xe38afbe7 has no code at the block
  for:
  - justification
- id: op7
  code: '0xe795f18f2f5df5a666994e839b98263dba86c902'
  is: empty
  says: operator 0xe795f18f has no code at the block
  for:
  - justification
- id: op8
  code: '0xf4682b9263d1ba9bd9db09da125708607d1edd3a'
  is: empty
  says: operator 0xf4682b92 has no code at the block
  for:
  - justification
- id: op9
  code: '0xf0c48b7f020bb61e6a3500abc4b4954bde7a2039'
  is: empty
  says: operator 0xf0c48b7f has no code at the block
  for:
  - justification
- id: op10
  code: '0x063105d0e7215b703909a7274fe38393302f3134'
  is: empty
  says: operator 0x063105d0 has no code at the block
  for:
  - justification
- id: op11
  code: '0xd9d5b3e58fa693b468a20c716793b18a1195380a'
  is: empty
  says: operator 0xd9d5b3e5 has no code at the block
  for:
  - justification
- id: op12
  code: '0xff30ed09e3ae60d39bce1727ee3292fd76a6face'
  is: empty
  says: operator 0xff30ed09 has no code at the block
  for:
  - justification
- id: op13
  code: '0x8c4ad2dc12adb9ad115e37ee9ad2e00e343edf85'
  is: empty
  says: operator 0x8c4ad2dc has no code at the block
  for:
  - justification
- id: op14
  code: '0x73f5b22312b7b2b3b1cd179fc62269ab369c8206'
  is: empty
  says: operator 0x73f5b223 has no code at the block
  for:
  - justification
- id: op15
  code: '0x5e04dc8156ce222289d52487dbadcb01c8c990f9'
  is: empty
  says: operator 0x5e04dc81 has no code at the block
  for:
  - justification
- id: op16
  code: '0x772112c7e5dd4ed663e844e79d77c1569a2e88ce'
  is: empty
  says: operator 0x772112c7 has no code at the block
  for:
  - justification
- id: op17
  code: '0xec5c90401f95f8c49b1e133e94f09d85b21d96a4'
  is: empty
  says: operator 0xec5c9040 has no code at the block
  for:
  - justification
- id: op18
  code: '0x332253265e36689d9830e57112cd1aadb1a773f9'
  is: empty
  says: operator 0x33225326 has no code at the block
  for:
  - justification
- id: op19
  code: '0x236af2ffdb611b14e3042a982d13eda1627d9c96'
  is: empty
  says: operator 0x236af2ff has no code at the block
  for:
  - justification
- id: op20
  code: '0x54c8c42f07007d43c3049bef6f10ea68687d43ef'
  is: empty
  says: operator 0x54c8c42f has no code at the block
  for:
  - justification
- id: op21
  code: '0x66225acc78be789c57a11c9a18f051c779d678b5'
  is: empty
  says: operator 0x66225acc has no code at the block
  for:
  - justification
- id: op22
  code: '0x564dcb855eb360826f27d1eb9c57cbbe6c76f50f'
  is: empty
  says: operator 0x564dcb85 has no code at the block
  for:
  - justification
- id: w-063
  call: '0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb'
  fn: getBridgeOperatorWeight(address)(uint96)
  args:
  - '0x063105D0E7215B703909a7274FE38393302F3134'
  is: '100'
  says: operator 0x063105d0, the replay's signer, has weight 100
  for:
  - evidence-2
- id: rm-fdc
  call: '0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb'
  data: '0x4bb5274a00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000064e9c0349800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000063105d0e7215b703909a7274fe38393302f313400000000000000000000000000000000000000000000000000000000'
  from: '0x51f6696ae42c6c40ca9f5955eca2aaab1cefb26e'
  is: 0x
  says: the admin Safe removing operator 0x063105d0 through the manager's functionDelegateCall succeeds, gateway
    callback included
  for:
  - action
- id: add-fdc
  call: '0x2cf3cfb17774ce0cfa34bb3f3761904e7fc3fadb'
  data: '0x4bb5274a0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000012401a5f43f000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000000100000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000'
  from: '0x51f6696ae42c6c40ca9f5955eca2aaab1cefb26e'
  is: 0x
  says: the admin Safe adding a new governor/operator pair through functionDelegateCall succeeds
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-64192819, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: removeBridgeOperators/addBridgeOperators called on the bridge manager revert for every
    caller (the admin Safe gets ''admin cannot fallback to proxy target'', others onlyProxyAdmin); the card should
    say: from the admin Safe 0x51f6696a, call the bridge manager''s functionDelegateCall with removeBridgeOperators,
    then addBridgeOperators (simulated: both succeed).; what-2 (incomplete, not false): every operator weighs 100
    and real calls carry exactly 16 chosen signatures, so a migrated operator'' (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ronin MainchainGatewayV3 (EIP-1967 proxy of 0x5019...4e69; users'' bridged funds, 598.2 ETH).
    submitWithdrawal recovers each operator signature with OZ ECDSA.recover (throws on an empty recovery) and sums
    stored weights: 22 operators of weight 100, 70% threshold (16), 90% (20) for large amounts; no ERC-1271. All
    22 operators have no code. Re-rated LOW -> INFORMATIONAL PQ-17 rotate notice, impact liveness. Cited replay
    0xd687...f568 (four submitWithdrawal calls to this gateway) passes under EIP-8151 alone and with a delegation,
    and reverts with real code at operator 0x0631...; consistent with the bridge manager''s INFORMATIONAL card.
    Refuter disagreed on two points, both corrected by the reader: (1) the action: remove/addBridgeOperators revert
    when called directly on the manager; they work only through the manager''s functionDelegateCall from the admin
    Safe 0x51f6...b26e (3-of-5, live), now stated with the refuter''s two simulation checks; (2) what-2 now states
    the margin: a migrated operator''s signature is simply left out, so withdrawals stop only once fewer than 16
    (20 for large amounts) operators lack code. Also corrected ruled_out on initializeV5: it ran (version 5) and
    its restriction is lifted. Resubmitted ACCEPTED.'
related: []
---

## What happens

This bridge releases a withdrawal when ECDSA signatures of its 22 operators reach 70% of their weight, 90% for large amounts. A migrated operator's signature reverts its call, so it can't be used; withdrawals stop once under 16 operators lack code (20 when large).

## Evidence

- [submitWithdrawal](https://etherscan.io/address/0x5019d41b0737e39b51fd6da4859f3e27579e4e69#code) recovers each signature with ECDSA and adds the operators' weights until the minimum is reached.
- [A real withdrawal batch](https://etherscan.io/tx/0xd687a99ba7cdf0f57dc7cedf0cf3676c43983d30c2956f120e8b2e6e3167f568) passes replayed under EIP-8151 and reverts with real code at one of its operators.
- [removeBridgeOperators and addBridgeOperators](https://etherscan.io/address/0x0ac26945032143f6196d4bb5ae03592bfaf822fd#code) on the bridge manager change the operators this gateway trusts.

## Reviewer notes

### Mechanism

The gateway (EIP-1967 proxy of 0x5019d41b; its proxy admin is the bridge manager 0x2cf3cfb1) runs submitWithdrawal (MainchainGatewayV3.sol 245-312). It recovers each operator signature with OpenZeppelin ECDSA.recover (line 284), requires ascending signers, takes each signer's stored weight (289-290; zero reverts) and stops once the sum reaches the minimum (292-299): 70% of 2,200 (1,540, 16 of the 22 operators at 100 each), or 90% (1,980, 20 operators) for ERC-20 amounts at or above the token's high-tier amount (371-372; 1,000,000 USDC). Under EIP-8151 an operator whose account has real code recovers to zero and ECDSA.recover reverts (ECDSA.sol 157-159), so any withdrawal that includes its signature reverts; the relayer can leave that signature out while enough weight remains. With 7 such operators normal withdrawals stop; with 3, high-tier ones. Operator weights here change only through the bridge manager's callbacks (451-497, onlyContract BRIDGE_MANAGER); the manager calls them from addBridgeOperators/removeBridgeOperators (BridgeManager.sol 216, 223, 286, 351), which only its proxy admin, Safe 1.3.0 0x51f6696a (3 of 5, nonce 12), can call through functionDelegateCall. All 22 operators have no code and nonce 0 at the block. At the block the gateway is not paused and submitWithdrawal is not restricted.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for operators with code: submitWithdrawal only recovers with ECDSA and reads the recovered address's weight (lines 284-290).
- Ruled out: a break with nobody migrating: both replayed withdrawal batches (0xd687a99b...f568 and 0x23c60880...920b) pass under EIP-8151 alone; their senders' limits had room.
- Ruled out: replay evidence from another contract's check: the cited batch's four calls all go to this gateway's submitWithdrawal; no other step checks a signature.
- Ruled out: a direct path for users: withdrawals are released only on operator signatures; unlockWithdrawal only frees receipts already accepted.
- Ruled out: the signed path closed: not paused; initializeV5 ran (version 5) and restricted submitWithdrawal, but that restriction is lifted for all three token standards (refuter).
- Ruled out: the bridge manager 0x2cf3cfb1's own governor votes are its separate INFORMATIONAL card (mainchainbridgemanager-2cf3cfb1-rotate-signer-before-migrating); this card keeps the same rotation functions and rating.
- Ruled out: the old LOW rating: a key holder must move its own account to real code before anything breaks, so this is a migration notice (INFORMATIONAL).
- Ruled out: action (refuter): remove/addBridgeOperators revert when called directly on the manager; they work via functionDelegateCall from the Safe. Each call carries 16 of 22 signatures, picked by the submitter.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
