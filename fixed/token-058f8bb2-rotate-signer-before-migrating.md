---
id: token-058f8bb2-rotate-signer-before-migrating
format: 2
title: Token team signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: The recovered address is compared with teamAddress; updateTeamAddress carries onlyOwner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x058f8bb2bd907813ebabbed3e078a2312af2fee2'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x058f8bb2bd907813ebabbed3e078a2312af2fee2#code
  copies: 3
  family: e27045a916d1963a574367fab0d11c6b
  upgradeable: 'no'
  admin: '0x3e2cfca7237782bcad42c2856dec5cdbbe7120de'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace teamAddress with updateTeamAddress before the signer account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x058f8bb2bd907813ebabbed3e078a2312af2fee2'
  file: contracts/token/Token.sol
  line: 9
  has: contract Token is ERC20 {
  says: the contract is named Token
  for:
  - name
- id: mint-head
  source: '0x058f8bb2bd907813ebabbed3e078a2312af2fee2'
  file: contracts/token/Token.sol
  line: 62
  has: function rewardsMint(
  says: rewardsMint is declared here
  for:
  - what
- id: mint-whole
  source: '0x058f8bb2bd907813ebabbed3e078a2312af2fee2'
  file: contracts/token/Token.sol
  lines:
  - 62
  - 135
  has: _mint(_mintTo, rewardAmount);
  says: the whole body of rewardsMint
  for:
  - notes
- id: mint-call
  source: '0x058f8bb2bd907813ebabbed3e078a2312af2fee2'
  file: contracts/token/Token.sol
  line: 125
  has: executeSetIfSignatureMatch(
  says: rewardsMint calls executeSetIfSignatureMatch
  for:
  - what
- id: sig-head
  source: '0x058f8bb2bd907813ebabbed3e078a2312af2fee2'
  file: contracts/token/Token.sol
  line: 174
  has: function executeSetIfSignatureMatch(
  says: executeSetIfSignatureMatch is declared here
  for:
  - evidence-1
  - what
- id: sig-whole
  source: '0x058f8bb2bd907813ebabbed3e078a2312af2fee2'
  file: contracts/token/Token.sol
  lines:
  - 174
  - 199
  has: ecrecover(hash, _v, _r, _s);
  says: the whole body of executeSetIfSignatureMatch
  for:
  - notes
- id: ecr
  source: '0x058f8bb2bd907813ebabbed3e078a2312af2fee2'
  file: contracts/token/Token.sol
  line: 196
  has: address signer = ecrecover(hash, _v, _r, _s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x058f8bb2bd907813ebabbed3e078a2312af2fee2'
  file: contracts/token/Token.sol
  line: 198
  has: 'require(signer == teamAddress, "MyFunction: invalid signature");'
  says: the recovered address must equal teamAddress
  for:
  - evidence-1
  - justification
  - what
- id: upd
  source: '0x058f8bb2bd907813ebabbed3e078a2312af2fee2'
  file: contracts/token/Token.sol
  line: 166
  has: function updateTeamAddress(address newTeamAddress) public onlyOwner {
  says: updateTeamAddress carries onlyOwner
  for:
  - action
  - justification
- id: own-mod
  source: '0x058f8bb2bd907813ebabbed3e078a2312af2fee2'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 35
  has: modifier onlyOwner() {
  says: onlyOwner is declared here
  for:
  - action
- id: own-chk
  source: '0x058f8bb2bd907813ebabbed3e078a2312af2fee2'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 51
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: the owner check compares owner() with the caller
  for:
  - action
- id: owner
  call: '0x058f8bb2bd907813ebabbed3e078a2312af2fee2'
  fn: owner()(address)
  is: '0x3e2cFca7237782bCaD42c2856deC5cDbbe7120de'
  says: owner() reads this account
  for:
  - action
  - justification
- id: team
  call: '0x058f8bb2bd907813ebabbed3e078a2312af2fee2'
  fn: teamAddress()(address)
  is: '0x3e2cFca7237782bCaD42c2856deC5cDbbe7120de'
  says: teamAddress reads this account
  for:
  - action
  - what
- id: team-code
  code: '0x3e2cfca7237782bcad42c2856dec5cdbbe7120de'
  is: empty
  says: that account has no code
  for:
  - what
- id: team-nonce
  nonce: '0x3e2cfca7237782bcad42c2856dec5cdbbe7120de'
  is: 22
  says: that account has sent 22 transactions
  for:
  - what
- id: mixer
  call: '0x058f8bb2bd907813ebabbed3e078a2312af2fee2'
  fn: mixerContract()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: mixerContract reads the zero address
  for:
  - what
- id: gra-head
  source: '0x058f8bb2bd907813ebabbed3e078a2312af2fee2'
  file: contracts/token/Token.sol
  line: 137
  has: function getRewardAmount(
  says: getRewardAmount is declared here
  for:
  - what
- id: gra-mixer
  source: '0x058f8bb2bd907813ebabbed3e078a2312af2fee2'
  file: contracts/token/Token.sol
  line: 141
  has: uint256 depositTime = mixerContract.commitmentDate(commitment);
  says: getRewardAmount reads mixerContract.commitmentDate
  for:
  - what
- id: rev
  call: '0x058f8bb2bd907813ebabbed3e078a2312af2fee2'
  fn: getRewardAmount(uint256,uint256)(uint256)
  args:
  - '1'
  - '0'
  reverts: true
  says: getRewardAmount(1, 0) reverts
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x058f8bb2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The recovered address is compared with teamAddress; updateTeamAddress carries
    onlyOwner. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: sig-head/ecr/cmp for the ecrecover==teamAddress comparison, mint-call for rewardsMint calling it, team/team-code/team-nonce for the account (no code, 22 txs), mixer/gra-mixer/rev for the zero mixerContract and getRewardAmount(1,0) revert (first arg is commitment), upd/own-mod/own-chk/owner for the onlyOwner setter and owner. Card states what it reads and leaves how owner reaches the setter and whether mixer set later as stated open questions of a candidate."
  claims: "8bc86cf36da28f76cd1db480b7b4e65c5e99ab336652826054d129b4b001a3f3"
related: []
---

## What happens

rewardsMint passes a signature to executeSetIfSignatureMatch, which recovers it with ecrecover and requires the signer to equal teamAddress. teamAddress reads an account with no code that has sent 22 transactions. mixerContract reads the zero address; getRewardAmount for commitment 1 reverts.

## Evidence

- [executeSetIfSignatureMatch](https://etherscan.io/address/0x058f8bb2bd907813ebabbed3e078a2312af2fee2#code) requires the recovered address to equal teamAddress.

## Reviewer notes

### Mechanism

Checks mint-call and mint-whole show rewardsMint calls executeSetIfSignatureMatch. Checks sig-whole, ecr and cmp show the whole body recovers with ecrecover and compares the signer with teamAddress. Checks upd, own-mod and own-chk show the setter's guard lines; owner reads the same account as team.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: Check sig-whole shows the whole body of executeSetIfSignatureMatch and check mint-whole the whole body of rewardsMint; the checks gra-mixer and mixer show the mixerContract read in getRewardAmount and its value.

### Questions

- Whether a given commitment passes getRewardAmount once mixerContract is set is a caller input and an owner action, not read here.
- How the owner account reaches updateTeamAddress is not read; only the guard lines and owner() are.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
