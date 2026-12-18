---
id: frxsocialaccount-e668bdc8-7702-own-key-only
format: 2
title: Account logic checks signatures against its own address
status: candidate
severity: INFORMATIONAL
justification: The signature check compares the recovered address with the account's own address.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe668bdc8c2a169dac4ce20ae4971e6c0f13a24f4'
  name: FrxSocialAccount
  code: verified
  code_url: https://etherscan.io/address/0xe668bdc8c2a169dac4ce20ae4971e6c0f13a24f4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: code
  code: '0xe668bdc8c2a169dac4ce20ae4971e6c0f13a24f4'
  is: contract
  bytes: 4715
  says: the address holds contract code of 4,715 bytes
  for:
  - notes
- id: name
  source: '0xe668bdc8c2a169dac4ce20ae4971e6c0f13a24f4'
  file: src/FrxAccount.sol
  has: contract FrxSocialAccount is
  says: the contract declaration line
  line: 19
  for:
  - name
- id: isvalid-head
  source: '0xe668bdc8c2a169dac4ce20ae4971e6c0f13a24f4'
  file: src/FrxAccount.sol
  has: function isValidSignature(bytes32 _hash, bytes calldata _signature) external view returns (bytes4)
  says: header of isValidSignature
  line: 65
  for:
  - what
- id: isvalid-recover
  source: '0xe668bdc8c2a169dac4ce20ae4971e6c0f13a24f4'
  file: src/FrxAccount.sol
  has: ECDSA.tryRecover(_hash, _signature)
  says: isValidSignature recovers the signer
  line: 66
  for:
  - evidence-1
- id: isvalid-compare
  source: '0xe668bdc8c2a169dac4ce20ae4971e6c0f13a24f4'
  file: src/FrxAccount.sol
  has: recovered == address(this)
  says: line 67 compares the recovered address with address(this)
  line: 67
  for:
  - evidence-1
  - justification
  - what
- id: isvalid-body
  source: '0xe668bdc8c2a169dac4ce20ae4971e6c0f13a24f4'
  file: src/FrxAccount.sol
  has: return EIP1271_MAGIC_VALUE;
  says: whole isValidSignature body, lines 65 to 72
  lines:
  - 65
  - 72
  for:
  - notes
- id: execute-head
  source: '0xe668bdc8c2a169dac4ce20ae4971e6c0f13a24f4'
  file: src/FrxAccount.sol
  has: function execute(
  says: header of execute
  line: 86
  for:
  - what
- id: execute-check
  source: '0xe668bdc8c2a169dac4ce20ae4971e6c0f13a24f4'
  file: src/FrxAccount.sol
  has: SignatureChecker.isValidSignatureNow(address(this)
  says: line 99 passes address(this) as the signer to isValidSignatureNow
  line: 99
  for:
  - evidence-2
  - what
- id: own-key
  call: '0x3baa00e3dda9618b35dca5144aa3d450223961c0'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe91f273ff448ffdc0d3750588943f956c4357cfe1d148ac2b62ce158fec2f0c11bc9bf06ac180f7eaa21b4d82870443b9cff17954fa4ee9ed41909e8465d83d01c'
  override:
    '0x3baa00e3dda9618b35dca5144aa3d450223961c0':
      code: '0xef0100e668bdc8c2a169dac4ce20ae4971e6c0f13a24f4'
  is: '0x1626ba7e'
  says: on a throwaway account given the delegation, a signature by its own key returns the magic value
  for:
  - justification
  - what
- id: other-key
  call: '0x3baa00e3dda9618b35dca5144aa3d450223961c0'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x565c37da6066e7f3c3ede6f0bb09086dd330b22014651bcde8efddad101b1b8f39b491982ec5e44a6ee1bf64ab751bbb4e1c330a06c9952ebf31482b8e8ba24c1b'
  override:
    '0x3baa00e3dda9618b35dca5144aa3d450223961c0':
      code: '0xef0100e668bdc8c2a169dac4ce20ae4971e6c0f13a24f4'
  is: '0xffffffff'
  says: same call and hash, a signature by another key returns the invalid value
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0xe668bdc8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: The signature check compares the recovered address with the account''s own
    address. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature compares recovered with address(this) (FrxAccount.sol:67), execute passes address(this) (line 99); own-key/other-key differential returns 0x1626ba7e / 0xffffffff."
  claims: "ebac3ebbb393132be441901a1dbc2d8a10639211d5620e011bbc77542bf204dd"
related: []
---

## What happens

isValidSignature compares the recovered signer with address(this). execute passes address(this) to isValidSignatureNow as the signer. With a delegation to this code, the account's own key's signature returns the magic value; another key's returns 0xffffffff.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xe668bdc8c2a169dac4ce20ae4971e6c0f13a24f4#code) recovers the signature and compares it with address(this) in line 67.
- [execute](https://etherscan.io/address/0xe668bdc8c2a169dac4ce20ae4971e6c0f13a24f4#code) passes address(this) as the signer in line 99.

## Reviewer notes

### Mechanism

isvalid-recover and isvalid-compare show the recovery and the comparison with address(this); isvalid-body shows the whole function; execute-check shows the same address as signer in execute; own-key and other-key differ only in the signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Whether execute can run for an account is not read: its guards (deadline, nonce state, domain setup) were not read at an account.

### Questions

- Does execute run for an account given the delegation (domain setup via initialize, deadline, nonce)? Not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
