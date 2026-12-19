---
id: multisign-fbca8b5f-rotate-signer-before-migrating
format: 2
title: Ripple MultiSign signers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A signer's key stops counting once its account takes real code; any two other signers can replace
  that signer first.
category: migration-notice
pattern: PQ-17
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
action: Replace a signer with setSigners, in an execute call that two signers sign, before that signer's account
  moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  file: src/contracts/MultiSign.sol
  line: 174
  has: address recovered = ECDSA.recover(digest, sigV[i], sigR[i], sigS[i]);
  says: execute recovers each signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: issigner
  source: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  file: src/contracts/MultiSign.sol
  line: 176
  has: require(isSigner[recovered], "Address recovered from signature is not a signer.");
  says: each recovered address must be a stored signer, else the whole call reverts
  for:
  - evidence-1
  - justification
  - what
- id: quorumcheck
  source: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  file: src/contracts/MultiSign.sol
  line: 180
  has: require(signatureWeights >= quorum, "Signature weights don't add up to the required quorum");
  says: the signers' weights must reach the stored quorum
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  file: lib/aave-address-book/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile
  for:
  - what
- id: zerorevert
  source: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  file: lib/aave-address-book/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 149
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty recovery is an invalid signature, which recover turns into a revert
  for:
  - what
- id: quorum
  call: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  fn: quorum()(uint256)
  is: '2'
  says: the quorum is a weight of 2
  for:
  - action
  - evidence-1
  - justification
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
  - justification
  - what
- id: w1
  call: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  fn: signerWeight(address)(uint8)
  args:
  - '0x0202e69c6aa94d5b34123d3eae4aa5e104f569d2'
  is: '1'
  says: the first signer has weight 1
  for:
  - what
- id: w32
  call: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  fn: signerWeight(address)(uint8)
  args:
  - '0xec699bee3c011ba2ec026e4a377c6cd354d91bc6'
  is: '1'
  says: the last signer has weight 1
  for:
  - what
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
  - what
- id: no-1271-legacy
  bytecode: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  has: 20c13b0b
  absent: true
  says: the wallet has no legacy ERC-1271 selector
  for:
  - what
- id: contact
  source: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  file: src/contracts/MultiSign.sol
  line: 12
  has: '@custom:security-contact bugs@ripple.com'
  says: the verified source names Ripple as its security contact
  for:
  - notes
- id: setsig
  source: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  file: src/contracts/MultiSign.sol
  lines:
  - 138
  - 141
  has: setSigners_(_signers, _weights, _quorum);
  says: setSigners installs a new signer list, weights and quorum
  for:
  - action
  - evidence-2
  - justification
- id: selfonly
  source: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  file: src/contracts/MultiSign.sol
  line: 139
  has: require(msg.sender == address(this), "Only this contract can set signers after signature verification");
  says: setSigners takes calls from the wallet itself only
  for:
  - action
  - evidence-2
  - justification
- id: destcall
  source: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  file: src/contracts/MultiSign.sol
  line: 188
  has: '(success,) = destination.call{gas: gasLimit}(data);'
  says: execute calls the signed destination, which can be the wallet itself
  for:
  - action
  - evidence-2
  - justification
- id: executor
  source: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  file: src/contracts/MultiSign.sol
  line: 155
  has: require(executor == msg.sender, "Executor has to be the sender");
  says: the sender is only the executor named in the signed message; it adds no weight
  for:
  - notes
- id: direct-set
  call: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  fn: setSigners(address[],uint8[],uint256)()
  args:
  - - '0x0202e69c6aa94d5b34123d3eae4aa5e104f569d2'
  - - 1
  - 1
  from: '0x0202e69c6aa94d5b34123d3eae4aa5e104f569d2'
  reverts_with: Only this contract can set signers after signature verification
  says: a signer calling setSigners directly is refused
  for:
  - action
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: s1
  code: '0x0202e69c6aa94d5b34123d3eae4aa5e104f569d2'
  is: empty
  says: signer 0x0202...69d2 has no code at the block
  for:
  - what
- id: s2
  code: '0x05302281b1d4cfa8716dbb55bb3a4f3d1c101515'
  is: empty
  says: signer 0x0530...1515 has no code at the block
  for:
  - what
- id: s3
  code: '0x053dacfbbc80ef8a0d09f2f9931d03554f246257'
  is: empty
  says: signer 0x053d...6257 has no code at the block
  for:
  - what
- id: s4
  code: '0x131810c8c6dcd264c999b878555889fb2b13e4cb'
  is: empty
  says: signer 0x1318...e4cb has no code at the block
  for:
  - what
- id: s5
  code: '0x15b9812edb53d416a53743219b59dfe35593e79e'
  is: empty
  says: signer 0x15b9...e79e has no code at the block
  for:
  - what
- id: s6
  code: '0x16ad0ca127e6f1695a90e1ba607854de479ea9a0'
  is: empty
  says: signer 0x16ad...a9a0 has no code at the block
  for:
  - what
