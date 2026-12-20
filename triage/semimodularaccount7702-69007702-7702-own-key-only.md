---
id: semimodularaccount7702-69007702-7702-own-key-only
format: 2
title: "Account logic accepts only the account's own key"
status: candidate
severity: INFORMATIONAL
justification: "Its validation accepts only the account's own key; taking real code stops its signatures and locks what it holds."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x69007702764179f14f51cdce752f4f775d74e139"
  name: "SemiModularAccount7702"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x69007702764179f14f51cdce752f4f775d74e139#code
  proxy_of: 
  copies: 98841
  family: dda3e769e166291d5abdffe6b25e08a7
  upgradeable: 
  admin: 
value:
  usd: 3
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep the EIP-7702 delegation, or store another signer with updateFallbackSignerData, before taking this logic as real code."
evidence_level: source
checks:
- id: name
  source: "0x69007702764179f14f51cdce752f4f775d74e139"
  file: "src/account/SemiModularAccount7702.sol"
  line: 31
  has: "contract SemiModularAccount7702 is SemiModularAccountBase {"
  says: "the verified logic is SemiModularAccount7702"
  for: [name, what]
- id: self
  source: "0x69007702764179f14f51cdce752f4f775d74e139"
  file: "src/account/SemiModularAccount7702.sol"
  line: 60
  has: "return address(this);"
  says: "with no signer stored, the fallback signer is the address the code runs at"
  for: [evidence-1, what]
- id: uop
  source: "0x69007702764179f14f51cdce752f4f775d74e139"
  file: "src/account/SemiModularAccountBase.sol"
  line: 120
  has: "if (_checkSignature(fallbackSigner, userOpHash.toEthSignedMessageHash(), signatureSegment)) {"
  says: "a fallback user operation is checked against the fallback signer"
  for: [evidence-1, what]
- id: ecdsa
  source: "0x69007702764179f14f51cdce752f4f775d74e139"
  file: "src/account/SemiModularAccountBase.sol"
  line: 176
  has: "if (err == ECDSA.RecoverError.NoError && recovered == owner) {"
  says: "an EOA-type signature is recovered with ECDSA and accepted only if it equals the fallback signer"
  for: [evidence-1, what]
- id: setter
  source: "0x69007702764179f14f51cdce752f4f775d74e139"
  file: "src/account/SemiModularAccountBase.sol"
  line: 79
  has: "_storage.fallbackSigner = fallbackSigner;"
  says: "updateFallbackSignerData stores a new fallback signer"
  for: [action, justification]
- id: guard
  source: "0x69007702764179f14f51cdce752f4f775d74e139"
  file: "src/account/ModularAccountBase.sol"
  line: 659
  has: "msg.sender != address(_ENTRY_POINT) && msg.sender != address(this)"
  says: "native functions skip the caller check only for the EntryPoint or the account itself"
  for: [action]
- id: noupgrade
  source: "0x69007702764179f14f51cdce752f4f775d74e139"
  file: "src/account/SemiModularAccount7702.sol"
  line: 44
  has: "revert UpgradeNotAllowed();"
  says: "the logic cannot be upgraded in place"
  for: [what]
- id: signer
  call: "0x69007702764179f14f51cdce752f4f775d74e139"
  fn: "getFallbackSignerData()(address,bool)"
  is: ["0x69007702764179f14f51cdce752f4f775d74e139", false]
  says: "getFallbackSignerData returns the logic address itself and fallback signing is enabled"
  for: [evidence-2, justification, what]
- id: account-code
  code: "0x69007702764179f14f51cdce752f4f775d74e139"
  is: "contract"
  bytes: 23741
  says: "the address runs its own code at the block, not a proxy"
  for: [what, evidence-3]
sources:
- who: "skylenet:T-01a28f8c-b9f0-770a-97b5-b2c41a33ecb8"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: with no signer stored the fallback signer is address(this); EOA signatures must recover it; getFallbackSignerData returns the logic address, enabled; upgrades revert: PQ-20 holds"
  claims: "f98f721387866a2b499ce3992c63186fc3c93f2f226d2ce03ac69ed23d016df6"
related: []
---

## What happens

ERC-4337 account logic: with no fallback signer stored, the fallback signer is the address the code runs at, and validation accepts a signature only when ECDSA recovers it. As a delegation it keeps working; as real code its own signatures stop counting and what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x69007702764179f14f51cdce752f4f775d74e139#code) returns address(this) when no signer is stored and accepts an EOA signature when ECDSA recovers it.
- [getFallbackSignerData()](https://etherscan.io/address/0x69007702764179f14f51cdce752f4f775d74e139) returns the logic address with fallback signing enabled at the block: no other signer is stored.
- [The logic](https://etherscan.io/address/0x69007702764179f14f51cdce752f4f775d74e139) runs its own 23,741 bytes of code at the block, not a proxy.

## Reviewer notes

### Mechanism

SemiModularAccount7702 (src/account/SemiModularAccount7702.sol, line 31) falls back to address(this) when no signer is stored (line 60). Fallback user operations call _checkSignature(fallbackSigner) (SemiModularAccountBase.sol line 120); EOA-type signatures must recover that signer (lines 175-176). The contract-owner branch asks the signer through ERC-1271 (line 181); it cannot name a key other than the account. The runtime route needs msg.sender == signer; native functions pass only the EntryPoint, the account or an installed direct-call validation (ModularAccountBase.sol line 659). upgradeToAndCall reverts (SemiModularAccount7702.sol lines 43-44). As real code ecrecover returns nothing for the account and EIP-3607 stops it sending: its ETH locks.

### Checks

- Header facts: this address alone, at block 26,660,000; 98,841 addresses run this code; no EIP-1967 slots; value $3.
- The function selector, key value or storage slot, and key account code were checked at the block.
- Verified source lines were read from the verified source at the block.

### Questions

- The logic contract itself holds $3 at the block. Whose money that is, and whether anyone can move it (its fallback signer is its own address), is not established here, so `whose` stays empty.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
- 2026-12-19: #3805: checked by a second reader; kept a candidate with the question above.
