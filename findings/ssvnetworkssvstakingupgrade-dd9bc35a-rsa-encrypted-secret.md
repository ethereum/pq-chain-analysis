---
id: ssvnetworkssvstakingupgrade-dd9bc35a-rsa-encrypted-secret
format: 2
title: SSV Network publishes validator key shares under breakable RSA keys
status: confirmed
severity: MEDIUM
justification: A cluster quorum's RSA-2048 operator keys decrypt SSV's published shares, rebuilding validator keys; upgrade and rotate.
category: classical-exposure
pattern: PQ-39
study:
as_of: 2026-12-16
block: 26639553
contract:
  address: "0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1"
  name: "SSVNetworkSSVStakingUpgrade"
  project: ssv-labs
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1#code
  proxy_of: "0xa72a8f31163d74d708664493d09167dfa13008e9"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
value:
  usd: 55200004
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade share encryption to a post-quantum scheme and tell validator owners to exit and re-deposit under fresh keys.
evidence_level: source
checks:
- id: op-doc
  source: "0xa72a8f31163d74d708664493d09167dfa13008e9"
  file: contracts/interfaces/ISSVOperators.sol
  line: 16
  has: "The operator's public key used for encrypting validator shares"
  says: the interface says the operator public key encrypts validator shares
  for: [what, evidence-1, justification, notes]
- id: op-emit
  source: "0xa72a8f31163d74d708664493d09167dfa13008e9"
  file: contracts/modules/SSVOperators.sol
  lines: [46, 63]
  has: "emit OperatorAdded(id, msg.sender, publicKey, fee);"
  says: registerOperator stores the key hash and emits the operator public key
  for: [what, evidence-1, notes]
- id: validator-event
  source: "0xa72a8f31163d74d708664493d09167dfa13008e9"
  file: contracts/interfaces/ISSVValidators.sol
  lines: [20, 27]
  has: "bytes shares,"
  says: ValidatorAdded carries the validator's encrypted shares
  for: [what, evidence-1, justification, notes]
- id: validator-emit
  source: "0xa72a8f31163d74d708664493d09167dfa13008e9"
  file: contracts/modules/SSVValidators.sol
  lines: [147, 151]
  has: "emit ValidatorAdded(owner, operatorIds, pk, sh, cluster);"
  says: registerValidator emits the shares data it was given
  for: [what, evidence-2, notes]
- id: validator-state
  source: "0xa72a8f31163d74d708664493d09167dfa13008e9"
  file: contracts/libraries/ValidatorLib.sol
  line: 57
  has: "s.validatorPKs[hashedPk] = bytes32(uint256(keccak256(abi.encodePacked(operatorIds))) | uint256(0x01));"
  says: the validator record stores only a hash of the operator ids, not the shares
  for: [what, notes]
- id: operator-counts
  source: "0xa72a8f31163d74d708664493d09167dfa13008e9"
  file: contracts/libraries/ValidatorLib.sol
  lines: [22, 31]
  has: "operatorsLength % MODULO_OPERATORS_LENGTH != 1"
  says: validator registration allows only 4, 7, 10 or 13 operators
  for: [what, justification, notes]
- id: upgrade-hook
  source: "0xa72a8f31163d74d708664493d09167dfa13008e9"
  file: contracts/SSVNetwork.sol
  line: 98
  has: "function _authorizeUpgrade(address) internal override onlyOwner {}"
  says: only the owner can upgrade the network proxy
  for: [upgradeable, admin, action, what]
- id: impl-inherits
  source: "0xa72a8f31163d74d708664493d09167dfa13008e9"
  file: contracts/upgrades/stage/hoodi/SSVNetworkSSVStakingUpgrade.sol
  line: 7
  has: "contract SSVNetworkSSVStakingUpgrade is SSVNetwork"
  says: the implementation inherits the network contract and its upgrade hook
  for: [upgradeable, notes]
- id: owner-call
  call: "0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1"
  fn: owner()(address)
  is: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  says: the proxy owner is the Safe 0xb35096b0
  for: [admin, upgradeable, action, what]