- id: s7
  code: '0x195ce8a62d7663f242fad91b1d9f9d62c6d380c2'
  is: empty
  says: signer 0x195c...80c2 has no code at the block
  for:
  - what
- id: s8
  code: '0x243623fa9e049c1ee0a3be683d93550aa907a226'
  is: empty
  says: signer 0x2436...a226 has no code at the block
  for:
  - what
- id: s9
  code: '0x2b3be65beb6f7572e0f9e94db5b9df16d1b1e651'
  is: empty
  says: signer 0x2b3b...e651 has no code at the block
  for:
  - what
- id: s10
  code: '0x2cca7cb3141b08883dbc7a8fbe5cc65a9db7d8a7'
  is: empty
  says: signer 0x2cca...d8a7 has no code at the block
  for:
  - what
- id: s11
  code: '0x2eb17005fa381d0eac55e43acadf276a7f93e187'
  is: empty
  says: signer 0x2eb1...e187 has no code at the block
  for:
  - what
- id: s12
  code: '0x3201f381b557b28a8b7c7e63d7be0597f2e36b6b'
  is: empty
  says: signer 0x3201...6b6b has no code at the block
  for:
  - what
- id: s13
  code: '0x3d3c74bba09554e6c9960d541e3e2815f892d6b2'
  is: empty
  says: signer 0x3d3c...d6b2 has no code at the block
  for:
  - what
- id: s14
  code: '0x422a428af79dafc0203869604ef247b23cef2f84'
  is: empty
  says: signer 0x422a...2f84 has no code at the block
  for:
  - what
- id: s15
  code: '0x429ac8b23e2d81387effb38de58ad0e1356d19c1'
  is: empty
  says: signer 0x429a...19c1 has no code at the block
  for:
  - what
- id: s16
  code: '0x4668bd74a171879c86cce0bda355195ab2d202e2'
  is: empty
  says: signer 0x4668...02e2 has no code at the block
  for:
  - what
- id: s17
  code: '0x728e96ad32132471735ab7819ed099cd1f41036b'
  is: empty
  says: signer 0x728e...036b has no code at the block
  for:
  - what
- id: s18
  code: '0x7458967dbbd70d5fa643f088340bd4326974e955'
  is: empty
  says: signer 0x7458...e955 has no code at the block
  for:
  - what
- id: s19
  code: '0x76634e26dde2d01962c3857aad89650e58fb2bcf'
  is: empty
  says: signer 0x7663...2bcf has no code at the block
  for:
  - what
- id: s20
  code: '0x7701cd6e62e9c25b9b4fd41612298f1fac25348f'
  is: empty
  says: signer 0x7701...348f has no code at the block
  for:
  - what
- id: s21
  code: '0x893ae7f682c62df584ef1a22b508d866d871e8c4'
  is: empty
  says: signer 0x893a...e8c4 has no code at the block
  for:
  - what
- id: s22
  code: '0x9c036a73ad9e788a49504d590c40cf3692cba661'
  is: empty
  says: signer 0x9c03...a661 has no code at the block
  for:
  - what
- id: s23
  code: '0x9d4a75310f713a580541c0c94e0e1792493a076a'
  is: empty
  says: signer 0x9d4a...076a has no code at the block
  for:
  - what
- id: s24
  code: '0xa7471bd513fd220ed959a05e80369534261e7fea'
  is: empty
  says: signer 0xa747...7fea has no code at the block
  for:
  - what
- id: s25
  code: '0xa7a60679b2b345a93e142cd825b04afa186e6559'
  is: empty
  says: signer 0xa7a6...6559 has no code at the block
  for:
  - what
- id: s26
  code: '0xac7d50a18b0b5a542b30c6136387eb70e3faba64'
  is: empty
  says: signer 0xac7d...ba64 has no code at the block
  for:
  - what
- id: s27
  code: '0xb08648a45bfe2d7c888a7486d242d8a634583848'
  is: empty
  says: signer 0xb086...3848 has no code at the block
  for:
  - what
- id: s28
  code: '0xb44895320536bd35a0e81b4158c9d4b6598d407e'
  is: empty
  says: signer 0xb448...407e has no code at the block
  for:
  - what
- id: s29
  code: '0xbedd5b63a7619744822e0d77b015f792a7a26027'
  is: empty
  says: signer 0xbedd...6027 has no code at the block
  for:
  - what
- id: s30
  code: '0xd324dd7f49eee3bbe58dea6ebc49e4f43a0ee3b3'
  is: empty
  says: signer 0xd324...e3b3 has no code at the block
  for:
  - what
- id: s31
  code: '0xde8adb41ffbbfad6c748d4f8be587de4b500e9fe'
  is: empty
  says: signer 0xde8a...e9fe has no code at the block
  for:
  - what
