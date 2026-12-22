---
id: multisign-860a80bd-rotate-signer-before-migrating
format: 2
title: 'RLUSD burner multisig: replace a signer before it takes real code'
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
  address: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  name: MultiSign
  project: ripple
  code: verified
  code_url: https://etherscan.io/address/0x860a80bd349dc4e46dc7345600eb627552ff898e#code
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
- id: ripple
  source: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  file: src/contracts/MultiSign.sol
  line: 12
  has: '@custom:security-contact bugs@ripple.com'
  says: the verified source names Ripple's security contact
  for:
  - what
- id: ecdsa
  source: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  file: src/contracts/MultiSign.sol
  line: 174
  has: address recovered = ECDSA.recover(digest, sigV[i], sigR[i], sigS[i]);
  says: execute recovers every signature with ECDSA; there is no other branch
  for:
  - evidence-1
  - justification
  - what
- id: issigner
  source: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  file: src/contracts/MultiSign.sol
  line: 176
  has: require(isSigner[recovered], "Address recovered from signature is not a signer.");
  says: each recovered address must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: quorumreq
  source: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  file: src/contracts/MultiSign.sol
  line: 180
  has: require(signatureWeights >= quorum, "Signature weights don't add up to the required quorum");
  says: the signers' weights must add up to the quorum before the call runs
  for:
  - evidence-1
  - what
- id: destcall
  source: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  file: src/contracts/MultiSign.sol
  line: 188
  has: '(success,) = destination.call{gas: gasLimit}(data);'
  says: the signed call goes to the destination; the signed gas limit caps only that call
  for:
  - notes
- id: ozzero
  source: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  file: lib/aave-address-book/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a recovery that gives no address is an invalid signature
  for:
  - what
- id: ozrevert
  source: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  file: lib/aave-address-book/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature, so the whole execute reverts
  for:
  - what
- id: setsig
  source: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  file: src/contracts/MultiSign.sol
  lines:
  - 138
  - 141
  has: require(msg.sender == address(this), "Only this contract can set signers after signature verification");
  says: setSigners runs only when the wallet calls itself, through an execute, and replaces signers, weights and
    quorum
  for:
  - action
  - evidence-2
  - justification
- id: direct-set
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: setSigners(address[],uint8[],uint256)()
  args:
  - - '0x0202e69c6aa94d5b34123d3eae4aa5e104f569d2'
  - - 1
  - '1'
  from: '0x0202e69c6aa94d5b34123d3eae4aa5e104f569d2'
  reverts_with: Only this contract can set signers after signature verification
  says: a signer calling setSigners directly is refused
  for:
  - action
  - evidence-2
  - what
- id: direct-exec
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: execute(uint8[],bytes32[],bytes32[],address,address,uint256,bytes)()
  args:
  - []
  - []
  - []
  - '0x0202e69c6aa94d5b34123d3eae4aa5e104f569d2'
  - '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  - '100000'
  - 0x
  from: '0x0202e69c6aa94d5b34123d3eae4aa5e104f569d2'
  reverts_with: Signature weights don't add up to the required quorum
  says: a signer sending execute itself without signatures is refused
  for:
  - what
