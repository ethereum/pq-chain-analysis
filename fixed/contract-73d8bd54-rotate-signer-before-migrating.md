---
id: contract-73d8bd54-rotate-signer-before-migrating
format: 2
title: Vault withdrawal and ERC-1271 keys must rotate before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signing key's account takes real code; the live role manager can grant the signer
  role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  code: bytecode
  code_url: https://etherscan.io/address/0x73d8bd54f7cf5fab43fe4ef40a62d390644946db#code
  proxy_of: '0x239a2cfccf089ef3228ffdfe2fec557e71b1c139'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 108
  basis: held
activity: {}
impact: liveness
action: 'Role manager 0x3875…b420: grant the signer role to a new key and revoke 0xb8592300…89cb, and move the ERC-1271
  role off 0x731c…6cf2.'
evidence_level: bytecode
checks:
- id: proxy-impl
  storage: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000239a2cfccf089ef3228ffdfe2fec557e71b1c139'
  says: at the block the proxy runs implementation 0x239a2cfc...c139
  for:
  - notes
- id: sel
  bytecode: '0x239a2cfccf089ef3228ffdfe2fec557e71b1c139'
  has: 635b848082
  says: the implementation has the signed withdrawal 0x5b848082
  for:
  - what
- id: body-caller
  bytecode: '0x239a2cfccf089ef3228ffdfe2fec557e71b1c139'
  has: 5b346103e957610d5536610cf2565b91610d64969596949394612b6056
  says: withdrawal 0x5b848082 first runs the caller check at 0x2b60
  for:
  - evidence-1
  - what
- id: caller-role
  bytecode: '0x239a2cfccf089ef3228ffdfe2fec557e71b1c139'
  has: 5b335f9081527f5ec2739e5d83ac0ee57f9f9a8bc0de261073ceffe84d59692a58d0a7bbee3e3260
  says: the caller check reads the caller's flag for relayer role 0x39ba2c7e
  for:
  - evidence-1
  - what
- id: body-recover
  bytecode: '0x239a2cfccf089ef3228ffdfe2fec557e71b1c139'
  has: 5b9061308a565b7fab07180eea02ced986ac2d34ac03e12937a24bfab014fbebbc0d675e364e80a1
  says: the withdrawal recovers the signer (0x308a), then looks it up under signer role 0xab07180e
  for:
  - evidence-1
  - what
- id: rolemap
  bytecode: '0x239a2cfccf089ef3228ffdfe2fec557e71b1c139'
  has: 7f078a9a892704feeecd5bc26a447a49243d435c81d3ab18d2f20489a2f8a81cb3
  says: the recovered address must hold signer role 0xab07180e, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x239a2cfccf089ef3228ffdfe2fec557e71b1c139'
  has: 606082015282805260015afa15612f8157
  says: the recovery is ecrecover, a STATICCALL to address 1
  for:
  - evidence-1
  - what
- id: zero-revert
  bytecode: '0x239a2cfccf089ef3228ffdfe2fec557e71b1c139'
  has: 5b60018103613a8b5763f645eedf60e01b5f5260045ffd
  says: a recovery that returns no address reverts with ECDSAInvalidSignature
  for:
  - what
- id: no-1271
  bytecode: '0x239a2cfccf089ef3228ffdfe2fec557e71b1c139'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x239a2cfccf089ef3228ffdfe2fec557e71b1c139'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature selector
  for:
  - what
- id: signer-count
  call: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  data: '0xca15c873ab07180eea02ced986ac2d34ac03e12937a24bfab014fbebbc0d675e364e80a1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: exactly one account holds the signer role
  for:
  - what
- id: signer
  call: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  data: '0x9010d07cab07180eea02ced986ac2d34ac03e12937a24bfab014fbebbc0d675e364e80a10000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000b8592300104eec418633cf5801f1f095e64489cb'
  says: the signer role holder is 0xb8592300...89cb
  for:
  - action
  - what
- id: signer-code
  code: '0xb8592300104eec418633cf5801f1f095e64489cb'
  is: empty
  says: the signer key has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0xb8592300104eec418633cf5801f1f095e64489cb'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: relayer-count
  call: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  data: '0xca15c87339ba2c7e84b6d94350b0167bb3d872a8c3c981ee0b9746fbaa23ef1d87c8e2fc'
  is: '0x00000000000000000000000000000000000000000000000000000000000000cb'
  says: 203 accounts hold the relayer role that may send signed withdrawals
  for:
  - what
