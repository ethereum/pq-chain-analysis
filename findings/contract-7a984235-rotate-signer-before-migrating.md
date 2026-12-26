---
id: contract-7a984235-rotate-signer-before-migrating
format: 2
title: 'NEAR bridge: a challenger slashes an honest relayer once a producer has code'
status: candidate
severity: CRITICAL
justification: A future secp256k1 producer with code cannot vouch in a challenger's transaction; no stored signature
  uses one.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  code: decompiled
  code_url: code/0x615fcbcc441bc681157813cb781cd7541fe76cd95d39ed7a47a8122a7a09bab8.sol
  copies: 3
  family: 98f05b387a3caac1555165638fcfa61e
  upgradeable: 'no'
value:
  usd: 5414
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
unfixed: third-party
action: Replace this client with one that rejects secp256k1 producer keys before any NEAR validator set holds one;
  it has no admin.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  has: 6001600160a01b031660018280519060200120601b
  says: the code derives an address from a public key hash, then calls precompile 0x01 (ecrecover) on the message
    hash with v adjusted by 27
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gas
  bytecode: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  has: 6020604051602081039080840390855afa
  says: the ecrecover call passes all remaining gas (GAS before STATICCALL), so a cold signer costs the challenger
    more but stops nothing
  for:
  - what
  - notes
- id: chalstr
  bytecode: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  has: 43616e2774206368616c6c656e67652076616c6964207369676e6174757265
  says: challenge reverts with "Can't challenge valid signature" when the signature verifies
  for:
  - action
  - evidence-1
  - what
- id: lock
  call: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  fn: lockEthAmount()(uint256)
  is: '3000000000000000000'
  says: a relayer locks 3 ETH
  for:
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  is: '3000000000000000000'
  says: the contract holds 3 ETH
  for:
  - notes
- id: lastvalid
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x20'
  is: '0x00000000000000000000000000000000000000000000000000000000600b4a27'
  says: the last head's challenge window ended at 1611352615 (January 2021)
  for:
  - what
- id: sub
  call: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaf2f58269304ff2647dc2cd0e6c5252287ab2540'
  is: '0'
  says: the last submitter has no lock left
  for:
  - notes
- id: nsig
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x8'
  is: '0x000000000000000000000000000000000000000000000000000000000000003a'
  says: the last head stores 58 producer signatures
  for:
  - evidence-2
  - justification
  - what
- id: verifier
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x4'
  is: '0x00000000000000000000000088f975d5a1153ea92af66e7c4292576a329c04b6'
  says: ed25519 signatures go to the verifier at 0x88f975d5
  for:
  - evidence-2
  - justification
- id: vcode
  code: '0x88f975d5a1153ea92af66e7c4292576a329c04b6'
  is: contract
  says: the ed25519 verifier has code
  for:
  - evidence-2
- id: addblock
  selector: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  fn: addLightClientBlock(bytes)
  says: anyone with a 3 ETH balance can submit a new head
  for:
  - justification
  - what
- id: deposit
  selector: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  fn: deposit()
  says: anyone can deposit the 3 ETH lock
  for:
  - justification
  - what
