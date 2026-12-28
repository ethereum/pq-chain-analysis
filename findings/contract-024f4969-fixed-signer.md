---
id: contract-024f4969-fixed-signer
format: 2
title: Hyperlane ISM delivery stops if either fixed validator takes real code
status: confirmed
severity: INFORMATIONAL
justification: Both validators are fixed in the clone's code; if either takes real code, verify reverts and delivery
  stops.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x024f49698d0942137db4ae7662c27fae2dd9f116'
  project: hyperlane
  code: bytecode
  code_url: https://etherscan.io/address/0x024f49698d0942137db4ae7662c27fae2dd9f116#code
  copies: 1
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new ISM without the migrating validator and repoint the route before that validator's account takes
  real code.
evidence_level: source
checks:
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f764ec3569598fde1e4fda5696fffbb640cb56a6/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [notes]
- id: code-clone
  code: '0x024f49698d0942137db4ae7662c27fae2dd9f116'
  is: contract
  bytes: 246
  says: this address holds the 246-byte meta-proxy code
  for:
  - evidence-1
- id: impl-push
  bytecode: '0x024f49698d0942137db4ae7662c27fae2dd9f116'
  has: 73ad076031cdc1631916d3e84672604cafcba4e3c25af43d3d93803e603457fd5bf3
  says: the stub pushes implementation 0xad076031cdc1631916d3e84672604cafcba4e3c2 and delegatecalls it
  for:
  - evidence-1
  - upgradeable
- id: tail
  bytecode: '0x024f49698d0942137db4ae7662c27fae2dd9f116'
  has: 0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000001ec2a0d6855c796f851f0b24f47e97fb716892250000000000000000000000007924c9b87bd6c83b042e98f46eba167334a60c4800000000000000000000000000000000000000000000000000000000000000a0
  says: the code tail encodes the two validators and threshold 2
  for:
  - evidence-1
- id: vt
  call: '0x024f49698d0942137db4ae7662c27fae2dd9f116'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0x1ec2a0d6855c796f851f0b24f47e97fb71689225'
    - '0x7924c9b87bd6c83b042e98f46eba167334a60c48'
  - 2
  says: validatorsAndThreshold returns the two fixed validators and threshold 2
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mod
  call: '0x024f49698d0942137db4ae7662c27fae2dd9f116'
  fn: moduleType()(uint8)
  is: 5
  says: the module reports message-id multisig type 5
  for:
  - what
- id: args-src
  source: '0xad076031cdc1631916d3e84672604cafcba4e3c2'
  file: contracts/isms/multisig/StaticMultisigIsm.sol
  lines:
  - 21
  - 25
  has: return abi.decode(MetaProxy.metadata(), (address[], uint8));
  says: validatorsAndThreshold decodes the validator set and threshold from the clone's own code
  for:
  - action
  - justification
  - what
- id: meta-layout
  source: '0xad076031cdc1631916d3e84672604cafcba4e3c2'
  file: contracts/libs/MetaProxy.sol
  lines:
  - 10
  - 21
  has: abi.encodePacked(
  says: the MetaProxy code is the stub, the implementation address, the suffix, the metadata and its length
  for:
  - notes
- id: meta-read
  source: '0xad076031cdc1631916d3e84672604cafcba4e3c2'
  file: contracts/libs/MetaProxy.sol
  lines:
  - 24
  - 38
  has: let posOfMetadataSize := sub(calldatasize(), 32)
  says: metadata() reads the metadata tail from the end of the call data
  for:
  - notes
- id: verify-src
  source: '0xad076031cdc1631916d3e84672604cafcba4e3c2'
  file: contracts/isms/multisig/AbstractMultisigIsm.sol
  lines:
  - 98
  - 126
  has: address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));
  says: verify recovers each signature with ECDSA and matches it to a validator in order
  for:
  - evidence-2
  - justification
  - what
- id: threshold-src
  source: '0xad076031cdc1631916d3e84672604cafcba4e3c2'
  file: contracts/isms/multisig/AbstractMultisigIsm.sol
  lines:
  - 112
  - 124
  has: require(_validatorIndex < _validatorCount, "!threshold");
  says: a signature that matches no remaining validator makes verify revert
  for:
  - notes