- id: rel-role
  call: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  data: '0x91d1485439ba2c7e84b6d94350b0167bb3d872a8c3c981ee0b9746fbaa23ef1d87c8e2fc0000000000000000000000000fd94538f6bf43a10d18f67e3b1f5195214e1000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x0fd94538...1000 holds the relayer role
  for:
  - evidence-2
- id: signer-not-rel
  call: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  data: '0x91d1485439ba2c7e84b6d94350b0167bb3d872a8c3c981ee0b9746fbaa23ef1d87c8e2fc000000000000000000000000b8592300104eec418633cf5801f1f095e64489cb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer key does not hold the relayer role, so it cannot send withdrawals itself
  for:
  - notes
- id: mgr
  call: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  data: '0x9010d07cdf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec420000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000003875dab8b4b082e1158ade53bc839f91d84cb420'
  says: role manager role 0xdf8b4c52 is held by 0x3875dab8...b420
  for:
  - action
  - what
- id: mgr-count
  call: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  data: '0xca15c873df8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: one account holds the role manager role
  for:
  - notes
- id: mgr-code
  code: '0x3875dab8b4b082e1158ade53bc839f91d84cb420'
  is: empty
  says: the role manager has no code
  for:
  - notes
- id: mgr-nonce
  nonce: '0x3875dab8b4b082e1158ade53bc839f91d84cb420'
  is: 35
  says: the role manager has nonce 35, a live key
  for:
  - justification
- id: grant-mgr
  call: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  data: '0x2f2ff15dab07180eea02ced986ac2d34ac03e12937a24bfab014fbebbc0d675e364e80a10000000000000000000000001111111111111111111111111111111111111111'
  from: '0x3875dab8b4b082e1158ade53bc839f91d84cb420'
  is: 0x
  says: the role manager can grant the signer role to a new key
  for:
  - action
  - justification
  - what
- id: revoke-mgr
  call: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  data: '0xd547741fab07180eea02ced986ac2d34ac03e12937a24bfab014fbebbc0d675e364e80a1000000000000000000000000b8592300104eec418633cf5801f1f095e64489cb'
  from: '0x3875dab8b4b082e1158ade53bc839f91d84cb420'
  is: 0x
  says: the role manager can revoke the current signer key
  for:
  - action
- id: grant-other
  call: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  data: '0x2f2ff15dab07180eea02ced986ac2d34ac03e12937a24bfab014fbebbc0d675e364e80a10000000000000000000000001111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another address cannot grant the signer role
  for:
  - notes
- id: tx-signed
  tx: '0xa988de63213cfacdc1d0609ebc77b34eb76ab53d3512040edda1cb71c28a1c48'
  to: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  ok: true
  says: a real signed withdrawal sent to the proxy by a relayer succeeded
  for:
  - evidence-2
- id: withdraw-logs
  logs: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  topic: '0xc4ec1d2b2b579e03564a104aa7ea986604e0700459a8daeac6af40c9a6a0432e'
  from: 26437000
  to: 26438999
  count: 2
  says: two signed withdrawals paid out in the 2,000 blocks to the block
  for:
  - what
- id: not-paused
  call: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  data: '0x5c975abb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the vault is not paused at the block
  for:
  - notes
- id: impl-today
  storage: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009fc7bda4dfcb7577d218733dffb3599ae361570b'
  at: 26538999
  says: by block 26,538,999 the proxy runs new implementation 0x9fc7bda4...570b
  for:
  - evidence-3
- id: new-withdraw-role
  bytecode: '0x9fc7bda4dfcb7577d218733dffb3599ae361570b'
  has: 5b6001600160a01b0381165f9081527f078a9a892704feeecd5bc26a447a49243d435c81d3ab18d2f20489a2f8a81cb3602052604090205460ff161561096b5750827fc4ec1d2b2b579e03564a104aa7ea986604e0700459a8daeac6af40c9a6a0432e
  at: 26538999
  says: the new code's withdrawal still needs the recovered signer to hold signer role 0xab07180e
  for:
  - evidence-3
