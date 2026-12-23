---
id: contract-c9ecf5cd-fixed-signer
format: 2
title: Hyperlane ISM delivery stops if its fixed validator takes real code
status: candidate
severity: INFORMATIONAL
justification: One validator is fixed in the ISM with threshold 1; if its account takes real code, message delivery
  stops.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6'
  code: bytecode
  code_url: https://etherscan.io/address/0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6#code
  copies: 1
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new ISM and have the mailbox owner set it as the default module before the validator's account
  takes real code.
evidence_level: bytecode
checks:
- id: code-stub
  code: '0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6'
  is: contract
  bytes: 214
  says: this address holds the 214-byte clone code
  for:
  - evidence-1
  - upgradeable
  - what
- id: code-impl
  code: '0x36b25e1fe5e517bf126e677098b02ac23dd82c99'
  is: contract
  bytes: 3856
  says: the implementation is a 3,856-byte contract
  for:
  - evidence-2
- id: stub-impl
  bytecode: '0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6'
  has: 7336b25e1fe5e517bf126e677098b02ac23dd82c99
  says: the clone code pushes implementation 0x36b25e1f and delegatecalls it
  for:
  - evidence-1
  - upgradeable
- id: tail
  bytecode: '0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6'
  has: 000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000534b282f945db7cc203e25f5237ed768f533daa80000000000000000000000000000000000000000000000000000000000000080
  says: the clone tail encodes one validator and threshold 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: vt
  call: '0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0x534b282f945db7cc203e25f5237ed768f533daa8'
  - 1
  says: validatorsAndThreshold returns validator 0x534b282f and threshold 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mod
  call: '0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6'
  fn: moduleType()(uint8)
  is: 5
  says: the ISM reports module type 5, message-id multisig
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x36b25e1fe5e517bf126e677098b02ac23dd82c99'
  has: 6020604051602081039080840390855afa15
  says: the implementation calls ecrecover with all remaining gas
  for:
  - evidence-2
  - justification
  - what
- id: threshold
  bytecode: '0x36b25e1fe5e517bf126e677098b02ac23dd82c99'
  has: 217468726573686f6c64
  says: the implementation holds the !threshold revert string
  for:
  - evidence-2
  - justification
  - what
- id: noowner
  selector: '0x36b25e1fe5e517bf126e677098b02ac23dd82c99'
  fn: owner()
  absent: true
  says: the implementation has no owner function
  for:
  - admin
  - evidence-2
  - upgradeable
- id: noset
  selector: '0x36b25e1fe5e517bf126e677098b02ac23dd82c99'
  fn: setValidators(address[],uint8)
  absent: true
  says: the implementation has no validator setter
  for:
  - action
  - evidence-2
  - what
- id: noupgrade
  selector: '0x36b25e1fe5e517bf126e677098b02ac23dd82c99'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgrade function
  for:
  - action
  - admin
  - evidence-2
  - upgradeable
  - what
- id: no1271
  selector: '0x36b25e1fe5e517bf126e677098b02ac23dd82c99'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - evidence-2
  - justification
  - what
- id: owner-call
  call: '0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6'
  fn: owner()(address)
  reverts: true
  says: this address answers no owner call
  for:
  - admin
  - upgradeable
- id: verify-ok
  call: '0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6'
  fn: verify(bytes,bytes)(bool)
  args:
  - '0x000000000000000000000000816333bab58fb794916988c133a95af78ae3faa89040e573ae1f936dc30ac62a7e462fb03b937ab5bd9398643f81d92a5107055f00000470e89b52905cf799b4ed931f8446dc47dab4cb08538832a8ee737e2dfb02541263784984baad5cfd31065eb43413afcaefaca884966ee3b551223eced805918daf1b'
  - '0x0300000470000bdbda00000000000000000000000064a27e6f73945d044d661a2160088b3eea233c4d000000010000000000000000000000006aa34e173702bf10f522ab80ddd84aa659936e1b000000000000000000000000000000000000000000000000000000000000512600000000000000000000000000000000000000000000056ccdf3bfc74de9f5d1'
  is: true
  says: verify accepts a real message with the validator's signature
  for:
  - evidence-3
  - justification
  - what
