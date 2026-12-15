---
id: eternalstorageproxy-c071da49-rotate-signer-before-migrating
format: 2
title: EIDOO bridge validators must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a validator moves to real code; the validator list's owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc071da49b664fb8353d9554e09d8a2e010447a8c'
  name: EternalStorageProxy
  code: bytecode
  code_url: https://etherscan.io/address/0xc071da49b664fb8353d9554e09d8a2e010447a8c#code
  proxy_of: '0x24e97c7b653dddf46ea09b44c433fa4197519cb5'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4b21a5b1db5943c0df2ea875668ab72aadb3d974'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a validator with removeValidator and addValidator before moving that validator's account to real
  code.
evidence_level: bytecode
checks:
- id: impl
  call: '0xc071da49b664fb8353d9554e09d8a2e010447a8c'
  fn: implementation()(address)
  is: '0x24e97c7b653dddf46ea09b44c433fa4197519cb5'
  says: the proxy runs implementation 0x24e97c7b
  for:
  - proxy_of
- id: impl-slot
  storage: '0xc071da49b664fb8353d9554e09d8a2e010447a8c'
  slot: '0x8'
  is: '0x00000000000000000000000024e97c7b653dddf46ea09b44c433fa4197519cb5'
  says: slot 8 stores the implementation address
  for:
  - proxy_of
- id: upgrade
  source: '0xc071da49b664fb8353d9554e09d8a2e010447a8c'
  file: contracts/upgradeability/OwnedUpgradeabilityProxy.sol
  lines:
  - 49
  - 51
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner
  says: the upgradeability owner can switch the implementation
  for:
  - upgradeable
- id: upowner
  call: '0xc071da49b664fb8353d9554e09d8a2e010447a8c'
  fn: upgradeabilityOwner()(address)
  is: '0xe3ab583c069c9207e1bb5dfb9a3c3cf01fef18cd'
  says: the upgradeability owner is set
  for:
  - upgradeable
- id: execsig
  selector: '0x24e97c7b653dddf46ea09b44c433fa4197519cb5'
  fn: executeSignatures(uint8[],bytes32[],bytes32[],bytes)
  says: the implementation has the signed entry point executeSignatures
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x24e97c7b653dddf46ea09b44c433fa4197519cb5'
  has: 8101516040805160008082528185018084529790975260ff9095168582015260608501939093526080840152905160a0808401949293601f19830193908390039091019190865af1
  says: the implementation calls the ecrecover precompile with v, r, s and forwards all gas
  for:
  - evidence-1
  - justification
  - what
- id: isvalidator
  selector: '0x24e97c7b653dddf46ea09b44c433fa4197519cb5'
  fn: isValidator(address)
  says: the implementation asks the validator list about a recovered address
  for:
  - evidence-1
  - justification
  - what
- id: valcontract
  call: '0xc071da49b664fb8353d9554e09d8a2e010447a8c'
  fn: validatorContract()(address)
  is: '0xbe5bb78a015ac2feb9cd48193b6bafdc021c79dd'
  says: the bridge trusts validator list 0xbe5bb78a
  for:
  - what
- id: validators
  call: '0xbe5bb78a015ac2feb9cd48193b6bafdc021c79dd'
  fn: validatorList()(address[])
  is:
  - '0x80ace9a14cdc7be9145d39018129d5149300ec35'
  - '0x326e2e14926f0f415fc7ff338559c1e05b312b8d'
  says: the list holds two validators
  for:
  - evidence-2
  - what
- id: required
  call: '0xbe5bb78a015ac2feb9cd48193b6bafdc021c79dd'
  fn: requiredSignatures()(uint256)
  is: '1'
  says: one validator signature is enough
  for:
  - evidence-2
  - what
- id: val1-code
  code: '0x80ace9a14cdc7be9145d39018129d5149300ec35'
  is: empty
  says: the first validator has no code
  for:
  - evidence-2
- id: val2-code
  code: '0x326e2e14926f0f415fc7ff338559c1e05b312b8d'
  is: empty
  says: the second validator has no code
  for:
  - evidence-2
- id: rotate
  selector: '0xa96eb1d2c5b9985f5e8d90c4312a54fca1896464'
  fn: removeValidator(address)
  says: the validator list's code has removeValidator
  for:
  - action
  - justification
