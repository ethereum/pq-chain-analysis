---
id: multisign-a2eea193-rotate-signer-before-migrating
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
  address: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  name: MultiSign
  project: ripple
  code: verified
  code_url: https://etherscan.io/address/0xa2eea193444b16fe2d18cfe977aceeea6dd9c367#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2004665
  basis: held
activity: {}
impact: liveness
action: Replace a signer with setSigners, in an execute call that two signers sign, before that signer's account
  moves to real code.
evidence_level: source
checks:
- id: author
  source: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  file: src/contracts/MultiSign.sol
  line: 12
  has: '@custom:security-contact bugs@ripple.com'
  says: the wallet code is Ripple's MultiSign
  for:
  - notes
- id: exec
  source: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  file: src/contracts/MultiSign.sol
  lines:
  - 149
  - 152
  has: function execute(
  says: execute is the wallet's only way to act; it takes a list of signatures
  for:
  - what
- id: ecdsa
  source: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  file: src/contracts/MultiSign.sol
  line: 174
  has: address recovered = ECDSA.recover(digest, sigV[i], sigR[i], sigS[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ozrec
  source: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  file: lib/aave-address-book/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile and has no other branch
  for:
  - evidence-1
  - justification
  - what
- id: ozzero
  source: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  file: lib/aave-address-book/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 149
  - 151
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty recovery is an invalid signature, which reverts
  for:
  - what
- id: issigner
  source: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  file: src/contracts/MultiSign.sol
  line: 176
  has: require(isSigner[recovered], "Address recovered from signature is not a signer.");
  says: each recovered address must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: weigh
  source: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  file: src/contracts/MultiSign.sol
  lines:
  - 178
  - 180
  has: require(signatureWeights >= quorum, "Signature weights don't add up to the required quorum");
  says: the signers' weights must add up to the stored quorum
  for:
  - action
  - evidence-1
  - justification
  - what
- id: destcall
  source: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  file: src/contracts/MultiSign.sol
  line: 188
  has: '(success,) = destination.call{gas: gasLimit}(data);'
  says: after the check the wallet calls the signed destination; the signed gasLimit caps only that call
  for:
  - notes
- id: setsigners
  source: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  file: src/contracts/MultiSign.sol
  lines:
  - 138
  - 141
  has: require(msg.sender == address(this), "Only this contract can set signers after signature verification");
  says: setSigners runs only when the wallet calls itself, that is through execute
  for:
  - action
  - evidence-2
  - justification
- id: setwrite
  source: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  file: src/contracts/MultiSign.sol
  lines:
  - 117
  - 128
  has: signersArr = _signers;
  says: setSigners installs a new signer list, weights and quorum
  for:
  - action
  - evidence-2
  - justification
- id: direct-set
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: setSigners(address[],uint8[],uint256)()
  args:
  - - '0x0202E69c6aa94d5B34123d3EAE4aA5E104F569d2'
  - - 1
  - '1'
  from: '0x0202E69c6aa94d5B34123d3EAE4aA5E104F569d2'
  reverts_with: Only this contract can set signers after signature verification
  says: a signer calling setSigners directly is refused
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the wallet has no final ERC-1271 function
  for:
  - what
- id: no-1271-legacy
  selector: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the wallet has no legacy ERC-1271 function
  for:
  - what
- id: quorum
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: quorum()(uint256)
  is: '2'
  says: signer weights adding up to 2 are needed
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: signers
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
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
- id: nonce
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: nonce()(uint256)
  is: '27'
  says: the wallet has executed 27 transactions
  for:
  - notes
- id: bal
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  is: '2004777770000000000000000'
  says: the wallet holds 2,004,777.77 RLUSD
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  is: '0'
  says: the wallet holds no ETH
  for:
  - notes
- id: burner
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9667e80708b6eeeb0053fa0cca44e028ff548e2a9f029edfeac87c118b08b7c8'
  - '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  is: 'true'
  says: the wallet holds RLUSD's BURNER_ROLE
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: w1
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x0202e69c6aa94d5b34123d3eae4aa5e104f569d2'
  is: '1'
  says: signer 0x0202...69d2 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c1
  code: '0x0202e69c6aa94d5b34123d3eae4aa5e104f569d2'
  is: empty
  says: signer 0x0202...69d2 has no code
  for:
  - notes
- id: w2
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x05302281b1d4cfa8716dbb55bb3a4f3d1c101515'
  is: '1'
  says: signer 0x0530...1515 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c2
  code: '0x05302281b1d4cfa8716dbb55bb3a4f3d1c101515'
  is: empty
  says: signer 0x0530...1515 has no code
  for:
  - notes
- id: w3
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x053dacfbbc80ef8a0d09f2f9931d03554f246257'
  is: '1'
  says: signer 0x053d...6257 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c3
  code: '0x053dacfbbc80ef8a0d09f2f9931d03554f246257'
  is: empty
  says: signer 0x053d...6257 has no code
  for:
  - notes
- id: w4
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x131810c8c6dcd264c999b878555889fb2b13e4cb'
  is: '1'
  says: signer 0x1318...e4cb has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c4
  code: '0x131810c8c6dcd264c999b878555889fb2b13e4cb'
  is: empty
  says: signer 0x1318...e4cb has no code
  for:
  - notes
- id: w5
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x15b9812edb53d416a53743219b59dfe35593e79e'
  is: '1'
  says: signer 0x15b9...e79e has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c5
  code: '0x15b9812edb53d416a53743219b59dfe35593e79e'
  is: empty
  says: signer 0x15b9...e79e has no code
  for:
  - notes
- id: w6
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x16ad0ca127e6f1695a90e1ba607854de479ea9a0'
  is: '1'
  says: signer 0x16ad...a9a0 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c6
  code: '0x16ad0ca127e6f1695a90e1ba607854de479ea9a0'
  is: empty
  says: signer 0x16ad...a9a0 has no code
  for:
  - notes
- id: w7
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x195ce8a62d7663f242fad91b1d9f9d62c6d380c2'
  is: '1'
  says: signer 0x195c...80c2 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c7
  code: '0x195ce8a62d7663f242fad91b1d9f9d62c6d380c2'
  is: empty
  says: signer 0x195c...80c2 has no code
  for:
  - notes
- id: w8
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x243623fa9e049c1ee0a3be683d93550aa907a226'
  is: '1'
  says: signer 0x2436...a226 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c8
  code: '0x243623fa9e049c1ee0a3be683d93550aa907a226'
  is: empty
  says: signer 0x2436...a226 has no code
  for:
  - notes
- id: w9
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x2b3be65beb6f7572e0f9e94db5b9df16d1b1e651'
  is: '1'
  says: signer 0x2b3b...e651 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c9
  code: '0x2b3be65beb6f7572e0f9e94db5b9df16d1b1e651'
  is: empty
  says: signer 0x2b3b...e651 has no code
  for:
  - notes
- id: w10
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x2cca7cb3141b08883dbc7a8fbe5cc65a9db7d8a7'
  is: '1'
  says: signer 0x2cca...d8a7 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c10
  code: '0x2cca7cb3141b08883dbc7a8fbe5cc65a9db7d8a7'
  is: empty
  says: signer 0x2cca...d8a7 has no code
  for:
  - notes
- id: w11
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x2eb17005fa381d0eac55e43acadf276a7f93e187'
  is: '1'
  says: signer 0x2eb1...e187 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c11
  code: '0x2eb17005fa381d0eac55e43acadf276a7f93e187'
  is: empty
  says: signer 0x2eb1...e187 has no code
  for:
  - notes
- id: w12
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x3201f381b557b28a8b7c7e63d7be0597f2e36b6b'
  is: '1'
  says: signer 0x3201...6b6b has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c12
  code: '0x3201f381b557b28a8b7c7e63d7be0597f2e36b6b'
  is: empty
  says: signer 0x3201...6b6b has no code
  for:
  - notes
- id: w13
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x3d3c74bba09554e6c9960d541e3e2815f892d6b2'
  is: '1'
  says: signer 0x3d3c...d6b2 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c13
  code: '0x3d3c74bba09554e6c9960d541e3e2815f892d6b2'
  is: empty
  says: signer 0x3d3c...d6b2 has no code
  for:
  - notes
- id: w14
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x422a428af79dafc0203869604ef247b23cef2f84'
  is: '1'
  says: signer 0x422a...2f84 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c14
  code: '0x422a428af79dafc0203869604ef247b23cef2f84'
  is: empty
  says: signer 0x422a...2f84 has no code
  for:
  - notes
- id: w15
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x429ac8b23e2d81387effb38de58ad0e1356d19c1'
  is: '1'
  says: signer 0x429a...19c1 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c15
  code: '0x429ac8b23e2d81387effb38de58ad0e1356d19c1'
  is: empty
  says: signer 0x429a...19c1 has no code
  for:
  - notes
- id: w16
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x4668bd74a171879c86cce0bda355195ab2d202e2'
  is: '1'
  says: signer 0x4668...02e2 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c16
  code: '0x4668bd74a171879c86cce0bda355195ab2d202e2'
  is: empty
  says: signer 0x4668...02e2 has no code
  for:
  - notes
- id: w17
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x728e96ad32132471735ab7819ed099cd1f41036b'
  is: '1'
  says: signer 0x728e...036b has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c17
  code: '0x728e96ad32132471735ab7819ed099cd1f41036b'
  is: empty
  says: signer 0x728e...036b has no code
  for:
  - notes
- id: w18
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x7458967dbbd70d5fa643f088340bd4326974e955'
  is: '1'
  says: signer 0x7458...e955 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c18
  code: '0x7458967dbbd70d5fa643f088340bd4326974e955'
  is: empty
  says: signer 0x7458...e955 has no code
  for:
  - notes
- id: w19
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x76634e26dde2d01962c3857aad89650e58fb2bcf'
  is: '1'
  says: signer 0x7663...2bcf has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c19
  code: '0x76634e26dde2d01962c3857aad89650e58fb2bcf'
  is: empty
  says: signer 0x7663...2bcf has no code
  for:
  - notes
- id: w20
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x7701cd6e62e9c25b9b4fd41612298f1fac25348f'
  is: '1'
  says: signer 0x7701...348f has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c20
  code: '0x7701cd6e62e9c25b9b4fd41612298f1fac25348f'
  is: empty
  says: signer 0x7701...348f has no code
  for:
  - notes
- id: w21
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x893ae7f682c62df584ef1a22b508d866d871e8c4'
  is: '1'
  says: signer 0x893a...e8c4 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c21
  code: '0x893ae7f682c62df584ef1a22b508d866d871e8c4'
  is: empty
  says: signer 0x893a...e8c4 has no code
  for:
  - notes
- id: w22
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x9c036a73ad9e788a49504d590c40cf3692cba661'
  is: '1'
  says: signer 0x9c03...a661 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c22
  code: '0x9c036a73ad9e788a49504d590c40cf3692cba661'
  is: empty
  says: signer 0x9c03...a661 has no code
  for:
  - notes
- id: w23
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0x9d4a75310f713a580541c0c94e0e1792493a076a'
  is: '1'
  says: signer 0x9d4a...076a has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c23
  code: '0x9d4a75310f713a580541c0c94e0e1792493a076a'
  is: empty
  says: signer 0x9d4a...076a has no code
  for:
  - notes
- id: w24
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0xa7471bd513fd220ed959a05e80369534261e7fea'
  is: '1'
  says: signer 0xa747...7fea has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c24
  code: '0xa7471bd513fd220ed959a05e80369534261e7fea'
  is: empty
  says: signer 0xa747...7fea has no code
  for:
  - notes
- id: w25
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0xa7a60679b2b345a93e142cd825b04afa186e6559'
  is: '1'
  says: signer 0xa7a6...6559 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c25
  code: '0xa7a60679b2b345a93e142cd825b04afa186e6559'
  is: empty
  says: signer 0xa7a6...6559 has no code
  for:
  - notes
- id: w26
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0xac7d50a18b0b5a542b30c6136387eb70e3faba64'
  is: '1'
  says: signer 0xac7d...ba64 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c26
  code: '0xac7d50a18b0b5a542b30c6136387eb70e3faba64'
  is: empty
  says: signer 0xac7d...ba64 has no code
  for:
  - notes
- id: w27
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0xb08648a45bfe2d7c888a7486d242d8a634583848'
  is: '1'
  says: signer 0xb086...3848 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c27
  code: '0xb08648a45bfe2d7c888a7486d242d8a634583848'
  is: empty
  says: signer 0xb086...3848 has no code
  for:
  - notes
- id: w28
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0xb44895320536bd35a0e81b4158c9d4b6598d407e'
  is: '1'
  says: signer 0xb448...407e has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c28
  code: '0xb44895320536bd35a0e81b4158c9d4b6598d407e'
  is: empty
  says: signer 0xb448...407e has no code
  for:
  - notes
- id: w29
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0xbedd5b63a7619744822e0d77b015f792a7a26027'
  is: '1'
  says: signer 0xbedd...6027 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c29
  code: '0xbedd5b63a7619744822e0d77b015f792a7a26027'
  is: empty
  says: signer 0xbedd...6027 has no code
  for:
  - notes
- id: w30
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0xd324dd7f49eee3bbe58dea6ebc49e4f43a0ee3b3'
  is: '1'
  says: signer 0xd324...e3b3 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c30
  code: '0xd324dd7f49eee3bbe58dea6ebc49e4f43a0ee3b3'
  is: empty
  says: signer 0xd324...e3b3 has no code
  for:
  - notes
- id: w31
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0xde8adb41ffbbfad6c748d4f8be587de4b500e9fe'
  is: '1'
  says: signer 0xde8a...e9fe has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c31
  code: '0xde8adb41ffbbfad6c748d4f8be587de4b500e9fe'
  is: empty
  says: signer 0xde8a...e9fe has no code
  for:
  - notes
- id: w32
  call: '0xa2eea193444b16fe2d18cfe977aceeea6dd9c367'
  fn: signerWeight(address)(uint8)
  args:
  - '0xec699bee3c011ba2ec026e4a377c6cd354d91bc6'
  is: '1'
  says: signer 0xec69...1bc6 has weight 1
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: c32
  code: '0xec699bee3c011ba2ec026e4a377c6cd354d91bc6'
  is: empty
  says: signer 0xec69...1bc6 has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a2eea193, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (copy in use of the Ripple MultiSign at 0xb60f...aca2a). Holds 2,004,777.77
    RLUSD and RLUSD''s BURNER_ROLE; same 32 weight-1 signers as 0xd48e...dd68 (none with code), quorum 2; ECDSA
    only, no signature-free path (direct setSigners reverts, execute needs the quorum). INFORMATIONAL PQ-17 rotate
    notice, impact liveness; a rotated signer must be replaced in both wallets (noted in ruled_out). whose left
    not established. Refuter agreed with no objection; reader read the sheet. Reader''s later correction (no other
    change): the justification said ''Breaks only if a signer''s account takes real code'', too absolute beside
    the sender-gas-limits issues found on these wallets; now ''A signer''s key stops counting once its account takes
    real code; any two other signers can replace that signer first.'' Resubmitted ACCEPTED.'
related: []
---

## What happens

This wallet holds 2,004,777.77 RLUSD and RLUSD's burner role; it acts only when two of its 32 signers sign with ECDSA. A signer whose account takes real code can no longer sign; an EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0xa2eea193444b16fe2d18cfe977aceeea6dd9c367#code) recovers each signature with ECDSA, requires a stored signer and weights adding up to 2; all 32 signers weigh 1.
- [setSigners](https://etherscan.io/address/0xa2eea193444b16fe2d18cfe977aceeea6dd9c367#code) changes the signers only when the wallet calls itself through execute, which two signers must sign.

## Reviewer notes

### Mechanism

execute (MultiSign.sol lines 149-191) requires executor == msg.sender, builds an EIP-712 digest over destination, data, nonce, executor and gasLimit, and recovers each (v, r, s) with OpenZeppelin ECDSA.recover (line 174), which calls the ecrecover precompile (ECDSA.sol line 148) and reverts on an empty result (lines 149-151, 172-173). Each recovered address must be a stored signer, in ascending order (lines 175-176), and the weights must reach the quorum (line 180). Then the nonce rises and the wallet calls the signed destination with the signed gasLimit (line 188). At the block the wallet has 32 signers of weight 1 each and a quorum of 2, its nonce is 27, it holds 2,004,777.77 RLUSD and no ETH, and RLUSD grants it BURNER_ROLE. setSigners (lines 138-142) requires msg.sender == address(this), so the signer set changes only through an execute call that two signers sign; it rewrites the list, weights and quorum (lines 102-129). Under EIP-8151 a signer whose account has real code recovers to nothing, ECDSA.recover reverts, and an execute that includes that signature fails; the other 31 signers, weight 31, still reach the quorum of 2, so one unprepared signer does not stop the wallet. The wallet has no other function that moves tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct, signature-free path for signers (which would make this a lost signed shortcut): execute has no branch on the caller being a signer (lines 149-191), and a signer calling setSigners directly is refused.
- Ruled out: an ERC-1271 path for signers with code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the wallet's code, and ECDSA.recover has only the ecrecover branch.
- Ruled out: signers already affected: all 32 signers have empty code at the block.
- Ruled out: a gas amount fixed in the code: the recovery runs in the transaction's own gas, and the signed gasLimit caps only the destination call (line 188). Whether a real execute fails on its sender's gas limit under EIP-8151 is the separate sender-gas-limits issue; it is not judged here.
- Ruled out: other copies: the same source runs at 0xb60fa2ad48959c016fb7545d045aeb60086aca2a (unused) and 0xd48ede10152fcad67621fc5a6ae30b5b79fedd68; each is its own row with its own signers and holdings. At the block this wallet has the same 32 signers and quorum as 0xd48ede10152fcad67621fc5a6ae30b5b79fedd68, so a signer that rotates must be replaced in both.
- Ruled out: whose money: nothing read shows whether the RLUSD belongs to Ripple or to its customers (the wallet holds the burner role); whose is left empty.
- Ruled out: the signers' quantum exposure (forgeable ECDSA keys) is a separate wallet-owner-keys issue, not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
