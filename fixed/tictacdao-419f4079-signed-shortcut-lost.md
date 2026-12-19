---
id: tictacdao-419f4079-signed-shortcut-lost
format: 2
title: TicTacDao holders moving to real code lose signed voting and delegation
status: confirmed
severity: INFORMATIONAL
justification: Signed votes and delegations stop working for holders with real code; the direct calls stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x419f4079d6de885fca71b95fa32107787196a3a0'
  name: TicTacDao
  code: verified
  code_url: https://etherscan.io/address/0x419f4079d6de885fca71b95fa32107787196a3a0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8f20740e0765159c1432c4b637475a11d8cbea53'
value:
  usd: 9
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to vote and delegate by direct calls (castVote, delegate) once their accounts take real code.
evidence_level: source
checks:
- id: vote-sig
  source: '0x419f4079d6de885fca71b95fa32107787196a3a0'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 332
  has: address voter = ECDSA.recover(
  says: castVoteBySig takes the voter from an ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: del-sig
  source: '0x419f4079d6de885fca71b95fa32107787196a3a0'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 112
  has: address signer = ECDSA.recover(
  says: delegateBySig takes the delegator from an ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: vote-direct
  source: '0x419f4079d6de885fca71b95fa32107787196a3a0'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 305
  - 307
  has: address voter = _msgSender();
  says: castVote counts the caller's vote without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: del-direct
  source: '0x419f4079d6de885fca71b95fa32107787196a3a0'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 95
  - 98
  has: address account = _msgSender();
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x419f4079d6de885fca71b95fa32107787196a3a0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code neither offers nor asks ERC-1271
  for:
  - what
- id: pot
  call: '0x419f4079d6de885fca71b95fa32107787196a3a0'
  fn: communityPot()(uint256)
  is: '5000000000000000'
  says: the community pot is 0.005 ETH
  for:
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x419f4079d6de885fca71b95fa32107787196a3a0'
  is: '5000000000000000'
  says: the contract holds 0.005 ETH, the same as the pot
  for:
  - what
- id: donate
  source: '0x419f4079d6de885fca71b95fa32107787196a3a0'
  file: contracts/tokens/TicTacDao.sol
  line: 99
  has: function donateCommunityPot(address payable destination, uint256 amount) public onlyGovernance
  says: only a governance proposal can send the pot out
  for:
  - what
  - whose
- id: owner
  call: '0x419f4079d6de885fca71b95fa32107787196a3a0'
  fn: owner()(address)
  is: '0x8f20740e0765159c1432c4b637475a11d8cbea53'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0x8f20740e0765159c1432c4b637475a11d8cbea53'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x8f20740e0765159c1432c4b637475a11d8cbea53'
  is: 37
  says: the owner has sent 37 transactions
  for:
  - notes
- id: games
  call: '0x419f4079d6de885fca71b95fa32107787196a3a0'
  fn: totalSupply()(uint256)
  is: '4'
  says: four games exist
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-419f4079, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TicTacDao: castVoteBySig and delegateBySig recover the holder by ECDSA only, while castVote and
    delegate work directly. INFORMATIONAL PQ-19 notice, not LOW; the 0.005 ETH community pot moves only by governance.
    Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig (Governor.sol:332) and delegateBySig (Votes.sol:112) recover via ECDSA; castVote/delegate take _msgSender; no 1271; pot equals balance and donate is onlyGovernance"
  claims: "32cd8656fe9805f7bd1615c6b146ffce71a914eb173213ab200b6da07ee7b3f1"
related: []
---

## What happens

TicTacDao is a tic-tac-toe NFT with its own on-chain governance, which can donate the 0.005 ETH community pot it holds. Holders vote and delegate with an ECDSA signature or by a direct call. A holder whose account takes real code loses only the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [castVoteBySig and delegateBySig](https://etherscan.io/address/0x419f4079d6de885fca71b95fa32107787196a3a0#code) take the voter from an ECDSA recovery; castVote and delegate take the caller.

## Reviewer notes

### Mechanism

TicTacDao (TicTacDao.sol) inherits OpenZeppelin Governor and Votes through TicTacDaoGovernor. castVoteBySig (Governor.sol, line 332) recovers the voter from an EIP-712 ballot with ECDSA.recover and counts that voter's weight; castVote (lines 305-307) counts the caller's. delegateBySig (Votes.sol, line 112) recovers the signer and delegates its votes; delegate (lines 95-98) delegates the caller's. Under EIP-8151 a holder whose account has real code no longer recovers, so only its signed vote and signed delegation fail; the direct calls stay open. The contract holds 0.005 ETH, all of it the community pot (communityPot equals the balance), which only a governance proposal can send out (donateCommunityPot, onlyGovernance).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: the runtime code holds no isValidSignature selector, and neither signed function asks the signer's code.
- Ruled out: breaks by itself: the recovery is OpenZeppelin's ECDSA, which calls the precompile with all gas; the dossier lists no replays and no fixed gas amount.
- Ruled out: a path closed for good: the owner is a live account (an EOA with 37 transactions) and four games exist, so governance can still run.
- Ruled out: upgrades or copies: the contract is not upgradeable and the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
