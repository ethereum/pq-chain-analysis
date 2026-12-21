---
id: multisign-f8a1c5c0-sender-gas-limits
format: 2
title: Ripple MultiSign RLUSD transfers estimated before EIP-8151 run out of gas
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
  address: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  name: MultiSign
  project: ripple
  code: verified
  code_url: https://etherscan.io/address/0xf8a1c5c010c4028123fcbe75391f588b74e69b83#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 4999719
  basis: held
activity: {}
impact: liveness
action: Have the executor 0xa00e...e4af re-estimate each call after activation and resend any that ran out of gas.
evidence_level: executed
checks:
- id: tx
  tx: '0x073b80f6720658633ac2e83fea5bcdd5b7d4c40a3216bfba1fe6e71ccf82640e'
  to: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  ok: true
  says: the transaction of block 26,387,894 is sent directly to this wallet and succeeded
  for:
  - action
  - evidence-1
  - what
- id: r-today
  replay: '0x073b80f6720658633ac2e83fea5bcdd5b7d4c40a3216bfba1fe6e71ccf82640e'
  run: today
  ok: true
  says: it passes as sent today on the fork engine
  for:
  - evidence-1
  - justification
  - what
- id: r-8151
  replay: '0x073b80f6720658633ac2e83fea5bcdd5b7d4c40a3216bfba1fe6e71ccf82640e'
  run: eip8151
  ok: false
  says: it fails under EIP-8151 alone as sent
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-deleg
  replay: '0x073b80f6720658633ac2e83fea5bcdd5b7d4c40a3216bfba1fe6e71ccf82640e'
  run: eip8151_signer_delegated
  ok: false
  says: 'it fails the same way with a delegation at the signer: the price, not code at the signer'
  for:
  - what
- id: transfer
  logs: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000f8a1c5c010c4028123fcbe75391f588b74e69b83'
  from: 26387894
  to: 26387894
  count: 1
  has: 0422ca8b0a00a425000000
  says: in that block the wallet sent one RLUSD transfer, of 5,000,000 RLUSD
  for:
  - evidence-1
  - what
- id: rlusd-sym
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: symbol()(string)
  is: RLUSD
  says: the token is RLUSD
  for:
  - evidence-1
  - what
- id: exec-sender
  source: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  file: MultiSign.sol
  line: 154
  has: require(executor == msg.sender, "Executor has to be the sender");
  says: execute must be sent by the executor named in the signed message
  for:
  - action
  - what
- id: signed-fields
  source: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  file: MultiSign.sol
  lines:
  - 159
  - 166
  has: MULTISIGN_TYPEHASH, destination, keccak256(data), nonce, executor, gasLimit
  says: the signers sign the destination, data, nonce, executor and a gas limit, not the transaction's own gas limit
  for:
  - action
  - evidence-2
  - what
- id: ecdsa
  source: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  file: MultiSign.sol
  line: 173
  has: address recovered = ECDSA.recover(digest, sigV[i], sigR[i], sigS[i]);
  says: execute recovers each signature in a loop
  for:
  - evidence-2
  - what
