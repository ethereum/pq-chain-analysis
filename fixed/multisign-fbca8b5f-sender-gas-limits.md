---
id: multisign-fbca8b5f-sender-gas-limits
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
  address: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  name: MultiSign
  project: ripple
  code: verified
  code_url: https://etherscan.io/address/0xfbca8b5f5794456b59ad4177e5b212d0db600bb6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the executor 0xa00e...e4af re-estimate each call after activation and resend any that ran out of gas.
evidence_level: executed
checks:
- id: recover
  source: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  file: src/contracts/MultiSign.sol
  line: 174
  has: address recovered = ECDSA.recover(digest, sigV[i], sigR[i], sigS[i]);
  says: execute recovers each signature with ECDSA
  for:
  - evidence-3
  - justification
  - what
- id: issigner
  source: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  file: src/contracts/MultiSign.sol
  line: 176
  has: require(isSigner[recovered], "Address recovered from signature is not a signer.");
  says: each recovered address must be a stored signer, else the whole call reverts
  for:
  - what
- id: quorumcheck
  source: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  file: src/contracts/MultiSign.sol
  line: 180
  has: require(signatureWeights >= quorum, "Signature weights don't add up to the required quorum");
  says: the signers' weights must reach the stored quorum
  for:
  - what
- id: ecrecover
  source: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  file: lib/aave-address-book/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile
  for:
  - evidence-3
  - justification
- id: zerorevert
  source: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  file: lib/aave-address-book/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 149
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty recovery is an invalid signature, which recover turns into a revert
  for:
  - notes
- id: quorum
  call: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  fn: quorum()(uint256)
  is: '2'
  says: the quorum is a weight of 2
  for:
  - what
- id: signers
  call: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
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
  says: the wallet has 32 signers
  for:
  - what
- id: w1
  call: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  fn: signerWeight(address)(uint8)
  args:
  - '0x0202e69c6aa94d5b34123d3eae4aa5e104f569d2'
  is: '1'
  says: the first signer has weight 1
  for:
  - notes
- id: w32
  call: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  fn: signerWeight(address)(uint8)
  args:
  - '0xec699bee3c011ba2ec026e4a377c6cd354d91bc6'
  is: '1'
  says: the last signer has weight 1
  for:
  - notes
- id: nonce
  call: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  fn: nonce()(uint256)
  is: '912'
  says: the wallet has run 912 signed calls
  for:
  - notes
- id: nonce90
  call: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  fn: nonce()(uint256)
  at: 25790999
  is: '602'
  says: it had run 602 about 90 days before the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  is: '0'
  says: the wallet holds no ETH
  for:
  - notes
- id: rlusd
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  is: '0'
  says: the wallet holds no RLUSD at the block
  for:
  - notes
- id: no-1271
  bytecode: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  has: 1626ba7e
  absent: true
  says: the wallet has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  has: 20c13b0b
  absent: true
  says: the wallet has no legacy ERC-1271 selector
  for:
  - notes
- id: contact
  source: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  file: src/contracts/MultiSign.sol
  line: 12
  has: '@custom:security-contact bugs@ripple.com'
  says: the verified source names Ripple as its security contact
  for:
  - notes
- id: tx1
  tx: '0x480086207b2dc6d46a861d020699d55ec77bccde10b512d9871b69c630935e3a'
  to: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  ok: true
  says: the RLUSD transfer of block 26,406,541 is sent directly to this wallet and succeeded
  for:
  - action
  - evidence-1
  - what
- id: tx2
  tx: '0xc9f97a09e9a872bb9a24693de7bff8002e8959375efbd1927cb8f439ee53a6a8'
  to: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  ok: true
  says: the RLUSD transfer of block 26,407,735 is sent directly to this wallet and succeeded
  for:
  - action
  - evidence-2
  - what
- id: r1-today
  replay: '0x480086207b2dc6d46a861d020699d55ec77bccde10b512d9871b69c630935e3a'
  run: today
  ok: true
  says: it passes as sent today on the fork engine
  for:
  - evidence-1
  - justification
  - what
- id: r1-8151
  replay: '0x480086207b2dc6d46a861d020699d55ec77bccde10b512d9871b69c630935e3a'
  run: eip8151
  ok: false
  says: it runs out of gas under EIP-8151 alone as sent
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r2-today
  replay: '0xc9f97a09e9a872bb9a24693de7bff8002e8959375efbd1927cb8f439ee53a6a8'
  run: today
  ok: true
  says: the second transfer passes as sent today
  for:
  - evidence-2
  - justification
  - what
