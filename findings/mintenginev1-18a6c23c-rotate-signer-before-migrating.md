---
id: mintenginev1-18a6c23c-rotate-signer-before-migrating
format: 2
title: "Mint passes stop for good if the signer takes real code before it is replaced"
status: confirmed
severity: INFORMATIONAL
justification: "Only the current signer can sign in a new one; pass holders would be refused, but the owner can still mint to them."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6'
  name: MintEngineV1
  code: verified
  code_url: https://etherscan.io/address/0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6#code
  copies: 2
  family: '3c37608bdd2e4c9896e053b9b9191af3'
  upgradeable: 'no'
  admin: '0xd0fb016c3b61dad0d71230fe1a0222d44c53b1d2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Have the current signer sign a setMintEngineSigner call to a new key before its account moves to real code."
evidence_level: source
checks:
- id: recover
  source: '0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6'
  file: contracts/MintEngineContract.sol
  line: 94
  has: bool isVerified =  mintEngineSigner == hash.recover(signature);
  says: verifySigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6'
  file: contracts/MintEngineContract.sol
  line: 108
  has: function setMintEngineSigner
  says: setMintEngineSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xb70656932d602aca3c8318bc1c1285cfb39dec53'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-signed
  source: "0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6"
  file: "contracts/MintEngineContract.sol"
  line: 109
  has: "require(verifySigner(hashData(msg.sender, \"mintEngineOnly\"), signature), \"INVALID SIGNATURE\");"
  says: "setMintEngineSigner requires a signature by the signer it replaces"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: signer-slot
  storage: "0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6"
  slot: "0xe"
  is: "0x000000000000000000000000b70656932d602aca3c8318bc1c1285cfb39dec53"
  says: "the stored signer is 0xb706...ec53"
  for:
  - evidence-3
  - notes
- id: set-refused
  call: "0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6"
  data: "0xee5ad9e6000000000000000000000000000000000000000000000000000000000000004000000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000041f118369f601f7ec530ac914dc4de2dfb4824f90dbca220e396a3b5bd8a67f5c0113f93a9ddb1f21f9bcb04b864d857413944eada1962cfd6fd287992eee5787b1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xd0fb016c3b61dad0d71230fe1a0222d44c53b1d2"
  reverts_with: "INVALID SIGNATURE"
  says: "the owner can't replace the signer with a signature by another key"
  for:
  - what
  - evidence-2
  - justification
- id: set-signed
  call: "0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6"
  data: "0xee5ad9e6000000000000000000000000000000000000000000000000000000000000004000000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000041f118369f601f7ec530ac914dc4de2dfb4824f90dbca220e396a3b5bd8a67f5c0113f93a9ddb1f21f9bcb04b864d857413944eada1962cfd6fd287992eee5787b1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xd0fb016c3b61dad0d71230fe1a0222d44c53b1d2"
  override:
    '0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: "0x"
  says: "the same call passes when that key is the stored signer"
  for:
  - evidence-2
  - action
- id: pass-check
  source: "0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6"
  file: "contracts/MintEngine_Base.sol"
  line: 74
  has: "super.verifySigner(msg.sender, \"mintPassMint\", signature)"
  says: "a pass holder mints only with the signer's signature"
  for:
  - what
  - evidence-1
  - justification
- id: pass-on
  call: "0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6"
  fn: "mintPassActive()(bool)"
  is: true
  says: "mint passes are switched on at the block"
  for:
  - what
  - evidence-3
- id: supply
  call: "0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6"
  fn: "totalSupply()(uint256)"
  is: 204
  says: "204 tokens are minted"
  for:
  - evidence-3
- id: supply-cap
  call: "0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6"
  fn: "totalSaleSupply()(uint256)"
  is: 5944
  says: "the cap is 5,944"
  for:
  - evidence-3
- id: reserve
  call: "0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6"
  data: "0x60b02f7000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111"
  from: "0xd0fb016c3b61dad0d71230fe1a0222d44c53b1d2"
  is: "0x"
  says: "the owner can mint to any address without a signature"
  for:
  - justification
  - notes
- id: not-paused
  call: "0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6"
  fn: "isSalePaused()(bool)"
  is: false
  says: "the sale is not paused at the block, the other guard mintPassMint reads"
  for:
  - what
  - evidence-3
  - notes
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6"]
  is: 0
  says: "the contract holds no ETH at the block"
  for:
  - what
- id: withdraw-owner
  source: "0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6"
  file: "contracts/MintEngine_Base.sol"
  line: 209
  has: "function withdraw() external onlyOwner {"
  says: "the owner takes out any sale proceeds with no signature"
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MintEngineContract.sol:94 checks slot 14's signer and setMintEngineSigner (108-111) needs that signer's own signature, as the owner's refused and overridden runs show; passes on, sale not paused"
  claims: "537f09fbef0d0021872d9899b42c6817f185172ca5fafcb52146021b689a8513"
related: []
---

## What happens

Holders of a mint pass mint here with a signature by one stored signer. Replacing that signer takes a signature by the signer itself. If its account takes real code first, passes are refused for good. No money is locked, and the owner can still mint to anyone.

## Evidence

- [mintPassMint](https://etherscan.io/address/0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6#code) mints only when ecrecover returns the signer kept in storage; the code never asks that account.
- [setMintEngineSigner](https://etherscan.io/address/0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6#code) changes the signer only with a signature by the current one; the owner's call without it is refused.
- At the block passes are on, and 204 of 5,944 tokens are [minted](https://etherscan.io/address/0x18a6c23c88a6fd575410ae971960d3dcd77fdbb6).

## Reviewer notes

### Mechanism

verifySigner (contracts/MintEngineContract.sol, line 93) recovers a signer (94) and compares it with slot 14. mintPassMint (contracts/MintEngine_Base.sol, 69 to 78) and preSaleMint use it for the caller, who is the pass holder. All four MintEngine setters, setMintEngineSigner among them (108 to 111), ask for the same signature over the caller's nonce, a fixed word and the caller's address; anyone who holds one may send it. So the signer can hand over by signing, but once its account has real code no direct call replaces it. The pass holder sends the mint and can't make the signer vouch: unfixed third-party. withdraw, mintEngineWithdraw, toggleMint and reserveMint take no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Runs at the block: the setter from the owner with a signature by another key reverts; with that key stored as the signer it passes.
- Ruled out: an ERC-1271 or code-test path: neither selector is in the code.
- Its last recovered signature on record is of 2023-04-09; 0 transactions called it in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: #6046: the setter needs the replaced signer's own signature, so no direct call replaces it. Moved from fixed/ to triage/ as unfixed third-party; the action corrected.
- 2026-12-29: confirmed; the sale pause, the ETH held and the owner's withdrawal read (#6335).
