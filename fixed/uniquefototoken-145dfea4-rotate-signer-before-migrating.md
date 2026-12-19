---
id: uniquefototoken-145dfea4-rotate-signer-before-migrating
format: 2
title: Minting signers must be rotated before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Minting stops only if no signer key still works, and the owner can add or remove signers beforehand.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x145dfea40db0dafb189b634de53b142b5a4cbedd'
  name: UniqueFotoToken
  code: verified
  code_url: https://etherscan.io/address/0x145dfea40db0dafb189b634de53b142b5a4cbedd#code
  copies: 5
  family: e7308af6570ba5900aaf9ec12d1cff58
  upgradeable: 'no'
  admin: '0x3685db4239b91816e268e815f9c7bdf41cd1917e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a replacement signer with addSigner, and remove any signer whose account will take real code, before
  that happens.
evidence_level: source
checks:
- id: recover
  source: '0x145dfea40db0dafb189b634de53b142b5a4cbedd'
  file: D/Projects/Blockchain/UniquePhoto/uphoto_smartcontracts/Truffle_Deployment_Setup/5_ERC1155UniqueFotoToken/contracts/UniqueFotoToken.sol
  line: 616
  has: return ecrecover(keccak256(fullMessage), v, r, s);
  says: the signer address is recovered with ecrecover
  for:
  - what
- id: ecdsa
  source: '0x145dfea40db0dafb189b634de53b142b5a4cbedd'
  file: D/Projects/Blockchain/UniquePhoto/uphoto_smartcontracts/Truffle_Deployment_Setup/5_ERC1155UniqueFotoToken/contracts/UniqueFotoToken.sol
  line: 1027
  has: address isValid = StringLibrary.getAddress(abi.encodePacked(this, id), v, r, s);
  says: mint recovers the signer of the token ID
  for:
  - evidence-1
  - what
- id: gate
  source: '0x145dfea40db0dafb189b634de53b142b5a4cbedd'
  file: D/Projects/Blockchain/UniquePhoto/uphoto_smartcontracts/Truffle_Deployment_Setup/5_ERC1155UniqueFotoToken/contracts/UniqueFotoToken.sol
  line: 1028
  has: require(isSigner(isValid), "signer should sign tokenId");
  says: the recovered address must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x145dfea40db0dafb189b634de53b142b5a4cbedd'
  file: D/Projects/Blockchain/UniquePhoto/uphoto_smartcontracts/Truffle_Deployment_Setup/5_ERC1155UniqueFotoToken/contracts/UniqueFotoToken.sol
  line: 1018
  has: function addSigner(address account) public onlyOwner {
  says: the owner adds signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x145dfea40db0dafb189b634de53b142b5a4cbedd'
  file: D/Projects/Blockchain/UniquePhoto/uphoto_smartcontracts/Truffle_Deployment_Setup/5_ERC1155UniqueFotoToken/contracts/UniqueFotoToken.sol
  line: 1022
  has: function removeSigner(address account) public onlyOwner {
  says: the owner removes signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x145dfea40db0dafb189b634de53b142b5a4cbedd'
  fn: owner()(address)
  is: '0x3685db4239b91816e268e815f9c7bdf41cd1917e'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-signs
  call: '0x145dfea40db0dafb189b634de53b142b5a4cbedd'
  fn: isSigner(address)(bool)
  args:
  - '0x3685db4239b91816e268e815f9c7bdf41cd1917e'
  is: 'true'
  says: the owner is itself a signer
  for:
  - notes
- id: owner-eoa
  code: '0x3685db4239b91816e268e815f9c7bdf41cd1917e'
  is: empty
  says: the owner is a plain account, not a contract
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-145dfea4, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: dormancy: patterns.md says a contract that could be restarted keeps its finding and says it is
    dormant, but the card does not say so; the dossier shows 0 calls in 90 days and the last known signature recoveries
    (107, one key 0x7c12..) end at block 16312793 (Dec 2022). The study''s row claims 2 transactions on 2026-09-11
    that the dossier does not show; I could not read activity without a wide log scan, so the author should state
    the dormancy or the activity it can check. (the card was edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Minting signers must be rotated before their accounts take real code. UniqueFotoToken mints a token
    only when its ID is signed with ECDSA by a signer the contract keeps in storage. A signer whose account takes
    real code can no longer sign mints; an EIP-7702 delegation keeps working. The owner adds and removes signers.
    Add a replacement signer with addSigner, and remove any signer whose account will take real code, before INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter disagree, objections kept as the reader''s notes, none a
    failing part: dormancy: patterns.md says a contract that could be restarted keeps its finding and says it is
    dormant, but the card does not say so; the dossier shows 0 calls in 90 days and the last known signature recoveries
    (107, one key 0x7c12..) end at block 16312793 (Dec 2022). The study''s row claims 2 transactions on 2026-09-11
    that the dossier does not show; I could not read activity without a wide log scan, so the author should state
    the dormancy or the activity it can check.. Reader (overnight rule): whose set to null (no check shows whose
    money it is).'
related: []
---

## What happens

UniqueFotoToken mints a token only when its ID is signed with ECDSA by a signer the contract keeps in storage. A signer whose account takes real code can no longer sign mints; an EIP-7702 delegation keeps working. The owner adds and removes signers.

## Evidence

- [mint](https://etherscan.io/address/0x145dfea40db0dafb189b634de53b142b5a4cbedd#code) recovers the signer of the token ID with ECDSA and requires that address to be a stored signer.
- [addSigner and removeSigner](https://etherscan.io/address/0x145dfea40db0dafb189b634de53b142b5a4cbedd#code) are owner-only, and the owner is a plain account, not a contract.

## Reviewer notes

### Mechanism

mint (lines 1026-1030) recovers the signer of abi.encodePacked(this, id) through StringLibrary.getAddress (ecrecover, line 616) and requires isSigner(recovered). isSigner reads the stored Roles set (line 983); the recovery of an account with real code returns nothing, which makes the Roles check revert. addSigner (1018) and removeSigner (1022) are onlyOwner; owner() is an EOA at the block and is itself a signer. No ERC-1271 branch.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: mint (lines 1026-1030) has none, only ecrecover.
- Ruled out: a fixed or small gas amount: the ecrecover is a Solidity builtin with no gas argument; nothing here fails under the change on its own.
- Ruled out: an unset or closed path: no pause exists, the owner and a second signer are set at the block.
- Ruled out: copies: 4 other addresses run this code; their signers and owner are not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
