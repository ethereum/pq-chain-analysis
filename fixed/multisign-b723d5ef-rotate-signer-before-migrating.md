---
id: multisign-b723d5ef-rotate-signer-before-migrating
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
  address: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  name: MultiSign
  code: verified
  code_url: https://etherscan.io/address/0xb723d5ef303711d774fed6435ed6f5e82ed155ea#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a signer with setSigners, in an execute two signers sign, before that signer's account moves to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  file: src/contracts/MultiSign.sol
  line: 174
  has: address recovered = ECDSA.recover(digest, sigV[i], sigR[i], sigS[i]);
  says: execute recovers each signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: issigner
  source: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  file: src/contracts/MultiSign.sol
  line: 176
  has: require(isSigner[recovered], "Address recovered from signature is not a signer.");
  says: each recovered address must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: weigh
  source: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  file: src/contracts/MultiSign.sol
  lines:
  - 178
  - 180
  has: require(signatureWeights >= quorum,
  says: the signers' weights must reach the stored quorum
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  file: lib/aave-address-book/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) {
  says: the library calls Solidity's ecrecover and treats an empty answer as an invalid signature
  for:
  - what
- id: executor
  source: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  file: src/contracts/MultiSign.sol
  line: 155
  has: require(executor == msg.sender, "Executor has to be the sender");
  says: the caller must be the executor named in the signed message; there is no signer check on the caller
  for:
  - evidence-1
- id: destcall
  source: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  file: src/contracts/MultiSign.sol
  line: 188
  has: '(success,) = destination.call{gas: gasLimit}(data);'
  says: after the quorum is met, execute calls the signed destination with the signed data
  for:
  - what
- id: incr
  source: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  file: src/contracts/MultiSign.sol
  line: 183
  has: nonce = nonce + 1;
  says: every execute whose signatures reach the quorum raises the nonce
  for:
  - what
- id: selfonly
  source: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  file: src/contracts/MultiSign.sol
  lines:
  - 139
  - 140
  has: require(msg.sender == address(this), "Only this contract can set signers after signature verification");
    setSigners_(_signers, _weights, _quorum);
  says: setSigners runs only when the MultiSign calls itself, through an execute
  for:
  - action
  - evidence-2
  - justification
- id: setwrite
  source: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  file: src/contracts/MultiSign.sol
  lines:
  - 127
  - 129
  has: signersArr = _signers; quorum = _quorum;
  says: setSigners_ installs the new signer list and quorum
  for:
  - action
  - evidence-2
  - justification
- id: direct-set
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: setSigners(address[],uint8[],uint256)()
  args:
  - - '0x05302281b1d4cfa8716dbb55bb3a4f3d1c101515'
  - - 1
  - '1'
  from: '0x0202e69c6aa94d5b34123d3eae4aa5e104f569d2'
  reverts_with: Only this contract can set signers after signature verification
  says: a signer calling setSigners directly is refused
  for:
  - action
  - evidence-2
- id: no-1271
  selector: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the MultiSign has no ERC-1271 function
  for:
  - evidence-1
- id: quorum
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: quorum()(uint256)
  is: '2'
  says: signatures of weight 2 are needed
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: signers
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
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
  says: the MultiSign has 32 signers
  for:
  - justification
  - what
- id: w1
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x0202e69c6aa94d5b34123d3eae4aa5e104f569d2'
  is: '1'
  says: signer 0x0202...69d2 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w2
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x05302281b1d4cfa8716dbb55bb3a4f3d1c101515'
  is: '1'
  says: signer 0x0530...1515 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w3
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x053dacfbbc80ef8a0d09f2f9931d03554f246257'
  is: '1'
  says: signer 0x053d...6257 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w4
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x131810c8c6dcd264c999b878555889fb2b13e4cb'
  is: '1'
  says: signer 0x1318...e4cb has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w5
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x15b9812edb53d416a53743219b59dfe35593e79e'
  is: '1'
  says: signer 0x15b9...e79e has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w6
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x16ad0ca127e6f1695a90e1ba607854de479ea9a0'
  is: '1'
  says: signer 0x16ad...a9a0 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w7
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x195ce8a62d7663f242fad91b1d9f9d62c6d380c2'
  is: '1'
  says: signer 0x195c...80c2 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w8
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x243623fa9e049c1ee0a3be683d93550aa907a226'
  is: '1'
  says: signer 0x2436...a226 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w9
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x2b3be65beb6f7572e0f9e94db5b9df16d1b1e651'
  is: '1'
  says: signer 0x2b3b...e651 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w10
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x2cca7cb3141b08883dbc7a8fbe5cc65a9db7d8a7'
  is: '1'
  says: signer 0x2cca...d8a7 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w11
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x2eb17005fa381d0eac55e43acadf276a7f93e187'
  is: '1'
  says: signer 0x2eb1...e187 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w12
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x3201f381b557b28a8b7c7e63d7be0597f2e36b6b'
  is: '1'
  says: signer 0x3201...6b6b has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w13
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x3d3c74bba09554e6c9960d541e3e2815f892d6b2'
  is: '1'
  says: signer 0x3d3c...d6b2 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w14
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x422a428af79dafc0203869604ef247b23cef2f84'
  is: '1'
  says: signer 0x422a...2f84 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w15
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x429ac8b23e2d81387effb38de58ad0e1356d19c1'
  is: '1'
  says: signer 0x429a...19c1 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w16
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x4668bd74a171879c86cce0bda355195ab2d202e2'
  is: '1'
  says: signer 0x4668...02e2 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w17
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x728e96ad32132471735ab7819ed099cd1f41036b'
  is: '1'
  says: signer 0x728e...036b has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w18
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x7458967dbbd70d5fa643f088340bd4326974e955'
  is: '1'
  says: signer 0x7458...e955 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w19
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x76634e26dde2d01962c3857aad89650e58fb2bcf'
  is: '1'
  says: signer 0x7663...2bcf has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w20
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x7701cd6e62e9c25b9b4fd41612298f1fac25348f'
  is: '1'
  says: signer 0x7701...348f has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w21
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x893ae7f682c62df584ef1a22b508d866d871e8c4'
  is: '1'
  says: signer 0x893a...e8c4 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w22
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x9c036a73ad9e788a49504d590c40cf3692cba661'
  is: '1'
  says: signer 0x9c03...a661 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w23
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0x9d4a75310f713a580541c0c94e0e1792493a076a'
  is: '1'
  says: signer 0x9d4a...076a has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w24
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0xa7471bd513fd220ed959a05e80369534261e7fea'
  is: '1'
  says: signer 0xa747...7fea has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w25
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0xa7a60679b2b345a93e142cd825b04afa186e6559'
  is: '1'
  says: signer 0xa7a6...6559 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w26
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0xac7d50a18b0b5a542b30c6136387eb70e3faba64'
  is: '1'
  says: signer 0xac7d...ba64 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w27
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0xb08648a45bfe2d7c888a7486d242d8a634583848'
  is: '1'
  says: signer 0xb086...3848 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w28
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0xb44895320536bd35a0e81b4158c9d4b6598d407e'
  is: '1'
  says: signer 0xb448...407e has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w29
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0xbedd5b63a7619744822e0d77b015f792a7a26027'
  is: '1'
  says: signer 0xbedd...6027 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w30
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0xd324dd7f49eee3bbe58dea6ebc49e4f43a0ee3b3'
  is: '1'
  says: signer 0xd324...e3b3 has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w31
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0xde8adb41ffbbfad6c748d4f8be587de4b500e9fe'
  is: '1'
  says: signer 0xde8a...e9fe has weight 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w32
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: signerWeight(address)(uint8)
  args:
  - '0xec699bee3c011ba2ec026e4a377c6cd354d91bc6'
  is: '1'
  says: signer 0xec69...1bc6 has weight 1
  for:
  - action
  - evidence-1
  - justification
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
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  is: '0'
  says: the MultiSign holds no ETH
  for:
  - what
- id: rlusd
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  is: '0'
  says: the MultiSign holds no RLUSD
  for:
  - what
- id: rlusdsym
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: symbol()(string)
  is: RLUSD
  says: the token at 0x8292bb45 is RLUSD
  for:
  - what
- id: burner
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9667e80708b6eeeb0053fa0cca44e028ff548e2a9f029edfeac87c118b08b7c8'
  - '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  is: true
  says: the MultiSign holds RLUSD's BURNER_ROLE
  for:
  - notes
- id: minter
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc9'
  - '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  is: false
  says: the MultiSign does not hold RLUSD's MINTER_ROLE
  for:
  - notes
- id: clawback
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x715bacafb7a853b9b91b59ae724920a9eb0c006c5b318ac393fa1bc8974edd98'
  - '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  is: false
  says: the MultiSign does not hold RLUSD's CLAWBACKER_ROLE
  for:
  - notes
- id: exec-eoa
  code: '0xa00e5aee3fb82158ab4d6a1d2d8494813efae4af'
  is: empty
  says: the executor that sent the 90 days' executes is an account with no code
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: n90
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: nonce()(uint256)
  is: '30'
  at: 25790999
  says: the nonce was 30 at the start of the 90 days to the block
  for:
  - what
- id: nnow
  call: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  fn: nonce()(uint256)
  is: '41'
  says: 'the nonce is 41 at the block: eleven executes were accepted in the 90 days'
  for:
  - what
- id: x1
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 25895610
  to: 25895610
  has: 8292bb45bf1ee4d140127049757c2e0ff06317ed
  says: the execute in block 25,895,610 called RLUSD
  for:
  - what
- id: t1
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 25895610
  to: 25895610
  has: a9059cbb000000000000000000000000d48ede10152fcad67621fc5a6ae30b5b79fedd68
  says: the execute in block 25,895,610 was an RLUSD transfer to 0xd48ede10
  for:
  - what
- id: x2
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 25896184
  to: 25896184
  has: 8292bb45bf1ee4d140127049757c2e0ff06317ed
  says: the execute in block 25,896,184 called RLUSD
  for:
  - what
- id: t2
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 25896184
  to: 25896184
  has: a9059cbb000000000000000000000000d48ede10152fcad67621fc5a6ae30b5b79fedd68
  says: the execute in block 25,896,184 was an RLUSD transfer to 0xd48ede10
  for:
  - what
- id: x3
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 25901762
  to: 25901762
  has: 8292bb45bf1ee4d140127049757c2e0ff06317ed
  says: the execute in block 25,901,762 called RLUSD
  for:
  - what
- id: t3
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 25901762
  to: 25901762
  has: a9059cbb000000000000000000000000d48ede10152fcad67621fc5a6ae30b5b79fedd68
  says: the execute in block 25,901,762 was an RLUSD transfer to 0xd48ede10
  for:
  - what
- id: x4
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 25982291
  to: 25982291
  has: 8292bb45bf1ee4d140127049757c2e0ff06317ed
  says: the execute in block 25,982,291 called RLUSD
  for:
  - what
- id: t4
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 25982291
  to: 25982291
  has: a9059cbb000000000000000000000000d48ede10152fcad67621fc5a6ae30b5b79fedd68
  says: the execute in block 25,982,291 was an RLUSD transfer to 0xd48ede10
  for:
  - what
- id: x5
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 25982578
  to: 25982578
  has: 8292bb45bf1ee4d140127049757c2e0ff06317ed
  says: the execute in block 25,982,578 called RLUSD
  for:
  - what
- id: t5
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 25982578
  to: 25982578
  has: a9059cbb000000000000000000000000d48ede10152fcad67621fc5a6ae30b5b79fedd68
  says: the execute in block 25,982,578 was an RLUSD transfer to 0xd48ede10
  for:
  - what
- id: x6
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 25997078
  to: 25997078
  has: 8292bb45bf1ee4d140127049757c2e0ff06317ed
  says: the execute in block 25,997,078 called RLUSD
  for:
  - what
- id: t6
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 25997078
  to: 25997078
  has: a9059cbb000000000000000000000000d48ede10152fcad67621fc5a6ae30b5b79fedd68
  says: the execute in block 25,997,078 was an RLUSD transfer to 0xd48ede10
  for:
  - what
- id: x7
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 26045932
  to: 26045932
  has: 8292bb45bf1ee4d140127049757c2e0ff06317ed
  says: the execute in block 26,045,932 called RLUSD
  for:
  - what
- id: t7
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 26045932
  to: 26045932
  has: a9059cbb000000000000000000000000d48ede10152fcad67621fc5a6ae30b5b79fedd68
  says: the execute in block 26,045,932 was an RLUSD transfer to 0xd48ede10
  for:
  - what
- id: x8
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 26046648
  to: 26046648
  has: 8292bb45bf1ee4d140127049757c2e0ff06317ed
  says: the execute in block 26,046,648 called RLUSD
  for:
  - what
- id: t8
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 26046648
  to: 26046648
  has: a9059cbb000000000000000000000000d48ede10152fcad67621fc5a6ae30b5b79fedd68
  says: the execute in block 26,046,648 was an RLUSD transfer to 0xd48ede10
  for:
  - what
- id: x9
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 26053434
  to: 26053434
  has: 8292bb45bf1ee4d140127049757c2e0ff06317ed
  says: the execute in block 26,053,434 called RLUSD
  for:
  - what
- id: t9
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 26053434
  to: 26053434
  has: a9059cbb000000000000000000000000d48ede10152fcad67621fc5a6ae30b5b79fedd68
  says: the execute in block 26,053,434 was an RLUSD transfer to 0xd48ede10
  for:
  - what
- id: x10
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 26205866
  to: 26205866
  has: 8292bb45bf1ee4d140127049757c2e0ff06317ed
  says: the execute in block 26,205,866 called RLUSD
  for:
  - what
- id: t10
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 26205866
  to: 26205866
  has: a9059cbb000000000000000000000000d48ede10152fcad67621fc5a6ae30b5b79fedd68
  says: the execute in block 26,205,866 was an RLUSD transfer to 0xd48ede10
  for:
  - what
- id: x11
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 26231116
  to: 26231116
  has: 8292bb45bf1ee4d140127049757c2e0ff06317ed
  says: the execute in block 26,231,116 called RLUSD
  for:
  - what
- id: t11
  logs: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 26231116
  to: 26231116
  has: a9059cbb000000000000000000000000d48ede10152fcad67621fc5a6ae30b5b79fedd68
  says: the execute in block 26,231,116 was an RLUSD transfer to 0xd48ede10
  for:
  - what
- id: tx-last
  tx: '0x843d92c05fc806dc62ae2dd02a5d9a2bd0c7edd969c74c13c3453428135d073a'
  to: '0xb723d5ef303711d774fed6435ed6f5e82ed155ea'
  ok: true
  says: the last execute in the 90 days, in block 26,231,116, an RLUSD transfer
  for:
  - notes
- id: d48-rlusd
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd48ede10152fcad67621fc5a6ae30b5b79fedd68'
  is: '6100000000000000000000000'
  says: 0xd48ede10 holds 6,100,000 RLUSD (18 decimals)
  for:
  - what
- id: d48-code
  code: '0xd48ede10152fcad67621fc5a6ae30b5b79fedd68'
  is: contract
  bytes: 4889
  says: 0xd48ede10 is a contract with code of this MultiSign's size
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b723d5ef, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself: this address also needs a sender-gas-limits (PQ-18) row: its 11 executes of
    the 90 days (sender 0xa00e5aee...e4af) were sent with gas limits 5,295-5,296 above gasUsed (e.g. 0x843d92c0...073a:
    84,853 limit, 79,557 used), less than the 6,200 that two cold recoveries add under EIP-8151, so as sent they
    fail at activation with nobody migrating; confirm with an eip8151 / eip8151_more_gas replay of 0x843d92c0...073a.;
    justification: ''Breaks only if a signer''s account takes real code'' (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (copy in use of the Ripple MultiSign at 0xb60f...aca2a; 11 executes in 90
    days, all RLUSD transfers to 0xd48e...dd68). Holds RLUSD''s BURNER_ROLE (burns only its own zero balance) and
    nothing priced; 32 weight-1 EOA signers, quorum 2; ECDSA only, no signature-free path. INFORMATIONAL PQ-17 rotate
    notice, impact liveness. Refuter''s objections resolved by the reader: the executor''s tight gas limits are
    this address''s separate sender-gas-limits row (added earlier in this batch, reviewed later), named in ruled_out;
    the justification no longer says ''breaks only if'' but scopes to the signer key. Resubmitted ACCEPTED.'
related: []
---

## What happens

This MultiSign runs a call when two of its 32 signers sign it with ECDSA; it holds nothing at the block, and in the 90 days to it eleven executes sent RLUSD to 0xd48e...fd68, which holds 6.1 million RLUSD. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0xb723d5ef303711d774fed6435ed6f5e82ed155ea#code) recovers each signature with ECDSA and needs stored signers of weight 2, with no other approval and no ERC-1271 path.
- [setSigners](https://etherscan.io/address/0xb723d5ef303711d774fed6435ed6f5e82ed155ea#code) replaces the signers only through an execute that two signers sign; a signer calling it directly is refused.

## Reviewer notes

### Mechanism

execute (MultiSign.sol 149-191) requires the caller to be the executor named in the signed message (line 155), builds an EIP-712 digest over destination, data, nonce, executor and gasLimit, and recovers each signature with OpenZeppelin ECDSA.recover (line 174), which calls Solidity's ecrecover with all gas and reverts on an empty answer (ECDSA.sol 148-150). Each recovered address must be a stored signer, in ascending order (175-176), and their weights must reach the quorum (180). Then the nonce rises (183) and the destination is called with the signed gasLimit (188). At the block there are 32 signers of weight 1 and quorum 2; all 32 have empty code. setSigners (138-142) runs only when msg.sender is the MultiSign itself, so a new signer set needs an execute that two current signers sign. Under EIP-8151 a signer whose account has real code recovers to nothing; OpenZeppelin then reverts, so the executor must leave that signature out and use two others. One signer migrating leaves 31, still above the quorum; the wallet stops only if 31 of 32 migrate.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct, signature-free path for signers: the contract's only state-changing functions are execute, which takes no approval but recovered signatures, and setSigners, which refuses any caller but itself (a signer's direct call reverts).
- Ruled out: an ERC-1271 path for signers with code: execute has only the ECDSA branch and isValidSignature(bytes32,bytes) is absent from the code.
- Ruled out: signers already affected: all 32 signers have empty code at the block.
- Ruled out: the RLUSD burner role: the MultiSign holds it, but its eleven executes in the 90 days were all RLUSD transfers to 0xd48e...fd68, none a burn, and it holds no RLUSD to burn at the block.
- Ruled out: a sender-gas-limits issue beside this notice: the executor 0xa00e...e4af sent each of the eleven executes with a gas limit about 5,300 above the gas used (84,841 against 79,545 in block 25,895,610), and each execute recovers two signatures; no replay of this address is in the dossier, so whether they fail under EIP-8151 alone is left to a separate sender-gas-limits row.
- Ruled out: copies: other addresses run this code with their own signers and holdings (0xb60fa2ad...aca2a is a copy not in use); this card speaks for this address only.
- Ruled out: breaks-by-itself: its executes (sent by 0xa00e...e4af) leave about 5,300 gas spare while each recovers two cold signers, so they may fail under EIP-8151 with nobody migrating; that is this address's separate sender-gas-limits row, not this notice (reader, on the refuter's objection).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