- id: quorum
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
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
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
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
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x0202e69c6aa94d5b34123d3eae4aa5e104f569d2'
  is: '1'
  says: signer 0x0202…69d2 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w2
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x05302281b1d4cfa8716dbb55bb3a4f3d1c101515'
  is: '1'
  says: signer 0x0530…1515 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w3
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x053dacfbbc80ef8a0d09f2f9931d03554f246257'
  is: '1'
  says: signer 0x053d…6257 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w4
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x131810c8c6dcd264c999b878555889fb2b13e4cb'
  is: '1'
  says: signer 0x1318…e4cb has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w5
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x15b9812edb53d416a53743219b59dfe35593e79e'
  is: '1'
  says: signer 0x15b9…e79e has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w6
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x16ad0ca127e6f1695a90e1ba607854de479ea9a0'
  is: '1'
  says: signer 0x16ad…a9a0 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w7
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x195ce8a62d7663f242fad91b1d9f9d62c6d380c2'
  is: '1'
  says: signer 0x195c…80c2 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w8
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x243623fa9e049c1ee0a3be683d93550aa907a226'
  is: '1'
  says: signer 0x2436…a226 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w9
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x2b3be65beb6f7572e0f9e94db5b9df16d1b1e651'
  is: '1'
  says: signer 0x2b3b…e651 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w10
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x2cca7cb3141b08883dbc7a8fbe5cc65a9db7d8a7'
  is: '1'
  says: signer 0x2cca…d8a7 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w11
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x2eb17005fa381d0eac55e43acadf276a7f93e187'
  is: '1'
  says: signer 0x2eb1…e187 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w12
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x3201f381b557b28a8b7c7e63d7be0597f2e36b6b'
  is: '1'
  says: signer 0x3201…6b6b has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w13
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x3d3c74bba09554e6c9960d541e3e2815f892d6b2'
  is: '1'
  says: signer 0x3d3c…d6b2 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w14
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x422a428af79dafc0203869604ef247b23cef2f84'
  is: '1'
  says: signer 0x422a…2f84 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w15
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x429ac8b23e2d81387effb38de58ad0e1356d19c1'
  is: '1'
  says: signer 0x429a…19c1 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w16
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x4668bd74a171879c86cce0bda355195ab2d202e2'
  is: '1'
  says: signer 0x4668…02e2 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w17
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x728e96ad32132471735ab7819ed099cd1f41036b'
  is: '1'
  says: signer 0x728e…036b has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w18
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x7458967dbbd70d5fa643f088340bd4326974e955'
  is: '1'
  says: signer 0x7458…e955 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w19
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x76634e26dde2d01962c3857aad89650e58fb2bcf'
  is: '1'
  says: signer 0x7663…2bcf has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w20
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x7701cd6e62e9c25b9b4fd41612298f1fac25348f'
  is: '1'
  says: signer 0x7701…348f has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w21
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x893ae7f682c62df584ef1a22b508d866d871e8c4'
  is: '1'
  says: signer 0x893a…e8c4 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w22
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x9c036a73ad9e788a49504d590c40cf3692cba661'
  is: '1'
  says: signer 0x9c03…a661 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w23
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0x9d4a75310f713a580541c0c94e0e1792493a076a'
  is: '1'
  says: signer 0x9d4a…076a has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w24
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0xa7471bd513fd220ed959a05e80369534261e7fea'
  is: '1'
  says: signer 0xa747…7fea has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w25
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0xa7a60679b2b345a93e142cd825b04afa186e6559'
  is: '1'
  says: signer 0xa7a6…6559 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w26
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0xac7d50a18b0b5a542b30c6136387eb70e3faba64'
  is: '1'
  says: signer 0xac7d…ba64 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w27
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0xb08648a45bfe2d7c888a7486d242d8a634583848'
  is: '1'
  says: signer 0xb086…3848 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w28
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0xb44895320536bd35a0e81b4158c9d4b6598d407e'
  is: '1'
  says: signer 0xb448…407e has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w29
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0xbedd5b63a7619744822e0d77b015f792a7a26027'
  is: '1'
  says: signer 0xbedd…6027 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w30
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0xd324dd7f49eee3bbe58dea6ebc49e4f43a0ee3b3'
  is: '1'
  says: signer 0xd324…e3b3 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w31
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0xde8adb41ffbbfad6c748d4f8be587de4b500e9fe'
  is: '1'
  says: signer 0xde8a…e9fe has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w32
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: signerWeight(address)(uint8)
  args:
  - '0xec699bee3c011ba2ec026e4a377c6cd354d91bc6'
  is: '1'
  says: signer 0xec69…1bc6 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: c1
  code: '0x0202e69c6aa94d5b34123d3eae4aa5e104f569d2'
  is: empty
  says: signer 0x0202…69d2 has no code
  for:
  - notes
