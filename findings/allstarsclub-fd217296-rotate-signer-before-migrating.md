---
id: allstarsclub-fd217296-rotate-signer-before-migrating
format: 2
title: AllStarsClub mint signers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop working if a signer's account takes real code; the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfd217296e581627c59e3a36c264ebfbcbd813223'
  name: AllStarsClub
  code: verified
  code_url: https://etherscan.io/address/0xfd217296e581627c59e3a36c264ebfbcbd813223#code
  copies: 1
  upgradeable: 'no'
  admin: '0x26ab818fc2bf629073a6ffa9093253c2168e9665'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Call setVipAddress or setWhitelistAddress with a new key before the old signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xfd217296e581627c59e3a36c264ebfbcbd813223'
  file: contracts/AllStarsClub.sol
  lines:
  - 134
  - 136
  has: messageHash.toEthSignedMessageHash().recover(signature)
  says: the stored address is compared with the ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: vipmint
  source: '0xfd217296e581627c59e3a36c264ebfbcbd813223'
  file: contracts/AllStarsClub.sol
  lines:
  - 158
  - 163
  has: vipAddress,
  says: vipMint requires the VIP signer's signature
  for:
  - what
- id: setvip
  source: '0xfd217296e581627c59e3a36c264ebfbcbd813223'
  file: contracts/AllStarsClub.sol
  lines:
  - 92
  - 95
  has: function setVipAddress(address _newAddress) public onlyOwner
  says: the owner replaces the VIP signer
  for:
  - action
  - evidence-2
  - justification
- id: setwl
  source: '0xfd217296e581627c59e3a36c264ebfbcbd813223'
  file: contracts/AllStarsClub.sol
  lines:
  - 87
  - 90
  has: function setWhitelistAddress(address _newAddress) public onlyOwner
  says: the owner replaces the whitelist signer
  for:
  - action
- id: guard
  source: '0xfd217296e581627c59e3a36c264ebfbcbd813223'
  file: contracts/AllStarsClub.sol
  line: 49
  has: require(paused == false
  says: the signed mints stop while paused
  for:
  - what
- id: paused
  call: '0xfd217296e581627c59e3a36c264ebfbcbd813223'
  fn: paused()(bool)
  args: []
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: owner
  call: '0xfd217296e581627c59e3a36c264ebfbcbd813223'
  fn: owner()(address)
  args: []
  is: '0x26AB818fC2bf629073a6ffA9093253c2168e9665'
  says: the owner is an address
  for:
  - action
  - evidence-2
  - justification
- id: slot18
  storage: '0xfd217296e581627c59e3a36c264ebfbcbd813223'
  slot: '0x12'
  is: '0x000000000000000000000000ac75b9fd9579ac5da1451a042b77f2d708f7da1f'
  says: the VIP signer is stored
  for:
  - what
- id: slot19
  storage: '0xfd217296e581627c59e3a36c264ebfbcbd813223'
  slot: '0x13'
  is: '0x000000000000000000000000e49f799210a207aa68cd0638f0c9510bdfcc11bc'
  says: the whitelist signer is stored
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fd217296, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AllStarsClub mint signers must be replaced before their accounts take real code. PQ-17 INFORMATIONAL
    (a migration notice), was LOW. Filed as confirmed. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vipMint/presaleMint use verifyAddressSigner (recover vs stored vipAddress/whitelistAddress, AllStarsClub.sol:129-137), both whenNotPaused; paused()=true; setters onlyOwner"
  claims: "ec67e69414b5242283ddb760e089463bb2f0c809be8d8cde5b488ffeeb760fcc"
related: []
---

## What happens

AllStarsClub lets the VIP and whitelist mints go ahead when a signature recovers to a stored signer address. A signer whose account takes real code stops recovering, so those mints fail; an EIP-7702 delegation keeps working. Both mints are paused at the block.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0xfd217296e581627c59e3a36c264ebfbcbd813223#code) compares a stored address with the ECDSA recovery.
- [setVipAddress](https://etherscan.io/address/0xfd217296e581627c59e3a36c264ebfbcbd813223#code) lets the owner replace the VIP signer.

## Reviewer notes

### Mechanism

vipMint (lines 151-180) and presaleMint (182-212) call verifyAddressSigner (129-137), which compares vipAddress or whitelistAddress with the ECDSA recovery of a signed hash of (max, msg.sender). Both addresses are stored (slots 18 and 19) and the owner replaces them with setVipAddress and setWhitelistAddress. Both mints carry whenNotPaused; paused is true at the block. publicSaleMint needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path: verifyAddressSigner only recovers (lines 129-137).
- Ruled out: publicSaleMint (lines 214-231) takes no signature, so public minting does not depend on the signer.
- Ruled out: holdings were not claimed: no token balances were read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
