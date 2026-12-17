---
id: molly-d42fb437-rotate-signer-before-migrating
format: 2
title: NFT drop's allowlist mints fail if a signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an allowlist signer's account takes real code; the owner can rotate the presale
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  name: Molly
  project: mollysecret
  code: verified
  code_url: https://etherscan.io/address/0xd42fb437b9408d09532dc222ebea9b21a61bd351#code
  copies: 1
  upgradeable: 'no'
  admin: '0x17ed15ea125055e0234a0022f05a1d942d489877'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the presale signer's key via setPresaleAddress before that account takes real code; the free signer
  has no replacement.
evidence_level: source
checks:
- id: recover
  source: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  file: Molly.sol
  lines:
  - 1472
  - 1483
  has: address signer = messageHash.toEthSignedMessageHash().recover(_s);
  says: each mint signature is recovered with the precompile through the library's recover and compared with the
    allowlist address passed in
  for:
  - evidence-1
  - justification
  - what
- id: free-gate
  source: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  file: Molly.sol
  lines:
  - 1510
  - 1516
  has: freeAddress,
  says: the free mint requires the signature to recover to the stored free-mint signer and reverts otherwise
  for:
  - evidence-1
  - what
- id: presale-gate
  source: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  file: Molly.sol
  lines:
  - 1559
  - 1565
  has: presaleAddress,
  says: the presale mint requires the signature to recover to the stored presale signer and reverts otherwise
  for:
  - evidence-1
  - what
- id: free-addr
  storage: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  slot: 17
  is: '0x000000000000000000000000e17519ada87671d6f5fed05fb51c6d06ce1a844c'
  says: the free-mint signer stored at the block is 0xE17519ADA87671D6F5fEd05fb51c6d06cE1a844C, the address the
    source deploys
  for:
  - what
- id: presale-addr
  storage: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  slot: 16
  is: '0x000000000000000000000000b8a0800157d8583ba59485e9f4346a01b47ffd98'
  says: the presale signer stored at the block is 0xb8A0800157d8583ba59485E9f4346a01b47fFD98, still the address
    the source deploys
  for:
  - what
- id: workflow
  call: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  fn: getSaleStatus()(uint8)
  is: 2
  says: the sale is in its public-sale phase, not its presale phase, so the presale is closed
  for:
  - what
- id: presale-phase
  source: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  file: Molly.sol
  lines:
  - 1554
  - 1557
  has: workflow == WorkflowStatus.Presale
  says: the presale mint runs only in the presale phase
  for:
  - what
- id: supply
  call: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  fn: totalSupply()(uint256)
  is: 888
  says: all 888 tokens are minted
  for:
  - what
- id: cap
  call: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  fn: maxSupply()(uint256)
  is: 888
  says: the collection's supply cap is 888
  for:
  - what
- id: cap-setter-absent
  selector: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  fn: setMaxSupply(uint256)
  absent: true
  says: no function raises the supply cap
  for:
  - what
- id: free-open
  call: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  fn: freeMintOpened()(bool)
  is: true
  says: the free-mint gate is open at this block
  for:
  - what
- id: free-cap
  source: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  file: Molly.sol
  lines:
  - 1530
  - 1533
  has: supply + _amount <= maxSupply
  says: the free mint requires the mint to stay within the fixed total supply
  for:
  - what
- id: restart
  source: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  file: Molly.sol
  lines:
  - 1660
  - 1662
  has: function setUpPresale() external onlyOwner
  says: the owner can put the sale back into its presale phase
  for:
  - what
- id: raise-cap
  source: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  file: Molly.sol
  lines:
  - 1676
  - 1678
  has: function setMaxPresale( uint256 _amount ) external onlyOwner
  says: the owner can raise the presale's own cap
  for:
  - notes
- id: presale-count
  call: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  fn: presaleCount()(uint256)
  is: 200
  says: all 200 presale slots are used
  for:
  - notes
- id: max-presale
  call: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  fn: MAX_PRESALE()(uint256)
  is: 200
  says: the presale cap is 200
  for:
  - notes
- id: presale-setter
  source: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  file: Molly.sol
  lines:
  - 1702
  - 1704
  has: function setPresaleAddress(address _newAddress) public onlyOwner
  says: the owner can replace the stored presale signer
  for:
  - action
  - justification
  - what
- id: free-setter-absent
  selector: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  fn: setFreeAddress(address)
  absent: true
  says: no function replaces the stored free-mint signer
  for:
  - action
- id: owner
  call: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  fn: owner()(address)
  is: '0x17Ed15ea125055E0234a0022F05a1d942D489877'
  says: the owner that can call the presale setter and the reopeners
  for:
  - what
- id: owner-active
  nonce: '0x17ed15ea125055e0234a0022f05a1d942d489877'
  min: 1
  says: the owner account has sent transactions, so it is not an unused key
  for:
  - what
- id: free-signer-code
  code: '0xe17519ada87671d6f5fed05fb51c6d06ce1a844c'
  is: empty
  says: the free-mint signer's account holds no code today
  for:
  - justification
- id: presale-signer-code
  code: '0xb8a0800157d8583ba59485e9f4346a01b47ffd98'
  is: empty
  says: the presale signer's account holds no code today
  for:
  - justification
- id: free-minted
  call: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  fn: freeMinted()(uint256)
  is: 447
  says: 447 of the fixed 488 free mints were made
  for:
  - notes
- id: max-free
  call: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  fn: MAX_FREE()(uint256)
  is: 488
  says: the free-mint quota is fixed at 488
  for:
  - notes
