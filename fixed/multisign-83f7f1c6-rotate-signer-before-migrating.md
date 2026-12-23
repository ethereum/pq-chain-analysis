---
id: multisign-83f7f1c6-rotate-signer-before-migrating
format: 2
title: 'RLUSD pauser and clawbacker multisig: replace a signer before it takes real code'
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
  address: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  name: MultiSign
  project: ripple
  code: verified
  code_url: https://etherscan.io/address/0x83f7f1c6a1547afe2841943f428cf6ff28541fa9#code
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
  source: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  file: src/contracts/MultiSign.sol
  line: 12
  has: '@custom:security-contact bugs@ripple.com'
  says: the verified source names Ripple's security contact
  for:
  - what
- id: ecdsa
  source: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  file: src/contracts/MultiSign.sol
  line: 174
  has: address recovered = ECDSA.recover(digest, sigV[i], sigR[i], sigS[i]);
  says: execute recovers every signature with ECDSA; there is no other branch
  for:
  - evidence-1
  - justification
  - what
- id: issigner
  source: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  file: src/contracts/MultiSign.sol
  line: 176
  has: require(isSigner[recovered], "Address recovered from signature is not a signer.");
  says: each recovered address must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: quorumreq
  source: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  file: src/contracts/MultiSign.sol
  line: 180
  has: require(signatureWeights >= quorum, "Signature weights don't add up to the required quorum");
  says: the signers' weights must add up to the quorum before the call runs
  for:
  - evidence-1
  - what
- id: destcall
  source: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  file: src/contracts/MultiSign.sol
  line: 188
  has: '(success,) = destination.call{gas: gasLimit}(data);'
  says: the signed call goes to the destination; the signed gas limit caps only that call
  for:
  - notes
- id: ozzero
  source: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  file: lib/aave-address-book/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a recovery that gives no address is an invalid signature
  for:
  - what
- id: ozrevert
  source: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  file: lib/aave-address-book/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature, so the whole execute reverts
  for:
  - what
- id: setsig
  source: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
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
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: setSigners(address[],uint8[],uint256)()
  args:
  - - '0x11b0d208078929f29301c792a174e9089ba75d4d'
  - - 1
  - '1'
  from: '0x11b0d208078929f29301c792a174e9089ba75d4d'
  reverts_with: Only this contract can set signers after signature verification
  says: a signer calling setSigners directly is refused
  for:
  - action
  - evidence-2
  - what
- id: direct-exec
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: execute(uint8[],bytes32[],bytes32[],address,address,uint256,bytes)()
  args:
  - []
  - []
  - []
  - '0x11b0d208078929f29301c792a174e9089ba75d4d'
  - '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  - '100000'
  - 0x
  from: '0x11b0d208078929f29301c792a174e9089ba75d4d'
  reverts_with: Signature weights don't add up to the required quorum
  says: a signer sending execute itself without signatures is refused
  for:
  - what
- id: quorum
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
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
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signers()(address[])
  is:
  - '0x11b0d208078929f29301c792a174e9089ba75d4d'
  - '0x17d3ecd86e376044f00fcd5c4bc43749f3de5ea4'
  - '0x1e88672935a5aec6222d4cdcf1a1e210eda7361a'
  - '0x2a9c75e762e2f393d8113d4a7e0ec79b755d73a3'
  - '0x2abbee8057bbb0c3a3aa02e7b6a976359c120e26'
  - '0x46eb68d9ea5f69cd56b062898ae0b393fc4ccaf6'
  - '0x47501bae03f42c8d4259af144a1f21cd2601d53f'
  - '0x56ac1f1cefb46dd3ac6def85f5be834317ef454a'
  - '0x60b003b2d29e4be008b74d2226e19209988202ad'
  - '0x7637f782f804a5329f67f50512e46719671dc200'
  - '0x7bb2161de41fa3232b58c724196e34b2c4ea8a3b'
  - '0x9b56efce49d90f14b5193ed44ed0f148022fe1e2'
  - '0xa50b04d5ca1f13b40a2f240190917aea87f5c700'
  - '0xa63def7782e861a5ebc8de1df76d13e3bf752927'
  - '0xa7cdd27bfcf37c286d1ae06467617112be94a3b5'
  - '0xb87e323640254eb30f6795d9bd460071bb744986'
  - '0xc79fa305021646da887a8a783aabf6772eecff97'
  - '0xd57daf66f12e63fccb36f83c0868356ba43f27ad'
  - '0xd8e1af528960ed42c29bd9d3aa01b241235d2078'
  - '0xe25ad568ee4ad9dc4d7789bad1008704909e89e7'
  - '0xea23cc32e2eb009a0623c5faf8070bb32445fdc9'
  - '0xf6577230629e96bbd48f7370b1ef914090fb5843'
  - '0xff9c35fbca093bdf0d589f4b407c9e33bdb6f1ea'
  says: the wallet has 23 signers
  for:
  - justification
  - what