- id: safe-threshold
  call: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  fn: getThreshold()(uint256)
  is: 5
  says: the owner Safe needs 5 of its 9 owners to act
  for: [action, notes]
- id: safe-owners
  call: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  fn: getOwners()(address[])
  is:
  - "0xf052e0df010819602f0b22a7cb600e33ffc91358"
  - "0x97f676596efea4fb5a7b8b8fe546a7b66b5161aa"
  - "0x872da650d6d727b87e56d8e46f62228a27f94b3d"
  - "0x9e5ed9dd1eecd9bba42559bf07329d6425bd629d"
  - "0xf2b2b7a86c70701ae331fe09e194379441f57a70"
  - "0xf71e9c766cdf169edfbe2749490943c1dc6b8a55"
  - "0xb9d75558ce9a88f3bf8dde4c564af3dcc2991d77"
  - "0x09b5e6d886966c020388be105f0c4d302712d33f"
  - "0x9743f6adce6abd0cedf450c4a5d47c49b83c44f4"
  says: the Safe has nine owners
  for: [action, notes]
- id: version
  call: "0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1"
  fn: getVersion()(string)
  is: "v2.0.0"
  says: the proxy runs SSVNetwork v2.0.0 at the block
  for: [what, notes]
- id: log-add
  logs: "0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1"
  topic: "0x48a3ea0796746043948f6341d17ff8200937b99262a0b48c2663b951ed7114e5"
  from: 26639396
  to: 26639396
  topics:
  - "0x000000000000000000000000a9e2b1092955ed44b7fe3af14d1f051e5650f97e"
  count: 1
  has: "ad09d86af62992b24e2f4f31f342c7ac"
  says: one ValidatorAdded in block 26,639,396 carries the validator public key
  for: [what, evidence-2, notes]
- id: log-op
  logs: "0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1"
  topic: "0xd839f31c14bd632f424e307b36abff63ca33684f77f28e35dc13718ef338f7f4"
  from: 26593929
  to: 26593929
  topics:
  - "0x0000000000000000000000000000000000000000000000000000000000000940"
  - "0x000000000000000000000000d03366e656356a34863f7f335d1b71c42910408b"
  count: 1
  has: "4c5330744c5331435255644a5469"
  says: one OperatorAdded carries the operator's base64 PEM public key
  for: [what, evidence-1, notes]
- id: ref-encryption
  ref: "https://github.com/ssvlabs/ssv-sdk/blob/b644a62d9ab882f29ef48a251321e93019b1eb5f/src/libs/ssv-keys/Encryption/utils.ts"
  says: the SSV SDK encrypts each share key with RSAES-PKCS1-v1_5
  for: [what, evidence-3, justification, notes]
- id: ref-rsa
  ref: "https://github.com/ssvlabs/ssv/blob/304ef0aff06a1fa2d23b4a647b9c3348dc86aa56/ssvsigner/keys/rsaencryption/rsa_encryption.go"
  says: the SSV node generates 2048-bit RSA operator keys
  for: [what, notes]
- id: ref-layout
  ref: "https://github.com/ssvlabs/ssv/blob/304ef0aff06a1fa2d23b4a647b9c3348dc86aa56/eth/eventhandler/handlers.go"
  says: the SSV node expects a 256-byte encrypted key per operator after the share keys
  for: [what, evidence-2, notes]
- id: ref-threshold
  ref: "https://github.com/ssvlabs/ssv-sdk/blob/b644a62d9ab882f29ef48a251321e93019b1eb5f/src/libs/ssv-keys/Threshold/Threshold.ts"
  says: the SDK splits with degree n-F-1, so 3/5/7/9 shares of 4/7/10/13 reconstruct
  for: [what, justification, notes]
- id: ref-bls-change
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/capella/beacon-chain.md"
  says: a 0x00 validator's BLS key signs a change of its withdrawal address
  for: [what, justification, action]
- id: project-source
  source: "0xa72a8f31163d74d708664493d09167dfa13008e9"
  file: contracts/libraries/ValidatorLib.sol
  line: 9
  has: "@author SSV Labs"
  says: the verified source names SSV Labs as the author
  for: [project]
