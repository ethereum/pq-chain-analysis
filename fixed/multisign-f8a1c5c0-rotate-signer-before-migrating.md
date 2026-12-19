---
id: multisign-f8a1c5c0-rotate-signer-before-migrating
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
action: Replace a signer with setSigners, in an execute call two signers sign, before that signer's account moves
  to real code.
evidence_level: source
checks:
- id: exec-sender
  source: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  file: MultiSign.sol
  line: 154
  has: require(executor == msg.sender, "Executor has to be the sender");
  says: execute is sent by the executor named in the signed message
  for:
  - notes
- id: ecdsa
  source: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  file: MultiSign.sol
  line: 173
  has: address recovered = ECDSA.recover(digest, sigV[i], sigR[i], sigS[i]);
  says: execute recovers each signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: is-signer
  source: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  file: MultiSign.sol
  line: 175
  has: require(isSigner[recovered], "Address recovered from signature is not a signer.");
  says: each recovered address must be a stored signer
  for:
  - evidence-1
  - justification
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
  - action
  - evidence-1
  - what
- id: dest-call
  source: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  file: MultiSign.sol
  line: 187
  has: '(success,) = destination.call{gas: gasLimit}(data);'
  says: after the check, execute calls the signed destination with the signed data, which can be the wallet itself
  for:
  - action
  - evidence-2
  - justification
- id: oz-ecrecover
  source: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  file: ECDSA.sol
  lines:
  - 148
  - 150
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0));
  says: OpenZeppelin's recover uses the ecrecover precompile and treats an empty answer as an invalid signature
  for:
  - what
- id: oz-revert
  source: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  file: ECDSA.sol
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: an invalid signature reverts the whole call
  for:
  - what
- id: setsig
  source: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  file: MultiSign.sol
  lines:
  - 137
  - 139
  has: require(msg.sender == address(this), "Only this contract can set signers after signature verification");
  says: setSigners accepts only a call from the wallet itself
  for:
  - action
  - evidence-2
  - justification
- id: direct-setsig
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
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
- id: direct-exec
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: execute(uint8[],bytes32[],bytes32[],address,address,uint256,bytes)()
  args:
  - []
  - []
  - []
  - '0x0202e69c6aa94d5b34123d3eae4aa5e104f569d2'
  - '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  - 100000
  - 0x
  from: '0x0202e69c6aa94d5b34123d3eae4aa5e104f569d2'
  reverts_with: Signature weights don't add up to the required quorum
  says: a signer sending execute itself without signatures is refused
  for:
  - evidence-1
- id: no-1271
  selector: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the wallet has no ERC-1271 function
  for:
  - evidence-1
- id: no-approvehash
  selector: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: approveHash(bytes32)
  absent: true
  says: the wallet has no on-chain approval function
  for:
  - evidence-1
- id: quorum
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: quorum()(uint256)
  is: '2'
  says: the quorum is a weight of 2
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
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
  says: the wallet has 32 signers
  for:
  - what
- id: w1
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x0202e69c6aa94d5b34123d3eae4aa5e104f569d2'
  is: '1'
  says: signer 0x0202...69d2 has weight 1
  for:
  - what
- id: w2
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x05302281b1d4cfa8716dbb55bb3a4f3d1c101515'
  is: '1'
  says: signer 0x0530...1515 has weight 1
  for:
  - what
- id: w3
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x053dacfbbc80ef8a0d09f2f9931d03554f246257'
  is: '1'
  says: signer 0x053d...6257 has weight 1
  for:
  - what
- id: w4
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x131810c8c6dcd264c999b878555889fb2b13e4cb'
  is: '1'
  says: signer 0x1318...e4cb has weight 1
  for:
  - what
- id: w5
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x15b9812edb53d416a53743219b59dfe35593e79e'
  is: '1'
  says: signer 0x15b9...e79e has weight 1
  for:
  - what
- id: w6
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x16ad0ca127e6f1695a90e1ba607854de479ea9a0'
  is: '1'
  says: signer 0x16ad...a9a0 has weight 1
  for:
  - what
- id: w7
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x195ce8a62d7663f242fad91b1d9f9d62c6d380c2'
  is: '1'
  says: signer 0x195c...80c2 has weight 1
  for:
  - what
- id: w8
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x243623fa9e049c1ee0a3be683d93550aa907a226'
  is: '1'
  says: signer 0x2436...a226 has weight 1
  for:
  - what
- id: w9
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x2b3be65beb6f7572e0f9e94db5b9df16d1b1e651'
  is: '1'
  says: signer 0x2b3b...e651 has weight 1
  for:
  - what
- id: w10
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x2cca7cb3141b08883dbc7a8fbe5cc65a9db7d8a7'
  is: '1'
  says: signer 0x2cca...d8a7 has weight 1
  for:
  - what