- id: ecdsa-zero
  source: '0xad076031cdc1631916d3e84672604cafcba4e3c2'
  file: ../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 142
  has: if (signer == address(0)) {
  says: ECDSA treats an empty ecrecover result as an invalid signature
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0xad076031cdc1631916d3e84672604cafcba4e3c2'
  file: ../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts when ecrecover returns no address
  for:
  - justification
  - what
- id: change
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns empty output for real code unless its own code vouches, and still recovers
    an EIP-7702 delegation
  for:
  - justification
  - what
- id: mailbox-open
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  lines:
  - 13115
  - 13119
  has: function process(bytes calldata _metadata, bytes calldata _message)
  says: process is external and payable, with no caller restriction
  for:
  - action
  - evidence-3
  - what
- id: mailbox-verify
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  lines:
  - 13149
  - 13159
  has: 'require( ism.verify(_metadata, _message), "Mailbox: ISM verification failed" );'
  says: the Mailbox calls the recipient's ISM verify and reverts delivery if it fails
  for:
  - action
  - evidence-3
  - what
- id: mailbox-recipient
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  lines:
  - 13315
  - 13338
  has: return defaultIsm;
  says: the Mailbox uses the ISM the recipient names, else the default ISM
  for:
  - notes
- id: mailbox-default
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: defaultIsm()(address)
  is: '0xb05bbc4793d8db2b87115bb7e6304f0216a8c6eb'
  says: the mainnet Mailbox default ISM at the block is the routing tree 0xb05bbc47, not this address
  for:
  - notes
- id: no-owner
  selector: '0xad076031cdc1631916d3e84672604cafcba4e3c2'
  fn: owner()
  absent: true
  says: the implementation has no owner function
  for:
  - action
  - admin
  - evidence-2
  - upgradeable
  - what
- id: no-set
  selector: '0xad076031cdc1631916d3e84672604cafcba4e3c2'
  fn: setValidators(address[],uint8)
  absent: true
  says: the implementation has no validator setter
  for:
  - action
  - evidence-2
  - what
- id: no-upgrade
  selector: '0xad076031cdc1631916d3e84672604cafcba4e3c2'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgrade function
  for:
  - action
  - evidence-2
  - upgradeable
  - what
- id: no-1271
  selector: '0xad076031cdc1631916d3e84672604cafcba4e3c2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - evidence-2
- id: owner-call
  call: '0x024f49698d0942137db4ae7662c27fae2dd9f116'
  fn: owner()(address)
  reverts: true
  says: this address answers no owner call
  for:
  - admin
  - upgradeable
  - what
- id: verify-empty
  call: '0x024f49698d0942137db4ae7662c27fae2dd9f116'
  fn: verify(bytes,bytes)(bool)
  args:
  - 0x
  - 0x
  reverts: true
  says: verify rejects an empty metadata and message
  for:
  - notes
- id: val1-code
  code: '0x1ec2a0d6855c796f851f0b24f47e97fb71689225'
  is: empty
  says: validator 1 has no code at the block
  for:
  - what
- id: val2-code
  code: '0x7924c9b87bd6c83b042e98f46eba167334a60c48'
  is: empty
  says: validator 2 has no code at the block
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x024f49698d0942137db4ae7662c27fae2dd9f116'
  is: '0'
  says: this address holds no ETH at the block
  for:
  - notes
- id: team
  source: '0xad076031cdc1631916d3e84672604cafcba4e3c2'
  file: contracts/isms/multisig/AbstractMultisigIsm.sol
  line: 9
  has: HYPERLANE
  says: the verified source names the Hyperlane team
  for:
  - project
- id: pkg
  source: '0xad076031cdc1631916d3e84672604cafcba4e3c2'
  file: contracts/PackageVersioned.sol
  line: 10
  has: string public constant PACKAGE_VERSION = "7.0.0";
  says: the implementation is Hyperlane package version 7.0.0
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-024f4969, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice with unfixed: third-party: this 246-byte Hyperlane MetaProxy
    fixes two validators and threshold 2 in its code (implementation 0xad076031); verify recovers each validator
    with ECDSA and reverts on an empty recovery. A relayer submits the Mailbox process call, the recipient loses
    delivery, and the validators cannot be replaced (no owner, setter or upgrade); no ERC-1271. Author and refuter
    agree; no reader correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the 246-byte MetaProxy fixes two validators and threshold 2 in its code; verify recovers them with ECDSA and reverts on an empty recovery; no owner, setter, upgrade or ERC-1271; a relayer sends and the recipient loses delivery, so unfixed third-party fits; no other card covers this contract."
  claims: "7ce89d4d470663d95fed74e5842dc9ac3093651044858389021ecc1ba52a3308"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Search named; the cited record (commit f764ec35, routes.tsv) has no row for this module, so none relies on it; 27 checks pass, 2 refs not re-run; INFORMATIONAL holds."
  claims: "0802c281100bb5fdfb60690337cf743fff620f032eb5bc83d374974c8389fafd"
related: []
---

## What happens

This Hyperlane ISM needs ECDSA signatures from both fixed validators. If either takes real code, ecrecover returns nothing and verify reverts, so delivery stops; EIP-7702 delegations work. A relayer sends; the recipient loses delivery, and it cannot make a validator vouch or replace the validators.

## Evidence

- [The clone](https://etherscan.io/address/0x024f49698d0942137db4ae7662c27fae2dd9f116#code) delegates to 0xad076031cdc1631916d3e84672604cafcba4e3c2 and fixes two validators and threshold 2.
- [The implementation](https://repo.sourcify.dev/1/0xad076031cdc1631916d3e84672604cafcba4e3c2) recovers signatures with ECDSA against those validators and has no setter, owner, upgrade or ERC-1271.
- [The Mailbox](https://repo.sourcify.dev/1/0x7b4d881c122a5e61adcffb56a2e3ce9927d53455) calls the recipient's ISM verify before delivering a message and reverts if it fails; a relayer submits it.

## Reviewer notes

### Mechanism

The 246-byte code is an EIP-3448 MetaProxy: its stub pushes implementation 0xad076031cdc1631916d3e84672604cafcba4e3c2 and DELEGATECALLs it with the tail appended to calldata; the tail is abi.encode(address[] validators, uint8 threshold). Hyperlane's verified StaticMessageIdMultisigIsm has validatorsAndThreshold (StaticMultisigIsm.sol 21-25), pure, decoding MetaProxy.metadata() (MetaProxy.sol 24-38) from that tail: two validators and threshold 2 are fixed in this address's code. verify (AbstractMultisigIsm.sol 98-126) requires threshold > 0, recovers each signature with ECDSA.recover and matches it to a validator in order, reverting !threshold on a miss; both must sign. ECDSA.recover (ECDSA.sol 88-92) calls ecrecover and reverts "ECDSA: invalid signature" on address(0). Under the amended EIP-8151, ecrecover returns empty output for an account with real code unless its own code wrote a vouch slot earlier in the transaction; an EIP-7702 delegation still recovers, so such a validator makes verify revert unless it vouches. Its only external functions are moduleType, PACKAGE_VERSION, signatureCount, verify and validatorsAndThreshold; it has no owner, setter, upgrade or ERC-1271, and the clone answers no owner call. A Hyperlane Mailbox's process (Mailbox.sol 13115-13159) is external payable with no caller restriction, calls the recipient's ISM verify and reverts delivery if verify fails. A relayer submits the message and cannot make a validator vouch; the recipient loses delivery.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. Searched, none found: no contract reaches this module. So no reader's funds lock for good, and the card stays INFORMATIONAL (the census on #6070).

### Checks

- Ruled out: A validator with real code already: both validators are accounts with no code at the block (checks val1-code, val2-code).
- Ruled out: The mainnet Mailbox default route: defaultIsm at the block is 0xb05bbc4793d8db2b87115bb7e6304f0216a8c6eb, a routing tree, not this address; a recipient can still name this ISM itself (checks mailbox-default, mailbox-recipient).
- Ruled out: Value: the address holds 0 ETH at the block and no priced tokens are read; it only verifies messages (check balance).
- Ruled out: Copies: the validator set sits in this address's own code, so this card is about this instance alone.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: #6071: the contracts that rely on it were searched and counted; none locks funds.
