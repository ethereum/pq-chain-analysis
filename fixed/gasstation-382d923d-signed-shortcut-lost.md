---
id: gasstation-382d923d-signed-shortcut-lost
format: 2
title: Plasma's relayed swaps are refused for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the relayer earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  name: GasStation
  project: plasma-finance
  code: verified
  code_url: https://etherscan.io/address/0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcb77b30841e1deaffd88ba08b9654c667f80b80a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users, before their accounts take real code, to swap by calling the router's multiRoute themselves,
  with ETH for gas.
evidence_level: source
checks:
- id: from-check
  source: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  file: contracts/GasStation.sol
  has: require(signer != address(0) && signer == _tx.from, 'Invalid signature');
  says: the signer recovered from the request must be the user named in it
  lines:
  - 164
  - 166
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  file: contracts/utils/LondonTxSupport.sol
  has: return ecrecover(digest, v, r, s);
  says: the signer is read with a plain ecrecover
  lines:
  - 45
  - 46
  for:
  - evidence-1
  - what
- id: send-gate
  source: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  file: contracts/GasStation.sol
  has: bytes calldata _sign) external onlyFeePayer {
  says: the function that takes the signed request is limited to approved relayers
  line: 105
  for:
  - evidence-1
  - what
- id: gate
  source: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  file: contracts/utils/FeePayerGuard.sol
  has: require(feePayers[msg.sender], "Unknown fee payer address"); require(msg.sender == tx.origin
  says: the sender must be an approved relayer and the account that started the transaction
  lines:
  - 11
  - 15
  for:
  - evidence-1
  - justification
  - what
- id: order
  source: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  file: contracts/GasStation.sol
  has: _verify(_tx, _sign);
  says: the signature is checked first, before the user's call is made or any token is moved
  lines:
  - 110
  - 115
  for:
  - justification
  - what
- id: forward
  source: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  file: contracts/GasStation.sol
  has: bytes memory callData = abi.encodePacked(data, from);
  says: the signed call is made with the user's address appended
  lines:
  - 153
  - 158
  for:
  - what
- id: fee
  source: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  file: contracts/GasStation.sol
  has: token.transferFrom(txSender, address(exchange), maxFeeInTokens)
  says: the user pays the relay fee in tokens, which are swapped to ETH for the relayer
  lines:
  - 125
  - 132
  for:
  - what
  - justification
- id: fee-line
  source: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  file: contracts/GasStation.sol
  line: 132
  has: uint256 spentTokens = exchange.swapTokensToETH(token, totalFeeInEth, maxFeeInTokens, msg.sender, txSender);
  says: the relay fee in ETH is paid to msg.sender, the relayer that sent the call
  for:
  - what
  - justification
- id: permit-opt
  source: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  file: contracts/GasStation.sol
  has: if (approvalData.length > 0 && approver.hasConfigured(token)) {
  says: 'the token permit is optional: empty approval data skips it'
  lines:
  - 146
  - 151
  for:
  - notes
- id: setters
  source: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  file: contracts/GasStation.sol
  has: function setExchange(address _exchange) external onlyOwner {
  says: the owner sets the exchange, the fee token list, the approver and the relay fee
  lines:
  - 73
  - 96
  for:
  - notes
- id: payer-setters
  source: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  file: contracts/utils/FeePayerGuard.sol
  has: function addFeePayer(address _feePayer) external onlyOwner {
  says: the owner adds and removes relayers
  lines:
  - 17
  - 25
  for:
  - notes
- id: trusted
  call: '0x26e480442a422958cd7dfc14912f965d29734eac'
  fn: gasStation()(address)
  args: []
  is: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  says: Plasma's router names this gas station as the one it trusts at the block
  for:
  - evidence-2
  - project
  - what
- id: payer-ok
  call: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  fn: hasFeePayer(address)(bool)
  args:
  - '0x50a6b2ed6f605c4bde572118dde0a45d05767dbb'
  is: true
  says: this account is an approved relayer at the block
  for:
  - evidence-2
  - what
- id: payer-code
  code: '0x50a6b2ed6f605c4bde572118dde0a45d05767dbb'
  is: empty
  says: the approved relayer is an account without code, so it can send the call itself
  for:
  - evidence-2
  - what
- id: exchange
  call: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  fn: exchange()(address)
  args: []
  is: '0x59801fd0b2a3fbd36975f772b6a6a528204b4a4e'
  says: the exchange used for relay fees is set
  for:
  - what
- id: approver
  call: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  fn: approver()(address)
  args: []
  is: '0xb8d498f025c45a8a7a63277cb1cca36c2599bbd7'
  says: the token approver is set
  for:
  - what
- id: fee-token
  call: '0xacd4fe965e53ceb419a0104a5b547ea5a797c20a'
  fn: isAllowedToken(address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: true
  says: USDC is accepted for relay fees at the block
  for:
  - what
- id: store
  call: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  fn: feeTokensStore()(address)
  args: []
  is: '0xacd4fe965e53ceb419a0104a5b547ea5a797c20a'
  says: the list of accepted fee tokens is set
  for:
  - what
- id: owner
  call: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  fn: owner()(address)
  args: []
  is: '0xcb77b30841e1deaffd88ba08b9654c667f80b80a'
  says: the owner at the block
  for:
  - notes
- id: owner-not-payer
  call: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  fn: hasFeePayer(address)(bool)
  args:
  - '0xcb77b30841e1deaffd88ba08b9654c667f80b80a'
  is: false
  says: the owner is not an approved relayer at the block
  for:
  - notes
- id: usage-write
  source: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  file: contracts/GasStation.sol
  has: postCallGasUsage[_token] = _max(postCallGasUsage[_token], _postCallGasUsed);
  says: the gas record of a fee token is written here
  lines:
  - 173
  - 176
  for:
  - notes
- id: usage-caller
  source: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  file: contracts/GasStation.sol
  has: _setUpEstimatedPostCallGas(_fee.token,
  says: a signed request writes that record as its last step
  lines:
  - 135
  - 136
  for:
  - notes
- id: usage-ppay
  storage: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  slot: '0xda63fa64d1085abbb80a3935b3b8d997de8a97acbf24db852a3cfc989d56a842'
  is: '0x0000000000000000000000000000000000000000000000000000000000041750'
  says: the gas record for the fee token PPAY is not zero, so a signed request with that fee token has completed
    here
  for:
  - notes
- id: ppay
  call: '0x054d64b73d3d8a21af3d764efd76bcaa774f3bb2'
  fn: symbol()(string)
  args: []
  is: PPAY
  says: the fee token of that record is PPAY
  for:
  - notes
- id: relay-ok
  call: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  fn: sendTransaction((address,address,uint256,uint256,uint256,bytes,uint256,uint256,uint256),(address,bytes),bytes)()
  args:
  - - '0x4783ad9e441c4596f6d0f1b4fd37b16728bf299d'
    - '0x26e480442a422958cd7dfc14912f965d29734eac'
    - 0
    - 1500000
    - 0
    - '0xd16c7c750000000000000000000000000000000000000000000000000000000000000100000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4d9627aa40000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000'
    - 0
    - 3000000000
    - 2000000000
  - - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
    - 0x
  - '0xa80daf1527ca502171ffcc76a957672c80ac847d4c7a11a0f54f7088e9dc62a101089ce3f8f6e55d800c0fdcd7098fdbf39173dfbd90bce6b0247f461b6afa3c1b'
  from: '0x50a6b2ed6f605c4bde572118dde0a45d05767dbb'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x8a3ce5590a5fd796c47c02f5a4d5a23f14b5d339726b81a0942d99619ffa9490': '0x00000000000000000000000000000000000000000000000000000002540be400'
        '0x2f39907658a46aa2e09d1bdf9e9414db29481495ced416d59469a7c84063b62a': '0x00000000000000000000000000000000000000000000000000000002540be400'
        '0xefb91a7907bd91eb84712bb7882576c5685d95c5b14f816ecbf596a25ca598c3': '0x00000000000000000000000000000000000000000000000000000002540be400'
  is: []
  says: 'simulated: a relayer sends a test user''s signed USDC swap and it completes (the user''s USDC and approvals
    are set by the simulation)'
  for:
  - evidence-2
  - what
- id: relay-none
  call: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  fn: sendTransaction((address,address,uint256,uint256,uint256,bytes,uint256,uint256,uint256),(address,bytes),bytes)()
  args:
  - - '0x4783ad9e441c4596f6d0f1b4fd37b16728bf299d'
    - '0x26e480442a422958cd7dfc14912f965d29734eac'
    - 0
    - 1500000
    - 0
    - '0xd16c7c750000000000000000000000000000000000000000000000000000000000000100000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4d9627aa40000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000'
    - 0
    - 3000000000
    - 2000000000
  - - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
    - 0x
  - '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x50a6b2ed6f605c4bde572118dde0a45d05767dbb'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x8a3ce5590a5fd796c47c02f5a4d5a23f14b5d339726b81a0942d99619ffa9490': '0x00000000000000000000000000000000000000000000000000000002540be400'
        '0x2f39907658a46aa2e09d1bdf9e9414db29481495ced416d59469a7c84063b62a': '0x00000000000000000000000000000000000000000000000000000002540be400'
        '0xefb91a7907bd91eb84712bb7882576c5685d95c5b14f816ecbf596a25ca598c3': '0x00000000000000000000000000000000000000000000000000000002540be400'
  reverts_with: Invalid signature
  says: 'simulated: the same request with a signature that recovers nothing reverts'
  for:
  - what
- id: relay-user
  call: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  fn: sendTransaction((address,address,uint256,uint256,uint256,bytes,uint256,uint256,uint256),(address,bytes),bytes)()
  args:
  - - '0x4783ad9e441c4596f6d0f1b4fd37b16728bf299d'
    - '0x26e480442a422958cd7dfc14912f965d29734eac'
    - 0
    - 1500000
    - 0
    - '0xd16c7c750000000000000000000000000000000000000000000000000000000000000100000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4d9627aa40000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000'
    - 0
    - 3000000000
    - 2000000000
  - - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
    - 0x
  - '0xa80daf1527ca502171ffcc76a957672c80ac847d4c7a11a0f54f7088e9dc62a101089ce3f8f6e55d800c0fdcd7098fdbf39173dfbd90bce6b0247f461b6afa3c1b'
  from: '0x4783ad9e441c4596f6d0f1b4fd37b16728bf299d'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x8a3ce5590a5fd796c47c02f5a4d5a23f14b5d339726b81a0942d99619ffa9490': '0x00000000000000000000000000000000000000000000000000000002540be400'
        '0x2f39907658a46aa2e09d1bdf9e9414db29481495ced416d59469a7c84063b62a': '0x00000000000000000000000000000000000000000000000000000002540be400'
        '0xefb91a7907bd91eb84712bb7882576c5685d95c5b14f816ecbf596a25ca598c3': '0x00000000000000000000000000000000000000000000000000000002540be400'
  reverts_with: Unknown fee payer address
  says: 'simulated: the user cannot send its own signed request'
  for:
  - evidence-1
  - what
- id: direct-src
  source: '0x26e480442a422958cd7dfc14912f965d29734eac'
  file: contracts/HyperDexRouter.sol
  has: ) external payable returns (bytes memory) { return _multiRoute(
  says: anyone can call multiRoute, which takes no signature
  lines:
  - 129
  - 137
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-sender
  source: '0x26e480442a422958cd7dfc14912f965d29734eac'
  file: '@plasma-fi/contracts/utils/GasStationRecipient.sol'
  has: ret = msg.sender;
  says: when the caller is not the gas station, the user is the caller itself
  lines:
  - 34
  - 45
  for:
  - action
  - evidence-3
  - what
- id: direct-ok
  call: '0x26e480442a422958cd7dfc14912f965d29734eac'
  data: '0xd16c7c750000000000000000000000000000000000000000000000000000000000000100000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4d9627aa40000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000'
  from: '0x4783ad9e441c4596f6d0f1b4fd37b16728bf299d'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x8a3ce5590a5fd796c47c02f5a4d5a23f14b5d339726b81a0942d99619ffa9490': '0x00000000000000000000000000000000000000000000000000000002540be400'
        '0xefb91a7907bd91eb84712bb7882576c5685d95c5b14f816ecbf596a25ca598c3': '0x00000000000000000000000000000000000000000000000000000002540be400'
  is: '0x00000000000000000000000000000000000000000000000007aab1cbd74a7479'
  says: 'simulated: the same user makes the same swap by calling multiRoute itself, without a signature'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless its own code vouched earlier in the transaction
  for:
  - justification
  - what
- id: team
  source: '0x26e480442a422958cd7dfc14912f965d29734eac'
  file: contracts/HyperDexRouter.sol
  has: Plasma Finance proxy contract for 0x proxy
  says: the router that trusts this gas station names Plasma Finance in its verified source
  line: 15
  for:
  - evidence-2
  - project
  - what
- id: name-src
  source: '0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab'
  file: contracts/utils/EIP712Library.sol
  has: name = 'Plasma Gas Station';
  says: the contract signs under the name Plasma Gas Station
  line: 12
  for:
  - project
- id: r-payer-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x50a6b2ed6f605c4bde572118dde0a45d05767dbb'
  is: 23533268325000
  says: the approved relayer holds 0.0000235 ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-382d923d, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''a relayer sends them'' states use that no check shows; write ''Only a user with
    real code loses relayed swaps; only a relayer can send them, so no vouch. Direct swaps stay open.'' (the card
    was edited after this answer)'
- who: reader-204, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The third Plasma gas station, which a live router trusts: the user signs a swap, only an approved
    relayer can send it, and the router''s own multiRoute makes the same swap directly: PQ-19, INFORMATIONAL, liveness,
    no-vouch. The path is open by its guards. Mine after the refuter''s objection: ''only a relayer can send'',
    and the notes say that the one relayer shown holds too little ETH to send a swap.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. The third Plasma gas station, which a live router trusts: the user signs a swap, only an approved relayer can send it, and the router's own multiRoute"
  claims: "325e1a8089ac040ae14e85155128c68df8e9c1d32b8a0a4feba90ec6c26a2830"
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the relayer sends the call and earns the relay fee paid to it in ETH (check fee-line), so it can call the user's wallet first and the wallet vouches for the signature."
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the relayer earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "f410273ced585606870cd9cee9a8dbf97ce4c54b6a4a9e18fa8e17676034e089"
related: []
---

## What happens

Approved relayers can send users' signed swaps to Plasma's router, for a fee in tokens that the exchange pays them in ETH. A user whose account takes real code can have the relayer call its wallet first, whose code vouches; the user can still swap at the router directly, with ETH for gas.

## Evidence

- [sendTransaction](https://etherscan.io/address/0x382d923d11652205b40ae3c1e2ec4c30c9dcb6ab#code) accepts a request only from an approved relayer, and only if its signature recovers to the user named in it.
- [Plasma's router](https://etherscan.io/address/0x26e480442a422958cd7dfc14912f965d29734eac#code) trusts this gas station, and an approved relayer can send requests.
- [multiRoute](https://etherscan.io/address/0x26e480442a422958cd7dfc14912f965d29734eac#code) on the router makes the same swap for its caller, without a signature.

## Reviewer notes

### Mechanism

sendTransaction (GasStation.sol 105-137) is onlyFeePayer (FeePayerGuard.sol 11-15): an approved relayer that is also tx.origin. _verify (160-167) runs first, recovers the EIP-712 request with ecrecover (LondonTxSupport.sol 27-47) and requires the user named in it. The signed call is made with the user's address appended (153-158), which the router reads as the user. The user's fee tokens go to the exchange, which pays the relayer in ETH (125-132).

The user signs and loses the relayed path; the relayer sends the call and earns the relay fee in ETH (check fee-line), so under the owner's sender ruling it can call the user's wallet first, whose code vouches: covered by the amended EIP-8151. This is about users who are not relayers.

Direct call: multiRoute on the router takes its caller as the user when that caller is not the gas station (GasStationRecipient.sol 34-45). The user then needs ETH for gas and a token approval to the router.

State: the exchange, the fee token list, the approver and a relayer are set, and the router names this address. With a test user's USDC and approvals set by override, the signed swap completes; the simulation charges the relayer no gas, and the one relayer shown holds about 0.00002 ETH, too little for a swap until topped up. A signed request with PPAY as fee token has completed here at some time: its gas record is not zero; when is not established. The owner can change the relayers, the exchange, the token list and the approver, not the signature check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with real code: _verify compares ecrecover directly (GasStation.sol 164-166).
- Ruled out: the user sending its own request: it reverts unless the user is an approved relayer (simulated).
- Ruled out: a second required signature: the token permit is optional (146-151); the simulated request passes with empty approval data and an earlier approval.
- Covered by the amended text: the relayer sends the call and earns the relay fee in ETH (check fee-line), so it can call the user's wallet first, whose code vouches.
- Ruled out: a closed path or a retired copy: the router trusts this address at the block and the simulated request completes.
- Ruled out: another signed function here: only sendTransaction calls _verify.
- Ruled out: funds locked: this contract keeps no user deposits; a refused request leaves the tokens in the user's account.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas.
- Ruled out: a signature relied on earlier: it is checked in the transaction that makes the swap, and a refused request moves nothing.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged by the sender ruling: the relayer earns the fee, so it calls the user's wallet first; covered, moves to fixed/.