- id: weigh
  source: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  file: MultiSign.sol
  lines:
  - 177
  - 179
  has: require(signatureWeights >= quorum,
  says: the signers' weights must add up to the quorum
  for:
  - what
- id: oz-ecrecover
  source: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  file: ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover builtin, which gives the precompile all remaining gas
  for:
  - evidence-2
  - justification
- id: dest-call
  source: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  file: MultiSign.sol
  line: 187
  has: '(success,) = destination.call{gas: gasLimit}(data);'
  says: the signed gas limit caps only the call to the destination, after the recoveries
  for:
  - evidence-2
  - justification
- id: quorum
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: quorum()(uint256)
  is: '2'
  says: the quorum is a weight of 2
  for:
  - what
- id: signers
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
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
  says: the wallet's 32 signers; the transaction's sender is not among them
  for:
  - notes
- id: sender-w
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0xa00e5aee3fb82158ab4d6a1d2d8494813efae4af'
  is: '0'
  says: the sender 0xa00e...e4af has no signing weight
  for:
  - action
- id: sender-eoa
  code: '0xa00e5aee3fb82158ab4d6a1d2d8494813efae4af'
  is: empty
  says: the sender has no code
  for:
  - notes
- id: replay-signer
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x7458967dbbd70d5fa643f088340bd4326974e955'
  is: '1'
  says: the replay's signer 0x7458...e955 is a signer of weight 1
  for:
  - notes
- id: replay-signer-eoa
  code: '0x7458967dbbd70d5fa643f088340bd4326974e955'
  is: empty
  says: that signer has no code at the block
  for:
  - notes
- id: no-1271
  selector: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the wallet has no ERC-1271 function
  for:
  - notes
- id: contact
  source: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  file: MultiSign.sol
  line: 11
  has: '@custom:security-contact bugs@ripple.com'
  says: the verified source names Ripple as its security contact
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f8a1c5c0, the row's refuter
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

This Ripple wallet runs a call when signers of total weight 2 sign it with ECDSA; an executor named in the signed message sends it and sets its gas limit. Under EIP-8151 each recovery costs more: RLUSD transfers estimated before activation and mined after it run out of gas (replays show it).

## Evidence

- A [real 5,000,000 RLUSD transfer](https://etherscan.io/tx/0x073b80f6720658633ac2e83fea5bcdd5b7d4c40a3216bfba1fe6e71ccf82640e) from this wallet succeeds today and fails under EIP-8151 as sent.
- [execute](https://etherscan.io/address/0xf8a1c5c010c4028123fcbe75391f588b74e69b83#code) recovers each signature with ecrecover given all gas; the gas limit the signers sign caps only the token call.

## Reviewer notes

### Mechanism

execute (MultiSign.sol 148-190) requires msg.sender to be the executor named in the signed EIP-712 message (154, 159-166), recovers each (v, r, s) with OpenZeppelin ECDSA.recover, which calls Solidity's ecrecover builtin with all remaining gas (ECDSA.sol 148), checks the signers and their weights against the quorum of 2 (173-179), then calls the destination with the signed gasLimit (187). Transaction 0x073b...640e (block 26,387,894) is sent by 0xa00e...e4af, which has no signing weight, straight to this wallet's execute with two signatures, destination RLUSD, signed gasLimit 46,930 and a transfer of 5,000,000 RLUSD to 0xd48e...dd68; its transaction gas limit is 84,356 and it used 83,442. On the fork engine it passes today and runs out of gas under EIP-8151 after 84,356, the same with a delegation at the signer 0x7458...e955. The inner token call checks no signature, so the extra cost is this wallet's two recoveries. No gas amount is fixed for the recovery; the signed gasLimit bounds only the token call. The sender sets the transaction's gas limit, which the signatures do not cover.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: ecrecover is the Solidity builtin given all remaining gas (ECDSA.sol line 148), and the signed gasLimit (line 187) bounds only the destination call, which recovers nothing.
- Ruled out: a bundled step failing instead: the transaction calls this wallet's execute directly, and its only inner step is an RLUSD transfer that checks no signature.
- Ruled out: code at a signer: the replay's signer 0x7458...e955 has no code at the block; the delegated-signer run fails like the plain EIP-8151 run. The run with real code at the signer reverts by construction and is not cited.
- Ruled out: the signers' migration notice on this wallet (ECDSA signers with no ERC-1271 path, replaceable by setSigners) is a separate card, not folded here.
- Ruled out: whose money: nothing read shows whether the RLUSD this wallet moves is Ripple's or its customers'; whose is left empty.
- Ruled out: a lasting stop: limits sit a near-constant margin above each call's own use (0x97e9: 43 mints, 932-1,000 above), so the executor estimates each call.

### Questions

- No replay of 0x073b80f6...640e with more gas (eip8151_more_gas) exists; that a higher gas limit makes it pass rests on the code forwarding all gas to the recovery, and how much more gas it needs is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
