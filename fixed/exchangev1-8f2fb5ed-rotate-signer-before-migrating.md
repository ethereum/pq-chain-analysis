---
id: exchangev1-8f2fb5ed-rotate-signer-before-migrating
format: 2
title: Exchange's fee signer key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Trades fail only if the fee key's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f2fb5edc0b3318252ba26434c0813f639ef1c94'
  name: ExchangeV1
  code: verified
  code_url: https://etherscan.io/address/0x8f2fb5edc0b3318252ba26434c0813f639ef1c94#code
  copies: 1
  upgradeable: 'no'
  admin: '0x92ce162883151ca1b584e556d532d850b945e121'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the buyer fee signer with setBuyerFeeSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: flow
  source: '0x8f2fb5edc0b3318252ba26434c0813f639ef1c94'
  file: ExchangeV1.sol
  lines:
  - 244
  - 247
  has: validateBuyerFeeSig(order, buyerFee, buyerFeeSig);
  says: exchange checks the buyer fee signature, then records the amount sold
  for:
  - what
- id: feesig
  source: '0x8f2fb5edc0b3318252ba26434c0813f639ef1c94'
  file: ExchangeV1.sol
  line: 291
  has: recover(sig.v, sig.r, sig.s) == buyerFeeSigner
  says: the fee signature is recovered with ECDSA and compared with the stored buyerFeeSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x8f2fb5edc0b3318252ba26434c0813f639ef1c94'
  file: ExchangeV1.sol
  line: 216
  has: function setBuyerFeeSigner(address newBuyerFeeSigner) external onlyOwner
  says: setBuyerFeeSigner lets the owner replace the fee key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: record
  source: '0x8f2fb5edc0b3318252ba26434c0813f639ef1c94'
  file: ExchangeV1.sol
  lines:
  - 393
  - 398
  has: state.setCompleted(key, newCompleted);
  says: each trade writes the amount sold to the state contract
  for:
  - evidence-2
  - what
- id: signer
  call: '0x8f2fb5edc0b3318252ba26434c0813f639ef1c94'
  fn: buyerFeeSigner()(address)
  is: '0x9bc3ffe230774119683642a1e33827d42c801ce1'
  says: the stored fee key at the block
  for:
  - what
- id: signercode
  code: '0x9bc3ffe230774119683642a1e33827d42c801ce1'
  is: empty
  says: the fee key's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x8f2fb5edc0b3318252ba26434c0813f639ef1c94'
  fn: owner()(address)
  is: '0x92ce162883151ca1b584e556d532d850b945e121'
  says: the exchange's owner at the block
  for:
  - evidence-1
  - what
- id: ownercode
  code: '0x92ce162883151ca1b584e556d532d850b945e121'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: ownernonce
  nonce: '0x92ce162883151ca1b584e556d532d850b945e121'
  is: 45
  says: the owner has sent 45 transactions
  for:
  - notes
- id: ownerset
  call: '0x8f2fb5edc0b3318252ba26434c0813f639ef1c94'
  data: '0x55d5d3260000000000000000000000001111111111111111111111111111111111111111'
  from: '0x92ce162883151ca1b584e556d532d850b945e121'
  is: 0x
  says: setBuyerFeeSigner succeeds when the owner calls it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: otherset
  call: '0x8f2fb5edc0b3318252ba26434c0813f639ef1c94'
  data: '0x55d5d3260000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: setBuyerFeeSigner reverts when another account calls it
  for:
  - what
- id: noerc1271
  selector: '0x8f2fb5edc0b3318252ba26434c0813f639ef1c94'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the exchange has no ERC-1271 call
  for:
  - what
- id: stateop
  call: '0x3e9ffa735814f5fe7c4e9db63b38ae6b20f917af'
  fn: isOperator(address)(bool)
  args:
  - '0x8f2fb5edc0b3318252ba26434c0813f639ef1c94'
  is: false
  says: the state contract does not list this exchange as an operator at the block
  for:
  - evidence-2
  - what
- id: stateopthen
  call: '0x3e9ffa735814f5fe7c4e9db63b38ae6b20f917af'
  fn: isOperator(address)(bool)
  args:
  - '0x8f2fb5edc0b3318252ba26434c0813f639ef1c94'
  is: true
  at: 13000000
  says: the state contract listed this exchange as an operator at block 13,000,000
  for:
  - what
- id: stateowner
  call: '0x3e9ffa735814f5fe7c4e9db63b38ae6b20f917af'
  fn: owner()(address)
  is: '0x92ce162883151ca1b584e556d532d850b945e121'
  says: the state contract's owner at the block
  for:
  - what
- id: dormant
  call: '0x8f2fb5edc0b3318252ba26434c0813f639ef1c94'
  data: '0x9cec6392000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c6ed2bd4d4c7051348cdedaf2b30144ebfd83385543999beb16946f7160c653123221c240fc577f274913bfffc667c39039616dddb5f05a8a431e05fd1ebcdfb30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001cc5b7f09a0b630d345eb90d12deb3a4c78673c0f6ab7ae065edc843588e02705b315bbc593a01d23771b0b18d0c8a1c315c7e3adf677c9b7df7a2b69228a2950d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override:
    '0x8f2fb5edc0b3318252ba26434c0813f639ef1c94':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: 'OperatorRole: caller does not have the Operator role'
  says: a trade with valid signatures (fee key stubbed in storage) reverts at the state contract's operator check
  for:
  - evidence-2
  - what