- id: w11
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x2eb17005fa381d0eac55e43acadf276a7f93e187'
  is: '1'
  says: signer 0x2eb1...e187 has weight 1
  for:
  - what
- id: w12
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x3201f381b557b28a8b7c7e63d7be0597f2e36b6b'
  is: '1'
  says: signer 0x3201...6b6b has weight 1
  for:
  - what
- id: w13
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x3d3c74bba09554e6c9960d541e3e2815f892d6b2'
  is: '1'
  says: signer 0x3d3c...d6b2 has weight 1
  for:
  - what
- id: w14
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x422a428af79dafc0203869604ef247b23cef2f84'
  is: '1'
  says: signer 0x422a...2f84 has weight 1
  for:
  - what
- id: w15
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x429ac8b23e2d81387effb38de58ad0e1356d19c1'
  is: '1'
  says: signer 0x429a...19c1 has weight 1
  for:
  - what
- id: w16
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x4668bd74a171879c86cce0bda355195ab2d202e2'
  is: '1'
  says: signer 0x4668...02e2 has weight 1
  for:
  - what
- id: w17
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x728e96ad32132471735ab7819ed099cd1f41036b'
  is: '1'
  says: signer 0x728e...036b has weight 1
  for:
  - what
- id: w18
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x7458967dbbd70d5fa643f088340bd4326974e955'
  is: '1'
  says: signer 0x7458...e955 has weight 1
  for:
  - what
- id: w19
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x76634e26dde2d01962c3857aad89650e58fb2bcf'
  is: '1'
  says: signer 0x7663...2bcf has weight 1
  for:
  - what
- id: w20
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x7701cd6e62e9c25b9b4fd41612298f1fac25348f'
  is: '1'
  says: signer 0x7701...348f has weight 1
  for:
  - what
- id: w21
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x893ae7f682c62df584ef1a22b508d866d871e8c4'
  is: '1'
  says: signer 0x893a...e8c4 has weight 1
  for:
  - what
- id: w22
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x9c036a73ad9e788a49504d590c40cf3692cba661'
  is: '1'
  says: signer 0x9c03...a661 has weight 1
  for:
  - what
- id: w23
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0x9d4a75310f713a580541c0c94e0e1792493a076a'
  is: '1'
  says: signer 0x9d4a...076a has weight 1
  for:
  - what
- id: w24
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0xa7471bd513fd220ed959a05e80369534261e7fea'
  is: '1'
  says: signer 0xa747...7fea has weight 1
  for:
  - what
- id: w25
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0xa7a60679b2b345a93e142cd825b04afa186e6559'
  is: '1'
  says: signer 0xa7a6...6559 has weight 1
  for:
  - what
- id: w26
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0xac7d50a18b0b5a542b30c6136387eb70e3faba64'
  is: '1'
  says: signer 0xac7d...ba64 has weight 1
  for:
  - what
- id: w27
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0xb08648a45bfe2d7c888a7486d242d8a634583848'
  is: '1'
  says: signer 0xb086...3848 has weight 1
  for:
  - what
- id: w28
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0xb44895320536bd35a0e81b4158c9d4b6598d407e'
  is: '1'
  says: signer 0xb448...407e has weight 1
  for:
  - what
- id: w29
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0xbedd5b63a7619744822e0d77b015f792a7a26027'
  is: '1'
  says: signer 0xbedd...6027 has weight 1
  for:
  - what
- id: w30
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0xd324dd7f49eee3bbe58dea6ebc49e4f43a0ee3b3'
  is: '1'
  says: signer 0xd324...e3b3 has weight 1
  for:
  - what
- id: w31
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0xde8adb41ffbbfad6c748d4f8be587de4b500e9fe'
  is: '1'
  says: signer 0xde8a...e9fe has weight 1
  for:
  - what
- id: w32
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: signerWeight(address)(uint8)
  args:
  - '0xec699bee3c011ba2ec026e4a377c6cd354d91bc6'
  is: '1'
  says: signer 0xec69...1bc6 has weight 1
  for:
  - what
- id: c1
  code: '0x0202e69c6aa94d5b34123d3eae4aa5e104f569d2'
  is: empty
  says: signer 0x0202...69d2 has no code
  for:
  - notes
- id: c2
  code: '0x05302281b1d4cfa8716dbb55bb3a4f3d1c101515'
  is: empty
  says: signer 0x0530...1515 has no code
  for:
  - notes
- id: c3
  code: '0x053dacfbbc80ef8a0d09f2f9931d03554f246257'
  is: empty
  says: signer 0x053d...6257 has no code
  for:
  - notes