- id: c2
  code: '0x05302281b1d4cfa8716dbb55bb3a4f3d1c101515'
  is: empty
  says: signer 0x0530…1515 has no code
  for:
  - notes
- id: c3
  code: '0x053dacfbbc80ef8a0d09f2f9931d03554f246257'
  is: empty
  says: signer 0x053d…6257 has no code
  for:
  - notes
- id: c4
  code: '0x131810c8c6dcd264c999b878555889fb2b13e4cb'
  is: empty
  says: signer 0x1318…e4cb has no code
  for:
  - notes
- id: c5
  code: '0x15b9812edb53d416a53743219b59dfe35593e79e'
  is: empty
  says: signer 0x15b9…e79e has no code
  for:
  - notes
- id: c6
  code: '0x16ad0ca127e6f1695a90e1ba607854de479ea9a0'
  is: empty
  says: signer 0x16ad…a9a0 has no code
  for:
  - notes
- id: c7
  code: '0x195ce8a62d7663f242fad91b1d9f9d62c6d380c2'
  is: empty
  says: signer 0x195c…80c2 has no code
  for:
  - notes
- id: c8
  code: '0x243623fa9e049c1ee0a3be683d93550aa907a226'
  is: empty
  says: signer 0x2436…a226 has no code
  for:
  - notes
- id: c9
  code: '0x2b3be65beb6f7572e0f9e94db5b9df16d1b1e651'
  is: empty
  says: signer 0x2b3b…e651 has no code
  for:
  - notes
- id: c10
  code: '0x2cca7cb3141b08883dbc7a8fbe5cc65a9db7d8a7'
  is: empty
  says: signer 0x2cca…d8a7 has no code
  for:
  - notes
- id: c11
  code: '0x2eb17005fa381d0eac55e43acadf276a7f93e187'
  is: empty
  says: signer 0x2eb1…e187 has no code
  for:
  - notes
- id: c12
  code: '0x3201f381b557b28a8b7c7e63d7be0597f2e36b6b'
  is: empty
  says: signer 0x3201…6b6b has no code
  for:
  - notes
- id: c13
  code: '0x3d3c74bba09554e6c9960d541e3e2815f892d6b2'
  is: empty
  says: signer 0x3d3c…d6b2 has no code
  for:
  - notes
- id: c14
  code: '0x422a428af79dafc0203869604ef247b23cef2f84'
  is: empty
  says: signer 0x422a…2f84 has no code
  for:
  - notes
- id: c15
  code: '0x429ac8b23e2d81387effb38de58ad0e1356d19c1'
  is: empty
  says: signer 0x429a…19c1 has no code
  for:
  - notes
- id: c16
  code: '0x4668bd74a171879c86cce0bda355195ab2d202e2'
  is: empty
  says: signer 0x4668…02e2 has no code
  for:
  - notes
- id: c17
  code: '0x728e96ad32132471735ab7819ed099cd1f41036b'
  is: empty
  says: signer 0x728e…036b has no code
  for:
  - notes
- id: c18
  code: '0x7458967dbbd70d5fa643f088340bd4326974e955'
  is: empty
  says: signer 0x7458…e955 has no code
  for:
  - notes
- id: c19
  code: '0x76634e26dde2d01962c3857aad89650e58fb2bcf'
  is: empty
  says: signer 0x7663…2bcf has no code
  for:
  - notes
- id: c20
  code: '0x7701cd6e62e9c25b9b4fd41612298f1fac25348f'
  is: empty
  says: signer 0x7701…348f has no code
  for:
  - notes
- id: c21
  code: '0x893ae7f682c62df584ef1a22b508d866d871e8c4'
  is: empty
  says: signer 0x893a…e8c4 has no code
  for:
  - notes
- id: c22
  code: '0x9c036a73ad9e788a49504d590c40cf3692cba661'
  is: empty
  says: signer 0x9c03…a661 has no code
  for:
  - notes
- id: c23
  code: '0x9d4a75310f713a580541c0c94e0e1792493a076a'
  is: empty
  says: signer 0x9d4a…076a has no code
  for:
  - notes