- id: signer-today
  call: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  data: '0x9010d07cab07180eea02ced986ac2d34ac03e12937a24bfab014fbebbc0d675e364e80a10000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000b8592300104eec418633cf5801f1f095e64489cb'
  at: 26538999
  says: the signer role holder is unchanged at block 26,538,999
  for:
  - evidence-3
- id: new-1271
  bytecode: '0x9fc7bda4dfcb7577d218733dffb3599ae361570b'
  has: 5b6001600160a01b0381165f9081527fbc6704768de17ac743a4c41122099f7a3464fc20363467b8527e22c7572f5d3a602052604090205460ff161561096b57604051630b135d3f60e11b8152602090f3
  at: 26538999
  says: 'the new isValidSignature answers for the vault: magic value if the recovered key holds role 0x2aeb38be'
  for:
  - notes
- id: direct-wd
  call: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  data: '0x5d7208c30000000000000000000000000000000000000000000000000123456789abcdef000000000000000000000000aaee1a9723aadb7afa2810263653a34ba2c21c7a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000713fb300'
  from: '0x6aba0315493b7e6989041c91181337b662fb1b90'
  is: 0x
  says: withdrawal 0x5d7208c3 pays out with no signature when sent by 0x6aba0315...1b90
  for:
  - notes
- id: direct-other
  call: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  data: '0x5d7208c30000000000000000000000000000000000000000000000000123456789abcdef000000000000000000000000aaee1a9723aadb7afa2810263653a34ba2c21c7a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000713fb300'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: 0x5d7208c3 reverts for an address without role 0x66c4652d
  for:
  - notes
- id: wd-role
  call: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  data: '0x9010d07c66c4652de84cc3a61e118a1d83e337df90274ecfb5ffd11dddbb5f6787e7423d0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000006aba0315493b7e6989041c91181337b662fb1b90'
  says: role 0x66c4652d is held by 0x6aba0315...1b90
  for:
  - notes
- id: wd-code
  code: '0x6aba0315493b7e6989041c91181337b662fb1b90'
  is: contract
  says: 0x6aba0315...1b90 is a contract (a proxy of other code), not a key
  for:
  - notes
- id: new-caller
  bytecode: '0x9fc7bda4dfcb7577d218733dffb3599ae361570b'
  has: 5b335f9081527f5ec2739e5d83ac0ee57f9f9a8bc0de261073ceffe84d59692a58d0a7bbee3e3260
  at: 26538999
  says: the new signed withdrawal still checks the caller's relayer-role flag first
  for:
  - notes
- id: new-rec
  bytecode: '0x9fc7bda4dfcb7577d218733dffb3599ae361570b'
  has: 606082015282805260015afa156130c3
  at: 26538999
  says: the new code's recovery is a STATICCALL to the ecrecover precompile
  for:
  - notes
- id: new-1271-body
  bytecode: '0x9fc7bda4dfcb7577d218733dffb3599ae361570b'
  has: 5b6001600160a01b0381165f9081527fbc6704768de17ac743a4c41122099f7a3464fc20363467b8527e22c7572f5d3a602052604090205460ff161561096b57604051630b135d3f60e11b8152602090f3
  at: 26538999
  says: today's isValidSignature returns the ERC-1271 magic value only if the recovered address holds role 0x2aeb38be
  for:
  - what
- id: k1271-count
  call: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  data: '0xca15c8732aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  at: 26538999
  says: one account holds the ERC-1271 signing role
  for:
  - what
- id: k1271-holder
  call: '0x73d8bd54f7cf5fab43fe4ef40a62d390644946db'
  data: '0x9010d07c2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca400000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000731c9948b1ee7eba492439fb64bd224ed9af6cf2'
  at: 26538999
  says: that holder is 0x731c9948...6cf2
  for:
  - what
- id: k1271-code
  code: '0x731c9948b1ee7eba492439fb64bd224ed9af6cf2'
  is: empty
  at: 26538999
  says: 'the ERC-1271 signing key has no code: an ECDSA key that could migrate'
  for:
  - what
- id: k1271-nonce
  nonce: '0x731c9948b1ee7eba492439fb64bd224ed9af6cf2'
  is: 0
  at: 26538999
  says: a key that has never sent a transaction, presumed live
  for:
  - what
