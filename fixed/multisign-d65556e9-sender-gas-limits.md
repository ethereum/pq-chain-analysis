---
id: multisign-d65556e9-sender-gas-limits
format: 2
title: Ripple MultiSign RLUSD burns estimated before EIP-8151 run out of gas
status: candidate
severity: LOW
justification: Calls estimated before activation and mined after it run out of gas; later estimates carry the new
  cost.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  name: MultiSign
  project: ripple
  code: verified
  code_url: https://etherscan.io/address/0xd65556e97fea8e392be86a79b1c885d3737202fc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the executor 0xa00e...e4af re-estimate each call after activation and resend any that ran out of gas.
evidence_level: source
checks:
- id: contact
  source: '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  file: src/main/contracts/eth/MultiSign.sol
  line: 11
  has: '@custom:security-contact bugs@ripple.com'
  says: the verified source names Ripple as its security contact
  for:
  - what
- id: executor
  source: '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  file: src/main/contracts/eth/MultiSign.sol
  line: 154
  has: require(executor == msg.sender, "Executor has to be the sender");
  says: execute must be sent by the executor named in the signed message
  for:
  - action
  - what
- id: signed-fields
  source: '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  file: src/main/contracts/eth/MultiSign.sol
  lines:
  - 160
  - 165
  has: MULTISIGN_TYPEHASH, destination, keccak256(data), nonce, executor, gasLimit
  says: the signers sign the destination, data, nonce, executor and a gas limit for the inner call, not the transaction's
    own gas limit
  for:
  - action
  - evidence-3
  - what
- id: ecdsa
  source: '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  file: src/main/contracts/eth/MultiSign.sol
  line: 173
  has: address recovered = ECDSA.recover(digest, sigV[i], sigR[i], sigS[i]);
  says: execute recovers each signature in a loop
  for:
  - evidence-3
  - what
- id: issigner
  source: '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  file: src/main/contracts/eth/MultiSign.sol
  line: 175
  has: require(isSigner[recovered], "Address recovered from signature is not a signer.");
  says: each recovered address must be a stored signer, else the call reverts
  for:
  - what
- id: quorumreq
  source: '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  file: src/main/contracts/eth/MultiSign.sol
  line: 179
  has: require(signatureWeights >= quorum, "Signature weights don't add up to the required quorum");
  says: the signers' weights must reach the stored quorum
  for:
  - what
- id: destcall
  source: '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  file: src/main/contracts/eth/MultiSign.sol
  line: 187
  has: '(success,) = destination.call{gas: gasLimit}(data);'
  says: the signed gas limit caps only the call to the destination, after the recoveries
  for:
  - evidence-3
  - justification
- id: oz-ecrecover
  source: '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover builtin, which gives the precompile all remaining gas
  for:
  - evidence-3
  - justification
  - what
- id: quorum
  call: '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  fn: quorum()(uint256)
  is: '2'
  says: the quorum is a weight of 2
  for:
  - what
- id: signers
  call: '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  fn: signers()(address[])
  is:
  - '0x0202e69c6aa94d5b34123d3eae4aa5e104f569d2'
  - '0x05302281b1d4cfa8716dbb55bb3a4f3d1c101515'
  - '0x053dacfbbc80ef8a0d09f2f9931d03554f246257'
  - '0x131810c8c6dcd264c999b878555889fb2b13e4cb'
  - '0x15b9812edb53d416a53743219b59dfe35593e79e'
  - '0x16ad0ca127e6f1695a90e1ba607854de479ea9a0'
  - '0x195ce8a62d7663f242fad91b1d9f9d62c6d380c2'
  - '0x243623fa9e049c1ee0a3be683d93550aa907a226'
  - '0x2b3be65beb6f7572e0f9e94db5b9df16d1b1e651'
  - '0x2cca7cb3141b08883dbc7a8fbe5cc65a9db7d8a7'
  - '0x2eb17005fa381d0eac55e43acadf276a7f93e187'
  - '0x3201f381b557b28a8b7c7e63d7be0597f2e36b6b'
  - '0x3d3c74bba09554e6c9960d541e3e2815f892d6b2'
  - '0x422a428af79dafc0203869604ef247b23cef2f84'
  - '0x429ac8b23e2d81387effb38de58ad0e1356d19c1'
  - '0x4668bd74a171879c86cce0bda355195ab2d202e2'
  - '0x728e96ad32132471735ab7819ed099cd1f41036b'
  - '0x7458967dbbd70d5fa643f088340bd4326974e955'
  - '0x76634e26dde2d01962c3857aad89650e58fb2bcf'
  - '0x7701cd6e62e9c25b9b4fd41612298f1fac25348f'
  - '0x893ae7f682c62df584ef1a22b508d866d871e8c4'
  - '0x9c036a73ad9e788a49504d590c40cf3692cba661'
  - '0x9d4a75310f713a580541c0c94e0e1792493a076a'
  - '0xa7471bd513fd220ed959a05e80369534261e7fea'
  - '0xa7a60679b2b345a93e142cd825b04afa186e6559'
  - '0xac7d50a18b0b5a542b30c6136387eb70e3faba64'
  - '0xb08648a45bfe2d7c888a7486d242d8a634583848'
  - '0xb44895320536bd35a0e81b4158c9d4b6598d407e'
  - '0xbedd5b63a7619744822e0d77b015f792a7a26027'
  - '0xd324dd7f49eee3bbe58dea6ebc49e4f43a0ee3b3'
  - '0xde8adb41ffbbfad6c748d4f8be587de4b500e9fe'
  - '0xec699bee3c011ba2ec026e4a377c6cd354d91bc6'
  says: the wallet has 32 signers; the executor is not among them
  for:
  - what