- id: c4
  code: '0x131810c8c6dcd264c999b878555889fb2b13e4cb'
  is: empty
  says: signer 0x1318...e4cb has no code
  for:
  - notes
- id: c5
  code: '0x15b9812edb53d416a53743219b59dfe35593e79e'
  is: empty
  says: signer 0x15b9...e79e has no code
  for:
  - notes
- id: c6
  code: '0x16ad0ca127e6f1695a90e1ba607854de479ea9a0'
  is: empty
  says: signer 0x16ad...a9a0 has no code
  for:
  - notes
- id: c7
  code: '0x195ce8a62d7663f242fad91b1d9f9d62c6d380c2'
  is: empty
  says: signer 0x195c...80c2 has no code
  for:
  - notes
- id: c8
  code: '0x243623fa9e049c1ee0a3be683d93550aa907a226'
  is: empty
  says: signer 0x2436...a226 has no code
  for:
  - notes
- id: c9
  code: '0x2b3be65beb6f7572e0f9e94db5b9df16d1b1e651'
  is: empty
  says: signer 0x2b3b...e651 has no code
  for:
  - notes
- id: c10
  code: '0x2cca7cb3141b08883dbc7a8fbe5cc65a9db7d8a7'
  is: empty
  says: signer 0x2cca...d8a7 has no code
  for:
  - notes
- id: c11
  code: '0x2eb17005fa381d0eac55e43acadf276a7f93e187'
  is: empty
  says: signer 0x2eb1...e187 has no code
  for:
  - notes
- id: c12
  code: '0x3201f381b557b28a8b7c7e63d7be0597f2e36b6b'
  is: empty
  says: signer 0x3201...6b6b has no code
  for:
  - notes
- id: c13
  code: '0x3d3c74bba09554e6c9960d541e3e2815f892d6b2'
  is: empty
  says: signer 0x3d3c...d6b2 has no code
  for:
  - notes
- id: c14
  code: '0x422a428af79dafc0203869604ef247b23cef2f84'
  is: empty
  says: signer 0x422a...2f84 has no code
  for:
  - notes
- id: c15
  code: '0x429ac8b23e2d81387effb38de58ad0e1356d19c1'
  is: empty
  says: signer 0x429a...19c1 has no code
  for:
  - notes
- id: c16
  code: '0x4668bd74a171879c86cce0bda355195ab2d202e2'
  is: empty
  says: signer 0x4668...02e2 has no code
  for:
  - notes
- id: c17
  code: '0x728e96ad32132471735ab7819ed099cd1f41036b'
  is: empty
  says: signer 0x728e...036b has no code
  for:
  - notes
- id: c18
  code: '0x7458967dbbd70d5fa643f088340bd4326974e955'
  is: empty
  says: signer 0x7458...e955 has no code
  for:
  - notes
- id: c19
  code: '0x76634e26dde2d01962c3857aad89650e58fb2bcf'
  is: empty
  says: signer 0x7663...2bcf has no code
  for:
  - notes
- id: c20
  code: '0x7701cd6e62e9c25b9b4fd41612298f1fac25348f'
  is: empty
  says: signer 0x7701...348f has no code
  for:
  - notes
- id: c21
  code: '0x893ae7f682c62df584ef1a22b508d866d871e8c4'
  is: empty
  says: signer 0x893a...e8c4 has no code
  for:
  - notes
- id: c22
  code: '0x9c036a73ad9e788a49504d590c40cf3692cba661'
  is: empty
  says: signer 0x9c03...a661 has no code
  for:
  - notes
- id: c23
  code: '0x9d4a75310f713a580541c0c94e0e1792493a076a'
  is: empty
  says: signer 0x9d4a...076a has no code
  for:
  - notes
- id: c24
  code: '0xa7471bd513fd220ed959a05e80369534261e7fea'
  is: empty
  says: signer 0xa747...7fea has no code
  for:
  - notes
- id: c25
  code: '0xa7a60679b2b345a93e142cd825b04afa186e6559'
  is: empty
  says: signer 0xa7a6...6559 has no code
  for:
  - notes
- id: c26
  code: '0xac7d50a18b0b5a542b30c6136387eb70e3faba64'
  is: empty
  says: signer 0xac7d...ba64 has no code
  for:
  - notes
- id: c27
  code: '0xb08648a45bfe2d7c888a7486d242d8a634583848'
  is: empty
  says: signer 0xb086...3848 has no code
  for:
  - notes
- id: c28
  code: '0xb44895320536bd35a0e81b4158c9d4b6598d407e'
  is: empty
  says: signer 0xb448...407e has no code
  for:
  - notes
- id: c29
  code: '0xbedd5b63a7619744822e0d77b015f792a7a26027'
  is: empty
  says: signer 0xbedd...6027 has no code
  for:
  - notes