- id: w1
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0x11b0d208078929f29301c792a174e9089ba75d4d'
  is: '1'
  says: signer 0x11b0…5d4d has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w2
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0x17d3ecd86e376044f00fcd5c4bc43749f3de5ea4'
  is: '1'
  says: signer 0x17d3…5ea4 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w3
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0x1e88672935a5aec6222d4cdcf1a1e210eda7361a'
  is: '1'
  says: signer 0x1e88…361a has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w4
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0x2a9c75e762e2f393d8113d4a7e0ec79b755d73a3'
  is: '1'
  says: signer 0x2a9c…73a3 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w5
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0x2abbee8057bbb0c3a3aa02e7b6a976359c120e26'
  is: '1'
  says: signer 0x2abb…0e26 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w6
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0x46eb68d9ea5f69cd56b062898ae0b393fc4ccaf6'
  is: '1'
  says: signer 0x46eb…caf6 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w7
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0x47501bae03f42c8d4259af144a1f21cd2601d53f'
  is: '1'
  says: signer 0x4750…d53f has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w8
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0x56ac1f1cefb46dd3ac6def85f5be834317ef454a'
  is: '1'
  says: signer 0x56ac…454a has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w9
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0x60b003b2d29e4be008b74d2226e19209988202ad'
  is: '1'
  says: signer 0x60b0…02ad has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w10
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0x7637f782f804a5329f67f50512e46719671dc200'
  is: '1'
  says: signer 0x7637…c200 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w11
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0x7bb2161de41fa3232b58c724196e34b2c4ea8a3b'
  is: '1'
  says: signer 0x7bb2…8a3b has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w12
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0x9b56efce49d90f14b5193ed44ed0f148022fe1e2'
  is: '1'
  says: signer 0x9b56…e1e2 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w13
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0xa50b04d5ca1f13b40a2f240190917aea87f5c700'
  is: '1'
  says: signer 0xa50b…c700 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w14
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0xa63def7782e861a5ebc8de1df76d13e3bf752927'
  is: '1'
  says: signer 0xa63d…2927 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w15
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0xa7cdd27bfcf37c286d1ae06467617112be94a3b5'
  is: '1'
  says: signer 0xa7cd…a3b5 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w16
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0xb87e323640254eb30f6795d9bd460071bb744986'
  is: '1'
  says: signer 0xb87e…4986 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w17
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0xc79fa305021646da887a8a783aabf6772eecff97'
  is: '1'
  says: signer 0xc79f…ff97 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w18
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0xd57daf66f12e63fccb36f83c0868356ba43f27ad'
  is: '1'
  says: signer 0xd57d…27ad has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w19
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0xd8e1af528960ed42c29bd9d3aa01b241235d2078'
  is: '1'
  says: signer 0xd8e1…2078 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w20
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0xe25ad568ee4ad9dc4d7789bad1008704909e89e7'
  is: '1'
  says: signer 0xe25a…89e7 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w21
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0xea23cc32e2eb009a0623c5faf8070bb32445fdc9'
  is: '1'
  says: signer 0xea23…fdc9 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w22
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0xf6577230629e96bbd48f7370b1ef914090fb5843'
  is: '1'
  says: signer 0xf657…5843 has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: w23
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: signerWeight(address)(uint8)
  args:
  - '0xff9c35fbca093bdf0d589f4b407c9e33bdb6f1ea'
  is: '1'
  says: signer 0xff9c…f1ea has weight 1
  for:
  - evidence-2
  - justification
  - what
- id: c1
  code: '0x11b0d208078929f29301c792a174e9089ba75d4d'
  is: empty
  says: signer 0x11b0…5d4d has no code
  for:
  - notes
- id: c2
  code: '0x17d3ecd86e376044f00fcd5c4bc43749f3de5ea4'
  is: empty
  says: signer 0x17d3…5ea4 has no code
  for:
  - notes
- id: c3
  code: '0x1e88672935a5aec6222d4cdcf1a1e210eda7361a'
  is: empty
  says: signer 0x1e88…361a has no code
  for:
  - notes
- id: c4
  code: '0x2a9c75e762e2f393d8113d4a7e0ec79b755d73a3'
  is: empty
  says: signer 0x2a9c…73a3 has no code
  for:
  - notes