- id: verify-bad
  call: '0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6'
  fn: verify(bytes,bytes)(bool)
  args:
  - '0x000000000000000000000000816333bab58fb794916988c133a95af78ae3faa89040e573ae1f936dc30ac62a7e462fb03b937ab5bd9398643f81d92a5107055f00000470e89b52905cf799b4ed931f8446dc47dab4cb08538832a8ee737e2dfb02541263784984baad5cfd31065eb43413afcaefaca884966ee3b551223eced805918daf1c'
  - '0x0300000470000bdbda00000000000000000000000064a27e6f73945d044d661a2160088b3eea233c4d000000010000000000000000000000006aa34e173702bf10f522ab80ddd84aa659936e1b000000000000000000000000000000000000000000000000000000000000512600000000000000000000000000000000000000000000056ccdf3bfc74de9f5d1'
  reverts_with: '!threshold'
  says: verify rejects a changed signature with !threshold
  for:
  - evidence-3
  - justification
  - what
- id: v1
  code: '0x534b282f945db7cc203e25f5237ed768f533daa8'
  is: empty
  says: the validator has no code at the block
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6'
  is: '0'
  says: the ISM holds no ETH at the block
  for:
  - notes
- id: mailbox-default
  call: '0xa9abc828378c9decd6268e6ddf298914ecba59cb'
  fn: defaultIsm()(address)
  is: '0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6'
  says: the mailbox's default security module is this ISM
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mailbox-domain
  call: '0xa9abc828378c9decd6268e6ddf298914ecba59cb'
  fn: localDomain()(uint32)
  is: 1
  says: the mailbox reports local domain 1
  for:
  - notes
- id: mailbox-recipient
  call: '0xa9abc828378c9decd6268e6ddf298914ecba59cb'
  fn: recipientIsm(address)(address)
  args:
  - '0x6aa34e173702bf10f522ab80ddd84aa659936e1b'
  is: '0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6'
  says: the message recipient resolves to this ISM
  for:
  - evidence-3
  - what
- id: mailbox-owner
  call: '0xa9abc828378c9decd6268e6ddf298914ecba59cb'
  fn: owner()(address)
  is: '0xDBb266197dd3Dbc8bd6dec05F261Ff07F437C4e1'
  says: the mailbox owner is 0xDBb266197dd3Dbc8bd6dec05F261Ff07F437C4e1
  for:
  - action
- id: owner-code
  code: '0xdbb266197dd3dbc8bd6dec05f261ff07f437c4e1'
  is: empty
  says: the mailbox owner has no code at the block
  for:
  - action
- id: mailbox-set
  selector: '0x712dfc1e81fb724b8215fd8bbbc2a53af35e44fe'
  fn: setDefaultIsm(address)
  says: the mailbox implementation has setDefaultIsm(address)
  for:
  - action
- id: set-default-ok
  call: '0xa9abc828378c9decd6268e6ddf298914ecba59cb'
  fn: setDefaultIsm(address)()
  args:
  - '0x36b25e1fe5e517bf126e677098b02ac23dd82c99'
  from: '0xDBb266197dd3Dbc8bd6dec05F261Ff07F437C4e1'
  is: []
  says: the owner can set a contract as the mailbox's default module
  for:
  - action
- id: set-default-no
  call: '0xa9abc828378c9decd6268e6ddf298914ecba59cb'
  fn: setDefaultIsm(address)()
  args:
  - '0x36b25e1fe5e517bf126e677098b02ac23dd82c99'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Ownable
  says: a non-owner call to setDefaultIsm reverts with Ownable
  for:
  - action
- id: tx
  tx: '0x83d65cb6a066236a2f944dd4b9ca05924ee95179103deab93477d40f45b893a0'
  to: '0xa9abc828378c9decd6268e6ddf298914ecba59cb'
  ok: true
  says: a real transaction to the mailbox succeeded
  for:
  - evidence-3
  - what
- id: ref-meta
  ref: https://github.com/hyperlane-xyz/hyperlane-monorepo/blob/d396e2c553e4bed623646abbf30b964e0a8e1609/solidity/contracts/libs/MetaProxy.sol
  says: Hyperlane's MetaProxy builds the 54-byte prefix, suffix and appended metadata
  for:
  - evidence-1
