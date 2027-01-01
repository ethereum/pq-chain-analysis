---
id: contract-807cf9a7-unidentified-807cf9a7-signer-key
format: 2
title: Maker vault trusts one ECDSA key a quantum attacker could recover
status: confirmed
severity: LOW
justification: 'The owner multisig can replace the checked key by a setting, with no upgrade: LOW.'
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x807cf9a772d5a3f9cefbc1192e939d62f0d9bd38'
  code: decompiled
  code_url: code/0x0f29e732e0cf360fb81be458b347d4467e13f9c934850ccd1225b151e3912107.sol
  proxy_of: '0xbe4e645caaae7c1d0874bb8d1c8d337f31d79dd8'
  copies: 1
  upgradeable: 'yes'
  admin: '0x291baf88f60e8f83de7568ae56280a3e29ac725e'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Have multisig 0xbc33…c151 call 0x61bb41a7 to set the signing key to an address nobody holds, or move the
  tokens out with emergencyWithdraw.
evidence_level: bytecode
checks:
- id: sel1271
  selector: '0xbe4e645caaae7c1d0874bb8d1c8d337f31d79dd8'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation has the ERC-1271 check
  for:
  - evidence-1
  - what
- id: selset
  bytecode: '0xbe4e645caaae7c1d0874bb8d1c8d337f31d79dd8'
  has: 6361bb41a7
  says: the implementation has the owner-only key setter 0x61bb41a7
  for:
  - evidence-1
- id: emw
  selector: '0xbe4e645caaae7c1d0874bb8d1c8d337f31d79dd8'
  fn: emergencyWithdraw(address,uint256)
  says: the owner can withdraw tokens
  for:
  - action
- id: key
  call: '0x807cf9a772d5a3f9cefbc1192e939d62f0d9bd38'
  data: '0x61acbdcb'
  is: '0x00000000000000000000000038441a7e52b04a345741d1a9a1031cf718f11e74'
  says: the stored signing key is 0x3844…1e74
  for:
  - what
  - whose
- id: slot9a
  storage: '0x807cf9a772d5a3f9cefbc1192e939d62f0d9bd38'
  slot: '0x9a'
  is: '0x00000000000000000000000038441a7e52b04a345741d1a9a1031cf718f11e74'
  says: slot 0x9a, the key isValidSignature checks, holds the same address
  for:
  - what
- id: keynonce
  nonce: '0x38441a7e52b04a345741d1a9a1031cf718f11e74'
  min: 1
  says: the key has sent transactions, so its public key is on chain
  for:
  - what
- id: fail
  call: '0x807cf9a772d5a3f9cefbc1192e939d62f0d9bd38'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  is: '0xffffffff'
  says: a signature from another key is refused with 0xffffffff, not a revert
  for:
  - what
- id: setterworks
  call: '0x807cf9a772d5a3f9cefbc1192e939d62f0d9bd38'
  data: '0x61bb41a7000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xbc33a1f908612640f2849b56b67a4de4d179c151'
  is: 0x
  says: the setter succeeds when the owner multisig calls it
  for:
  - action
  - evidence-1
  - justification
- id: setterblocked
  call: '0x807cf9a772d5a3f9cefbc1192e939d62f0d9bd38'
  data: '0x61bb41a70000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: the setter reverts for any other caller
  for:
  - evidence-1
  - justification
- id: owner
  call: '0x807cf9a772d5a3f9cefbc1192e939d62f0d9bd38'
  fn: owner()(address)
  is: '0xbc33a1f908612640f2849b56b67a4de4d179c151'
  says: the vault's owner is the multisig
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: pafowner
  call: '0x291baf88f60e8f83de7568ae56280a3e29ac725e'
  fn: owner()(address)
  is: '0xbc33a1f908612640f2849b56b67a4de4d179c151'
  says: the same multisig owns the ProxyAdmin and can upgrade
  for:
  - evidence-2
- id: required
  call: '0xbc33a1f908612640f2849b56b67a4de4d179c151'
  fn: required()(uint256)
  is: '2'
  says: the multisig needs two confirmations
  for:
  - evidence-2
  - justification
- id: owners
  call: '0xbc33a1f908612640f2849b56b67a4de4d179c151'
  fn: getOwners()(address[])
  is:
  - '0x38441a7e52b04a345741d1a9a1031cf718f11e74'
  - '0x8180a5ca4e3b94045e05a9313777955f7518d757'
  - '0xf3d872b9e8d314820dc8e99dafbe1a3feedc27d5'
  says: the multisig has three owners
  for:
  - evidence-2
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review14 (selectors, trace of the last ecrecover call, admin reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-807cf9a7-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-4): the vault approves orders signed by one stored ECDSA key (slot 0x9a;
    executorSigner is unused); its owning 2-of-3 multisig can overwrite that key with setter 0x61bb41a7, e.g. with
    an address nobody holds, closing the forgeable path without an upgrade: a team multisig changing a setting,
    LOW. Re-rated MEDIUM to LOW. The first refuter found the setter; the author applied it; a second round agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: re-run: with a test key in slot 0x9a its signature gets the ERC-1271 answer and another key's doesn't; the 2-of-3 owner multisig can replace the key and take the tokens out."
  claims: "fe56fc9c58b647a7f0030ff593556e672d48f482e6482d87398cf0b09eb79633"
related: []
---

## What happens

The vault answers ERC-1271 isValidSignature by recovering an ECDSA signature and accepting it when it matches one stored key, 0x3844…1e74. A quantum attacker who recovers that key approves orders as the vault and sells the tokens it holds; it has not been called in the 90 days before the block.

## Evidence

- [Implementation](https://etherscan.io/address/0xbe4e645caaae7c1d0874bb8d1c8d337f31d79dd8#code) exposes isValidSignature and an owner-only setter 0x61bb41a7 for the checked key.
- [Proxy](https://etherscan.io/address/0x807cf9a772d5a3f9cefbc1192e939d62f0d9bd38#code) is owned, with its ProxyAdmin, by multisig 0xbc33…c151, which needs 2 of 3 owners.

## Reviewer notes

### Mechanism

TransparentUpgradeableProxy 0x807c…bd38 delegates to unverified 0xbe4e…9dd8. Read from the decompiled code: isValidSignature(bytes32,bytes) (0x1626ba7e) splits a 65-byte signature, recovers it, and returns 0x1626ba7e when the result equals the key in slot 0x9a (getter 0x61acbdcb, 0x3844…1e74, an EOA with nonce 862), else 0xffffffff; a random signature returns 0xffffffff. The owner-only setter 0x61bb41a7 overwrites slot 0x9a: a call from the owner succeeds and one from another address reverts 'Ownable: caller is not the owner'. Setting it to an address nobody holds closes the forgeable path without an upgrade. emergencyWithdraw (onlyOwner) moves tokens out. owner() and the ProxyAdmin's owner are both 0xbc33…c151, a MultiSigWallet with required() = 2 and three owners, one being the signing key itself. executorSigner (slot 0xa0) is read only by its own getter, not by isValidSignature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a MEDIUM rating: the fix is a setting the owner multisig changes, not an upgrade.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
