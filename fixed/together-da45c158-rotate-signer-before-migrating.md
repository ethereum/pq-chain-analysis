---
id: together-da45c158-rotate-signer-before-migrating
format: 2
title: Together presale mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The presale is off, and the owner can replace the signer key; mints stop only if that key's account
  takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda45c158673e95ecf3859207f067fae511c56534'
  name: Together
  code: verified
  code_url: https://etherscan.io/address/0xda45c158673e95ecf3859207f067fae511c56534#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8a1b4d5ee7c9f0bbbcb3727143926d82ca303fdb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the presale signer with setPresaleSignerAddress before that signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xda45c158673e95ecf3859207f067fae511c56534'
  file: Together.sol
  lines:
  - 244
  - 245
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA and compared with the stored presale signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xda45c158673e95ecf3859207f067fae511c56534'
  file: Together.sol
  line: 283
  has: verifySignerAddress(messageHash, signature),
  says: presaleMint requires that signature check to pass
  for:
  - what
- id: slot
  storage: '0xda45c158673e95ecf3859207f067fae511c56534'
  slot: '0xd'
  is: '0x000000000000000000000000a644db0992bc725f9f1f74ea48d2323cc8ea0199'
  says: the stored presale signer is 0xa644…0199, the key set at deployment (Together.sol lines 28-29)
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0xa644db0992bc725f9f1f74ea48d2323cc8ea0199'
  is: empty
  says: the presale signer has no code at the block
  for:
  - what
- id: setter
  source: '0xda45c158673e95ecf3859207f067fae511c56534'
  file: Together.sol
  line: 227
  has: function setPresaleSignerAddress(address _presaleSignerAddress)
  says: a function replaces the presale signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-owner
  source: '0xda45c158673e95ecf3859207f067fae511c56534'
  file: Together.sol
  line: 229
  has: onlyOwner
  says: only the owner can call that function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xda45c158673e95ecf3859207f067fae511c56534'
  fn: owner()(address)
  is: '0x8a1b4d5ee7c9f0bbbcb3727143926d82ca303fdb'
  says: the owner is a live account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: active
  call: '0xda45c158673e95ecf3859207f067fae511c56534'
  fn: isPresaleActive()(bool)
  is: false
  says: the presale is switched off at the block
  for:
  - evidence-2
  - justification
  - what
- id: switch
  source: '0xda45c158673e95ecf3859207f067fae511c56534'
  file: Together.sol
  line: 189
  has: function setPresaleState(bool _saleActiveState) external onlyOwner
  says: the owner can switch the presale on
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-da45c158, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Together presale mint stops if its signer''s account takes real code. Together''s presale mint takes
    an allowlist signature only from one stored key, checked with ECDSA. If that key''s account takes real code,
    presale mints fail until the owner sets a new key; an EIP-7702 delegation keeps working. The presale is switched
    off today; the owner can switch it on. Replace the presale signer with setPresaleSignerAddress before that signer''s
    account takes real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Together's presale mint takes an allowlist signature only from one stored key, checked with ECDSA. If that key's account takes real code, presale mints fail until the owner sets a new key; an EIP-7702 delegation keeps working. The presale is switched off today; the owner can switch it on.

## Evidence

- [verifySignerAddress](https://etherscan.io/address/0xda45c158673e95ecf3859207f067fae511c56534#code) compares the stored presale signer with the address ECDSA recovers.
- `setPresaleSignerAddress` lets the [owner](https://etherscan.io/address/0x8a1b4d5ee7c9f0bbbcb3727143926d82ca303fdb) replace that key; `isPresaleActive` is false.

## Reviewer notes

### Mechanism

presaleMint (requires isPresaleActive, line 257) calls verifySignerAddress (line 283), which compares the private presaleSignerAddress with ECDSA.recover of the EIP-191 hash of the caller's messageHash (lines 244-245). The key is set at deployment (lines 28-29) and storage slot 13 still holds it at the block. setPresaleSignerAddress (onlyOwner, lines 227-233) replaces it; setPresaleState (onlyOwner, line 189) turns the presale on or off. No ERC-1271 path: the signature is always recovered.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the recovered address is compared with the stored key; nothing asks the signer's account (lines 244-245).
- Ruled out: Closed for good: the owner is a live account with 73 transactions and can switch the presale on (line 189); 257 of 800 presale-supply tokens are minted (totalSupply 257).
- Ruled out: Direct path: gift (owner only, line 168) mints without a signature, but the owner alone can call it; buyers have no such path.
- Ruled out: Fixed gas: ECDSA.recover calls ecrecover with all gas; nothing here sets a gas amount, and the dossier shows no replay failing under EIP-8151 alone.
- Ruled out: Key state: the signer address has no code at the block (an EOA); the dossier has no recoveries of it after March 2023, and the last call in 90 days was a token transfer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
