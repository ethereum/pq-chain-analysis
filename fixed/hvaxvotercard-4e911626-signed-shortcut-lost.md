---
id: hvaxvotercard-4e911626-signed-shortcut-lost
format: 2
title: HVAX voter card holders whose accounts take real code lose signed delegation
status: candidate
severity: INFORMATIONAL
justification: Only the signed delegation stops for a holder whose account takes real code; a direct delegate call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e911626fa378cc95fb1a26cc272c070ef79e4b7'
  name: HVAXVoterCard
  code: verified
  code_url: https://etherscan.io/address/0x68fecd506273714b25b0293f26dc40e5fc041c28#code
  proxy_of: '0x68fecd506273714b25b0293f26dc40e5fc041c28'
  copies: 2
  family: 374c12ffe59ea68e9eab23843edb4c0a
  upgradeable: 'yes'
  admin: '0x986ad2b8e58018f91e30ae991959433cf570eb62'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell card holders to delegate by a direct delegate call, not a signature, once their accounts take real
  code.
evidence_level: source
checks:
- id: bysig
  source: '0x68fecd506273714b25b0293f26dc40e5fc041c28'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 141
  - 150
  has: _delegate(signer, delegatee);
  says: delegateBySig checks the expiry, recovers the signer with ECDSA, uses its nonce and delegates the signer's
    votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x68fecd506273714b25b0293f26dc40e5fc041c28'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 126
  - 129
  has: _delegate(account, delegatee);
  says: delegate() delegates the caller's votes with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x68fecd506273714b25b0293f26dc40e5fc041c28'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: a recovery that returns nothing is an invalid signature, and recover reverts
  for:
  - what
- id: units
  source: '0x68fecd506273714b25b0293f26dc40e5fc041c28'
  file: '@openzeppelin/contracts-upgradeable/token/ERC721/extensions/ERC721VotesUpgradeable.sol'
  lines:
  - 46
  - 47
  has: return balanceOf(account);
  says: an account's voting units are the cards it holds
  for:
  - what
- id: sel
  selector: '0x68fecd506273714b25b0293f26dc40e5fc041c28'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's compiled code has delegateBySig
  for:
  - what
- id: supply
  call: '0x4e911626fa378cc95fb1a26cc272c070ef79e4b7'
  fn: getPastTotalSupply(uint256)(uint256)
  args:
  - '1794969478'
  is: '628'
  says: 628 voting units (cards) exist one second before the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4e911626fa378cc95fb1a26cc272c070ef79e4b7'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4e911626, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: value.usd is 0 and the voter cards are non-transferable votes, not money; per AGENTS.md
    whose stays empty when value.usd is 0, so the card should not say ''users'' funds'' (the card was edited after
    this answer)'
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: delegateBySig is ECDSA-only, direct delegate open. The refuter''s
    one objection (whose unbacked on a confirmed card) is resolved: whose left empty with a question, card a candidate.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "6c91491f0c3f9c0c8cdd27c6b1c8c3403e56e04683c35282a2e461fd8b13e165"
related: []
---

## What happens

This voter card gives each holder one vote, which counts once delegated; 628 cards exist. A holder can delegate by a direct call or by an ECDSA signature that nothing pauses. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps it.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x68fecd506273714b25b0293f26dc40e5fc041c28#code) delegates the votes of whoever ECDSA recovers; [delegate](https://etherscan.io/address/0x68fecd506273714b25b0293f26dc40e5fc041c28#code) does it for the caller.

## Reviewer notes

### Mechanism

The proxy runs HVAXVoterCard (OpenZeppelin ERC721VotesUpgradeable). delegateBySig (VotesUpgradeable.sol, lines 134-151) checks only the expiry, recovers the signer with ECDSAUpgradeable.recover, consumes the signer's nonce and calls _delegate(signer, delegatee). ECDSAUpgradeable.tryRecover returns InvalidSignature when ecrecover gives the zero address (lines 139-141), and recover then reverts. Under EIP-8151 a signer whose account has real code recovers nothing, so its delegateBySig reverts. delegate(address) (lines 126-129) delegates for msg.sender with no signature, so the same act stays open. Voting units are the card balance (ERC721VotesUpgradeable line 47).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: VotesUpgradeable and ECDSAUpgradeable have none, so the owner ruling on ECDSA-then-ERC-1271 does not apply.
- Ruled out: a pause or switch on the signed path: delegateBySig checks only expiry and nonce (lines 141-149), so it is open at the block.
- Ruled out: castVoteBySig in the bundled HVAXVoterGovernor: that contract is not the code at this address; the implementation's code hash matches the dossier's (0xfbbdf786...).
- Ruled out: a rated issue: nothing here breaks with nobody migrating; there is no fixed gas amount and nobody else acts on a held delegation signature.
- Ruled out: the last use of delegateBySig was not read (it needs a wide log scan); the 90-day activity found was an ApprovalForAll at block 26,057,552, not a delegation.

### Questions

- Whose value does this address hold or release? It holds no ETH (Multicall3 getEthBalance is 0 at the block) and its voter cards are non-transferable votes, not money, so value.whose is left empty: should it stay empty, or does a governor that counts these votes control funds that decide it?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