- id: recount
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8ee12e69c4c41f819ea6f6aea3e65a003f0b632e/ssv-recount/README.md
  says: "a second count at the block: 61,071 validators and 5,171,254 ETH active as noted; 1,305 with 0x00 credentials against 1,245"
  for: [whose, notes]
- id: r5786-admin-slot-empty
  storage: '0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  says: 'the proxy has no EIP-1967 admin: upgrades go through the owner''s upgrade hook'
  for:
  - notes
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
- id: r5786-pending-owner
  call: '0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1'
  fn: pendingOwner()(address)
  says: no ownership transfer is pending on the proxy
  for:
  - notes
  is: '0x0000000000000000000000000000000000000000'
- id: r5786-safe-version
  call: '0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6'
  fn: VERSION()(string)
  says: the owner Safe runs version 1.3.0
  for:
  - notes
  is: 1.3.0
- id: r5786-safe-guard
  storage: '0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  says: the Safe has no transaction guard set
  for:
  - notes
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
- id: r5786-safe-modules
  call: '0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  says: the Safe has no modules enabled
  for:
  - notes
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
- id: r5786-safe-nonce
  call: '0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6'
  fn: nonce()(uint256)
  says: the Safe has executed 671 transactions at the block
  for:
  - notes
  is: 671
- id: r5786-safe-live
  call: '0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6'
  fn: nonce()(uint256)
  at: 26539553
  says: the Safe executed three transactions in the 100,000 blocks before the block
  for:
  - notes
  is: 668
- id: r5786-owner1-code
  code: '0xf052e0df010819602f0b22a7cb600e33ffc91358'
  says: Safe owner 0xf052e0df has no code, so an ECDSA key controls it
  for:
  - notes
  is: empty
- id: r5786-owner1-nonce
  nonce: '0xf052e0df010819602f0b22a7cb600e33ffc91358'
  min: 1
  says: Safe owner 0xf052e0df has sent transactions, so its key is live
  for:
  - notes
- id: r5786-owner2-code
  code: '0x97f676596efea4fb5a7b8b8fe546a7b66b5161aa'
  says: Safe owner 0x97f67659 has no code, so an ECDSA key controls it
  for:
  - notes
  is: empty
- id: r5786-owner2-nonce
  nonce: '0x97f676596efea4fb5a7b8b8fe546a7b66b5161aa'
  min: 1
  says: Safe owner 0x97f67659 has sent transactions, so its key is live
  for:
  - notes
- id: r5786-owner3-code
  code: '0x872da650d6d727b87e56d8e46f62228a27f94b3d'
  says: Safe owner 0x872da650 has no code, so an ECDSA key controls it
  for:
  - notes
  is: empty
- id: r5786-owner3-nonce
  nonce: '0x872da650d6d727b87e56d8e46f62228a27f94b3d'
  min: 1
  says: Safe owner 0x872da650 has sent transactions, so its key is live
  for:
  - notes
- id: r5786-owner4-code
  code: '0x9e5ed9dd1eecd9bba42559bf07329d6425bd629d'
  says: Safe owner 0x9e5ed9dd has no code, so an ECDSA key controls it
  for:
  - notes
  is: empty
- id: r5786-owner4-nonce
  nonce: '0x9e5ed9dd1eecd9bba42559bf07329d6425bd629d'
  min: 1
  says: Safe owner 0x9e5ed9dd has sent transactions, so its key is live
  for:
  - notes
- id: r5786-owner5-code
  code: '0xf2b2b7a86c70701ae331fe09e194379441f57a70'
  says: Safe owner 0xf2b2b7a8 has no code, so an ECDSA key controls it
  for:
  - notes
  is: empty
- id: r5786-owner5-nonce
  nonce: '0xf2b2b7a86c70701ae331fe09e194379441f57a70'
  min: 1
  says: Safe owner 0xf2b2b7a8 has sent transactions, so its key is live
  for:
  - notes
- id: r5786-owner6-code
  code: '0xf71e9c766cdf169edfbe2749490943c1dc6b8a55'
  says: Safe owner 0xf71e9c76 has no code, so an ECDSA key controls it
  for:
  - notes
  is: empty
