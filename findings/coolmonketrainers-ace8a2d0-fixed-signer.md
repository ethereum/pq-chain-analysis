---
id: coolmonketrainers-ace8a2d0-fixed-signer
format: 2
title: Cool Monkes Trainers claims stop if the fixed enforcer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the trainer and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xace8a2d0f41702161d8363eddae981e844c35c6e'
  name: CoolMonkeTrainers
  code: verified
  code_url: https://etherscan.io/address/0xace8a2d0f41702161d8363eddae981e844c35c6e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbbaef1cf314755f3182fb8388061da3cf8724fee'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
unfixed: third-party
action: Keep the enforcer account free of real code while claims are open, or pause claims first; EIP-7702 still
  works.
evidence_level: source
checks:
- id: const
  source: '0xace8a2d0f41702161d8363eddae981e844c35c6e'
  file: Trainers.sol
  line: 64
  has: address public constant enforcerAddress = 0xD8A7fd1887cf690119FFed888924056aF7f299CE;
  says: the enforcer is a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xace8a2d0f41702161d8363eddae981e844c35c6e'
  file: Trainers.sol
  line: 113
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: the recovered address must equal the signer
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0xace8a2d0f41702161d8363eddae981e844c35c6e'
  file: Trainers.sol
  line: 146
  has: require(verify(enforcerAddress, to, monkes, burnAmount, nounce, signature) == true
  says: claimTrainers needs the enforcer's signature
  for:
  - evidence-1
  - what
- id: pause
  source: '0xace8a2d0f41702161d8363eddae981e844c35c6e'
  file: Trainers.sol
  line: 156
  has: function pause() public onlyOwner {
  says: the owner can pause claims
  for:
  - action
- id: enf-eoa
  code: '0xd8a7fd1887cf690119ffed888924056af7f299ce'
  is: empty
  says: the enforcer has no code today
  for:
  - action
  - what
- id: owner-eoa
  call: '0xace8a2d0f41702161d8363eddae981e844c35c6e'
  fn: owner()(address)
  is: '0xbbaef1cf314755f3182fb8388061da3cf8724fee'
  says: a live owner can pause
  for:
  - action
- id: total
  call: '0xace8a2d0f41702161d8363eddae981e844c35c6e'
  fn: totalTokens()(uint256)
  is: '5580'
  says: 5,580 trainers minted
  for:
  - what
- id: max
  call: '0xace8a2d0f41702161d8363eddae981e844c35c6e'
  fn: maxTrainers()(uint256)
  is: '10000'
  says: the cap is 10,000
  for:
  - what
- id: paused
  call: '0xace8a2d0f41702161d8363eddae981e844c35c6e'
  fn: paused()(bool)
  is: 'false'
  says: claims are open
  for:
  - what
- id: "who-sends"
  source: "0xace8a2d0f41702161d8363eddae981e844c35c6e"
  file: "Trainers.sol"
  line: 140
  has: "address to = _msgSender();"
  says: "claimTrainers acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: RefuterB57b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CoolMonkeTrainers: claimTrainers, the only mint path, needs the constant enforcer''s signature;
    the live owner can pause claims but not replace the enforcer; holds no funds: a migration notice. Re-rated MEDIUM
    to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed claimTrainers mints a trainer; enforcer is a constant with no setter; no funds held behind it; owner can pause only. 10 checks ok."
  claims: "6566ffeb284215f703b22dbfe417bde65347eb7c3305058e897b26f7c45dcb3b"
related: []
---

## What happens

Trainers are minted only through claimTrainers, which needs an ECDSA signature of an enforcer address fixed in the code. If its account takes real code, no more can be claimed and claimants can't make it vouch. 5,580 of 10,000 are minted and claims aren't paused.

## Evidence

- [claimTrainers](https://etherscan.io/address/0xace8a2d0f41702161d8363eddae981e844c35c6e#code) requires that ecrecover of the signed claim equals the constant enforcerAddress.

## Reviewer notes

### Mechanism

claimTrainers (Trainers.sol 139-154) checks the count and the caller's nonce, then requires verify(enforcerAddress, …) (line 146). verify (110-114) hashes (to, monkes, burnAmount, nonce) with the EIP-191 prefix and compares recoverSigner, a raw ecrecover (116-119), with the signer. enforcerAddress is a constant (line 64). The owner can pause and unpause claims (156-162) but has no function to change the enforcer. Amended text: claimants need the key's signature and lose the trainer when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: recoverSigner uses raw ecrecover only (lines 116-119).
- Ruled out: a direct unsigned mint: claimTrainers is the only external path to _mint in Trainers.sol.
- Ruled out: locked funds: the contract holds no ETH or tokens; transfers of minted trainers need no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