- id: t0
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xb75ecc04ed35f89790e98640e901bda41eceff0cb896cf2765fb697680253751'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 0 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t1
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xf88cd8d612926ebb404e40725c01084b6e9b3ce0344cde068570342cbd448c62'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 1 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t2
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x4c287b3e2c2cb129ae3ba596d613d760b15affdac7242e12903c37a886ea1c50'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 2 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t3
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x4ac83fca211703e3ddb90093cd219714e5e3715bf0b4fd15b0441390534a24e3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 3 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t4
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x6b28f262ad931a15c9e47271fc159a891b2bcb0da2659cac5bbfed4886cf26f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 4 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t5
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x82f07edc09f3a46c1925d02252613a7fcc7be7d03b538b0c268df85f2f13a7ac'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 5 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t6
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xe7513fcd4f864b78baf560f46c15980b6aa41b90911efc4ce7454b83cce613b2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 6 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t7
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x2247382acc746a936c6b9b694445e53b16ccce9ebaa44dd1ce1d5f0641b0797c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 7 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t8
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x687151c9c7964c905d515053234445b7256d6eb52f0f0fb698ac00a08a410ac0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 8 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t9
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x3a9dcd6f76534b067931c1cc4a24cb9c117c7d95c716bce6d59bb4825bc67134'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 9 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t10
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xdbe7ff1220189de7e6173da9d377e212c5f94fd76a3505f188b6c362d3973d9e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 10 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t11
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xcbecd97c0264932d894d2765644768ec1239a8c0656fd9914fd89b4e0c931746'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 11 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t12
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xfaac5f19d75eb324f170c3282b5bd463dbecaff3849443297399c4738d26629c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 12 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t13
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xb860e8b3cfa7d6c199e05f38c9aa8ad6ce05d62279ae9bca8fa4259bcb3f4808'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 13 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t14
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x8165960882805fd57d075a3e54f35a33de9e8919274b11a57d026b3fa5ee83f5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 14 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t15
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x6c5f689ff9c8a9ac6193ad2ee5e19bc0341c47237cd443376b7473f9ca2ff629'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 15 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t16
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xa4b02d76b75313dba65fc23b23a36dfc31679aa69bd30b5daeada6c7e428803e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 16 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t17
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xf08d4c94e03d6b185840adb9b59948edd3377fc3bd29176f93c8b31be30c4ae3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 17 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t18
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x98512e78c9ed7d19c16ad3d61efac66062f42731b63e00ff7f05b30c42a8540f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 18 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t19
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xea3f81c93efbd4a5f1de6c827adc1b334c0b57654c1ce0f9a3a9ba3459cc0565'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 19 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t20
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xdc7bf97c92d0a75daed78a23fcb67615ac0c3f458de0161c71a829bc6e652958'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 20 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t21
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xe3b75a094bc2c3c340c8210ad762dc252b39914d0a8ac30ec57007aff0137f03'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 21 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t22
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x287c0d62c7c981da8442584dc2d689fcbb757c73b0f925bf151f39b0367cef3d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 22 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t23
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x1f574b5aa1bb7ed96fd1c6602768f3b83119ced123d3b1a450b7945b44fe6ff'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 23 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t24
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xca193f80f3162925b9dc86c31823fbe3a8cec6d1b937cef40e6828c9f0ddf60e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 24 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t25
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x86c475ea737f13a5a246616792c8fe016fa512aa588a8c13275a280b7d0cb15b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 25 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t26
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x9b9917ed0e091b5cbcdc8377cd348ed5476035c1d72fc1eab982ebf4a0b4c016'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 26 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t27
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x9f36f9fb2c6a402eed7f394952c79c9d09a8e5e11bfef63d66cc01dfc6c03fba'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 27 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t28
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x94d9831c041209a717ec1f18e026fe4f848241657fbb526a127d3c9ed5520ac'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 28 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t29
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x402d06761eeacc24f7a5e079b9e61dc7656a3333dcb76574f81153fc3be47a18'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 29 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t30
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x2fa23a7c4ccbdc2fb3938596c5846e83ced1fe034e0656a030c5c1f61580314a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 30 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t31
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x9e3feee688c3808e847072d0e9240f9d0e4ddc5f2850e1990f1d00019136f3fb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 31 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t32
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x29177adc50a147873a07d2d1195c08a52716b33f24fde7f05388778978549f82'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 32 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t33
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xc63300e05ef69c4205427ce1899ee2c2aa2c7f84d412be9ace8a8e8a954fe582'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 33 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t34
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xbac011842a515bdea9bf1c9880cf192eec2b97c05a01d65979826b7efcaa1d98'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 34 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t35
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xee66b8157e9524ad50d6db1465b1f8e1372854a40ebae4cf7b3e5046c2a6a18f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 35 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t36
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xc3a929549ad93f3da06b87afd77f0fa01f3c511da073e964f2b2d902de79167f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 36 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t37
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x9d0ef99cd14afe01c3e63b8b6fa0843e97c35e2bfb3ad9843698ec48ec3846cf'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 37 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t38
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xecd1cfee646eecf1dde3f2727db3df1307f3472daeae0792736db315bb3e29d1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 38 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t39
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xbe5c6446749ef17969fbb52b7aec896a8d382f4da149995a84b9227c0a62b110'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 39 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t40
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x9c5ed375ad3edd0bf4a2bf0bea985892a70b83fbfc7ff30256602db96460a657'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 40 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t41
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x26bd422112612c4fdb479a3e425251cf62b3f25d5ae6398ca7ce4e9d427c498a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 41 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t42
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x27b48ad2b84d9b1d160842bc661dfce6cb7911206e3535d20ac5b583eafe68d4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 42 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t43
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x9aabc6ccd6c41c0c473baedbee81dc96a333a9eef6c0f81dbd3b65d706fbf510'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 43 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t44
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xcc2a4c2ddd695242ff5d2b9355235a6698142e75a6df623e14b3e49155158a81'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 44 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t45
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xd138731e7566b2aab4da1191826675f663c7bc5fe0b445dac4c17ece62eb513b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 45 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t46
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x42ecd5f033bb985f483c419c26d812940a207faf193154d20f9dbfa0907e020e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 46 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t47
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x4291190b823e4b9d51326c34d7bece98f5fa0bf050b9c8626c7c96bfaa2607b7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 47 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t48
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xd6468eca757ae38a8d5e906ea576791a04e2a6ed5ef50b5400b16d18556c81b9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 48 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t49
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x7b4eb488db1353829990b81f9a0854e7275706472f6f6c54d264e41e5e5daeb1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 49 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t50
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xc991655be99df91e20853af5a48d2689ef3f5e5ede549a69e3a8c9cb44e0ef1a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 50 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t51
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xf3fc548fc3436d8d71c378c5bb66fd459cc501339cf593ecb2f1a23beb4ff5d3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 51 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t52
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xb0acd13442a96c73e0f1e6cde6efe4c13c8a4b64147800caaa29fb6c57053582'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 52 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t53
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x35a93c7ac41aa0ede883d80d7849bb13b36f761c3a94ecdcd1875a0986301759'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 53 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t54
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x4e89341e41dc57fa5253eca29d9982e64294b37695374a086bd60f601d51ef84'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 54 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t55
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0xd15c5f026ffa3f1d0ba193140471bfe47567121c90c59df823557cc6824cb973'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 55 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t56
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x2ba8f1e7686c8f3fbee71a1b390427444813a964a506b065227bccd25c14d1b7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 56 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
- id: t57
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x49f8843c3c541584fcea9698b9041c555f23d7aada008a037337b5aca8aa343'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: stored signature 57 has signature type 0 (ed25519), not secp256k1
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: r-7a984235-q2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: the study lead (2026-12-01): INFORMATIONAL, and he overrides the PR verifier (which wants PQ-15) for this
    card: no secp256k1 producer signature, the only kind that goes through ecrecover, is in use (all 58 stored are
    ed25519). NEAR light-client bridge filed under rotate-signer-before-migrating, PQ-17 (the tool takes INFORMATIONAL
    only for a migration-notice pattern). Refuter agreed.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode (ecrec, chalstr, gas) shows challenge recovers a secp256k1 producer signature with all remaining gas and slashes the last submitter's 3 ETH (lock, bal) on mismatch, paying half to the challenger; no current signature is secp256k1 (t0-t57). Under the amended text the loser is the relayer, neither the challenger who sends and gains nor the producer, whose code the contract never calls, so third-party holds."
  claims: "e0dc8d56d827634346ea71bd2809e3c22af5c45c8c77dfb66073b1ae9594b152"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 70 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "a6be3aefcbc00fba12c258c9122728f2679099a043252b44103a48a229d8fc60"