- id: c30
  code: '0xd324dd7f49eee3bbe58dea6ebc49e4f43a0ee3b3'
  is: empty
  says: signer 0xd324...e3b3 has no code
  for:
  - notes
- id: c31
  code: '0xde8adb41ffbbfad6c748d4f8be587de4b500e9fe'
  is: empty
  says: signer 0xde8a...e9fe has no code
  for:
  - notes
- id: c32
  code: '0xec699bee3c011ba2ec026e4a377c6cd354d91bc6'
  is: empty
  says: signer 0xec69...1bc6 has no code
  for:
  - notes
- id: rlusd
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  is: '5000000000000000000000000'
  says: the wallet holds 5,000,000 RLUSD (18 decimals)
  for:
  - what
- id: rlusd-sym
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: symbol()(string)
  is: RLUSD
  says: the token is RLUSD
  for:
  - what
- id: burner
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9667e80708b6eeeb0053fa0cca44e028ff548e2a9f029edfeac87c118b08b7c8'
  - '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  is: true
  says: the wallet holds RLUSD's BURNER_ROLE
  for:
  - what
- id: burner-id
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: BURNER_ROLE()(bytes32)
  is: '0x9667e80708b6eeeb0053fa0cca44e028ff548e2a9f029edfeac87c118b08b7c8'
  says: that role id is RLUSD's BURNER_ROLE
  for:
  - what
- id: nonce-then
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: nonce()(uint256)
  at: 25790999
  is: '5'
  says: the wallet had executed 5 calls by block 25,790,999
  for:
  - notes
- id: nonce-now
  call: '0xf8a1c5c010c4028123fcbe75391f588b74e69b83'
  fn: nonce()(uint256)
  is: '11'
  says: and 11 by block 26,438,999
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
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
  rating: INFORMATIONAL
  note: 'kept:  Reader''s later correction (no other change): the justification said ''Breaks only if a signer''s
    account takes real code'', too absolute beside the sender-gas-limits issues found on these wallets; now ''A
    signer''s key stops counting once its account takes real code; any two other signers can replace that signer
    first.'' Resubmitted ACCEPTED.'
related: []
---

## What happens

This Ripple wallet, holding 5,000,000 RLUSD and RLUSD's burner role, acts only when two of its 32 signers sign with ECDSA. A signature from a signer whose account has real code reverts the call, so that signer stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0xf8a1c5c010c4028123fcbe75391f588b74e69b83#code) recovers each signature with ECDSA and needs stored signers of total weight 2; it takes no other approval.
- [setSigners](https://etherscan.io/address/0xf8a1c5c010c4028123fcbe75391f588b74e69b83#code) replaces the signers only in a call the wallet makes to itself through execute, which two signers must sign.

## Reviewer notes

### Mechanism

execute (MultiSign.sol 148-190) requires msg.sender to be the executor named in the signed EIP-712 message (line 154), recovers each (v, r, s) with OpenZeppelin ECDSA.recover (line 173), which calls the ecrecover precompile with all gas and reverts on an empty answer (ECDSA.sol 148-150, 172-173), requires a stored signer in ascending order (174-175), adds the weights and requires the quorum (177-179), then calls the signed destination with the signed gas limit (187). At block 26,438,999 the quorum is 2 and the 32 signers have weight 1 each, so any two signers suffice. Under EIP-8151 a signer whose account has real code recovers to nothing and its signature reverts execute; the executor must leave it out and two other signers still meet the quorum. setSigners (137-141) requires msg.sender to be the wallet itself, so it runs only as the destination of an execute call that two signers sign. The wallet holds 5,000,000 RLUSD and RLUSD's BURNER_ROLE; its execute nonce went from 5 at block 25,790,999 to 11.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: execute has only the ECDSA branch (lines 172-178), and isValidSignature(bytes32,bytes) is absent from the code.
- Ruled out: a direct approval by a signer (which would make this a lost signed shortcut): there is no approveHash, msg.sender only has to be the signed executor (line 154), and execute sent by a signer with no signatures reverts on the quorum.
- Ruled out: signers already affected: all 32 signers have empty code at the block.
- Ruled out: a wallet stopped by one signer migrating: the quorum is 2 and each of the 32 signers has weight 1, so 31 signers remain.
- Ruled out: the sender-gas-limits row on this address (a real execute transaction that fails under EIP-8151 on its sender's gas limit) is a separate card, not folded into this notice.
- Ruled out: the signers' quantum exposure (forgeable ECDSA keys, quorum 2) is a separate wallet-owner-keys issue, not judged here.
- Ruled out: whose money: nothing read shows whether the 5,000,000 RLUSD is Ripple's or its customers'; whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