- id: ref-ism
  ref: https://github.com/hyperlane-xyz/hyperlane-monorepo/blob/d396e2c553e4bed623646abbf30b964e0a8e1609/solidity/contracts/isms/multisig/AbstractMultisigIsm.sol
  says: Hyperlane's multisig ISM verify recovers ECDSA signatures and checks !threshold
  for:
  - evidence-2
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c9ecf5cd, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-179, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Hyperlane ISM MetaProxy (214 bytes, implementation 0x36b25e1f unverified, 3,856 bytes; no owner,
    no setter, no upgrade): the clone tail fixes one validator 0x534b282f with threshold 1 (validatorsAndThreshold
    returns it; moduleType 5). verify computes the checkpoint digest, recovers the signature with ecrecover (all
    gas) and requires the recovered address to equal the validator, reverting !threshold; no ERC-1271 selector.
    A validator whose account takes real code stops counting and a relayer submitting the message cannot make it
    vouch (unfixed: third-party); the ISM is mailbox 0xa9abc828''s default module and the mailbox owner (EOA 0xDBb26619)
    can call setDefaultIsm to replace it, so the action is a new ISM and a default-module change. The clone holds
    no ETH; a real process tx succeeded at block 26,438,372. Moved from signer-upgrade-only to fixed-signer, PQ-17
    INFORMATIONAL, impact liveness, candidate (bytecode evidence). Refuter agreed with no objection; no correction.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: the clone's tail fixes validator 0x534b282f with threshold 1, the implementation recovers with ecrecover and reverts !threshold, and the mailbox owner can set a new default ISM."
  claims: "fc6760f468ac6053f597f7e7973d35ebfd293804aef9a9750e54f3f43f20e61f"
related: []
---

## What happens

This ISM is mailbox 0xa9abc828's default module. It accepts a message only when an ECDSA signature recovers to its fixed validator 0x534b282f, threshold 1, fixed in its code. If that validator takes real code, ecrecover returns nothing and delivery stops; the relayer cannot make the validator vouch.

## Evidence

- [The clone](https://etherscan.io/address/0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6#code) embeds implementation 0x36b25e1f and a tail that returns validator 0x534b282f with threshold 1; moduleType is 5.
- [The implementation](https://etherscan.io/address/0x36b25e1fe5e517bf126e677098b02ac23dd82c99#code) calls ecrecover with all gas and checks !threshold; it has no owner, setter, upgrade or ERC-1271 selector.
- [This delivery](https://etherscan.io/tx/0x83d65cb6a066236a2f944dd4b9ca05924ee95179103deab93477d40f45b893a0) went to mailbox 0xa9abc828378c9decd6268e6ddf298914ecba59cb, whose default module is this ISM; the message verifies and a changed signature reverts.

## Reviewer notes

### Mechanism

The 214-byte code at 0xc9ecf5cd64f77205e7af54e44ee62b82b2037db6 is a Hyperlane MetaProxy: a 54-byte prefix pushes implementation 0x36b25e1fe5e517bf126e677098b02ac23dd82c99 and delegatecalls it with the calldata and code tail appended. The tail is abi.encode(address[] validators, uint8 threshold) plus its own length; validatorsAndThreshold returns one validator (0x534b282f945db7cc203e25f5237ed768f533daa8) and threshold 1, and moduleType() is 5 (message-id multisig). The implementation (3,856 bytes) has five functions: moduleType, PACKAGE_VERSION, verify, signatureCount and validatorsAndThreshold. verify computes the checkpoint digest from the message origin, the metadata's merkle tree hook, root and index, and the message id; reads the signature at offset 68; recovers it with ECDSA (STATICCALL to 0x01, all remaining gas); and requires the recovered address to equal the validator, else reverts !threshold. It has no owner, setValidators, upgradeTo or isValidSignature selector. The validator has no code at the block; the clone holds 0 ETH. Mailbox 0xa9abc828378c9decd6268e6ddf298914ecba59cb (domain 1) has defaultIsm() = this address, and a real process transaction at block 26,438,372 succeeded; its setDefaultIsm(address) is callable by the owner (EOA 0xDBb266197dd3Dbc8bd6dec05F261Ff07F437C4e1; non-owner reverts Ownable).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the implementation has no isValidSignature selector and its only external call is the ecrecover STATICCALL; a signer with real code is never asked.
- Ruled out: A validator setter or upgrade: the implementation has no owner, setValidators or upgradeTo selector, and the clone answers no owner call; the implementation and set are in the clone's code.
- Ruled out: A set not fixed: validatorsAndThreshold decodes the clone tail, which is part of the code at this address.
- Ruled out: A fixed gas amount: verify forwards all remaining gas to ecrecover (GAS STATICCALL), so the price change does not cap it.
- Ruled out: Locked funds: the ISM holds no ETH and no priced token; its functions are view or pure and move no value.
- Ruled out: The mailbox owner can replace the default module: setDefaultIsm(address) is present, the owner is an EOA, the owner's call succeeds and a non-owner's reverts.
- Ruled out: Root issue: no upgrade path exists, so the validator is fixed in code (fixed-signer), not replaceable only by an upgrade (signer-upgrade-only).
- Ruled out: The validator is not already a contract: it has no code at the block, so its signatures work today.
- Ruled out: Usage: the row's note reports 1,322 recoveries up to a later block; this card reads no traces and shows the mailbox's default module and a successful process transaction instead.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