- id: use2022
  tx: '0xedda9570b312f4885e4273bfd44cc7d3455fd03e8f0cae0b29f272405d01413b'
  to: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  ok: true
  says: an April 2022 transaction called this contract and succeeded
  for:
  - evidence-2
- id: wallet-log
  logs: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 14660405
  to: 14660405
  has: 000000000000000000000000e0f6bb10e17ae2fecd114d43603482fcea5a9654
  says: that block's transfers from this contract name the deployment wallet address as the recipient
  for:
  - evidence-2
- id: deploy-wallet
  source: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  file: Molly.sol
  line: 1398
  has: address private wallet = address(0xE0F6Bb10e17Ae2fEcD114d43603482fcEa5A9654);
  says: the source named 0xE0F6Bb10e17Ae2fEcD114d43603482fcEa5A9654 its wallet at deployment
  for:
  - evidence-2
- id: proj
  source: '0xd42fb437b9408d09532dc222ebea9b21a61bd351'
  file: Molly.sol
  line: 1367
  has: '// File: contracts/MollySecret/MollySecret.sol'
  says: the verified source's own path names the project MollySecret
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d42fb437, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Molly NFT drop (verified source): the free and presale mints gate on signatures whose OZ ECDSA
    recover compares against two stored allowlist signers (slots 16 and 17), with no ERC-1271 fallback and full-gas
    recovery. Re-rated LOW to INFORMATIONAL: PQ-17 migration notice, dormant — all 888 tokens of the fixed maxSupply
    (no setter) are minted, the presale is closed (200/200), and freeMintOpened is true yet nothing can mint through
    any path; the finding stands only because the live owner (477 outgoing transactions) can reopen the presale
    via setUpPresale + setMaxPresale. The two signers differ in repairability: the presale signer (slot 16, the
    deployment value) is replaceable by the owner''s setPresaleAddress, while the free-mint signer (slot 17) has
    no setter at all — if that key''s account takes real code the free path can never accept it again. Both signer
    accounts are codeless EOAs that have never sent a transaction. Under the change the failure is a revert in the
    library (OZ recover reverts on a zero signer) rather than a mismatch; the 2022 transaction cited evidences the
    team held the free-signer key. 0 ETH held. Author and refuter agree (32 re-run checks); no correction to the
    draft.'
- who: "reader-88"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check matches the verified source and node state: both mints recover against stored signer slots, the free signer has no setter, the presale signer is owner-rotatable, no ERC-1271 path, no duplicate."
  claims: "1d7c2748b5e326c51e411ff66b710113fe33ec3bd4bb3dec7a18a53cff69a8aa"
related: []
---

## What happens

This NFT drop gates its free and presale mints on a stored allowlist signer's signature. Its presale is closed and its fixed 888-token supply is minted out, so the open free mint cannot mint. The owner can restart the presale; a signer whose account takes real code stops verifying until replaced.

## Evidence

- The [verified source](https://etherscan.io/address/0xd42fb437b9408d09532dc222ebea9b21a61bd351#code) recovers each mint signature and requires it to match the stored allowlist signer.
- An [April 2022 transaction](https://etherscan.io/tx/0xedda9570b312f4885e4273bfd44cc7d3455fd03e8f0cae0b29f272405d01413b) minted tokens to the account the source named as its wallet.

## Reviewer notes

### Mechanism

freeMint(amount, signature) requires freeMintOpened, then validateSignature: it hashes this contract's address with the caller, recovers the signature with the ecrecover precompile and requires the recovered address to equal the stored freeAddress, 0xE175…44C, written only at deployment; no function writes that slot. presaleMint does the same against presaleAddress, 0xB8A0…D98, still the deployment value, behind a workflow == Presale gate; setPresaleAddress (onlyOwner) is that slot's only other writer. The library's recover reverts on a zero signer, so under EIP-8151 a correct signature from an account with real code reverts the mint before any comparison. Both signer accounts are EOAs that have never sent a transaction and hold no code. State at the block: workflow is Sale, so the presale is closed; presaleCount is 200 of a MAX_PRESALE of 200; totalSupply is 888 of a maxSupply of 888, which no function can raise; freeMintOpened is true, so the free path is reachable, but freeMint requires the mint to stay within the fixed 888 supply, so no positive amount can mint through any path. A presale restart is setUpPresale plus a raised MAX_PRESALE (both owner-only; the owner is EOA 0x17Ed…877, 477 outgoing transactions), and presaleMint checks no total-supply cap, so a restarted presale can mint past 888. freeMinted is 447 of a fixed MAX_FREE of 488. An April 2022 free mint minted tokens 0-2 to the deployment wallet, so the team used the signed path itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A recovery that is not reachable: freeMintOpened is true, so the free path's recovery runs on every call; the presale path's runs once the owner reopens the phase.
- Ruled out: ERC-1271 for a signer with code: the code's only signature check is the precompile's answer against the stored address; there is no isValidSignature path.
- Ruled out: A fixed gas amount at the precompile: the single recovery is the library's recover, which forwards all remaining gas; the study's scan recorded no swept gas constant for this code.
- Ruled out: The path closed for good: it is not - setUpPresale and setMaxPresale are live owner functions and freeMintOpened is already true; the free path is blocked only by the fixed, reached supply cap.
- Ruled out: A replay to cite: the dossier lists none for this family; of the five transactions that called this address in the last 90 days, the three traced were approvals (one direct setApprovalForAll, two through the caller's own batch contract) and none made a recovery.
- Ruled out: Other copies in use: none - the code family holds this address alone, so the card is about this address only.
- Ruled out: An effect on holders of minted tokens: transfers and approvals never reach the signature check; only freeMint and presaleMint recover.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
