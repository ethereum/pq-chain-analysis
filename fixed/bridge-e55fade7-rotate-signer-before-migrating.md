---
id: bridge-e55fade7-rotate-signer-before-migrating
format: 2
title: Bridge signer key must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can then replace the key with setSigners.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe55fade7825ad88581507c51c9f1b33827aae5e8'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0xe55fade7825ad88581507c51c9f1b33827aae5e8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5510f178a57c4f4b456d747cdbfcd0a5b1b5473b'
value:
  usd: 1070
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key with setSigners before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe55fade7825ad88581507c51c9f1b33827aae5e8'
  file: contracts/Bridge.sol
  line: 112
  has: return hash.recover(signature) == signer;
  says: the recovered address is compared with the signer and nothing else is asked
  for:
  - evidence-1
  - justification
  - what
- id: pick
  source: '0xe55fade7825ad88581507c51c9f1b33827aae5e8'
  file: contracts/Bridge.sol
  line: 44
  has: signers[signerId],
  says: the signer is read from the stored array
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xe55fade7825ad88581507c51c9f1b33827aae5e8'
  file: contracts/Bridge.sol
  lines:
  - 22
  - 24
  has: function setSigners(address[] memory _signers) public onlyOwner {
  says: the owner replaces the signer array
  for:
  - action
  - justification
- id: owner
  call: '0xe55fade7825ad88581507c51c9f1b33827aae5e8'
  fn: owner()(address)
  is: '0x5510f178A57C4f4B456d747CdbfcD0A5b1b5473b'
  says: the owner is this address
  for:
  - action
  - justification
- id: ownercode
  code: '0x5510f178a57c4f4b456d747cdbfcd0a5b1b5473b'
  is: contract
  says: the owner is a contract account, not a zero or dead address
  for:
  - action
  - justification
- id: signer0
  call: '0xe55fade7825ad88581507c51c9f1b33827aae5e8'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x418b993B7d17B45937EF4F69A06A3433CD30b5cE'
  says: the first stored signer
  for:
  - what
- id: signercode
  code: '0x418b993b7d17b45937ef4f69a06a3433cd30b5ce'
  is: empty
  says: the signer is a plain account today
  for:
  - what
- id: idle-eth-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe55fade7825ad88581507c51c9f1b33827aae5e8'
  is: '572794596000000000'
  says: the bridge holds 0.572794596 ETH at the pinned block
  for:
  - what
- id: idle-eth-15m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe55fade7825ad88581507c51c9f1b33827aae5e8'
  at: 15000000
  is: '572794596000000000'
  says: 'the same balance at block 15,000,000: no ETH has moved in or out since'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e55fade7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what happens: the card must say the bridge is dormant (ETH balance unchanged since at least block
    15,000,000, no calls in 90 days, last recovery in 2021) with the two balance checks (the card was edited after
    this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bridge signer key must be replaced before its account moves to real code. The bridge pays out when
    a stored signer key signs a redeem request; the signature is recovered with ECDSA. If that key''s account moves
    to real code, redeems stop; an EIP-7702 delegation keeps working. Its ETH balance is unchanged since block 15M.
    Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness, whose None. Refuter: disagree.
    Idleness sentence added from the refuter''s checks.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bridge.sol:112 returns hash.recover(signature) == signer with no 1271 path; setSigners onlyOwner (lines 22-24); owner is a live contract"
  claims: "fad7616fb919212dbbfaadc593582ad07c70df29bfbe70726b6bbee3bde6045d"
related: []
---

## What happens

The bridge pays out when a stored signer key signs a redeem request; the signature is recovered with ECDSA. If that key's account moves to real code, redeems stop; an EIP-7702 delegation keeps working. Its ETH balance is unchanged since block 15M.

## Evidence

- [validSignature](https://etherscan.io/address/0xe55fade7825ad88581507c51c9f1b33827aae5e8#code) recovers the signature with ECDSA and compares it with the stored signer.

## Reviewer notes

### Mechanism

redeem (Bridge.sol, lines 26-56) takes a signerId, reads signers[signerId] and calls validSignature, which returns hash.recover(signature) == signer (line 112); there is no ERC-1271 path. setSigners (lines 22-24) is onlyOwner and replaces the whole array. At the block the owner is a contract account, and the array holds one signer, a plain account. The dossier shows no calls in the 90 days before the block and 34 recoveries of that signer between blocks 11,887,897 and 13,164,696, so the contract is likely idle; no check here shows that, so the card does not say it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: validSignature (lines 92-113) only recovers.
- Ruled out: a direct call by the signer that does the same act as the signed one: redeem needs the signature, and withdraw (lines 121-127) is the owner's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
