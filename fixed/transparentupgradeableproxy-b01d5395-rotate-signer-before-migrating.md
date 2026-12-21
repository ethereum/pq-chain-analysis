---
id: transparentupgradeableproxy-b01d5395-rotate-signer-before-migrating
format: 2
title: Rotate the stored mint signer before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the stored signer takes real code; the owner can replace it with setVerifyAddress.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb01d5395bdbdae752fdff2b2c9392373991fe81f'
  name: TransparentUpgradeableProxy
  code: bytecode
  code_url: https://etherscan.io/address/0xb01d5395bdbdae752fdff2b2c9392373991fe81f#code
  proxy_of: '0x6819e98f34d76fe13b64d8b1b162dff8d8394aeb'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbcd93125284a7750656c547ccee4714d85ebb5fb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the mint signer with setVerifyAddress before its account takes real code.
evidence_level: bytecode
checks:
- id: proxy-code
  code: '0xb01d5395bdbdae752fdff2b2c9392373991fe81f'
  is: contract
  bytes: 2151
  says: the proxy at this address holds 2,151 bytes of contract code
  for:
  - what
- id: proxy-src
  source: '0xb01d5395bdbdae752fdff2b2c9392373991fe81f'
  file: contracts/external/TransparentUpgradeableProxy.sol
  line: 28
  has: contract TransparentUpgradeableProxy is ERC1967Proxy {
  says: the verified source names this address TransparentUpgradeableProxy
  for:
  - name
  - what
- id: impl-slot
  storage: '0xb01d5395bdbdae752fdff2b2c9392373991fe81f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006819e98f34d76fe13b64d8b1b162dff8d8394aeb'
  says: the EIP-1967 implementation slot names 0x6819e98f34d76fe13b64d8b1b162dff8d8394aeb
  for:
  - what
- id: impl-code
  code: '0x6819e98f34d76fe13b64d8b1b162dff8d8394aeb'
  is: contract
  bytes: 8914
  says: '8,914 bytes of code; not used on its own; its proxy runs it: 0xb01d5395bdbdae752fdff2b2c9392373991fe81f'
  for:
  - what
- id: admin-slot
  storage: '0xb01d5395bdbdae752fdff2b2c9392373991fe81f'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000bcd93125284a7750656c547ccee4714d85ebb5fb'
  says: the EIP-1967 admin slot names 0xbcd93125284a7750656c547ccee4714d85ebb5fb
  for:
  - notes
- id: upgrade-src
  source: '0xb01d5395bdbdae752fdff2b2c9392373991fe81f'
  file: contracts/external/TransparentUpgradeableProxy.sol
  line: 95
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy admin can upgrade the implementation
  for:
  - notes
- id: mint-sel
  selector: '0x6819e98f34d76fe13b64d8b1b162dff8d8394aeb'
  fn: mint(uint256,uint8,uint256,uint256)
  says: the implementation has the signed mint function
  for:
  - evidence-1
  - what
- id: sig-verifier
  bytecode: '0x6819e98f34d76fe13b64d8b1b162dff8d8394aeb'
  has: 6003549091506001600160a01b031661199e82898686611a60565b6001600160a01b031614
  says: the verifier reads slot 3, recovers the signer and compares the result with it
  for:
  - evidence-1
  - justification
  - what
- id: sig-typehash
  bytecode: '0x6819e98f34d76fe13b64d8b1b162dff8d8394aeb'
  has: 6d696e7465722861646472657373206164647229
  says: the signed message type is minter(address addr)
  for:
  - evidence-1
  - what
- id: sig-prefix
  bytecode: '0x6819e98f34d76fe13b64d8b1b162dff8d8394aeb'
  has: 61190160f01b
  says: the verifier builds the EIP-712 digest with the 0x1901 prefix
  for:
  - evidence-1
  - what
- id: sig-gas
  bytecode: '0x6819e98f34d76fe13b64d8b1b162dff8d8394aeb'
  has: 6020604051602081039080840390855afa
  says: the verifier forwards all remaining gas to the ecrecover staticcall
  for:
  - evidence-1
  - what
- id: verify-slot
  storage: '0xb01d5395bdbdae752fdff2b2c9392373991fe81f'
  slot: '0x3'
  is: '0x000000000000000000000000872014193f35f2661cb08e35000cb2a69cd47c46'
  says: the stored signer in slot 3 is 0x872014193f35f2661cb08e35000cb2a69cd47c46
  for:
  - action
  - evidence-1
  - what
- id: verify-call
  call: '0xb01d5395bdbdae752fdff2b2c9392373991fe81f'
  fn: verifyAddress()(address)
  is: '0x872014193F35F2661Cb08e35000cB2a69cd47c46'
  says: verifyAddress() returns the stored signer
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x872014193f35f2661cb08e35000cb2a69cd47c46'
  is: empty
  says: the stored signer account holds no code
  for:
  - what
- id: leftcount
  call: '0xb01d5395bdbdae752fdff2b2c9392373991fe81f'
  fn: leftCount()(uint256)
  is: 0
  says: leftCount is 0
  for:
  - what
- id: counter-bytes
  bytecode: '0x6819e98f34d76fe13b64d8b1b162dff8d8394aeb'
  has: 600c91909155600d55
  says: the counter setter stores its arguments in slots 0x0c and 0x0d
  for:
  - what
- id: counter-set
  call: '0xb01d5395bdbdae752fdff2b2c9392373991fe81f'
  data: '0x7933365b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000c'
  from: '0xEEe805dDe21093B3BEA9e1441e59d626Aed28322'
  is: 0x
  says: the owner can call the counter setter to set leftCount and totalCount
  for:
  - what
- id: counter-owner-only
  call: '0xb01d5395bdbdae752fdff2b2c9392373991fe81f'
  data: '0x7933365b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000c'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner call to the counter setter reverts as not the owner
  for:
  - what
- id: owner-call
  call: '0xb01d5395bdbdae752fdff2b2c9392373991fe81f'
  fn: owner()(address)
  is: '0xEEe805dDe21093B3BEA9e1441e59d626Aed28322'
  says: the contract owner is 0xEEe805dDe21093B3BEA9e1441e59d626Aed28322
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0xeee805dde21093b3bea9e1441e59d626aed28322'
  is: empty
  says: the owner account holds no code
  for:
  - what
- id: owner-nonce
  nonce: '0xeee805dde21093b3bea9e1441e59d626aed28322'
  is: 23
  says: the owner has sent 23 transactions, so it is a live account
  for:
  - action
  - justification
  - what
- id: sig-mint-valid
  call: '0xb01d5395bdbdae752fdff2b2c9392373991fe81f'
  data: '0xf7dbe54d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b3a94bb629635f23315c7a3a79f56499a258074dfc7f64b16de7dd0e8ddc5da1a7095f9e1f4fe60d268f2aacad77310102e5c569c5688772bd415889ddb8f3fcf'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  override:
    '0xb01d5395bdbdae752fdff2b2c9392373991fe81f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts_with: out of stock!
  says: a valid signature for the overridden signer passes the check and the call stops at out of stock
  for:
  - evidence-2
  - what
- id: sig-mint-wrong
  call: '0xb01d5395bdbdae752fdff2b2c9392373991fe81f'
  data: '0xf7dbe54d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b3a94bb629635f23315c7a3a79f56499a258074dfc7f64b16de7dd0e8ddc5da1a7095f9e1f4fe60d268f2aacad77310102e5c569c5688772bd415889ddb8f3fcf'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts_with: invalid minter
  says: without the override the same signature reverts invalid minter
  for:
  - evidence-3
  - what
- id: sig-none
  call: '0xb01d5395bdbdae752fdff2b2c9392373991fe81f'
  data: '0xf7dbe54d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts_with: INVALID_SIG
  says: a recovery that returns nothing reverts INVALID_SIG
  for:
  - evidence-3
  - justification
  - what
- id: setter-sel
  selector: '0x6819e98f34d76fe13b64d8b1b162dff8d8394aeb'
  fn: setVerifyAddress(address)
  says: the implementation has setVerifyAddress(address) to replace the signer
  for:
  - action
  - justification
  - what
- id: setter-bytes
  bytecode: '0x6819e98f34d76fe13b64d8b1b162dff8d8394aeb'
  has: 600380546001600160a01b0319166001600160a01b0392909216919091179055
  says: setVerifyAddress writes its argument into slot 3
  for:
  - action
  - what
- id: set-verify-owner
  call: '0xb01d5395bdbdae752fdff2b2c9392373991fe81f'
  data: '0xb6e66b1600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  from: '0xEEe805dDe21093B3BEA9e1441e59d626Aed28322'
  is: 0x
  says: the owner can call setVerifyAddress to replace the stored signer
  for:
  - action
  - justification
  - what
- id: set-verify-nonowner
  call: '0xb01d5395bdbdae752fdff2b2c9392373991fe81f'
  data: '0xb6e66b1600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner call to setVerifyAddress reverts as not the owner
  for:
  - what
- id: init-locked
  call: '0xb01d5395bdbdae752fdff2b2c9392373991fe81f'
  data: '0x19ab453c000000000000000000000000a442fb300740304ac5d3a7113935a13279140139'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: inited!
  says: 'the initializer is locked: init reverts inited!'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b01d5395, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17 (candidate: the implementation is unverified, so the card rests on bytecode
    and simulated calls): the proxy 0xb01d5395bdbdae752fdff2b2c9392373991fe81f runs implementation 0x6819e98f34d76fe13b64d8b1b162dff8d8394aeb.
    mint recovers the signer with ecrecover and compares it with verifyAddress in slot 3; setVerifyAddress (0xb6e66b16)
    is owner-only and the owner 0xEEe805dDe21093B3BEA9e1441e59d626Aed28322 is a live account (nonce 23). Minting
    is not active at the block: leftCount is 0 and the owner-only counter setter (0x7933365b) can reopen it. The
    stored signer 0x872014193f35f2661cb08e35000cb2a69cd47c46 has no code at the block. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: signed mint recovers against stored verifyAddress in slot 3 (sig-mint-wrong/valid) and owner-only setVerifyAddress replaces it (set-verify-owner); dormant leftCount 0 stated."
  claims: "e592375f91591c2edbac9b15048d375d08ccda233218c7e462a724974c8363da"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: signed mint recovers against stored verifyAddress in slot 3 (sig-mint-wrong/valid) and owner-only setVerifyAddress replaces it (set-verify-owner); dormant leftCount 0 stated."
  claims: "e592375f91591c2edbac9b15048d375d08ccda233218c7e462a724974c8363da"
related: []
---

## What happens

The proxy runs a mint contract whose signed mint accepts only signatures from the stored verifyAddress. Minting is not active at the block: leftCount is 0, and the owner's counter setter can reopen it. If the signer's account takes real code, signed minting fails until the owner replaces it.

## Evidence

- The implementation's signed mint recovers the signer with ECDSA (an EIP-7702 delegation still recovers) and checks it against the stored verifyAddress: [bytecode](https://etherscan.io/address/0x6819e98f34d76fe13b64d8b1b162dff8d8394aeb#code).
- In a simulated call with the stored signer set to a test key, that key's valid signature passes the check and the call then reverts out of stock: [contract](https://etherscan.io/address/0xb01d5395bdbdae752fdff2b2c9392373991fe81f#code).
- Without that setting the same signature reverts invalid minter, and a recovery that returns no address reverts INVALID_SIG: [contract](https://etherscan.io/address/0xb01d5395bdbdae752fdff2b2c9392373991fe81f#code).

## Reviewer notes

### Mechanism

The proxy 0xb01d5395bdbdae752fdff2b2c9392373991fe81f delegates to implementation 0x6819e98f34d76fe13b64d8b1b162dff8d8394aeb (EIP-1967 slot). The implementation is not used on its own; its proxy runs it: 0xb01d5395bdbdae752fdff2b2c9392373991fe81f. mint(uint256,uint8,uint256,uint256) (selector 0xf7dbe54d) calls an internal verifier that builds the EIP-712 digest keccak256(0x1901 || DOMAIN_SEPARATOR || keccak256(keccak256("minter(address addr)") || uint256(msg.sender))), calls ecrecover (STATICCALL to 0x01, all gas), reverts INVALID_SIG if the recovered address is nothing, and returns true only when it equals verifyAddress in slot 3; else the mint reverts "invalid minter". The shared mint routine requires tx.origin == msg.sender ("human only") and leftCount >= amount ("out of stock!", leftCount is 0 at the block). setVerifyAddress(address) (0xb6e66b16) is owner-only and writes slot 3; the owner is 0xEEe805dDe21093B3BEA9e1441e59d626Aed28322 (no code, nonce 23). The owner-only counter setter (0x7933365b) writes leftCount (slot 0x0c) and totalCount (slot 0x0d); init is locked (slot 0x13 = 1, reverts "inited!").

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No fixed gas: the ecrecover staticcall forwards all remaining gas (GAS before STATICCALL), so the higher recovery price does not break the call by itself.
- Ruled out: The signature is checked in the call that uses it (a mint permit), not later against another party's prior action.
- Ruled out: No ERC-1271 path: the verifier compares the ecrecover result with slot 3 and never calls the signer account.
- Ruled out: The signer is not the minter: it authorizes an address by signing minter(address), and the minter calls mint with that signature; the signer has no direct-call alternative.
- Ruled out: The signed mint is not active at the block: leftCount is 0; the owner (live account, nonce 23) can reopen it with the owner-only counter setter 0x7933365b and replace the signer with setVerifyAddress.
- Ruled out: The implementation is unverified and not used on its own; its proxy runs it: 0xb01d5395bdbdae752fdff2b2c9392373991fe81f; the finding rests on bytecode and call checks and stays a candidate.
- Ruled out: The proxy admin 0xbcd93125284a7750656c547ccee4714d85ebb5fb (nonce 3) can upgrade the implementation with upgradeTo; separate from setVerifyAddress.
- Ruled out: The plain mint(uint256) beside it is whitelist-gated and shares the leftCount check; the signed mint is the path that trusts the stored signer.
- Ruled out: No replay is cited: the dossier's scan holds no replays for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