- id: r5786-owner6-nonce
  nonce: '0xf71e9c766cdf169edfbe2749490943c1dc6b8a55'
  min: 1
  says: Safe owner 0xf71e9c76 has sent transactions, so its key is live
  for:
  - notes
- id: r5786-owner7-code
  code: '0xb9d75558ce9a88f3bf8dde4c564af3dcc2991d77'
  says: Safe owner 0xb9d75558 has no code, so an ECDSA key controls it
  for:
  - notes
  is: empty
- id: r5786-owner7-nonce
  nonce: '0xb9d75558ce9a88f3bf8dde4c564af3dcc2991d77'
  min: 1
  says: Safe owner 0xb9d75558 has sent transactions, so its key is live
  for:
  - notes
- id: r5786-owner8-code
  code: '0x09b5e6d886966c020388be105f0c4d302712d33f'
  says: Safe owner 0x09b5e6d8 has no code, so an ECDSA key controls it
  for:
  - notes
  is: empty
- id: r5786-owner8-nonce
  nonce: '0x09b5e6d886966c020388be105f0c4d302712d33f'
  min: 1
  says: Safe owner 0x09b5e6d8 has sent transactions, so its key is live
  for:
  - notes
- id: r5786-owner9-code
  code: '0x9743f6adce6abd0cedf450c4a5d47c49b83c44f4'
  says: Safe owner 0x9743f6ad has no code, so an ECDSA key controls it
  for:
  - notes
  is: empty
- id: r5786-owner9-nonce
  nonce: '0x9743f6adce6abd0cedf450c4a5d47c49b83c44f4'
  min: 1
  says: Safe owner 0x9743f6ad has sent transactions, so its key is live
  for:
  - notes
- id: r5786-safe-upgrade-exec
  call: '0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6'
  data: '0x6a761202000000000000000000000000dd9bc35ae942ef0cfa76930954a156b3ff30a4e10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000243659cfe6000000000000000000000000a72a8f31163d74d708664493d09167dfa13008e900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014500000000000000000000000009b5e6d886966c020388be105f0c4d302712d33f000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000872da650d6d727b87e56d8e46f62228a27f94b3d0000000000000000000000000000000000000000000000000000000000000000010000000000000000000000009743f6adce6abd0cedf450c4a5d47c49b83c44f400000000000000000000000000000000000000000000000000000000000000000100000000000000000000000097f676596efea4fb5a7b8b8fe546a7b66b5161aa0000000000000000000000000000000000000000000000000000000000000000010000000000000000000000009e5ed9dd1eecd9bba42559bf07329d6425bd629d000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000'
  from: '0x09b5e6d886966c020388be105f0c4d302712d33f'
  override:
    '0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6':
      stateDiff:
        '0xaf060ea900b81f396d9c6f60be1534cf7613c943bbd2219e1f690382537cdf52': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x31b4ddf5873d754287c41bab144a21f95ca5f16e91c4ee79b37bb1e497cb20d2': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x716751014a0e72d2dbfc477c05d061dc89984b8603b216f7914d90dace7f6e15': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x5abf091c98001a974978cc733e28b42f0a128d16cb0dc558d5915156001abf04': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: five owners' approvals run upgradeTo(an implementation) on the proxy through the Safe's own execTransaction
  for:
  - notes
  - action
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
- id: r5786-safe-upgrade-needs-five
  call: '0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6'
  data: '0x6a761202000000000000000000000000dd9bc35ae942ef0cfa76930954a156b3ff30a4e10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000243659cfe6000000000000000000000000a72a8f31163d74d708664493d09167dfa13008e900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014500000000000000000000000009b5e6d886966c020388be105f0c4d302712d33f000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000872da650d6d727b87e56d8e46f62228a27f94b3d0000000000000000000000000000000000000000000000000000000000000000010000000000000000000000009743f6adce6abd0cedf450c4a5d47c49b83c44f400000000000000000000000000000000000000000000000000000000000000000100000000000000000000000097f676596efea4fb5a7b8b8fe546a7b66b5161aa0000000000000000000000000000000000000000000000000000000000000000010000000000000000000000009e5ed9dd1eecd9bba42559bf07329d6425bd629d000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000'
  from: '0x09b5e6d886966c020388be105f0c4d302712d33f'
  override:
    '0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6':
      stateDiff:
        '0xaf060ea900b81f396d9c6f60be1534cf7613c943bbd2219e1f690382537cdf52': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x31b4ddf5873d754287c41bab144a21f95ca5f16e91c4ee79b37bb1e497cb20d2': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x716751014a0e72d2dbfc477c05d061dc89984b8603b216f7914d90dace7f6e15': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: GS025
  says: with only four owners' approvals the same call is refused
  for:
  - notes