- id: c5
  code: '0x2abbee8057bbb0c3a3aa02e7b6a976359c120e26'
  is: empty
  says: signer 0x2abb…0e26 has no code
  for:
  - notes
- id: c6
  code: '0x46eb68d9ea5f69cd56b062898ae0b393fc4ccaf6'
  is: empty
  says: signer 0x46eb…caf6 has no code
  for:
  - notes
- id: c7
  code: '0x47501bae03f42c8d4259af144a1f21cd2601d53f'
  is: empty
  says: signer 0x4750…d53f has no code
  for:
  - notes
- id: c8
  code: '0x56ac1f1cefb46dd3ac6def85f5be834317ef454a'
  is: empty
  says: signer 0x56ac…454a has no code
  for:
  - notes
- id: c9
  code: '0x60b003b2d29e4be008b74d2226e19209988202ad'
  is: empty
  says: signer 0x60b0…02ad has no code
  for:
  - notes
- id: c10
  code: '0x7637f782f804a5329f67f50512e46719671dc200'
  is: empty
  says: signer 0x7637…c200 has no code
  for:
  - notes
- id: c11
  code: '0x7bb2161de41fa3232b58c724196e34b2c4ea8a3b'
  is: empty
  says: signer 0x7bb2…8a3b has no code
  for:
  - notes
- id: c12
  code: '0x9b56efce49d90f14b5193ed44ed0f148022fe1e2'
  is: empty
  says: signer 0x9b56…e1e2 has no code
  for:
  - notes
- id: c13
  code: '0xa50b04d5ca1f13b40a2f240190917aea87f5c700'
  is: empty
  says: signer 0xa50b…c700 has no code
  for:
  - notes
- id: c14
  code: '0xa63def7782e861a5ebc8de1df76d13e3bf752927'
  is: empty
  says: signer 0xa63d…2927 has no code
  for:
  - notes
- id: c15
  code: '0xa7cdd27bfcf37c286d1ae06467617112be94a3b5'
  is: empty
  says: signer 0xa7cd…a3b5 has no code
  for:
  - notes
- id: c16
  code: '0xb87e323640254eb30f6795d9bd460071bb744986'
  is: empty
  says: signer 0xb87e…4986 has no code
  for:
  - notes
- id: c17
  code: '0xc79fa305021646da887a8a783aabf6772eecff97'
  is: empty
  says: signer 0xc79f…ff97 has no code
  for:
  - notes
- id: c18
  code: '0xd57daf66f12e63fccb36f83c0868356ba43f27ad'
  is: empty
  says: signer 0xd57d…27ad has no code
  for:
  - notes
- id: c19
  code: '0xd8e1af528960ed42c29bd9d3aa01b241235d2078'
  is: empty
  says: signer 0xd8e1…2078 has no code
  for:
  - notes
- id: c20
  code: '0xe25ad568ee4ad9dc4d7789bad1008704909e89e7'
  is: empty
  says: signer 0xe25a…89e7 has no code
  for:
  - notes
- id: c21
  code: '0xea23cc32e2eb009a0623c5faf8070bb32445fdc9'
  is: empty
  says: signer 0xea23…fdc9 has no code
  for:
  - notes
- id: c22
  code: '0xf6577230629e96bbd48f7370b1ef914090fb5843'
  is: empty
  says: signer 0xf657…5843 has no code
  for:
  - notes
- id: c23
  code: '0xff9c35fbca093bdf0d589f4b407c9e33bdb6f1ea'
  is: empty
  says: signer 0xff9c…f1ea has no code
  for:
  - notes
- id: pauser-id
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: PAUSER_ROLE()(bytes32)
  is: '0x539440820030c4994db4e31b6b800deafd503688728f932addfe7a410515c14c'
  says: RLUSD's PAUSER_ROLE identifier
  for:
  - evidence-3
  - what
- id: pauser
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x539440820030c4994db4e31b6b800deafd503688728f932addfe7a410515c14c'
  - '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  is: true
  says: the wallet holds RLUSD's PAUSER_ROLE
  for:
  - evidence-3
  - what
- id: clawbacker-id
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: CLAWBACKER_ROLE()(bytes32)
  is: '0x715bacafb7a853b9b91b59ae724920a9eb0c006c5b318ac393fa1bc8974edd98'
  says: RLUSD's CLAWBACKER_ROLE identifier
  for:
  - evidence-3
  - what
- id: clawbacker
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x715bacafb7a853b9b91b59ae724920a9eb0c006c5b318ac393fa1bc8974edd98'
  - '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  is: true
  says: the wallet holds RLUSD's CLAWBACKER_ROLE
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
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: nonce()(uint256)
  is: '71'
  says: the wallet has run 71 executes
  for:
  - evidence-3