- id: sender-w
  call: '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  fn: signerWeight(address)(uint8)
  args:
  - '0xa00e5aee3fb82158ab4d6a1d2d8494813efae4af'
  is: '0'
  says: the executor 0xa00e...e4af has no signing weight
  for:
  - action
  - what
- id: sender-eoa
  code: '0xa00e5aee3fb82158ab4d6a1d2d8494813efae4af'
  is: empty
  says: the executor has no code
  for:
  - notes
- id: nnow
  call: '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  fn: nonce()(uint256)
  is: '39'
  says: the wallet has run 39 signed calls
  for:
  - notes
- id: n90
  call: '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  fn: nonce()(uint256)
  at: 25790999
  is: '36'
  says: it had run 36 at block 25,790,999, about 90 days before the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  is: '0'
  says: the wallet holds no ETH
  for:
  - notes
- id: rlusd-bal
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  is: '0'
  says: the wallet holds no RLUSD at the block
  for:
  - notes
- id: rlusd-sym
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: symbol()(string)
  is: RLUSD
  says: the token the wallet calls is RLUSD
  for:
  - evidence-1
  - evidence-2
  - what
- id: role
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9667e80708b6eeeb0053fa0cca44e028ff548e2a9f029edfeac87c118b08b7c8'
  - '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  is: true
  says: the wallet holds RLUSD's BURNER_ROLE
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: under EIP-8151 a successful recovery costs more than today; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: tx1
  tx: '0x24fe0299352df7ed51aca96aa95eb6a38fea4c1b7bab141fc5fa3352b30708d2'
  to: '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  ok: true
  says: the burn of block 26,318,985 is sent directly to this wallet's execute and succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: call1
  logs: '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 26318985
  to: 26318985
  has: 42966c6800000000000000000000000000000000000000000001a717e7a824c463c70000
  says: in that block the wallet called RLUSD to burn 1,998,001.99 RLUSD
  for:
  - evidence-1
  - what
- id: tx2
  tx: '0x1584c96d0b97bde8e950834d124261867cf3e88e4fd7f861542ea9add0efc628'
  to: '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  ok: true
  says: the burn of block 26,319,014 is sent directly to this wallet's execute and succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: call2
  logs: '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 26319014
  to: 26319014
  has: 42966c68000000000000000000000000000000000000000000006477be1d38f470870000
  says: in that block the wallet called RLUSD to burn 474,445.51 RLUSD
  for:
  - evidence-2
  - what
- id: sw1
  call: '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  fn: signerWeight(address)(uint8)
  args:
  - '0x2b3be65beb6f7572e0f9e94db5b9df16d1b1e651'
  is: '1'
  says: 0x2b3b...e651, recovered in a cited transaction, is a signer of weight 1
  for:
  - notes
- id: sc1
  code: '0x2b3be65beb6f7572e0f9e94db5b9df16d1b1e651'
  is: empty
  says: 0x2b3b...e651 has no code at the block
  for:
  - notes
- id: sw2
  call: '0xd65556e97fea8e392be86a79b1c885d3737202fc'
  fn: signerWeight(address)(uint8)
  args:
  - '0x3201f381b557b28a8b7c7e63d7be0597f2e36b6b'
  is: '1'
  says: 0x3201...6b6b, recovered in a cited transaction, is a signer of weight 1
  for:
  - notes
