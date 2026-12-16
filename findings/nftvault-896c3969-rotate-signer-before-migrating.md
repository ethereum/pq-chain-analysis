---
id: nftvault-896c3969-rotate-signer-before-migrating
format: 2
title: Signer of NftVault must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: The signed deposit and withdraw path trusts one stored signer; the owner can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x896c396969d984dfdea03301fb29dfcd948f0b8f'
  name: NftVault
  code: verified
  code_url: https://etherscan.io/address/0x5caef449d345f0968ae010926465fa746bd7cb85#code
  proxy_of: '0x5caef449d345f0968ae010926465fa746bd7cb85'
  copies: 1
  upgradeable: 'yes'
  admin: '0xce324bf800bd84c532dbe150669413fb1e3941f4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call changeSigner from the owner account before the signer's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x5caef449d345f0968ae010926465fa746bd7cb85'
  file: contracts/NftVault.sol
  line: 11
  has: contract NftVault is
  says: the contract is named NftVault
  for:
  - name
  - what
- id: recover
  source: '0x5caef449d345f0968ae010926465fa746bd7cb85'
  file: contracts/NftVault.sol
  line: 100
  has: address recoveredSigner = ECDSAUpgradeable.recover(
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x5caef449d345f0968ae010926465fa746bd7cb85'
  file: contracts/NftVault.sol
  line: 104
  has: return recoveredSigner == signerAddress;
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
- id: dep
  source: '0x5caef449d345f0968ae010926465fa746bd7cb85'
  file: contracts/NftVault.sol
  line: 44
  has: require(verifySignature(encoded_data, signature)
  says: deposit requires the signature check
  for:
  - what
- id: wd
  source: '0x5caef449d345f0968ae010926465fa746bd7cb85'
  file: contracts/NftVault.sol
  line: 78
  has: require(verifySignature(encoded_data, signature)
  says: withdraw requires the signature check
  for:
  - what
- id: setter
  source: '0x5caef449d345f0968ae010926465fa746bd7cb85'
  file: contracts/NftVault.sol
  line: 20
  has: function changeSigner(address _signer) public onlyOwner {
  says: changeSigner is owner-only and sets the signer
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x896c396969d984dfdea03301fb29dfcd948f0b8f'
  fn: signerAddress()(address)
  is: '0x90b5e76a11f2ee6917081e793fb0b6ccf37dc597'
  says: the stored signer
  for:
  - justification
  - what
- id: sigcode
  code: '0x90b5e76a11f2ee6917081e793fb0b6ccf37dc597'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signonce
  nonce: '0x90b5e76a11f2ee6917081e793fb0b6ccf37dc597'
  is: 0
  says: the signer account has sent no transactions
  for:
  - what
- id: owner
  call: '0x896c396969d984dfdea03301fb29dfcd948f0b8f'
  fn: owner()(address)
  is: '0xfcfca8852d52f0ce6eaa03b1be9cd01a40c9fca7'
  says: the owner
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0xfcfca8852d52f0ce6eaa03b1be9cd01a40c9fca7'
  is: empty
  says: the owner account has no code
  for:
  - action
  - what
- id: impl
  storage: '0x896c396969d984dfdea03301fb29dfcd948f0b8f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005caef449d345f0968ae010926465fa746bd7cb85'
  says: the EIP-1967 implementation slot names the implementation
  for:
  - proxy_of
  - upgradeable
- id: adm
  storage: '0x896c396969d984dfdea03301fb29dfcd948f0b8f'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000ce324bf800bd84c532dbe150669413fb1e3941f4'
  says: the EIP-1967 admin slot names the admin
  for:
  - admin
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x896c3969, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed deposit and withdraw path trusts one stored signer; the owner
    can replace it.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposit/withdraw (NftVault.sol:44,78) require verifySignature, which compares ECDSA recover (l.100) to signerAddress (l.104); signer 0x90b5 has no code, nonce 0; changeSigner onlyOwner (l.20)."
  claims: "ec946e13a3030d9b36892d036845722581445f091c9731cefade99e197e0f09e"
related: []
---

## What happens

NftVault releases and accepts NFTs when a signature recovers to the stored signer. The stored signer account has no code and has sent no transactions. The owner, an account with no code, can set a new signer.

## Evidence

- [verifySignature](https://etherscan.io/address/0x896c396969d984dfdea03301fb29dfcd948f0b8f#code) compares the recovered address with the stored signer.

## Reviewer notes

### Mechanism

recover and cmp show the recovery and the compare with the stored signer; dep and wd show both signed functions call it; setter shows the owner-only replacement.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