- id: r-out-3e76
  call: '0x6aba0315493b7e6989041c91181337b662fb1b90'
  data: '0x4de165c300000000000000000000000000000000000000000000000049cf3532b210ffff0000000000000000000000000000000000000000000000000000000005ebffff000000000000000000000000e76c5b78f93909d34404e9eb4c1f19e7582a5de10000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000003e76dd57e649a263a532cc9bcc58b32a065fb2a4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xbaa4b25bb43bda98ea17af3e4430f63efc7898e1'
  reverts_with: '0xd334e6bd0000000000000000000000003e76dd57e649a263a532cc9bcc58b32a065fb2a4'
  says: 'a router relayer cannot end with token 0x3e76… (paid by the signed path) as output: it is not on the router''s
    output list'
  for:
  - notes
- id: r-out-e0f6
  call: '0x6aba0315493b7e6989041c91181337b662fb1b90'
  data: '0x4de165c300000000000000000000000000000000000000000000000049cf3532b210ffff0000000000000000000000000000000000000000000000000000000005ebffff000000000000000000000000e76c5b78f93909d34404e9eb4c1f19e7582a5de10000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000e0f63a424a4439cbe457d80e4f4b51ad25b2c56c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xbaa4b25bb43bda98ea17af3e4430f63efc7898e1'
  reverts_with: '0xd334e6bd000000000000000000000000e0f63a424a4439cbe457d80e4f4b51ad25b2c56c'
  says: nor token 0xe0f6…, the other token the signed path paid in the window
  for:
  - notes
- id: r-out-3e76-today
  call: '0x6aba0315493b7e6989041c91181337b662fb1b90'
  data: '0x4de165c300000000000000000000000000000000000000000000000049cf3532b210ffff0000000000000000000000000000000000000000000000000000000005ebffff000000000000000000000000e76c5b78f93909d34404e9eb4c1f19e7582a5de10000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000003e76dd57e649a263a532cc9bcc58b32a065fb2a4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xbaa4b25bb43bda98ea17af3e4430f63efc7898e1'
  reverts_with: '0xd334e6bd0000000000000000000000003e76dd57e649a263a532cc9bcc58b32a065fb2a4'
  at: 26538999
  says: still so at block 26,538,999, after the router's upgrade
  for:
  - notes
- id: r-no-swap
  call: '0x6aba0315493b7e6989041c91181337b662fb1b90'
  data: '0x4de165c300000000000000000000000000000000000000000000000049cf3532b210ffff0000000000000000000000000000000000000000000000000000000005ebffff000000000000000000000000e76c5b78f93909d34404e9eb4c1f19e7582a5de10000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xbaa4b25bb43bda98ea17af3e4430f63efc7898e1'
  reverts_with: '0x824aff42'
  says: 'a router draw whose swap spends none of the drawn tokens reverts 0x824aff42(spent 0, amount): the relayer
    cannot just park vault tokens ...'
  for:
  - notes
- id: r-spend-err
  bytecode: '0x6c2708dca4d553998b2c86724ec24312456baf88'
  has: 6341257fa160e11b
  says: the router itself raises 0x824aff42 (0x41257fa1 << 1), its check that the swap spent the drawn amount
  for:
  - notes
- id: r-zero-err
  bytecode: '0x6c2708dca4d553998b2c86724ec24312456baf88'
  has: 63861c9e8560e01b
  says: and reverts 0x861c9e85 when the swap returns no output
  for:
  - notes