- id: c24
  code: '0xa7471bd513fd220ed959a05e80369534261e7fea'
  is: empty
  says: signer 0xa747…7fea has no code
  for:
  - notes
- id: c25
  code: '0xa7a60679b2b345a93e142cd825b04afa186e6559'
  is: empty
  says: signer 0xa7a6…6559 has no code
  for:
  - notes
- id: c26
  code: '0xac7d50a18b0b5a542b30c6136387eb70e3faba64'
  is: empty
  says: signer 0xac7d…ba64 has no code
  for:
  - notes
- id: c27
  code: '0xb08648a45bfe2d7c888a7486d242d8a634583848'
  is: empty
  says: signer 0xb086…3848 has no code
  for:
  - notes
- id: c28
  code: '0xb44895320536bd35a0e81b4158c9d4b6598d407e'
  is: empty
  says: signer 0xb448…407e has no code
  for:
  - notes
- id: c29
  code: '0xbedd5b63a7619744822e0d77b015f792a7a26027'
  is: empty
  says: signer 0xbedd…6027 has no code
  for:
  - notes
- id: c30
  code: '0xd324dd7f49eee3bbe58dea6ebc49e4f43a0ee3b3'
  is: empty
  says: signer 0xd324…e3b3 has no code
  for:
  - notes
- id: c31
  code: '0xde8adb41ffbbfad6c748d4f8be587de4b500e9fe'
  is: empty
  says: signer 0xde8a…e9fe has no code
  for:
  - notes
- id: c32
  code: '0xec699bee3c011ba2ec026e4a377c6cd354d91bc6'
  is: empty
  says: signer 0xec69…1bc6 has no code
  for:
  - notes
- id: burner-id
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: BURNER_ROLE()(bytes32)
  is: '0x9667e80708b6eeeb0053fa0cca44e028ff548e2a9f029edfeac87c118b08b7c8'
  says: RLUSD's BURNER_ROLE identifier
  for:
  - evidence-3
  - what
- id: burner
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9667e80708b6eeeb0053fa0cca44e028ff548e2a9f029edfeac87c118b08b7c8'
  - '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  is: true
  says: the wallet holds RLUSD's BURNER_ROLE
  for:
  - evidence-3
  - what
- id: rlusd
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: symbol()(string)
  is: RLUSD
  says: the token is RLUSD
  for:
  - evidence-3
- id: nonce-now
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: nonce()(uint256)
  is: '532'
  says: the wallet has run 532 executes
  for:
  - evidence-3
- id: nonce-then
  call: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  fn: nonce()(uint256)
  at: 25790999
  is: '360'
  says: it had run 360 at block 25,790,999, 90 days earlier
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  is: '0'
  says: the wallet holds no ETH
  for:
  - notes
