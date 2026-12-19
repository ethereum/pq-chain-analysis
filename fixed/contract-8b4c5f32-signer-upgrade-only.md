---
id: contract-8b4c5f32-signer-upgrade-only
format: 2
title: Wallet's upgrade signers can be replaced only by an upgrade they sign
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only if a signer moves to real code: both signers must sign, so one such move ends all upgrades.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  code: bytecode
  code_url: https://etherscan.io/address/0x8b4c5f329dc428eb5ab40a367269d7c763f3819a#code
  proxy_of: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  copies: 2
  family: 18d240635452bac91791a3fac7340a7a
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace an upgrade signer through an upgrade both sign before either moves its account to real code.
evidence_level: bytecode
checks:
- id: code-proxy
  code: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  is: contract
  bytes: 7451
  says: the address holds the 7,451-byte proxy
  for:
  - notes
- id: impl-slot
  storage: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  says: the EIP-1967 implementation slot points at the wallet code
  for:
  - upgradeable
- id: sel-execute
  selector: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  fn: execute(address,bytes,bytes)
  says: the proxy has execute(address,bytes,bytes), its signed entry point
  for:
  - action
  - evidence-1
  - what
- id: sel-upgrade
  selector: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  fn: upgradeTo(address)
  says: the proxy has upgradeTo
  for:
  - evidence-2
  - upgradeable
  - what
- id: sel-upgradecall
  selector: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  fn: upgradeToAndCall(address,bytes)
  says: the proxy has upgradeToAndCall
  for:
  - action
  - evidence-2
  - upgradeable
  - what