- id: r-one-call
  bytecode: '0x6c2708dca4d553998b2c86724ec24312456baf88'
  has: 604051635d7208c360e01b8152600481018790526001600160a01b0389166024820152604481018a9052306064820152
  says: the router's only 0x5d7208c3 call puts ADDRESS (the router) as recipient (5d7208c3 occurs once in its code)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-73d8bd54-na1, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: not the same act. Router 0x6aba…1b90''s 0x4de165c3 draws vault tokens only to the router
    and must swap (nearly) all of them through executor 0xb300…028d into a listed output token. Tokens 0x3e76… and
    0xe0f6…, which the signed path paid, are not on the list (reverts 0xd334e6bd, also at 26,538,999), and an unspent
    swap reverts 0x824aff42. The manager''s router sweep therefore pays only USDC proceeds, while the signed 0x5b848082
    pays the user''s own token to the user''s address (e.g. 0xefc5…a (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Reopened on the verifier''s rejection on #155 (router''s unsigned path). Router 0x6aba0315 draws
    vault tokens only to itself and must swap them into its output-list tokens in the same call (the tokens the
    signed path paid are refused), so its draws are conversions, not the signed withdrawal to a user''s chosen recipient;
    the manager could pay any token to anyone unsigned only after granting itself role 0x66c4652d (a setting change).
    Not the automation ruling: the INFORMATIONAL PQ-17 notice is restored with that ruled_out line and the refuter''s
    checks; resubmitted ACCEPTED. A redraft as not affected was refuted by r-73d8bd54-na1.'
related: []
---

## What happens

Withdrawals by any of 203 allowlisted relayers need an ECDSA signature of the one signer-role key 0xb8592300…89cb. If it takes real code they fail until another key gets the role; a delegation still works. Since block 26,504,692 the vault's ERC-1271 answers also trust only key 0x731c…6cf2.

## Evidence

- [Implementation](https://etherscan.io/address/0x239a2cfccf089ef3228ffdfe2fec557e71b1c139#code) checks the caller's relayer role and needs the recovered signer to hold the signer role, no ERC-1271.
- [A signed withdrawal](https://etherscan.io/tx/0xa988de63213cfacdc1d0609ebc77b34eb76ab53d3512040edda1cb71c28a1c48) sent by relayer 0x0fd94538…1000 paid out 548,788,387.5 MOG.
- The [code installed at block 26,504,692](https://etherscan.io/address/0x9fc7bda4dfcb7577d218733dffb3599ae361570b#code) keeps the same signer-role check, and the signer is unchanged.

## Reviewer notes

### Mechanism

Unverified; read from bytecode of 0x239a2cfc (the 0x0e49 copy's decompile as a lead). Withdrawal 0x5b848082(nonce,token,amount,to,deadline,sig) (body 0xd47) runs the caller check 0x2b60: the caller must hold relayer role 0x39ba2c7e (203 holders). It checks the deadline and a nonce bitmap, builds an EIP-712 digest (0x3008) and recovers with OpenZeppelin ECDSA.recover (0x308a -> 0x3a01 -> ecrecover STATICCALL at 0x3dc7, all but 1/64 of gas); a zero result reverts ECDSAInvalidSignature. The recovered address must hold signer role 0xab07180e (one holder, 0xb859...89cb, no code, nonce 0), else revert; then it emits 0xc4ec1d2b and transfers. This is the only recovery in the code. Roles are AccessControlEnumerable in the namespaced slot 0x02dd7bc7...6800; grantRole/revokeRole for the signer role need role 0xdf8b4c52, held by 0x3875...b420 (no code, nonce 35); eth_call grant and revoke succeed from it and revert from others. The proxy moved to 0x9fc7bda4 at block 26,504,692; 0x5b848082 there (body 0x1ec6) keeps the relayer check and the same signer-role lookup (0x2058), and the signer is unchanged at 26,538,999.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for the signer: neither 0x1626ba7e nor 0x20c13b0b is in 0x239a's code; the recovery result is looked up only in the signer role.
- Ruled out: A gas failure under EIP-8151 alone: relayers send 0x5b848082 with a fixed 207,128 limit; the three read (0xa988de63, 0xdb67b2f1, 0xaafd61d6) used 108,491-154,101, far more than the 3,100 a cold signer adds.
- Ruled out: The upgrade at block 26,504,692 (for the reader): 0x9fc7bda4 keeps this withdrawal check unchanged and adds two more ECDSA-only key paths: isValidSignature, which vouches for the vault when the recovered key holds role 0x2aeb38be (0x731c9948...6cf2), and a new signed function checked against role 0xd8ada963 (0x08837136...f864). Its 0x1626ba7e is the vault answering for itself, not a question to a signer with code.
- Ruled out: The old LOW rating: the signer must move its own account to real code first, so this is a migration notice.
- Ruled out: The row's '58.8M H' holding is not used: value is the tool's figure; whose is left unset (payouts go to any recipient a signature names; not established whose the vault's tokens are).
- Ruled out: The router path is not the same act: router 0x6aba0315 draws vault tokens with 0x5d7208c3 only to itself and must swap them in the same call into a token on its output list (the tokens the signed path paid are refused), so its draws are conversions; the manager's router sweep can hand over only those proceeds, and paying any token to any recipient unsigned needs the manager to grant itself role 0x66c4652d first, a setting change.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