- id: r5786-upgrade-stranger
  call: '0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1'
  fn: upgradeTo(address)()
  args:
  - '0xa72a8f31163d74d708664493d09167dfa13008e9'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused the upgrade
  for:
  - notes
- id: r5786-tx-validator
  tx: '0x077941b5c34eac5e2fcbbfb4839586e9a538fb3a4b68b9974872dff6be2cbada'
  to: '0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1'
  ok: true
  says: the cited registerValidator transaction succeeded on the proxy
  for:
  - evidence-2
  - notes
- id: r5786-ops4
  logs: '0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1'
  topic: '0x48a3ea0796746043948f6341d17ff8200937b99262a0b48c2663b951ed7114e5'
  from: 26639396
  to: 26639396
  topics:
  - '0x000000000000000000000000a9e2b1092955ed44b7fe3af14d1f051e5650f97e'
  count: 1
  has: 0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000093d000000000000000000000000000000000000000000000000000000000000093e000000000000000000000000000000000000000000000000000000000000093f0000000000000000000000000000000000000000000000000000000000000940
  says: that ValidatorAdded names four operators, ids 2365 to 2368
  for:
  - evidence-2
  - notes
- id: r5786-shares1312
  logs: '0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1'
  topic: '0x48a3ea0796746043948f6341d17ff8200937b99262a0b48c2663b951ed7114e5'
  from: 26639396
  to: 26639396
  topics:
  - '0x000000000000000000000000a9e2b1092955ed44b7fe3af14d1f051e5650f97e'
  count: 1
  has: '0000000000000000000000000000000000000000000000000000000000000520'
  says: that ValidatorAdded carries a shares field of 1,312 bytes (0x520)
  for:
  - evidence-2
  - notes
- id: r5786-eth-price
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  says: 'the Chainlink ETH/USD feed answers 138554226328 at the block: $1,385.54226328 with 8 decimals'
  for:
  - notes
  is:
  - 129127208515966898927
  - 138554226328
  - 1797380788
  - 1797380807
  - 129127208515966898927
- id: r5786-proxy-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1'
  says: the proxy holds 376.07 ETH
  for:
  - notes
  is: 376065647625520124400
- id: r5786-proxy-ssv
  call: '0x9d65ff81a3c488d585bbfb0bfe3c7707c7917f54'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1'
  says: the proxy holds 5,312,593.20 SSV
  for:
  - notes
  is: 5312593202490950080514753
sources:
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and logs re-read at the block; totals recounted from another source match; shares are published under RSA-2048 keys, and MEDIUM follows the census ruling"
  claims: "a6313b36206ca2c26047c8fee5e9c1eb36afd965d7a9f118d72af7c3c8f2d5f8"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Shares emitted under RSA-2048 keys (SSV source, SDK ref); owner Safe 5-of-9 runs upgradeTo via execTransaction; value $55,200,004 = 39,840 x $1,385.54 at the block; MEDIUM per #3609"
  claims: "0e2cfd77b86cba096597183069cb15c36d181af41fe8f430815dee11ec787e63"
related: [gnosissafe-b35096b0-admin-owner-keys]
---

## What happens

SSV Network publishes each operator's RSA-2048 public key and every validator's encrypted key shares in its events. Whoever factors a threshold of a cluster's operator keys decrypts the shares, rebuilds the validator's BLS key, and can exit, slash or, for 0x00 credentials, take the stake.

## Evidence