- id: s32
  code: '0xec699bee3c011ba2ec026e4a377c6cd354d91bc6'
  is: empty
  says: signer 0xec69...1bc6 has no code at the block
  for:
  - what
- id: rlusd-name
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: name()(string)
  is: RLUSD
  says: the destination token is RLUSD
  for:
  - what
- id: paid-rlusd
  logs: '0xfbca8b5f5794456b59ad4177e5b212d0db600bb6'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 26435000
  to: 26436999
  min: 1
  has: 0000000000000000000000008292bb45bf1ee4d140127049757c2e0ff06317ed
  says: the wallet's signed calls go to RLUSD (transfer a9059cbb) days before the block
  for:
  - what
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
  verdict: refuted
  note: 'disagree: justification: ''Breaks only if a signer''s account takes real code'' is false: the executor''s
    real execute txs leave 5,296-5,465 gas headroom while EIP-8151 adds 6,200 (2 cold recoveries), so they fail
    as sent; a PQ-18 sender-gas-limits card (LOW, executor re-estimates) is missing, and this notice should not
    claim nothing else breaks; what-1/whose: the card never says what the wallet moves: its signed calls transfer
    Ripple''s RLUSD (10,000,000 RLUSD in one call at block 26,436,445); ''runs a call'' a (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (copy in use of the Ripple MultiSign at 0xb60f...aca2a; nonce 602 -> 912
    in 90 days). 32 weight-1 EOA signers, quorum 2; ECDSA only (OZ recover throws on a zero result), no signature-free
    path; setSigners only through the wallet''s own execute. INFORMATIONAL PQ-17 rotate notice, impact liveness;
    project ripple. Refuter''s objections resolved by the reader: (1) the executor''s tight gas limits are this
    address''s separate sender-gas-limits card (PQ-18, kept LOW in this batch), so the justification no longer says
    ''breaks only if'' but scopes to the signer key, and ruled_out names the other card; (2) What happens now says
    the wallet moves RLUSD, with the refuter''s DestinationCalled and RLUSD-name checks. The header activity count
    is the study''s, left as is. Resubmitted ACCEPTED.'
related: []
---

## What happens

This wallet moves RLUSD when signers worth a weight of 2 sign with ECDSA; its 32 signers each weigh 1 and none has code. A signer whose account takes real code stops counting and its signature makes the call revert; an EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0xfbca8b5f5794456b59ad4177e5b212d0db600bb6#code) recovers each signature with ECDSA, requires a stored signer and a total weight of at least the quorum of 2.
- [setSigners](https://etherscan.io/address/0xfbca8b5f5794456b59ad4177e5b212d0db600bb6#code) replaces the signers only through the wallet's own execute call; a signer calling it directly is refused.

## Reviewer notes

### Mechanism

execute (MultiSign.sol 149-191) requires the sender to be the executor named in the signed message (line 155), builds an EIP-712 digest over destination, data hash, nonce, executor and gas limit, and recovers each signature with OpenZeppelin ECDSA.recover (line 174), which calls the ecrecover precompile and reverts when it returns the zero address (ECDSA.sol 148-150, 173). Each recovered address must be a stored signer, in ascending order (175-176), and the summed weights must reach the quorum (180). The call then goes to the destination with the signed gas limit (188). At the block the wallet has 32 signers, each of weight 1, all with empty code, and a quorum of 2; its nonce went from 602 to 912 in the 90 days before the block. Under EIP-8151 a signer whose account has real code recovers to nothing and its signature reverts the whole call, so the executor must leave it out; any two of the other 31 still reach the quorum. setSigners (138-142) accepts only calls from the wallet itself (139), that is an execute call to this address signed by a quorum; it replaces the whole list, weights and quorum. There is no on-chain approval, no ERC-1271 path and no owner or admin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct approval for signers (which would make this a lost signed shortcut): execute counts only recovered signatures; the sender is only the named executor and adds no weight (line 155), and there is no approve function.
- Ruled out: an ERC-1271 path for signers with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code.
- Ruled out: signers already affected: all 32 signers have empty code at the block, no EIP-7702 delegation.
- Ruled out: a change that breaks this wallet with nobody migrating: two real RLUSD transfers it ran fail under EIP-8151 alone at their sender's gas limit; that is the separate sender-gas-limits row on this address, not this notice.
- Ruled out: the signers' quantum exposure (forgeable ECDSA keys) is a separate wallet-owner-keys issue, not judged here.
- Ruled out: whose money: the wallet holds no ETH and no RLUSD at the block; nothing read shows whose the RLUSD it moves is, so whose is left empty.
- Ruled out: the copy 0xb60fa2ad48959c016fb7545d045aeb60086aca2a with the same code is not judged here.
- Ruled out: breaks-by-itself: its executor's transactions carry tight gas limits and fail under EIP-8151 with nobody migrating; that is this address's separate sender-gas-limits card (PQ-18, LOW), not this notice (reader, on the refuter's objection).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
