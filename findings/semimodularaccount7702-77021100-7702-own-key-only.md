---
id: semimodularaccount7702-77021100-7702-own-key-only
format: 2
title: "Account logic accepts only the account's own key"
status: confirmed
severity: INFORMATIONAL
justification: "Its validation accepts only the account's own key; taking real code stops its signatures and locks what it holds."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x77021100bd87b7008e5e1989d0eb38555d0d0000"
  name: "SemiModularAccount7702"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x77021100bd87b7008e5e1989d0eb38555d0d0000#code
  proxy_of: 
  copies: 30422
  family: 8554540d6b65a7c2598143cb0037076a
  upgradeable: 
  admin: 
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Keep the EIP-7702 delegation, or store another signer with updateFallbackSignerData, before taking this logic as real code."
evidence_level: source
checks:
- id: name
  source: "0x77021100bd87b7008e5e1989d0eb38555d0d0000"
  file: "src/account/SemiModularAccount7702.sol"
  line: 35
  has: "contract SemiModularAccount7702 is SemiModularAccountBase {"
  says: "the verified logic is SemiModularAccount7702"
  for: [name, what]
- id: self
  source: "0x77021100bd87b7008e5e1989d0eb38555d0d0000"
  file: "src/account/SemiModularAccount7702.sol"
  line: 89
  has: "return address(this);"
  says: "with no signer stored, the fallback signer is the address the code runs at"
  for: [evidence-1, what]
- id: uop
  source: "0x77021100bd87b7008e5e1989d0eb38555d0d0000"
  file: "src/account/SemiModularAccountBase.sol"
  line: 128
  has: "if (_checkSignature(fallbackSigner, userOpHash.toEthSignedMessageHash(), signatureSegment)) {"
  says: "a fallback user operation is checked against the fallback signer"
  for: [evidence-1, what]
- id: ecdsa
  source: "0x77021100bd87b7008e5e1989d0eb38555d0d0000"
  file: "src/account/SemiModularAccountBase.sol"
  line: 184
  has: "if (err == ECDSA.RecoverError.NoError && recovered == owner) {"
  says: "an EOA-type signature is recovered with ECDSA and accepted only if it equals the fallback signer"
  for: [evidence-1, what]
- id: setter
  source: "0x77021100bd87b7008e5e1989d0eb38555d0d0000"
  file: "src/account/SemiModularAccountBase.sol"
  line: 79
  has: "_storage.fallbackSigner = fallbackSigner;"
  says: "updateFallbackSignerData stores a new fallback signer"
  for: [action, justification]
- id: guard
  source: "0x77021100bd87b7008e5e1989d0eb38555d0d0000"
  file: "src/account/ModularAccountBase.sol"
  line: 682
  has: "msg.sender != address(_ENTRY_POINT) && msg.sender != address(this)"
  says: "native functions skip the caller check only for the EntryPoint or the account itself"
  for: [action]
- id: noupgrade
  source: "0x77021100bd87b7008e5e1989d0eb38555d0d0000"
  file: "src/account/SemiModularAccount7702.sol"
  line: 53
  has: "revert UpgradeNotAllowed();"
  says: "the logic cannot be upgraded in place"
  for: [what]
- id: signer
  call: "0x77021100bd87b7008e5e1989d0eb38555d0d0000"
  fn: "getFallbackSignerData()(address,bool)"
  is: ["0x77021100bd87b7008e5e1989d0eb38555d0d0000", false]
  says: "getFallbackSignerData returns the logic address itself and fallback signing is enabled"
  for: [evidence-2, justification, what]
- id: account-code
  code: "0x77021100bd87b7008e5e1989d0eb38555d0d0000"
  is: "contract"
  bytes: 24358
  says: "the address runs its own code at the block, not a proxy"
  for: [what, evidence-3]
- id: raw1271
  source: "0x77021100bd87b7008e5e1989d0eb38555d0d0000"
  file: "src/account/SemiModularAccount7702.sol"
  line: 106
  has: "return err == ECDSA.RecoverError.NoError && recovered == address(this);"
  says: "a bare ERC-1271 signature counts only if ECDSA recovers the account itself"
  for: [evidence-1, what]
- id: noself1271
  source: "0x77021100bd87b7008e5e1989d0eb38555d0d0000"
  file: "src/account/SemiModularAccountBase.sol"
  line: 190
  has: "if (owner == address(this)) {"
  says: "a contract-owner signature is refused when the signer is the account itself"
  for: [evidence-1, what]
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
  note: "tools/verify_card.py, another model, from --prepare: fallback signer defaults to address(this); EOA and bare ERC-1271 signatures must recover the account, a self contract-owner is refused; upgrades revert: PQ-20 holds"
  claims: "8aacc6089b7e81b78c02d231f417117e411cefb15d6944aa4165a67ef46036f7"
related: []
---

## What happens

ERC-4337 account logic: with no fallback signer stored, the fallback signer is the address the code runs at, and validation accepts a signature only when ECDSA recovers it. As a delegation it keeps working; as real code its own signatures stop counting and what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x77021100bd87b7008e5e1989d0eb38555d0d0000#code) returns address(this) when no signer is stored and accepts an EOA signature when ECDSA recovers it.
- [getFallbackSignerData()](https://etherscan.io/address/0x77021100bd87b7008e5e1989d0eb38555d0d0000) returns the logic address with fallback signing enabled at the block: no other signer is stored.
- [The logic](https://etherscan.io/address/0x77021100bd87b7008e5e1989d0eb38555d0d0000) runs its own 24,358 bytes of code at the block, not a proxy.

## Reviewer notes

### Mechanism

SemiModularAccount7702 (src/account/SemiModularAccount7702.sol, line 35) falls back to address(this) when no signer is stored (lines 84-89). Fallback user operations call _checkSignature(fallbackSigner) (SemiModularAccountBase.sol line 128); EOA-type signatures must recover that signer (lines 183-184); CONTRACT_OWNER-type is refused when it is the account (190-191); bare ERC-1271 signatures use the same own-key check (SemiModularAccount7702.sol line 106). The runtime route needs msg.sender == signer; native functions pass only the EntryPoint, the account or an installed direct-call validation (ModularAccountBase.sol line 682). upgradeToAndCall reverts (lines 52-53). As real code ecrecover returns nothing for the account and EIP-3607 stops it sending: its ETH locks.

### Checks

- Header facts: this address alone, at block 26,660,000; 30,422 addresses run this code; no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- Verified source lines were read from the verified source at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
- 2026-12-19: #3805: confirmed.