- The [verified source](https://etherscan.io/address/0xa72a8f31163d74d708664493d09167dfa13008e9#code) emits each operator's public key in `OperatorAdded` and each validator's `shares` in `ValidatorAdded`.
- A [ValidatorAdded transaction](https://etherscan.io/tx/0x077941b5c34eac5e2fcbbfb4839586e9a538fb3a4b68b9974872dff6be2cbada) carries 1,312 bytes of shares for 4 operators: a 96-byte signature, 4 share keys and 4×256-byte ciphertexts.
- The [SSV SDK](https://github.com/ssvlabs/ssv-sdk/blob/b644a62d9ab882f29ef48a251321e93019b1eb5f/src/libs/ssv-keys/Encryption/utils.ts) encrypts each share's private key to the operator's RSA key with RSAES-PKCS1-v1_5.

## Reviewer notes

### Mechanism

`registerOperator` stores only `keccak256(publicKey)` and emits `OperatorAdded(id, owner, publicKey, fee)` (SSVOperators.sol:46-63, ISSVOperators.sol:16). `registerValidator` emits `ValidatorAdded(owner, operatorIds, pk, shares, cluster)` (SSVValidators.sol:147-150); shares are not stored: `validatorPKs[keccak256(pk, owner)]` holds only `keccak256(operatorIds) | 1` (ValidatorLib.sol:57). The SSV node parses shares as a 96-byte signature, a 48-byte share key and a 256-byte encrypted key per operator (`encryptedKeyLength = 256`, handlers.go:29,168-181). The SDK encrypts each share private key to the operator's RSA key with RSAES-PKCS1-v1_5 (utils.ts:54); operator keys are RSA-2048 (`keySize = 2048`, rsa_encryption.go:22). Splitting uses F = (n-1)/3 and degree n-F-1: n-F shares reconstruct the key, 3/5/7/9 of 4/7/10/13 (Threshold.ts:91-93). The BLS key signs exits, slashable messages, and for a 0x00 validator a withdrawal-address change (consensus-specs capella process_bls_to_execution_change).

`SSVNetworkSSVStakingUpgrade` inherits `SSVNetwork`; `_authorizeUpgrade` is `onlyOwner` (SSVNetwork.sol:98). No function changes an operator key or re-publishes shares, and the old events stay; an upgrade changes future encryption only. Exiting and re-depositing under a fresh key removes the exposure.

### Checks

- Block 26,639,553: proxy 0xdd9b…a4e1, implementation 0xa72a8f…08e9 (v2.0.0), admin slot empty, `owner()` 0xb350…e6b6 (Safe 1.3.0, 5-of-9, owners without code), `pendingOwner()` zero. Proxy holds 376.07 ETH and 5.31M SSV.
- OperatorAdded from block 17,507,487: 2,368 operators; 2,335 carry an RSA-2048 key (2,323 ABI base64 PEM, 7 raw base64 PEM, 5 raw DER), 33 malformed test keys.
- ValidatorAdded minus ValidatorRemoved: 296,953 − 234,827 = 62,126 active (4 operators 58,318, threshold 3; 7: 3,794, threshold 5; 13: 14, threshold 9; 10: 0). 61,560 have standard shares; 566 malformed (564 of 2 bytes), none on the beacon chain. Context, not re-run by a check; counted a second time from XATU (recount).
- Beacon state at finalized slot 15,880,000 (block 26,639,553, state root 0x12d9e8…bdc5): 61,071 of 61,560 exist (recounted: the same, and the same active stake). 0x01: 55,986 (1,449,400 ETH effective); 0x02: 3,840 (3,684,352 ETH); 0x00: 1,245 (39,840 ETH, 32 ETH each; 1,244 active, 1 exiting). Active effective 5,171,254 ETH.
- `value.usd` is the 0x00 stake a forged key can redirect: 39,840 ETH × ETH/USD $1,385.54226328 (Chainlink 0x5f4eC3Df…8419) = $55,200,004; 0x01/0x02 validators can be exited or slashed, not redirected.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26639553; discover task #2984.
- 2026-12-27: the census session ruled that PQ-39 applies and MEDIUM stands (#3609). A second count from another source matches the totals, except 60 more validators with 0x00 credentials: that source lags on changes. Confirmed.
- 2026-12-27: second reading (#5786): MEDIUM stands; fixer checks added.
