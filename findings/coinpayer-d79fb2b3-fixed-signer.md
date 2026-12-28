---
id: coinpayer-d79fb2b3-fixed-signer
format: 2
title: Payments stop if the fixed hot wallet key moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the payment and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd79fb2b308c0ba81ade0c59dc7ce679094f1d40b'
  name: Coinpayer
  code: verified
  code_url: https://etherscan.io/address/0xd79fb2b308c0ba81ade0c59dc7ce679094f1d40b#code
  copies: 2
  family: 53335b2030d5c27eac7db25d68431ca1
  upgradeable: 'no'
  admin: '0xf2ec2fe12edfeb03e6241bfc8a8e918b63da4f93'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new contract with another signer key before moving the hot wallet's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd79fb2b308c0ba81ade0c59dc7ce679094f1d40b'
  file: contracts/Coinpayer.sol
  line: 32
  has: address signer = ecrecover(_hash, _v, _r, _s);
  says: purchase recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: zero
  source: '0xd79fb2b308c0ba81ade0c59dc7ce679094f1d40b'
  file: contracts/Coinpayer.sol
  line: 34
  has: require(signer != address(0), "bad-signature");
  says: an empty recovery reverts the purchase
  for:
  - what
- id: match
  source: '0xd79fb2b308c0ba81ade0c59dc7ce679094f1d40b'
  file: contracts/Coinpayer.sol
  line: 35
  has: require(signer == hotwallet, "bad-signer");
  says: the recovered signer must be the hot wallet
  for:
  - evidence-1
  - what
- id: fixed
  source: '0xd79fb2b308c0ba81ade0c59dc7ce679094f1d40b'
  file: contracts/Coinpayer.sol
  line: 10
  has: address constant hotwallet = address(0xf2eC2fE12EDfeb03e6241bFC8A8E918B63da4F93);
  says: the hot wallet is a constant fixed at compile time
  for:
  - action
  - evidence-1
  - justification
  - what
- id: hash
  source: '0xd79fb2b308c0ba81ade0c59dc7ce679094f1d40b'
  file: contracts/Coinpayer.sol
  line: 31
  has: bytes32 _hash = keccak256(abi.encodePacked(_receiver, _buyID, msg.value));
  says: the signed message covers the receiver, the id and the buyer's payment
  for:
  - whose
- id: forward
  source: '0xd79fb2b308c0ba81ade0c59dc7ce679094f1d40b'
  file: contracts/Coinpayer.sol
  line: 42
  has: '(bool success,) = _receiver.call{ value : msg.value.sub(f)}("");'
  says: the buyer's payment minus the fee goes to the receiver in the same call
  for:
  - justification
  - what
  - whose
- id: fee
  source: '0xd79fb2b308c0ba81ade0c59dc7ce679094f1d40b'
  file: contracts/Coinpayer.sol
  line: 40
  has: uint256 f = msg.value.div(100).mul(feep);
  says: the fee is feep percent of the payment
  for:
  - what
- id: feeto
  source: '0xd79fb2b308c0ba81ade0c59dc7ce679094f1d40b'
  file: contracts/Coinpayer.sol
  line: 45
  has: '(success,) = hotwallet.call{ value : f}("");'
  says: the fee goes to the hot wallet
  for:
  - evidence-2
- id: feep
  call: '0xd79fb2b308c0ba81ade0c59dc7ce679094f1d40b'
  fn: feep()(uint256)
  is: '15'
  says: the fee is 15 percent at the block
  for:
  - what
- id: owner
  call: '0xd79fb2b308c0ba81ade0c59dc7ce679094f1d40b'
  fn: owner()(address)
  is: '0xf2ec2fe12edfeb03e6241bfc8a8e918b63da4f93'
  says: the owner is the hot wallet itself
  for:
  - action
  - evidence-2
- id: hwcode
  code: '0xf2ec2fe12edfeb03e6241bfc8a8e918b63da4f93'
  is: empty
  says: the hot wallet has no code at the block
  for:
  - action
  - evidence-2
- id: hwnonce
  nonce: '0xf2ec2fe12edfeb03e6241bfc8a8e918b63da4f93'
  min: 1
  says: the hot wallet has sent transactions
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd79fb2b308c0ba81ade0c59dc7ce679094f1d40b'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - justification
- id: "who-sends"
  source: "0xd79fb2b308c0ba81ade0c59dc7ce679094f1d40b"
  file: "contracts/Coinpayer.sol"
  line: 31
  has: "bytes32 _hash = keccak256(abi.encodePacked(_receiver, _buyID, msg.value));"
  says: "purchase names no sender: any account brings the signature and pays"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-d79fb2b3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: purchases revert only if the constant hot-wallet key moves to real code; nothing
    is held or locked.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase requires an ECDSA signature from the constant hot wallet, with no setter; the contract holds 0 ETH and forwards payments in the same call"
  claims: "9680267160c01ffc0bf688dbe58cd9b6b6d5f6773f03c74658b86213223207bd"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A purchase passes the buyer's ETH through in one call, nothing is held; the hot-wallet signer is a constant with no setter; buyers can't make it vouch; 14 checks ok."
  claims: "520f15aeeabb076292f407ff28275cc2a227ef017f56bc140a50a569f26a777e"
related: []
---

## What happens

This contract forwards a buyer's ETH to a receiver, minus a 15% fee, only with an ECDSA signature from a hot wallet key fixed in its code. If that account moves to real code, every purchase reverts until a new contract is deployed. Buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [purchase](https://etherscan.io/address/0xd79fb2b308c0ba81ade0c59dc7ce679094f1d40b#code) recovers the signer with ecrecover and requires it to equal a hot wallet address that is a constant.
- The [hot wallet](https://etherscan.io/address/0xf2ec2fe12edfeb03e6241bfc8a8e918b63da4f93) has no code and has sent transactions; it is also the owner and receives the fee.

## Reviewer notes

### Mechanism

purchase (Coinpayer.sol, lines 20-47) requires an unexpired timestamp and an unused id, hashes receiver, id and msg.value, recovers the signer with ecrecover (line 32), requires it non-zero (line 34) and equal to the constant hotwallet 0xf2ec...4f93 (lines 10, 35). It then sends msg.value minus feep percent to the receiver and the fee to hotwallet, both by call with all gas. Under EIP-8151 ecrecover returns nothing for an account with real code, so the require at line 34 fails. The only owner function is setFee (lines 49-52); hotwallet is a compile-time constant and the contract is not a proxy, so only a new deployment changes the key. The owner is the hot wallet itself, so the key holder is the team. Amended text: buyers need the key's signature and lose the payment when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch: purchase has none (lines 31-35).
- Ruled out: a setter for the signer: the only owner-only function is setFee (lines 49-52); hotwallet is a constant (line 10).
- Ruled out: locked funds: the contract holds 0 ETH at the block and forwards every payment in the same call (lines 42-46).
- Ruled out: a break with nobody migrating: ecrecover is called through Solidity's builtin, which forwards all gas, so the higher price is no fixed-gas fault.
- Ruled out: the key already being a contract: the hot wallet has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
