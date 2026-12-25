---
id: testpay-local-unlimit-b1b2c3fd-fixed-signer
format: 2
title: testpay deposits lock if its fixed signer's account takes real code
status: candidate
severity: CRITICAL
justification: Depositors lose and cannot make the fixed signer vouch; nothing replaces the key, and the sender must
  have no code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  name: testpay_local_unlimit
  code: verified
  code_url: https://etherscan.io/address/0xb1b2c3fda82979fa5639a334f695f5ff9f46395f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 3125
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Pay out the deposits with unattend before signer 0xc5d8f043 moves its account to real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: ecr
  source: '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  file: browser/CM712.sol
  line: 62
  has: ==0xc5D8f043b6a4983C8C2EE6A1eD5ca6bd35007A83);
  says: unattend needs the recovered signer to equal a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  source: '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  file: browser/CM712.sol
  line: 86
  has: addr=ecrecover(b2, v, r, s);
  says: the signature is recovered with ecrecover only
  for:
  - what
- id: exit
  source: '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  file: browser/CM712.sol
  line: 63
  has: who.transfer(amount);
  says: the transfer follows the signature check
  for:
  - evidence-1
  - what
- id: att
  source: '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  file: browser/CM712.sol
  lines:
  - 24
  - 30
  has: function attend() public payable{
  says: attend accepts deposits
  for:
  - what
- id: noowner
  selector: '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  fn: owner()
  absent: true
  says: no owner function
  for:
  - justification
  - what
- id: signercode
  code: '0xc5d8f043b6a4983c8c2ee6a1ed5ca6bd35007a83'
  is: empty
  says: the signer is an ordinary key at the block
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  is: '1731731111000000000'
  says: the contract holds 1.73 ETH
  for:
  - action
  - what
- id: credit
  source: '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  file: browser/CM712.sol
  line: 28
  has: ub[msg.sender]+=msg.value;
  says: attend credits the deposit to its sender
  for:
  - what
- id: nocode
  source: '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  file: browser/CM712.sol
  line: 58
  has: require(!isc(msg.sender));
  says: unattend refuses a caller with code
  for:
  - evidence-2
  - justification
  - what
- id: anydepositor
  source: '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  file: browser/CM712.sol
  line: 59
  has: require(ub[msg.sender]>0);
  says: unattend is open to any caller with a deposit, not only the signer
  for:
  - evidence-2
  - justification
  - what
- id: depositor
  call: '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  fn: getattend()(uint256)
  from: '0x24b08178059c44993ccc9c3df5ca1420e9823980'
  is: '1731731111000000000'
  says: an account other than the signer has a deposit credited at the block
  for:
  - justification
  - what
- id: nodeposit
  call: '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  fn: getattend()(uint256)
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: getattend reverts for an account with no deposit, so the call above shows a credited deposit
  for:
  - what
- id: deposit-tx
  tx: '0x187ffa42be64f00bebed8331c949f462fe0fec4d252b761c260c8403917dc905'
  to: '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  ok: true
  says: a deposit through attend by that outside account
  for:
  - notes
- id: payout-tx
  tx: '0x13186f4e0ff8d1dfa9646b484de606060c70462cccdf6cd48e9f8992ce43bd72'
  to: '0xb1b2c3fda82979fa5639a334f695f5ff9f46395f'
  ok: true
  says: an unattend payout transaction
  for:
  - notes
- id: signer-nonce
  nonce: '0xc5d8f043b6a4983c8c2ee6a1ed5ca6bd35007a83'
  min: 1000
  says: the signer's account has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-b1b2c3fd, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: testpay_local_unlimit: the 1.73 ETH leave only through unattend, which needs a signature from
    the constant address 0xc5d8f043 (still active); no owner, setter or upgrade. Re-rated HIGH to INFORMATIONAL,
    PQ-17. Candidate: whose deposits these are needs the attend logs. Refuter agreed with no objection.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unattend (CM712.sol 58-63) pays only on a recovery equal to the constant 0xc5D8f043 and has no signer caller gate; depositor 0x24b08178 sends, so third-party holds"
  claims: "f83ed8e1de4c156bf007a80a8af72fbc07d9d8f8657bb7c069dc784dfa0b026b"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "21a0eaec29d835e398fbf3627f70ca638c603944482ffca5cf047c26a083ba2b"
related: []
---

## What happens

testpay holds 1.73 ETH deposited through attend. ETH leaves only through unattend, which needs an ECDSA signature from one key fixed in the code. If that key's account takes real code, only it can vouch: a depositor who sends the payout cannot, and a warm signer does not help.

## Evidence

- [unattend](https://etherscan.io/address/0xb1b2c3fda82979fa5639a334f695f5ff9f46395f#code) pays out only when the recovered address equals 0xc5D8f043, a constant.
- [unattend](https://etherscan.io/address/0xb1b2c3fda82979fa5639a334f695f5ff9f46395f#code) is open to any caller with a deposit and refuses a caller with code.

## Reviewer notes

### Mechanism

attend (lines 24-30) credits deposits to callers with no code. unattend (54-65) takes any caller with no code and a deposit, checks a hash-lock preimage, recovers a signature with ecrecover (68-87) over (ucc + amount, who) and requires it to equal the constant 0xc5D8f043 before who.transfer(amount). receive() only accepts ETH; no other function sends ETH; no owner, setter or proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: raw ecrecover only (line 86).
- Ruled out: another exit: only unattend transfers ETH (line 63).
- Whose deposits: Etherscan's transaction list shows attend called by hundreds of distinct accounts, one of them 0x24b08178 (getattend from it passes at the block; from an account with no deposit it reverts). Every unattend in the pages read (over 2,000 calls) was sent by the signer 0xc5d8f043 itself.
- Amended EIP-8151: a recovery costs 3,000 gas warm and 5,900 cold, so gas is not the issue; the vouch needs the signer's code to run first in the payout transaction. Depositors cannot make it. The code has no caller gate for the signer, and the money is depositors', so the signer's own vouch is not counted. Even the signer could not send it from its migrated account: unattend refuses a caller with code (line 58).
- Ruled out: a 2,300-gas lock: who.transfer pays a recipient the signer names in what it signs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: sorted for the amended EIP-8151 (#3439): unfixed third-party. The open question on whose deposits these are is answered under Checks; severity stays INFORMATIONAL (a migration notice).
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