related: []
---

## What happens

If a head's secp256k1 producer signature fails to recover, a challenge takes the relayer's 3 ETH. All 58 stored signatures are ed25519. A producer whose address has code passes only by vouching, but the challenger sends and gains from the failure, so an honest relayer is slashed.

## Evidence

- [challenge](https://etherscan.io/address/0x7a984235ee85d776eafaa1b0a09ce760748dd4a6#code) recovers a secp256k1 producer signature with ecrecover and slashes the relayer when the result is not the producer's address.
- [Storage](https://etherscan.io/address/0x7a984235ee85d776eafaa1b0a09ce760748dd4a6#code) holds 58 signatures of the last head, all of type ed25519, checked by an external verifier.

## Reviewer notes

### Mechanism

From the decompiled code (lines 103-149) and the bytecode. challenge(address,uint256) requires the last head's challenge window to be open (slot 0x20) and the index to be below the stored count (slot 0x8) and not skipped. It then branches on the stored signature's type byte (mapping at slot 0x1a, entry+1). For a nonzero type (secp256k1) it calls ecrecover (precompile 0x01, v adjusted by 27) on the keccak of the signed message and compares the result with the address derived from the producer's public key. If they differ, it takes lockEthAmount (3 ETH) from the last submitter's balance (slot 0x1f), pays half to the challenger and sends the rest to the address in slot 0, and reverts the head. For type 0 (ed25519) it asks the verifier at slot 0x4 instead. checkBlockProducerSignatureInHead uses the same branch. addLightClientBlock (0x6d2d6ae0) accepts a new head from anyone whose deposited balance is at least 3 ETH (deposit 0xd0e30db0), so new heads, and with them a new producer set, can still arrive. A new set could carry a secp256k1 key; under EIP-8151 a valid signature from such a producer whose Ethereum address has real code would recover nothing and look invalid. The amended text does not help: the challenger sends challenge and gains half the lock from the failure, the contract never calls the producer, so its code cannot run first to vouch. The recovery gets all remaining gas, so 5,900 gas cold only costs the challenger more.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a challenge against the stored head: its window closed at timestamp 1611352615 (January 2021), and the last submitter's balance is 0.
- Ruled out: a current producer key that reaches ecrecover: every one of the 58 stored signatures has type 0 (ed25519).
- Ruled out: an ERC-1271 path for a producer whose address has code: the secp256k1 branch only compares the recovered address.
- Ruled out: a second address running this code is its own row, not this card.

### Questions

- Who holds the 3 ETH in the contract? The last submitter 0xaf2f58269304ff2647dc2cd0e6c5252287ab2540 has a balance of 0; the depositor needs this address's Deposit transactions or logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept in findings under the amended EIP-8151 (vouch and warm price): a challenger gains from the failure.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others lose funds, with no update path.
