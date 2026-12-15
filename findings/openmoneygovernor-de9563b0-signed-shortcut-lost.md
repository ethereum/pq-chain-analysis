---
id: openmoneygovernor-de9563b0-signed-shortcut-lost
format: 2
title: Open Money voters lose signed votes once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed votes fail for a voter whose account takes real code; voting by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde9563b09e72d68d694178c927a13038c08ec2fc'
  name: OpenMoneyGovernor
  code: verified
  code_url: https://etherscan.io/address/0xde9563b09e72d68d694178c927a13038c08ec2fc#code
  copies: 2
  family: 142a79ce8c46255b598bdae9ddf7cdd6
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell voters whose accounts take real code to vote with castVote from that account; their signed votes stop
  counting.
evidence_level: source
checks:
- id: sigvote
  source: '0xde9563b09e72d68d694178c927a13038c08ec2fc'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 496
  - 510
  has: address voter = ECDSA.recover(
  says: castVoteBySig recovers the voter from an EIP-712 signature and counts the vote for the recovered address
  for:
  - evidence-1
  - what
- id: sigx
  source: '0xde9563b09e72d68d694178c927a13038c08ec2fc'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 515
  - 541
  has: address voter = ECDSA.recover(
  says: castVoteWithReasonAndParamsBySig recovers the voter the same way and counts the vote for the recovered address
  for:
  - evidence-1
  - what
- id: direct
  source: '0xde9563b09e72d68d694178c927a13038c08ec2fc'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 463
  - 490
  has: address voter = _msgSender();
  says: the three direct vote paths count the vote for the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: weight
  source: '0xde9563b09e72d68d694178c927a13038c08ec2fc'
  file: '@openzeppelin/contracts/governance/extensions/GovernorVotes.sol'
  lines:
  - 48
  - 54
  has: return token.getPastVotes(account, timepoint);
  says: a vote's weight is the voter's own voting weight on the governance token
  for:
  - what
  - whose
- id: ecdsa0
  source: '0xde9563b09e72d68d694178c927a13038c08ec2fc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: a recovery that returns no address is treated as an invalid signature
  for:
  - justification
  - what
- id: ecdsarevert
  source: '0xde9563b09e72d68d694178c927a13038c08ec2fc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 23
  - 28
  has: 'revert("ECDSA: invalid signature");'
  says: that invalid signature reverts the vote call
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change: ecrecover returns an address only when the recovered account has no code or a 7702 delegation'
  for:
  - justification
  - what
- id: name
  call: '0xde9563b09e72d68d694178c927a13038c08ec2fc'
  fn: name()(string)
  is: Open Money Governor
  says: the deployed contract answers with the source's name at the block
  for:
  - notes
- id: tok
  call: '0xde9563b09e72d68d694178c927a13038c08ec2fc'
  fn: token()(address)
  is: '0x1069578fef56eb9cba608f8a60f7198ef8dd9032'
  says: the governor reads vote weight from the OMGT token at this address at the block
  for:
  - what
- id: toksym
  call: '0x1069578fef56eb9cba608f8a60f7198ef8dd9032'
  fn: symbol()(string)
  is: OMGT
  says: that token reads OMGT at the block
  for:
  - what
- id: timelock
  call: '0xde9563b09e72d68d694178c927a13038c08ec2fc'
  fn: timelock()(address)
  is: '0x82eda0249f9eb33a5f28328eec4af38484ace394'
  says: executions go through this timelock controller, read at the block
  for:
  - notes
- id: eth0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xde9563b09e72d68d694178c927a13038c08ec2fc'
  is: 0
  says: the governor holds no ETH at the block
  for:
  - what
- id: omgt0
  call: '0x1069578fef56eb9cba608f8a60f7198ef8dd9032'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde9563b09e72d68d694178c927a13038c08ec2fc'
  is: 0
  says: the governor holds none of the OMGT token at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xde9563b0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An OpenZeppelin 4.9 Governor (OpenMoneyGovernor): castVoteBySig and castVoteWithReasonAndParamsBySig
    recover the voter with the ecrecover opcode and revert for an account with real code, while castVote, castVoteWithReason
    and castVoteWithReasonAndParams read _msgSender and keep working. PQ-19 (signed-shortcut-lost) re-rated LOW
    to INFORMATIONAL as a migration notice: a voter loses only the signed vote paths, and only once its own account
    takes real code; the two signed paths are permissionless with no pause, and no fixed-gas angle exists in this
    release. Fix: tell voters signed votes stop once their account takes real code. Author and refuter agree; no
    correction was needed. The address holds nothing and had no call in the 90 days to the block; the row''s family
    lists one more address on this code that no table here names, so the card covers this address alone and the
    copy goes to the lead''s copies pass.'
- who: "reader-123"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks and source agree: castVoteBySig and castVoteWithReasonAndParamsBySig recover by ECDSA (Governor.sol:503,524), the three direct paths use _msgSender, and no ERC-1271 or pause exists."
  claims: "5bb1052618ba5b26218ae5d4b181ea754a48c4c6714068f36055736b54670176"
related: []
---

## What happens

Votes count by token weight, cast by an EIP-712 signature or a direct call. A voter whose account takes real code loses the signed votes: the recovery returns no address and the call reverts; an EIP-7702 delegation still recovers. The governor holds no ETH and no OMGT; voters are OMGT holders.

## Evidence

- [castVoteBySig and castVoteWithReasonAndParamsBySig](https://etherscan.io/address/0xde9563b09e72d68d694178c927a13038c08ec2fc#code) recover the voter with ECDSA.recover of the EIP-712 ballot hash and count the vote for the recovered address.
- [castVote, castVoteWithReason and castVoteWithReasonAndParams](https://etherscan.io/address/0xde9563b09e72d68d694178c927a13038c08ec2fc#code) count the vote for the caller, with no signature.

## Reviewer notes

### Mechanism

castVoteBySig hashes the ballot with the governor's EIP-712 domain (proposalId and support) and recovers the voter with ECDSA.recover; castVoteWithReasonAndParamsBySig does the same with the extended ballot hash, a reason and params. _castVote requires the proposal to be Active, reads the voter's weight with token.getPastVotes at the proposal's snapshot, and passes it to _countVote (Bravo counting: against, for, abstain). The direct paths castVote, castVoteWithReason and castVoteWithReasonAndParams take _msgSender() as the voter instead, so they need no signature. Under EIP-8151 the precompile returns empty for an account with real code, so ECDSA.recover sees address 0, treats the signature as invalid and reverts with 'ECDSA: invalid signature'; a 7702 delegation indicator still recovers. The governor reads weight from OMGT at 0x1069578fef56eb9cba608f8a60f7198ef8dd9032 and executes through the timelock at 0x82eda0249f9eb33a5f28328eec4af38484ace394, both read at the block. Both vote paths are permissionless functions and the code has no pause, so both are open at the block; the contract holds no ETH and no OMGT.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A fixed gas amount on the precompile: this OpenZeppelin release recovers with the ecrecover opcode itself (ECDSA.sol line 139), so no constant gas number fails on activation day.
- Ruled out: An ERC-1271 ask to the voter's contract: none of the vote paths has one; a voter with real code can only use the direct call.
- Ruled out: A sender-gas-limit failure: the dossier lists no replay of a real transaction for this family, so no such card is claimed.
- Ruled out: A second address on this code: the row's family lists two copies and the dossier names no other; this card covers this address alone, with its own token, timelock and holdings read at the block.
- Ruled out: Recent use: the registry's row shows no transaction called this governor in the 90 days to the block; both paths stay open and permissionless, so the notice stands regardless of use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