- id: reopen
  call: '0x8f2fb5edc0b3318252ba26434c0813f639ef1c94'
  data: '0x9cec6392000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c6ed2bd4d4c7051348cdedaf2b30144ebfd83385543999beb16946f7160c653123221c240fc577f274913bfffc667c39039616dddb5f05a8a431e05fd1ebcdfb30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001cc5b7f09a0b630d345eb90d12deb3a4c78673c0f6ab7ae065edc843588e02705b315bbc593a01d23771b0b18d0c8a1c315c7e3adf677c9b7df7a2b69228a2950d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override:
    '0x8f2fb5edc0b3318252ba26434c0813f639ef1c94':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
    '0x3e9ffa735814f5fe7c4e9db63b38ae6b20f917af':
      stateDiff:
        '0x3d9c01b2cc408e1742102f09d01bb5b9ff18c80111c310730c45f6007c2ae72f': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0xc651ee22c6951bb8b5bd29e8210fb394645a94315fe10eff2cc73de1aa75c137': '0x0000000000000000000000000000000000000000000000000000000000000002'
        '0xecd48c942f9ae2610fc3bcf7dd3c4e97b1a58f25f52f3700313eccb97404b60c': '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  is: 0x
  says: the same trade succeeds once the state contract lists the exchange and the test account holds WETH
  for:
  - what
- id: addop
  call: '0x3e9ffa735814f5fe7c4e9db63b38ae6b20f917af'
  data: '0x9870d7fe0000000000000000000000008f2fb5edc0b3318252ba26434c0813f639ef1c94'
  from: '0x92ce162883151ca1b584e556d532d850b945e121'
  is: 0x
  says: addOperator for this exchange succeeds when the state contract's owner calls it
  for:
  - what
- id: addopother
  call: '0x3e9ffa735814f5fe7c4e9db63b38ae6b20f917af'
  data: '0x9870d7fe0000000000000000000000008f2fb5edc0b3318252ba26434c0813f639ef1c94'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: addOperator reverts when another account calls it
  for:
  - what
- id: proxyop
  call: '0x65c46f0cba32a9498058ec52ac9a6ba236241a65'
  fn: isOperator(address)(bool)
  args:
  - '0x8f2fb5edc0b3318252ba26434c0813f639ef1c94'
  is: true
  says: the ERC-20 transfer proxy still lists this exchange as an operator
  for:
  - notes
- id: addsrc
  source: '0x8f2fb5edc0b3318252ba26434c0813f639ef1c94'
  file: Roles.sol
  line: 245
  has: function addOperator(address account) public onlyOwner
  says: addOperator is restricted to the state contract's owner
  for:
  - notes
- id: holder
  source: '0x8f2fb5edc0b3318252ba26434c0813f639ef1c94'
  file: ExchangeV1.sol
  lines:
  - 279
  - 282
  has: require(ordersHolder.exists(order)
  says: an order can be approved by the orders holder instead of the seller's signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8f2fb5ed, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only buyer-fee check, dormant (the state contract no longer lists this exchange
    as operator; its owner can add it back), and the owner can replace the fee signer; PQ-17 INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fee key check at ExchangeV1.sol:291, owner-only setBuyerFeeSigner (ownerset/otherset), dormant path read: isOperator false, trade reverts, succeeds with operator override"
  claims: "348ab0bf3243deefe93f544cfeec04332771df7f61ec61dff86cc085a8afa6f5"
related: []
---

## What happens

Every trade needs a buyer fee signed with ECDSA by one stored key that the owner can replace. It is dormant: its state contract no longer accepts it, so trades revert until that contract's owner adds it back. If the key's account takes real code, trades fail until a new key is set.

## Evidence

- The [verified source](https://etherscan.io/address/0x8f2fb5edc0b3318252ba26434c0813f639ef1c94#code) compares the recovered fee signer with the stored key; the owner replaces it with setBuyerFeeSigner.
- The [state contract](https://etherscan.io/address/0x3e9ffa735814f5fe7c4e9db63b38ae6b20f917af#readContract) no longer lists this exchange as an operator, so recording a trade reverts.

## Reviewer notes

### Mechanism

exchange (lines 236-259) calls validateOrderSig, then validateBuyerFeeSig, which recovers the fee signature with ECDSA and requires it to equal buyerFeeSigner (line 291), then records the amount sold through state.setCompleted (lines 393-398). The state contract's setCompleted is onlyOperator. At the block it does not list this exchange (it did at block 13,000,000), so a trade with valid signatures reverts with the operator error; with the operator flag and a WETH balance set by state override, the same trade succeeds, and the ERC-20 transfer proxy still lists the exchange. Reopening takes addOperator on the state contract, which its owner 0x92ce162883151ca1b584e556d532d850b945e121 can call and another account cannot. The same address owns the exchange; setBuyerFeeSigner succeeds from it and reverts from another account. The fee key 0x9bc3ffe230774119683642a1e33827d42c801ce1 has no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the fee signer: the exchange has no isValidSignature call, and line 291 compares the recovered address only.
- Ruled out: a fixed key: setBuyerFeeSigner succeeds from the owner, an account with no code that has sent 45 transactions.
- Ruled out: the seller's order signature: an order can also be approved through the orders holder (lines 279-282); that path is not this notice.
- Ruled out: pending signed requests: the fee signature is checked in the same call that trades (lines 244-247), so nothing signed waits on chain here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
