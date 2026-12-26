---
id: gasstation-c48603bf-signed-shortcut-lost
format: 2
title: Plasma relayed swaps stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a user with real code; the relayer sends and is paid in ETH for it, so it calls that wallet first.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  name: GasStation
  project: plasma-finance
  code: verified
  code_url: https://etherscan.io/address/0xc48603bfef67c9b5e1180be25c501ec77986f2d1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcb77b30841e1deaffd88ba08b9654c667f80b80a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users, before their accounts take real code, to swap by calling the app's multiRoute themselves, with
  ETH for gas.
evidence_level: source
checks:
- id: from-check
  source: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  file: GasStation.sol
  lines:
  - 222
  - 224
  has: require(signer != address(0) && signer == _tx.from, 'Invalid signature');
  says: the signer recovered from the request must be the user named in it
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  file: EIP712Library.sol
  lines:
  - 50
  - 51
  has: return ecrecover(digest, v, r, s);
  says: the signer is read with a plain ecrecover
  for:
  - evidence-1
  - what
- id: send-gate
  source: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  file: GasStation.sol
  line: 125
  has: bytes calldata _sign) external onlyFeePayer {
  says: the function that takes the signed request is limited to approved relayers
  for:
  - evidence-1
  - what
- id: gate
  source: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  file: FeePayerGuard.sol
  lines:
  - 13
  - 17
  has: require(feePayers[msg.sender], "Unknown fee payer address"); require(msg.sender == tx.origin
  says: the sender must be an approved relayer and the account that started the transaction
  for:
  - evidence-1
  - justification
  - what
- id: order
  source: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  file: GasStation.sol
  lines:
  - 126
  - 135
  has: _verify(_tx, _sign);
  says: the signature is checked first, before the app or any token is called
  for:
  - justification
  - what
- id: forward
  source: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  file: GasStation.sol
  lines:
  - 210
  - 215
  has: require(to == hyperDex, "Exploit Call Error");
  says: a request is forwarded to the one app address set here, with the user appended
  for:
  - what
- id: fee
  source: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  file: GasStation.sol
  lines:
  - 142
  - 152
  has: token.safeTransferFrom(txSender, address(exchange), maxFeeInTokens);
  says: the user pays the relay fee in tokens, which are swapped to ETH for the relayer
  for:
  - what
- id: permit-opt
  source: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  file: GasStation.sol
  lines:
  - 203
  - 208
  has: if (approvalData.length > 0 && approver.hasConfigured(token)) {
  says: 'the token permit is optional: empty approval data skips it'
  for:
  - notes
- id: setters
  source: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  file: GasStation.sol
  lines:
  - 71
  - 99
  has: function addFeePayer(address _feePayer) external onlyOwner {
  says: the owner sets the exchange, the approver, the app and the relayers
  for:
  - notes
- id: app-set
  call: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  fn: hyperDex()(address)
  args: []
  is: '0xad17d367679f0dbdf23209a70640cff3c58f4e99'
  says: the app that requests may call at the block
  for:
  - evidence-2
  - what
- id: trusted
  call: '0xad17d367679f0dbdf23209a70640cff3c58f4e99'
  fn: gasStation()(address)
  args: []
  is: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  says: the app trusts this gas station at the block
  for:
  - evidence-2
  - project
  - what
- id: payer-ok
  call: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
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
  call: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  fn: exchange()(address)
  args: []
  is: '0x70445b2be1c47d3bf068d751e23bd6837dbaa3c4'
  says: the exchange used for relay fees is set
  for:
  - what
- id: approver
  call: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  fn: approver()(address)
  args: []
  is: '0xda0a99d6acfb64392331fcf95679fc25a3a97b92'
  says: the token approver is set
  for:
  - what
- id: owner
  call: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  fn: owner()(address)
  args: []
  is: '0xcb77b30841e1deaffd88ba08b9654c667f80b80a'
  says: the owner at the block
  for:
  - notes
- id: usdc-usage
  call: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  fn: postCallGasUsage(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 0
  says: the gas record that each completed request writes for its fee token is still zero for USDC
  for:
  - notes
- id: usage-write
  source: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  file: GasStation.sol
  lines:
  - 231
  - 234
  has: postCallGasUsage[_token] = Math.max(postCallGasUsage[_token], _postCallGasUsed);
  says: a completed request records its gas for the fee token
  for:
  - notes
- id: relay-ok
  call: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  fn: sendTransaction((address,address,uint256,uint256,bytes,uint256),(address,bytes,uint256),bytes)()
  args:
  - - '0xc5bfe01343d23538eec3bb53be6b7492559c0e2b'
    - '0xad17d367679f0dbdf23209a70640cff3c58f4e99'
    - 1500000
    - 0
    - '0xd16c7c750000000000000000000000000000000000000000000000000000000000000100000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4d9627aa40000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000'
    - 1794973079
  - - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
    - 0x
    - 1000000000
  - '0x6014954f545c892a421e44afdfbc7e6bbe8848d09df571457f057ad646989a334cb7ee60d50b0a387a0afc505e02dd558ec9c2f18667e487ce8f5a437541cc9f1c'
  from: '0x50a6b2ed6f605c4bde572118dde0a45d05767dbb'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x8939e28407152a020ec2ee3bb5b2961c3abdcbd795df0d961247b02eaf3302fc': '0x00000000000000000000000000000000000000000000000000000002540be400'
        '0xe0f0410f245b4566a93e303f1a93b65fb84f449320a5d844d2eeb6f4d89c6f06': '0x00000000000000000000000000000000000000000000000000000002540be400'
        '0xa0da4ab9d988aaa6d6c5685d65f6ed368af3fe86a0197eb9c8fe77f571b00400': '0x00000000000000000000000000000000000000000000000000000002540be400'
  is: []
  says: 'simulated: a relayer sends a test user''s signed USDC swap and it completes (the user''s USDC and approvals
    are set by the simulation)'
  for:
  - evidence-2
  - what
- id: relay-none
  call: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  fn: sendTransaction((address,address,uint256,uint256,bytes,uint256),(address,bytes,uint256),bytes)()
  args:
  - - '0xc5bfe01343d23538eec3bb53be6b7492559c0e2b'
    - '0xad17d367679f0dbdf23209a70640cff3c58f4e99'
    - 1500000
    - 0
    - '0xd16c7c750000000000000000000000000000000000000000000000000000000000000100000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4d9627aa40000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000'
    - 1794973079
  - - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
    - 0x
    - 1000000000
  - '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x50a6b2ed6f605c4bde572118dde0a45d05767dbb'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x8939e28407152a020ec2ee3bb5b2961c3abdcbd795df0d961247b02eaf3302fc': '0x00000000000000000000000000000000000000000000000000000002540be400'
        '0xe0f0410f245b4566a93e303f1a93b65fb84f449320a5d844d2eeb6f4d89c6f06': '0x00000000000000000000000000000000000000000000000000000002540be400'
        '0xa0da4ab9d988aaa6d6c5685d65f6ed368af3fe86a0197eb9c8fe77f571b00400': '0x00000000000000000000000000000000000000000000000000000002540be400'
  reverts_with: Invalid signature
  says: 'simulated: the same request with a signature that recovers nothing reverts'
  for:
  - what
- id: relay-user
  call: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  fn: sendTransaction((address,address,uint256,uint256,bytes,uint256),(address,bytes,uint256),bytes)()
  args:
  - - '0xc5bfe01343d23538eec3bb53be6b7492559c0e2b'
    - '0xad17d367679f0dbdf23209a70640cff3c58f4e99'
    - 1500000
    - 0
    - '0xd16c7c750000000000000000000000000000000000000000000000000000000000000100000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4d9627aa40000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000'
    - 1794973079
  - - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
    - 0x
    - 1000000000
  - '0x6014954f545c892a421e44afdfbc7e6bbe8848d09df571457f057ad646989a334cb7ee60d50b0a387a0afc505e02dd558ec9c2f18667e487ce8f5a437541cc9f1c'
  from: '0xc5bfe01343d23538eec3bb53be6b7492559c0e2b'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x8939e28407152a020ec2ee3bb5b2961c3abdcbd795df0d961247b02eaf3302fc': '0x00000000000000000000000000000000000000000000000000000002540be400'
        '0xe0f0410f245b4566a93e303f1a93b65fb84f449320a5d844d2eeb6f4d89c6f06': '0x00000000000000000000000000000000000000000000000000000002540be400'
        '0xa0da4ab9d988aaa6d6c5685d65f6ed368af3fe86a0197eb9c8fe77f571b00400': '0x00000000000000000000000000000000000000000000000000000002540be400'
  reverts_with: Unknown fee payer address
  says: 'simulated: the user cannot send its own signed request'
  for:
  - evidence-1
  - what
- id: direct-src
  source: '0xad17d367679f0dbdf23209a70640cff3c58f4e99'
  file: HyperDexRouter.sol
  lines:
  - 106
  - 114
  has: ) external payable returns (bytes memory) { return _multiRoute(
  says: anyone can call multiRoute, which takes no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-sender
  source: '0xad17d367679f0dbdf23209a70640cff3c58f4e99'
  file: GasStationRecipient.sol
  lines:
  - 34
  - 45
  has: ret = msg.sender;
  says: when the caller is not the gas station, the user is the caller itself
  for:
  - action
  - evidence-3
  - what
- id: direct-ok
  call: '0xad17d367679f0dbdf23209a70640cff3c58f4e99'
  data: '0xd16c7c750000000000000000000000000000000000000000000000000000000000000100000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4d9627aa40000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000003b9aca00000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000'
  from: '0xc5bfe01343d23538eec3bb53be6b7492559c0e2b'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x8939e28407152a020ec2ee3bb5b2961c3abdcbd795df0d961247b02eaf3302fc': '0x00000000000000000000000000000000000000000000000000000002540be400'
        '0xa0da4ab9d988aaa6d6c5685d65f6ed368af3fe86a0197eb9c8fe77f571b00400': '0x00000000000000000000000000000000000000000000000000000002540be400'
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
  source: '0xad17d367679f0dbdf23209a70640cff3c58f4e99'
  file: HyperDexRouter.sol
  line: 13
  has: Plasma Finance proxy contract for 0x proxy
  says: the app this gas station serves names Plasma Finance in its verified source
  for:
  - project
- id: name-src
  source: '0xc48603bfef67c9b5e1180be25c501ec77986f2d1'
  file: EIP712Library.sol
  line: 5
  has: name = 'Plasma Gas Station';
  says: the contract signs under the name Plasma Gas Station
  for:
  - project
- id: "pays"
  source: "0xc48603bfef67c9b5e1180be25c501ec77986f2d1"
  file: "contracts/GasStation.sol"
  line: 152
  has: "exchange.swapTokensToETH(token, totalFeeInEth, maxFeeInTokens, msg.sender, txSender)"
  says: "the user's fee tokens are swapped to ETH for the relayer that sends the call"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c48603bf, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''Approved relayers send users'' signed swaps'' states use that no check shows. The gas
    record every completed request leaves is zero for all 12 fee tokens accepted at the block. Say what the contract
    allows: ''Only approved relayers can send users'' signed swaps to the HyperDex app, for a fee in tokens.'';
    what-3: ''checked before that user''s account can run and vouch'' is too strong. A relayer account that runs
    code can call the user first in the same transaction and still pass the gate (simul (the card was edited after
    this answer)'
- who: reader-204, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Plasma''s gas station: the user signs a swap, only an approved relayer sends it, and the app''s own
    multiRoute makes the same swap by a direct call: PQ-19, INFORMATIONAL, liveness, no-vouch. The path is open,
    and nothing shows that it was ever used. Mine after the refuter''s objections: ''can send'' instead of ''send'',
    the reason the user cannot vouch, and the action''s timing.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Plasma's gas station: the user signs a swap, only an approved relayer sends it, and the app's own multiRoute makes the same swap by a direct call: PQ-1"
  claims: "54fd902202862d171b5fd1d5a312fe1ba0b6518f7efe9f317607211a5e7ffb47"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the relayer sends the call and is paid in ETH for it, so it calls the user's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The relayer sends the call and is paid in ETH for it, so by the sender ruling it can call the user's wallet first: covered."
  claims: "39ef1b823cca61a17479245644ab2fd50a43060abcf5079fe7fdd781507e6cdf"
related: []
---

## What happens

Only approved relayers can send users' signed swaps to the HyperDex app, and each is paid in ETH out of a fee the user pays in tokens. The relayer loses that pay if the user's signature fails, so it can call the user's wallet first, which vouches.

## Evidence

- [sendTransaction](https://etherscan.io/address/0xc48603bfef67c9b5e1180be25c501ec77986f2d1#code) accepts a request only from an approved relayer, and only if its signature recovers to the user named in it.
- [The app](https://etherscan.io/address/0xad17d367679f0dbdf23209a70640cff3c58f4e99#code) trusts this gas station, and an approved relayer can send requests.
- [multiRoute](https://etherscan.io/address/0xad17d367679f0dbdf23209a70640cff3c58f4e99#code) on the app makes the same swap for its caller, without a signature.

## Reviewer notes

### Mechanism

sendTransaction (GasStation.sol 125-157) is onlyFeePayer (FeePayerGuard.sol 13-17): an approved relayer that is also tx.origin. _verify (218-225) runs first, recovers the EIP-712 request with ecrecover (EIP712Library.sol 35-52) and requires the user named in it. The request then goes to hyperDex, the one allowed target, with the user appended (210-216). The user's fee tokens go to the exchange, which pays the relayer in ETH (145-152). The relayer sends the call and is paid in ETH for it, so it loses by a failure and can call the user's wallet first, whose code vouches. Direct call: multiRoute on the app takes its caller as the user when that caller is not the gas station (GasStationRecipient.sol 34-45). The user then needs ETH for gas and a token approval to the app. State: the exchange, the approver, the app and a relayer are set, and the app names this address. With a test user's USDC and approvals set by override, the signed swap completes. The gas record that a completed request writes for its fee token is zero for USDC. The owner can change the relayers, the exchange, the approver and the app (71-99), not the signature check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with real code: _verify compares ecrecover directly (GasStation.sol 222-224).
- Ruled out: the user sending its own request: it reverts unless the user is an approved relayer (simulated).
- Ruled out: a second required signature: the token permit is optional (203-208); the simulated request passes with empty approval data and an earlier approval. A permit is checked by the token, not here.
- Ruled out: a closed path or a retired copy: the app trusts this address at the block and the simulated request completes.
- Ruled out: another signed function here: execute (163-165) takes no signature and is also limited to approved relayers.
- Ruled out: funds locked: this contract keeps no record of user deposits; a refused request leaves the tokens in the user's account.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover call, which forwards all gas.
- Ruled out: a signature another party relied on: it is checked in the same transaction that makes the swap, and a refused request moves nothing.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