- id: sc2
  code: '0x3201f381b557b28a8b7c7e63d7be0597f2e36b6b'
  is: empty
  says: 0x3201...6b6b has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d65556e9-gas, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept:  Reader''s later correction (on the refuter of the sibling 0x97e9 gas row, who read 43 mints): the
    executor''s limits track each call''s own gas use, so it estimates each call; title, justification, second sentence
    and action narrowed to calls whose limit was estimated before activation and mined after it (as on rootchainproxy-86e4dc95),
    action now: re-estimate after activation, never send a pre-activation estimate, resend any that ran out of gas.
    Rating unchanged. Resubmitted ACCEPTED.'
related: []
---

## What happens

This Ripple wallet runs a call when two of its 32 signers sign it with ECDSA; an executor that is not a signer sends it and sets its gas limit. Under EIP-8151 each recovery costs more: RLUSD burns estimated before activation and mined after it run out of gas.

## Evidence

- A [real 1,998,001.99 RLUSD burn](https://etherscan.io/tx/0x24fe0299352df7ed51aca96aa95eb6a38fea4c1b7bab141fc5fa3352b30708d2) from this wallet, sent with a gas limit close to what it used, succeeds today.
- A [second burn, of 474,445.51 RLUSD](https://etherscan.io/tx/0x1584c96d0b97bde8e950834d124261867cf3e88e4fd7f861542ea9add0efc628), is sent the same way and succeeds today.
- [execute](https://etherscan.io/address/0xd65556e97fea8e392be86a79b1c885d3737202fc#code) recovers each signature with ecrecover given all gas; the gas limit the signers sign caps only the token call.

## Reviewer notes

### Mechanism

execute (MultiSign.sol 148-190) requires the executor named in the signed message as sender (154), recovers each signature with ECDSA.recover (173), which calls ecrecover with all remaining gas (ECDSA.sol 148), requires signers reaching the quorum of 2 (175, 179), then calls the destination with the signed gas limit, which caps only that call (187). Nonce 36 to 39 in the 90 days: three RLUSD burns, each sent by 0xa00e...e4af (no code, weight 0) with signatures of 0x2b3b...e651 and 0x3201...6b6b. 0x24fe...08d2 (block 26,318,985): limit 85,253, used 84,335; 0x6445...8942: 85,265, used 84,347; 0x1584...c628 (block 26,319,014): 84,831, used 79,535 (receipts). Access lists are empty and nothing touches a signer account before its recovery, so each recovery is cold: 3,100 more under EIP-8151 (study README), 6,200 for two, above the 918 and 5,296 spare. Gas used is after refunds and the inner call's 63/64 reserve only adds need. Not replayed: reasoning, not a measurement; the action gives no figure. The 918-spare burns match 0xfbca...0bb6's replayed failing transfer 0x4800...5e3a (85,263, used 84,345).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: ecrecover is the builtin given all remaining gas (ECDSA.sol 148); the signed gas limit caps only the inner call (line 187).
- Ruled out: a bundled step failing instead: the cited transactions call execute directly; the inner RLUSD call checks no signature.
- Ruled out: code at a signer: the cited signers have no code; the shortfall is the recovery's price alone, so an EIP-7702 delegation changes nothing.
- Ruled out: the signers' migration notice is the separate card multisign-d65556e9-rotate-signer-before-migrating, not folded here.
- Ruled out: whose money: the wallet holds no ETH or RLUSD at the block; nothing read shows whose RLUSD it moves.
- Ruled out: a replay of this wallet's own transactions: the dossier lists none, so the card cites none and stays a candidate.
- Ruled out: conflict with the sibling cards multisign-fbca8b5f and multisign-f8a1c5c0: none; the same executor sends their transfers, whose replays (918 and 914 gas spare) run out of gas under EIP-8151.
- Ruled out: a lasting stop: limits sit a near-constant margin above each call's own use (0x97e9: 43 mints, 932-1,000 above), so the executor estimates each call.

### Questions

- No replay of this wallet's own transactions exists. That 0x24fe...08d2 (gas limit 85,253, used 84,335) and 0x1584...c628 (limit 84,831, used 79,535) run out of gas under EIP-8151 as sent rests on their receipts and the price of two cold recoveries; that a higher limit makes them pass rests on the code forwarding all gas. A replay (today, eip8151, eip8151_more_gas) would settle both and measure how much more gas they need.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