- id: nonce-then
  call: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  fn: nonce()(uint256)
  at: 25790999
  is: '44'
  says: it had run 44 at block 25,790,999, 90 days earlier
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  is: '0'
  says: the wallet holds no ETH
  for:
  - notes
- id: rlusd-bal
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: balanceOf(address)(uint256)
  args:
  - '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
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
  logs: '0x83f7f1c6a1547afe2841943f428cf6ff28541fa9'
  topic: '0x12755f149014f092798e7a1dcebf8826377f7885d03bd09cba554d56703788f7'
  from: 25790999
  to: 26438999
  count: 27
  has: 8292bb45bf1ee4d140127049757c2e0ff06317ed
  says: the wallet's executes made 27 destination calls in the 90 days to the block, to RLUSD among others
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-83f7f1c6, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (copy in use of the Ripple MultiSign at 0xb60f...aca2a). Holds RLUSD''s
    PAUSER_ROLE and CLAWBACKER_ROLE and nothing priced; 23 weight-1 EOA signers, quorum 2; ECDSA only, no signature-free
    path. INFORMATIONAL PQ-17 rotate notice, impact liveness. Reader answered the author''s logs question: its DestinationCalled
    logs in the 90 days are 24 RLUSD pauseAccounts calls, 2 unpauseAccount calls and one setSigners on itself (matching
    nonce 44 -> 71); added the logs check and removed the question, so the card is confirmed. Refuter agreed with
    no objection. Reader''s later correction (no other change): the justification said ''Breaks only if a signer''s
    account takes real code'', too absolute beside the sender-gas-limits issues found on these wallets; now ''A
    signer''s key stops counting once its account takes real code; any two other signers can replace that signer
    first.'' Resubmitted ACCEPTED.'
related: []
---

## What happens

This Ripple multisig holds RLUSD's pauser and clawbacker roles and runs a call when two of its 23 signers sign with ECDSA; a signer cannot approve directly. A signer whose account takes real code makes every execute it signs revert; an EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0x83f7f1c6a1547afe2841943f428cf6ff28541fa9#code) recovers each signature with ECDSA, requires a stored signer and a total weight of at least the quorum, 2.
- [setSigners](https://etherscan.io/address/0x83f7f1c6a1547afe2841943f428cf6ff28541fa9#code) replaces signers only when the wallet calls itself, through an execute that two signers sign.
- [RLUSD](https://etherscan.io/address/0x8292bb45bf1ee4d140127049757c2e0ff06317ed#code) lists this wallet in its pauser and clawbacker roles; the wallet ran 27 executes in the 90 days to block 26,438,999.

## Reviewer notes

### Mechanism

execute (MultiSign.sol 149-191) requires executor == msg.sender (line 155), hashes the destination, data, nonce, executor and gasLimit under EIP-712, and for each signature calls OpenZeppelin ECDSA.recover (line 174), which reverts with ECDSAInvalidSignature when ecrecover gives no address (ECDSA.sol 148-150, 173). Each recovered address must be a stored signer in ascending order (lines 175-176), and the weights must reach the quorum (line 180); then the nonce rises and the destination is called with the signed gasLimit (line 188). At the block the quorum is 2 and all 23 signers have weight 1 and no code. setSigners (138-142) requires msg.sender == the wallet, so signers, weights and quorum change only through an execute two signers sign; called directly it reverts. Under EIP-8151 a signer whose account has real code recovers to no address, so any execute carrying its signature reverts; the other 22 signers still reach the quorum. The wallet holds no ETH and no RLUSD; it holds RLUSD's pauser and clawbacker roles (hasRole at the block), and its nonce rose from 44 to 71 in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct, signature-free path for a signer: a signer sending execute with no signatures reverts on the quorum, and setSigners from a signer reverts; the contract has no other state-changing function (lines 89-191).
- Ruled out: an ERC-1271 path for signers with code: execute has only the ECDSA branch (line 174) and the source has no isValidSignature.
- Ruled out: signers already affected: all 23 signers have empty code at the block.
- Ruled out: a break with nobody migrating: the recovery gets all remaining gas and the signed gasLimit caps only the destination call (line 188); whether a sender's own gas limit is too tight under EIP-8151 is not measured here (no replay in the dossier) and would be a separate sender-gas-limits row.
- Ruled out: funds locked in the wallet: it holds no ETH and no RLUSD at the block.
- Ruled out: what the executes did: its DestinationCalled logs in blocks 25,790,999-26,438,999 are 24 RLUSD pauseAccounts calls, 2 unpauseAccount calls and one setSigners call on itself (answered by the reader from the logs).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