- id: self-only
  bytecode: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614
  says: the upgrade functions compare msg.sender with address(this) (ADDRESS, CALLER, EQ at 0x31a; reverts 'Only
    callable from within contract')
  for:
  - action
  - evidence-2
  - upgradeable
  - what
- id: self-target
  bytecode: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  has: 60003073ffffffffffffffffffffffffffffffffffffffff168673ffffffffffffffffffffffffffffffffffffffff1614
  says: execute requires its target to be the wallet itself (0x705; reverts 'Not a self-call'), then calls it with
    the signed data
  for:
  - action
  - what
- id: ecrecover
  bytecode: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  has: 5b600060018d86868660405160008152602001604052604051610c569493929190611b04565b6020604051602081039080840390855afa
  says: execute recovers each 65-byte signature with a STATICCALL to precompile 0x01 with all gas (0xc31-0xc67)
  for:
  - evidence-1
  - justification
  - what
- id: owner-map
  bytecode: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  has: 60017f7205e0ddcd03ff98b0b963b522f08ebeccd4c4e6629f42d0d907ae576afb651e
  says: each recovered address is looked up in a signer mapping stored at a fixed slot (0xdb7; reverts 'Signature
    validation failure' otherwise)
  for:
  - evidence-1
  - justification
  - what
- id: threshold-code
  bytecode: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  has: 60017f1f71be69acaa5df5987e50b91490798dd3eff1b2ddec8c46b73c371070a2c589
  says: the number of signatures is compared with a threshold read from a fixed slot (0xebc; reverts 'Not enough
    signatures provided')
  for:
  - evidence-1
  - what
- id: threshold
  storage: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  slot: '0x1f71be69acaa5df5987e50b91490798dd3eff1b2ddec8c46b73c371070a2c588'
  is: 2
  says: the threshold is 2 signatures
  for:
  - evidence-1
  - justification
  - what
- id: nonce
  storage: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  slot: '0x05c410410b7fbb14e05a13d481c27587a62ba9161ea30bddc6a28788cc5f6196'
  is: 0
  says: 'execute''s nonce is 0: no signed call has run'
  for:
  - what
- id: impl-no-signers
  bytecode: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  has: 7205e0ddcd03ff98b0b963b522f08ebeccd4c4e6629f42d0d907ae576afb651e
  absent: true
  says: the wallet code never names the upgrade signers' slot
  for:
  - justification
  - what
- id: impl-no-threshold
  bytecode: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  has: 1f71be69acaa5df5987e50b91490798dd3eff1b2ddec8c46b73c371070a2c589
  absent: true
  says: the wallet code never names the upgrade threshold's slot
  for:
  - justification
  - what
- id: no1271-proxy
  selector: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the proxy has no ERC-1271 function
  for:
  - what
- id: no1271-impl
  selector: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the wallet code has no ERC-1271 function
  for:
  - notes
- id: no1271-legacy
  bytecode: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  has: 6320c13b0b
  absent: true
  says: the proxy does not push the legacy ERC-1271 selector
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
- id: impl-rotate
  bytecode: '0x882066717e47e757a4495ac72d90a0ae51c4c7b2'
  has: 4475706c6963617465206f776e6572
  says: the wallet code has its own owner-change functions ('Duplicate owner'), for the separate owner notice
  for:
  - notes
- id: signer-a-listed
  storage: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  slot: '0x8f1a78e5dd8a70d4cc57e365ff42182f03f2d1434a4b06c8c00f81d237773da3'
  is: 1
  says: 0x00554ccc… is in the signer list (mapping at base 0x7205…651d)
  for:
  - justification
  - what
- id: signer-b-listed
  storage: '0x8b4c5f329dc428eb5ab40a367269d7c763f3819a'
  slot: '0xb6c1c7a87d79bd721528c13310f321210105136879f59684e0189d81e6d77b48'
  is: 1
  says: 0x618bccf8… is in the signer list
  for:
  - justification
  - what
- id: signer-a-code
  code: '0x00554cccb9737e644e2f487548de72c6f8e25e09'
  is: empty
  says: the first signer, the deployer, has no code
  for:
  - what
- id: signer-b-code
  code: '0x618bccf83ae79039692af47733d3cd5f48f6850a'
  is: empty
  says: the second signer has no code
  for:
  - what
- id: deploy-tx
  tx: '0xf71f58cdcfd3c5f3e1cde055b8ee31d01dcb9dee153f95e05ba91a62f08430df'
  ok: true
  says: the deployment, whose constructor arguments name the two signers and threshold 2
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: reader-25, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified wallet proxy: upgradeTo and upgradeToAndCall accept only calls from the wallet itself,
    made through execute with ECDSA signatures from at least 2 signers in its stored list, and only a signed upgrade
    can change that list. PQ-17 notice, INFORMATIONAL: breaks only if a signer moves to real code. Reader correction
    answering the refuter''s open key-state attempt: the deployment''s constructor arguments name two signers (0x00554ccc...,
    the deployer, and 0x618bccf8...) and threshold 2; both are listed in the mapping and have no code at the block,
    checks added; the action now says both must sign. A second notice on this address (owners changed by owner-signed
    functions) is a rotate-signer-before-migrating row of its own, named on the issue.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute needs ECDSA signatures from 2 listed signers; both constructor signers are in the mapping with no code; upgradeTo is self-only"
  claims: "e040c50e6c030cc59fb62d4ca6d3e7149d48291f922891d9ef248bc4ea9a449b"
related: [contract-8b4c5f32-rotate-signer-before-migrating]
---

## What happens

This wallet upgrades only through calls both of its two stored signers sign with ECDSA; neither has code today. Only such an upgrade can change those signers. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. It has run no signed call yet and holds no ETH.

## Evidence

- In the [bytecode](https://etherscan.io/address/0x8b4c5f329dc428eb5ab40a367269d7c763f3819a#code), `execute` recovers each signature with ECDSA, looks it up in a stored signer list and needs two.
- In the same [bytecode](https://etherscan.io/address/0x8b4c5f329dc428eb5ab40a367269d7c763f3819a#code), `upgradeTo` and `upgradeToAndCall` accept only calls from the wallet itself.

## Reviewer notes

### Mechanism

The proxy (7,451 bytes, not verified) has its own functions beside the EIP-1967 fallback to 0x8820…c7b2. execute(address,bytes,bytes) (0xd4fa4534, body at 0x704) requires target == address(this) and no ETH, hashes target, data and a nonce (slot keccak-1 0x05c4…6196), and at 0xa1d splits the signatures into 65-byte pieces: at least the threshold in slot 0x1f71…c588 (2 at the block), each recovered with precompile 0x01 (STATICCALL at 0xc67, low-s and v 27/28 checks), non-zero, in ascending order, and present in the mapping based at 0x7205…651d (0xefc). It then increments the nonce and CALLs address(this) with the data. upgradeTo (0x3659cfe6) and upgradeToAndCall (0x4f1ef286) require msg.sender == address(this) and write the EIP-1967 slot. The proxy's only SSTOREs are at 0xa19 (implementation slot) and 0xe9e (nonce); the implementation's bytecode contains neither the signer mapping's nor the threshold's slot constant, so only new code installed by a signed upgrade can change the upgrade signers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the proxy or the implementation; a signer with real code is never asked.
- Ruled out: Unused implementation: this address is the proxy itself, and its threshold slot is set (2), so it was initialized.
- Ruled out: Another way to reach upgradeTo: the implementation's only CALLs are ETH sends with empty data (0x170a, 0x197a), which the proxy's fallback stops on, and an ERC-20 transfer(address,uint256) (0x351b), which no proxy function matches; it has no DELEGATECALL.
- Ruled out: A second notice on this address, not folded in here: the implementation's own owner set (mapping at slot 0, threshold slot 6 = 2) guards withdrawals and is changed by two owner-signed functions (selectors 0x19db1e34 and 0x283d8d24, with 'Duplicate owner' and 'At least one owner must remain' checks): a rotate-signer-before-migrating notice.
- Ruled out: Breaks by itself: nothing here gives the precompile a fixed gas amount (it forwards GAS), and no transaction has called it in the 90 days to the block; the dossier lists no replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