- id: r2-8151
  replay: '0xc9f97a09e9a872bb9a24693de7bff8002e8959375efbd1927cb8f439ee53a6a8'
  run: eip8151
  ok: false
  says: it runs out of gas under EIP-8151 alone as sent
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r2-deleg
  replay: '0xc9f97a09e9a872bb9a24693de7bff8002e8959375efbd1927cb8f439ee53a6a8'
  run: eip8151_signer_delegated
  ok: false
  says: 'it fails the same way with a delegation at the signer: the price, not code at the signer'
  for:
  - evidence-2
  - what
- id: sender-eoa
  code: '0xa00e5aee3fb82158ab4d6a1d2d8494813efae4af'
  is: empty
  says: the sender of both transactions has no code
  for:
  - notes
- id: sender-weight
  call: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  fn: signerWeight(address)(uint8)
  args:
  - '0xa00e5aee3fb82158ab4d6a1d2d8494813efae4af'
  is: '0'
  says: the sender carries no signer weight
  for:
  - action
  - what
- id: destcall
  source: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  file: src/contracts/MultiSign.sol
  line: 188
  has: '(success,) = destination.call{gas: gasLimit}(data);'
  says: the signed gas limit caps only the call to the destination
  for:
  - evidence-3
  - justification
- id: executor
  source: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  file: src/contracts/MultiSign.sol
  line: 155
  has: require(executor == msg.sender, "Executor has to be the sender");
  says: the sender is the executor named in the signed message
  for:
  - action
  - what
- id: s-r1
  code: '0x3201f381b557b28a8b7c7e63d7be0597f2e36b6b'
  is: empty
  says: the first replay's signer has no code
  for:
  - notes
- id: s-r2
  code: '0x16ad0ca127e6f1695a90e1ba607854de479ea9a0'
  is: empty
  says: the second replay's signer has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fbca8b5f, the row's refuter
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

This wallet runs a call when two of its 32 signers sign it with ECDSA; a sender that is not a signer submits it and sets its gas limit. Under EIP-8151 each recovery costs more: RLUSD transfers estimated before activation and mined after it run out of gas (replays show it).

## Evidence

- A [real RLUSD transfer](https://etherscan.io/tx/0x480086207b2dc6d46a861d020699d55ec77bccde10b512d9871b69c630935e3a) from this wallet succeeds today and runs out of gas under EIP-8151 as sent.
- A [second RLUSD transfer](https://etherscan.io/tx/0xc9f97a09e9a872bb9a24693de7bff8002e8959375efbd1927cb8f439ee53a6a8) succeeds today and runs out of gas under EIP-8151 as sent.
- [execute](https://etherscan.io/address/0xfbca8b5f5794456b59ad4177e5b212d0db600bb6#code) recovers each signature with ecrecover and fixes no gas amount for it.

## Reviewer notes

### Mechanism

execute (MultiSign.sol 149-191) requires the sender to be the executor named in the signed message (155), recovers each signature with OpenZeppelin ECDSA.recover (174), which calls the ecrecover precompile with all remaining gas (ECDSA.sol 148), requires stored signers whose weights reach the quorum of 2 (176, 180), then calls the destination with the signed gas limit, which caps only that inner call (188). Both transactions are sent by 0xa00e...e4af, an account without code and without signer weight, straight to execute with two signatures, and transfer RLUSD from this wallet (1,000,000 and 17,000,000 RLUSD). 0x4800...5e3a (block 26,406,541) has a gas limit of 85,263 and used 84,345 today on the fork engine; under EIP-8151 it runs out of gas at its limit. 0xc9f9...a6a8 (block 26,407,735) has a limit of 84,853 and used 79,557 today; under EIP-8151 it runs out of gas at its limit, and the same with a delegation at the signer. No gas amount is fixed in the code on the way to the recovery.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: ecrecover is the Solidity builtin reached with all remaining gas; the signed gas limit applies only to the inner call (line 188).
- Ruled out: code at a signer: both replays' signers have no code at the block, and the delegated-signer run fails like the plain EIP-8151 run.
- Ruled out: a bundled step failing instead: both transactions call this wallet's execute directly, and the inner step is a plain RLUSD transfer that checks no signature.
- Ruled out: the signers' own migration notice on this wallet is a separate rotate-signer-before-migrating row, not folded here.
- Ruled out: whose money: the wallet holds no ETH and no RLUSD at the block; nothing read shows whose the RLUSD it moves is, so whose is left empty.
- Ruled out: a lasting stop: limits sit a near-constant margin above each call's own use (0x97e9: 43 mints, 932-1,000 above), so the executor estimates each call.

### Questions

- No replay of these transactions with more gas (eip8151_more_gas) exists; that a higher gas limit makes them pass rests on the code forwarding all gas, and how much more gas they need is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
