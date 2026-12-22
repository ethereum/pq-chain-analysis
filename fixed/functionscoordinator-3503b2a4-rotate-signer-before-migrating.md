---
id: functionscoordinator-3503b2a4-rotate-signer-before-migrating
format: 2
title: Dormant Functions coordinator would refuse signers that take real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant; nothing breaks unless future signers move to real code, and the owner can replace their
  keys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3503b2a4692f62dd2c5d4c0a6546fb50ba579acf'
  name: FunctionsCoordinator
  code: verified
  code_url: https://etherscan.io/address/0x3503b2a4692f62dd2c5d4c0a6546fb50ba579acf#code
  copies: 2
  family: 873b4c42801b624d923791e13fd1d59a
  upgradeable: 'no'
  admin: '0x9f82e8eada0b305a1ea952ca00cc8910d560000b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any signer key with setConfig before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3503b2a4692f62dd2c5d4c0a6546fb50ba579acf'
  file: src/v0.8/functions/dev/v1_X/ocr/OCR2Base.sol
  line: 340
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: each report signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x3503b2a4692f62dd2c5d4c0a6546fb50ba579acf'
  file: src/v0.8/functions/dev/v1_X/ocr/OCR2Base.sol
  line: 342
  has: if (o.role != Role.Signer) revert ReportInvalid("address not authorized to sign");
  says: the recovered address must be a stored signer, else the report reverts
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3503b2a4692f62dd2c5d4c0a6546fb50ba579acf'
  file: src/v0.8/functions/dev/v1_X/ocr/OCR2Base.sol
  line: 144
  has: s_oracles[args.signers[i]] = Oracle(uint8(i), Role.Signer);
  says: setConfig stores the new signer keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-only
  source: '0x3503b2a4692f62dd2c5d4c0a6546fb50ba579acf'
  file: src/v0.8/functions/dev/v1_X/ocr/OCR2Base.sol
  line: 115
  has: onlyOwner {
  says: setConfig is callable only by the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x3503b2a4692f62dd2c5d4c0a6546fb50ba579acf'
  fn: owner()(address)
  is: '0x9f82e8eada0b305a1ea952ca00cc8910d560000b'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x9f82e8eada0b305a1ea952ca00cc8910d560000b'
  is: empty
  says: the owner is a plain account
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x9f82e8eada0b305a1ea952ca00cc8910d560000b'
  min: 396
  says: the owner has sent at least 396 transactions
  for:
  - action
  - evidence-2
- id: config
  call: '0x3503b2a4692f62dd2c5d4c0a6546fb50ba579acf'
  fn: latestConfigDetails()(uint32,uint32,bytes32)
  is:
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'no configuration was ever set: count 0, block 0, empty digest'
  for:
  - evidence-2
  - justification
  - what
- id: transmitters
  call: '0x3503b2a4692f62dd2c5d4c0a6546fb50ba579acf'
  fn: transmitters()(address[])
  is: []
  says: no transmitters are registered
  for:
  - evidence-2
  - what
- id: transmit-fails
  call: '0x3503b2a4692f62dd2c5d4c0a6546fb50ba579acf'
  data: '0xb1dc65a400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4e487b710000000000000000000000000000000000000000000000000000000000000032'
  says: a well-formed one-signature report reverts at the transmitter check (array index panic) because nothing
    is configured
  for:
  - evidence-2
  - justification
  - what
- id: setconfig-owner
  call: '0x3503b2a4692f62dd2c5d4c0a6546fb50ba579acf'
  data: '0xe3d0e71200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000010010000000000000000000000000000000000000000000000000000000000001002000000000000000000000000000000000000000000000000000000000000100300000000000000000000000000000000000000000000000000000000000010040000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000200100000000000000000000000000000000000000000000000000000000000020020000000000000000000000000000000000000000000000000000000000002003000000000000000000000000000000000000000000000000000000000000200400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9f82e8eada0b305a1ea952ca00cc8910d560000b'
  is: 0x
  says: setConfig with four signers and f = 1, called by the owner, succeeds
  for:
  - action
  - evidence-2
- id: setconfig-other
  call: '0x3503b2a4692f62dd2c5d4c0a6546fb50ba579acf'
  data: '0xe3d0e71200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000010010000000000000000000000000000000000000000000000000000000000001002000000000000000000000000000000000000000000000000000000000000100300000000000000000000000000000000000000000000000000000000000010040000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000200100000000000000000000000000000000000000000000000000000000000020020000000000000000000000000000000000000000000000000000000000002003000000000000000000000000000000000000000000000000000000000000200400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: Only callable by owner
  says: setConfig from another address reverts
  for:
  - what
- id: router-const
  bytecode: '0x3503b2a4692f62dd2c5d4c0a6546fb50ba579acf'
  has: 65dcc24f8ff9e51f10dcc7ed1e4e2a61e6e14bd6
  says: the router address is fixed in the runtime code
  for:
  - what
- id: route
  call: '0x65dcc24f8ff9e51f10dcc7ed1e4e2a61e6e14bd6'
  fn: getContractById(bytes32)(address)
  args:
  - '0x66756e2d657468657265756d2d6d61696e6e65742d3100000000000000000000'
  is: '0x2557392efb550ddee9b8799ea478e624e964d49b'
  says: the router maps fun-ethereum-mainnet-1 to another coordinator
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3503b2a4692f62dd2c5d4c0a6546fb50ba579acf'
  is: 0
  says: the coordinator holds no ETH
  for:
  - notes
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3503b2a4692f62dd2c5d4c0a6546fb50ba579acf'
  is: 0
  says: the coordinator holds no LINK
  for:
  - notes
- id: don-key-set
  call: '0x3503b2a4692f62dd2c5d4c0a6546fb50ba579acf'
  fn: getDONPublicKey()(bytes)
  is: '0x049047a16503e450a950ba44ed75cd7848f22bf1052e26c0e88e726b32d575148692eee529b67605211e59f297364b6e50298adea74d7384ec4530c424bf83426f'
  says: the DON public key is set
  for:
  - what
- id: thr-key-set
  call: '0x3503b2a4692f62dd2c5d4c0a6546fb50ba579acf'
  fn: getThresholdPublicKey()(bytes)
  is: '0x7b2247726f7570223a2250323536222c22475f626172223a2242486d79387967377778486e4853487a4d515a3257632f35763274474444507868695162642b386a5578354b4955564834666a6258577a2b717148566970765130612f2f526b6f4e787a426a3948664148616c324676633d222c2248223a2242417a51337a69436972766d446d4c666f2b6978547334382f44616b644d75536d35595a6b394b6552316443382b6568313750736c46415234514f696677384d5854696e544f5646747277792f474956795664683747413d222c22484172726179223a5b22425044474c5252613050454565566e575232594b626c5236366e7a7a64442f5a384c59574663556f42546b66506f626c527841584b4b2b7a49756b32626f524c48414f6c5272696b5a6f4d386e4a57586b4c44554836553d222c2242495a5639356f63382f37486637396277305a6a776655707548703844332b584a656974517032537264583170306939612f685431323841477658714263474b747159565a4548505154746130794a6e692f7a4977796b3d222c224247666252595645494c76624e576d3244355162353844686b7067742f594c30646a49524831546f69514c2b78634c4c35756f524139514f34786f393658547a634673352f36776665485375696c7934475357625a63773d222c22425077576651317431706c765a6f626d344a537964434661364a444b4d536575587142542f4e7a4c7354645858566a3677467a55693667664c70646c43314b4f62524e6f7239364a66664841656f76785443486d5073673d225d7d'
  says: the threshold public key is set
  for:
  - what
- id: key-setters
  source: '0x3503b2a4692f62dd2c5d4c0a6546fb50ba579acf'
  file: src/v0.8/functions/dev/v1_X/FunctionsCoordinator.sol
  lines:
  - 58
  - 74
  has: function setDONPublicKey(bytes calldata donPublicKey) external override onlyOwner {
  says: both public keys are set only by the owner
  for:
  - what
- id: version-here
  call: '0x3503b2a4692f62dd2c5d4c0a6546fb50ba579acf'
  fn: typeAndVersion()(string)
  is: Functions Coordinator v1.1.0
  says: this coordinator is version 1.1.0
  for:
  - what
- id: version-other
  call: '0x2557392efb550ddee9b8799ea478e624e964d49b'
  fn: typeAndVersion()(string)
  is: Functions Coordinator v1.3.1
  says: the coordinator the router uses is version 1.3.1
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
- who: r-3503b2a4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and title: the coordinator is not ''never configured''; its owner set the DON and threshold
    public keys. Only its signer set (setConfig) was never set; the card should say ''Its signer set was never configured''
    and that the router sends requests to a newer coordinator. (the card was edited after this answer)'
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: dormant Chainlink Functions coordinator v1.1.0 (signer set never configured; router
    uses a newer coordinator); live owner can setConfig. Corrected after a refuter: the card now says only the signer
    set was never configured. LOW -> INFORMATIONAL.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "677f842925fa81cd4b47d6368c1f8be13eea4856b99f8c7b3678eb6e51e8060a"
related: []
---

## What happens

This coordinator accepts reports only with ECDSA signatures from signer keys its owner sets. Its DON and threshold public keys are set, but its signer set was never configured, so no report goes through. The router uses a newer coordinator. Signers set later stop counting once they take real code.

## Evidence

- [transmit](https://etherscan.io/address/0x3503b2a4692f62dd2c5d4c0a6546fb50ba579acf#code) recovers each signature with ecrecover and rejects any address not stored as a signer; an EIP-7702 delegation still recovers.
- Its [owner](https://etherscan.io/address/0x9f82e8eada0b305a1ea952ca00cc8910d560000b), a plain account, can set signers with setConfig; none are set, and a test report reverts.

## Reviewer notes

### Mechanism

transmit (OCR2Base, lines 293-353) checks the calldata length, requires (n + f) / 2 + 1 signatures and a registered transmitter (msg.sender), then recovers each signature with ecrecover (line 340) and requires the recovered address to be stored with Role.Signer (line 342); _report then fulfils requests through the router. There is no pause on this path. setConfig (lines 108-180, onlyOwner) replaces all signers and transmitters (line 144 stores each signer). At block 26,438,999 latestConfigDetails returns config count 0 and an empty digest and transmitters() is empty: the signer set was never configured, so a transmit attempt reverts at the transmitter check (array index panic 0x32). The owner, a plain account with nonce 396, can call setConfig (simulated from it: succeeds; from another address: 'Only callable by owner'). The DON public key and threshold public key are set (both getters return data; their setters, lines 58 and 74, are onlyOwner and the constructor sets neither).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: transmit has none (lines 336-346).
- Ruled out: a fixed gas amount: the Solidity ecrecover builtin forwards the available gas (line 340).
- Ruled out: the transmitter check compares msg.sender, not a signature, so a transmitter with real code can still send.
- Ruled out: a dead owner: owner() has no code and has sent 396 transactions, and a simulated setConfig from it succeeds.
- Ruled out: closed for good: no signer is set, but the live owner can set signers, so the path can open again.
- Ruled out: holdings: 0 ETH and 0 LINK at the block; whose is left empty.
- Ruled out: the router fixed in its code (0x65dcc24f...) maps the id fun-ethereum-mainnet-1 to coordinator 0x2557392efb550ddee9b8799ea478e624e964d49b, version 1.3.1 against 1.1.0 here; whether another id points here would need logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