- id: rlusd-bal
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: balanceOf(address)(uint256)
  args:
  - '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  is: '0'
  says: the wallet holds no RLUSD
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: dcalls
  logs: '0x860a80bd349dc4e46dc7345600eb627552ff898e'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 25790999
  to: 26438999
  count: 172
  has: 8292bb45bf1ee4d140127049757c2e0ff06317ed
  says: the wallet's executes made 172 destination calls in the 90 days to the block, to RLUSD among others
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-860a80bd, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself: the wallet''s real executes (gas limit 85,848, gas used 80,542, two cold recoveries
    adding 6,200) fail under EIP-8151 as sent with nobody migrating; a sender-gas-limits (PQ-18, LOW) row for 0x860a…898e
    is missing beside this notice, its action being for the executor 0xa00e…e4af to raise its gas limit. The notice
    itself (PQ-17, INFORMATIONAL) can stay as written.; whose (cold read): the card does not say who relies on the
    wallet; it could say it carries Ripple''s RLUSD burns and h (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (copy in use of the Ripple MultiSign at 0xb60f...aca2a). Holds RLUSD''s
    BURNER_ROLE (no other RLUSD role) and nothing priced; 32 weight-1 EOA signers, quorum 2; ECDSA only, no ERC-1271,
    no signature-free path; setSigners only through the wallet''s own execute. INFORMATIONAL PQ-17 rotate notice,
    impact liveness. Reader answered the author''s logs question: its DestinationCalled logs in the 90 days are
    171 RLUSD burn calls and one RLUSD transfer (matching nonce 360 -> 532). Refuter''s objections: (1) a sender-gas-limits
    issue (executor limits ~5,300 above use, two cold recoveries each) has no row: reader added sender-gas-limits|0x860a...
    for a later batch and named it in ruled_out; (2) whose could say the wallet handles Ripple''s RLUSD burns: left
    not established on the card, as nothing read shows whose the burned RLUSD was. Resubmitted ACCEPTED. Reader''s
    later correction (no other change): the justification said ''Breaks only if a signer''s account takes real code'',
    too absolute beside the sender-gas-limits issues found on these wallets; now ''A signer''s key stops counting
    once its account takes real code; any two other signers can replace that signer first.'' Resubmitted ACCEPTED.'
related: []
---

## What happens

This Ripple multisig holds RLUSD's burner role and runs a call when two of its 32 signers sign with ECDSA; a signer cannot approve directly. A signer whose account takes real code makes every execute it signs revert; an EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0x860a80bd349dc4e46dc7345600eb627552ff898e#code) recovers each signature with ECDSA, requires a stored signer and a total weight of at least the quorum, 2.
- [setSigners](https://etherscan.io/address/0x860a80bd349dc4e46dc7345600eb627552ff898e#code) replaces signers only when the wallet calls itself, through an execute that two signers sign.
- [RLUSD](https://etherscan.io/address/0x8292bb45bf1ee4d140127049757c2e0ff06317ed#code) lists this wallet in its burner role; the wallet ran 172 executes in the 90 days to block 26,438,999.

## Reviewer notes

### Mechanism

execute (MultiSign.sol 149-191) requires executor == msg.sender (line 155), hashes the destination, data, nonce, executor and gasLimit under EIP-712, and for each signature calls OpenZeppelin ECDSA.recover (line 174), which reverts with ECDSAInvalidSignature when ecrecover gives no address (ECDSA.sol 148-150, 173). Each recovered address must be a stored signer in ascending order (lines 175-176), and the weights must reach the quorum (line 180); then the nonce rises and the destination is called with the signed gasLimit (line 188). At the block the quorum is 2 and all 32 signers have weight 1 and no code. setSigners (138-142) requires msg.sender == the wallet, so signers, weights and quorum change only through an execute two signers sign; called directly it reverts. Under EIP-8151 a signer whose account has real code recovers to no address, so any execute carrying its signature reverts; the other 31 signers still reach the quorum. The wallet holds no ETH and no RLUSD; it holds RLUSD's burner role (hasRole at the block), and its nonce rose from 360 to 532 in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct, signature-free path for a signer: a signer sending execute with no signatures reverts on the quorum, and setSigners from a signer reverts; the contract has no other state-changing function (lines 89-191).
- Ruled out: an ERC-1271 path for signers with code: execute has only the ECDSA branch (line 174) and the source has no isValidSignature.
- Ruled out: signers already affected: all 32 signers have empty code at the block.
- Ruled out: a break with nobody migrating: the recovery gets all remaining gas and the signed gasLimit caps only the destination call (line 188); whether a sender's own gas limit is too tight under EIP-8151 is not measured here (no replay in the dossier) and would be a separate sender-gas-limits row.
- Ruled out: funds locked in the wallet: it holds no ETH and no RLUSD at the block.
- Ruled out: what the executes did: its DestinationCalled logs in blocks 25,790,999-26,438,999 are 171 RLUSD burn calls and one RLUSD transfer (answered by the reader from the logs).
- Ruled out: breaks-by-itself: the executor's transactions leave about 5,300 gas spare while each recovers two cold signers, so they may fail under EIP-8151 with nobody migrating; that is a separate sender-gas-limits row for this address (added by the reader on the refuter's objection), not this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