- id: rotate-add
  selector: '0xa96eb1d2c5b9985f5e8d90c4312a54fca1896464'
  fn: addValidator(address)
  says: the validator list's code has addValidator
  for:
  - notes
- id: valowner
  call: '0xbe5bb78a015ac2feb9cd48193b6bafdc021c79dd'
  fn: owner()(address)
  is: '0xc08304afd4b4cc86992dff1d135a44128a123376'
  says: the validator list has an owner
  for:
  - action
  - justification
- id: valowner-live
  code: '0xc08304afd4b4cc86992dff1d135a44128a123376'
  is: empty
  says: the owner is an account without code, not a dead or zero address
  for:
  - action
  - justification
- id: token-bridge
  call: '0xace4586ee8ff5eabefc07056ed41ec30a4964f94'
  fn: bridgeContract()(address)
  is: '0xc071da49b664fb8353d9554e09d8a2e010447a8c'
  says: the EDO token names this address its bridge
  for:
  - what
- id: supply
  call: '0xace4586ee8ff5eabefc07056ed41ec30a4964f94'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc071da49b664fb8353d9554e09d8a2e010447a8c'
  is: '0'
  says: the bridge holds no ETH
  for:
  - what
- id: mint
  selector: '0x24e97c7b653dddf46ea09b44c433fa4197519cb5'
  fn: mint(address,uint256)
  says: the implementation's code holds the token's mint selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-c071da49, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIDOO bridge (EternalStorageProxy over unverified code): minting needs an ECDSA signature from a
    validator on a separate list, two accounts without code; PQ-17 migration notice, INFORMATIONAL, fixed by the
    list owner''s removeValidator and addValidator. Refuter agreed with no objections; the author''s questions on
    the operator and recent use stay open, so the card remains a candidate.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSignatures recovers signers with ecrecover and checks isValidator on 0xbe5bb78a (two codeless validators, one required); its live owner can removeValidator/addValidator."
  claims: "1ddaa0219506bd99c31fab6e2d28c547ee287b884620b13fab8635f45482dba2"
related: []
---

## What happens

This bridge mints the EIDOO token when validators from a separate list sign with ECDSA. The list has two validators; one signature is enough. A validator whose account takes real code stops counting; an EIP-7702 delegation keeps working. The token has no supply and the bridge holds no ETH.

## Evidence

- The [bridge's code](https://etherscan.io/address/0x24e97c7b653dddf46ea09b44c433fa4197519cb5#code) recovers each signer with ecrecover and asks the validator list whether it is a validator.
- The [validator list](https://etherscan.io/address/0xbe5bb78a015ac2feb9cd48193b6bafdc021c79dd#readProxyContract) holds two validators without code and requires one signature.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy whose implementation (storage slot 8, implementation()) is 0x24e97c7b, unverified bytecode of a native-to-ERC bridge, interface version 2.3.0. Its executeSignatures(uint8[],bytes32[],bytes32[],bytes) recovers each signature with a call to the ecrecover precompile that forwards all remaining gas, and asks validatorContract() (0xbe5bb78a, a proxy over unverified code 0xa96eb1d2) isValidator(recovered); requiredSignatures() is 1 and validatorList() holds two accounts without code. The bridge mints the EDO token 0xace4586e, whose bridgeContract() is this address. Under EIP-8151 a validator that moves its account to real code recovers nothing and its signatures stop counting. The validator list's owner 0xc08304af (an account without code, never sent a transaction, presumed live) can call removeValidator and addValidator. The proxy's upgradeability owner 0xe3ab583c can upgradeTo a new implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards GAS (bytes 601f1983...865af1 end in GAS CALL), so the higher price breaks nothing by itself.
- Ruled out: validators already with code: both validators have empty code at the block.
- Ruled out: an ERC-1271 path for validators with code: the bridge's bytecode has no isValidSignature selector (0x1626ba7e or 0x20c13b0b).
- Ruled out: copies: the dossier lists no copies or dependents of this code.

### Questions

- The bridge and validator list implementations have no verified source; the reading rests on bytecode selectors and the disassembly of the recovery call. Can someone confirm the code against verified or upstream source?
- Who runs this bridge and holds the validator keys (the token is named EIDOO, which is only a lead), and has anything called it in the last 90 days? Validator 0x80ace9a1 has sent one transaction and 0x326e2e14 none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
