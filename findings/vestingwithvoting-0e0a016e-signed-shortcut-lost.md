---
id: vestingwithvoting-0e0a016e-signed-shortcut-lost
format: 2
title: Voting delegation by signature stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way to delegate is lost; the holder can still call delegate itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e0a016e5aae7a6081d483910f6f2de739634aac'
  name: VestingWithVoting
  code: verified
  code_url: https://etherscan.io/address/0x0e0a016e5aae7a6081d483910f6f2de739634aac#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x0e0a016e5aae7a6081d483910f6f2de739634aac'
  file: contracts/VestingWithVoting.sol
  line: 17
  has: contract VestingWithVoting is Vesting, Votes {
  says: the contract is VestingWithVoting and inherits Votes
  for:
  - what
- id: recover
  source: '0x0e0a016e5aae7a6081d483910f6f2de739634aac'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 153
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x0e0a016e5aae7a6081d483910f6f2de739634aac'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 134
  has: function delegate(address delegatee) public virtual {
  says: delegate is a public function
  for:
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x0e0a016e5aae7a6081d483910f6f2de739634aac'
  fn: totalSupply()(uint256)
  args: []
  is: '87219788999999999999999980'
  says: total supply is above zero
  for:
  - what
- id: sigok
  call: '0x0e0a016e5aae7a6081d483910f6f2de739634aac'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 99999999999
  - 27
  - '0xab357ece48dac6dc2f37b75d801932d1ad705599177c62c62d105e9eaebb4ef1'
  - '0x229a3ef9b00f7c175492656be75d1a2604cf87eae2a64b413ca0e7a661b543f0'
  is: ''
  says: a valid signature at nonce 0 is accepted
  for:
  - what
- id: sigbad
  call: '0x0e0a016e5aae7a6081d483910f6f2de739634aac'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 99999999999
  - 27
  - '0xab357ece48dac6dc2f37b75d801932d1ad705599177c62c62d105e9eaebb4ef1'
  - '0x229a3ef9b00f7c175492656be75d1a2604cf87eae2a64b413ca0e7a661b543f0'
  reverts: true
  says: the same signature at nonce 1 is refused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x0e0a016e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: delegation by signature recovers the signer with ecrecover only, the direct
    delegate works; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Votes.sol:153 recovers with ECDSA.recover only, delegate is public (line 134), and sigok/sigbad show the signed path is live (supply above zero, valid signature accepted at nonce 0)."
  claims: "ed01ce9f751bfddec8855dda3c84ef5e607a4b96e72dae97ebc76f3d46bc0611"
related: []
---

## What happens

VestingWithVoting lets a holder delegate votes by ECDSA signature or by calling delegate itself. The signed path asks only ECDSA, never the signer's account, so a holder whose account takes real code loses it. The signed path is live: supply is above zero and a valid signature is accepted.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x0e0a016e5aae7a6081d483910f6f2de739634aac#code) recovers the signer with ECDSA.recover and delegates that signer's votes.
- [delegate](https://etherscan.io/address/0x0e0a016e5aae7a6081d483910f6f2de739634aac#code) is a public function the holder calls itself.

## Reviewer notes

### Mechanism

recover: delegateBySig recovers the signer with ECDSA.recover and delegates that signer's votes. direct: delegate is public. supply, sigok, sigbad: a signature from a throwaway key is accepted at nonce 0 and the same signature at nonce 1 reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the signed function takes no account argument and its lines show only ECDSA.recover (recover).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
