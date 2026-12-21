---
id: ico2-5da38614-signed-shortcut-lost
format: 2
title: ICO2 buyers whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A buyer loses only the relayed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5da38614c318b9e24a16e7284932574bdd621ac9'
  name: ICO2
  code: verified
  code_url: https://etherscan.io/address/0x5da38614c318b9e24a16e7284932574bdd621ac9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc4e246da3b113c3c4283fcfa0514a1494ed18df2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell buyers that relayed calls stop once their account takes real code; calling buyTokens directly keeps
  working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x5da38614c318b9e24a16e7284932574bdd621ac9'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x5da38614c318b9e24a16e7284932574bdd621ac9'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - notes
- id: relay-body
  source: '0x5da38614c318b9e24a16e7284932574bdd621ac9'
  file: contracts/utils/BasicMetaTransaction.sol
  line: 35
  has: function executeMetaTransaction(
  says: the relay is defined here
  for:
  - what
- id: relay-verify
  source: '0x5da38614c318b9e24a16e7284932574bdd621ac9'
  file: contracts/utils/BasicMetaTransaction.sol
  line: 43
  has: verify(
  says: the relay checks the user's signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x5da38614c318b9e24a16e7284932574bdd621ac9'
  file: contracts/utils/BasicMetaTransaction.sol
  line: 94
  has: address signer = ecrecover(hash, sigV, sigR, sigS);
  says: the relay recovers the signer
  for:
  - evidence-1
  - what
- id: verify-user
  source: '0x5da38614c318b9e24a16e7284932574bdd621ac9'
  file: contracts/utils/BasicMetaTransaction.sol
  line: 96
  has: return (owner == signer);
  says: the recovered signer must be the user
  for:
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0x5da38614c318b9e24a16e7284932574bdd621ac9'
  file: contracts/utils/BasicMetaTransaction.sol
  line: 57
  has: (bool success, bytes memory returnData) = address(this).call(
  says: the relay calls the contract itself
  for:
  - evidence-1
  - what
- id: relay-append
  source: '0x5da38614c318b9e24a16e7284932574bdd621ac9'
  file: contracts/utils/BasicMetaTransaction.sol
  line: 58
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relay appends the user
  for:
  - evidence-1
- id: sender-self
  source: '0x5da38614c318b9e24a16e7284932574bdd621ac9'
  file: contracts/ICO2.sol
  line: 15
  has: if (msg.sender == address(this)) {
  says: the appended user is read inside the self-call
  for:
  - evidence-1
  - justification
  - what
- id: buy-body
  source: '0x5da38614c318b9e24a16e7284932574bdd621ac9'
  file: contracts/ICO.sol
  line: 86
  has: function buyTokens(
  says: buyTokens is open to a direct call
  for:
  - action
  - evidence-2
- id: buy-sender
  source: '0x5da38614c318b9e24a16e7284932574bdd621ac9'
  file: contracts/ICO.sol
  line: 102
  has: _instance.balanceOf(_msgSender()) >= _buyAmount,
  says: buyTokens acts for _msgSender()
  for:
  - action
  - evidence-2
  - justification
  - what
- id: claim-body
  source: '0x5da38614c318b9e24a16e7284932574bdd621ac9'
  file: contracts/ICO.sol
  line: 215
  has: function claimTokens() external {
  says: claimTokens is a direct call
  for:
  - evidence-2
- id: owner
  call: '0x5da38614c318b9e24a16e7284932574bdd621ac9'
  fn: owner()(address)
  is: '0xC4E246dA3B113C3C4283FcfA0514A1494eD18Df2'
  says: owner() answers
  for:
  - notes
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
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
- who: r-5da38614, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ICO2, used at its own address: executeMetaTransaction (BasicMetaTransaction.sol 35) checks verify
    (43), which recovers the signer with ecrecover (94) and returns whether it is the named owner (96); it self-calls
    (57) with the user appended (58), and ICO2._msgSender (ICO2.sol 9) reads the appended user inside the self-call
    (15). buyTokens (ICO.sol 86) and claimTokens (215) are direct calls that act for _msgSender(), so a buyer whose
    account takes real code loses only the relayed way. buyTokensAllocation (307) checks the project signerAddress
    (320), not the buyer. No ERC-1271 selector in the runtime code; not a proxy. INFORMATIONAL PQ-19 notice. Draft
    written by the reader from the verified source; the refuter agreed with no objection, and the card check accepted
    it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction checks the user's signature via ecrecover (BasicMetaTransaction.sol 43, 94, 96) and self-calls with the user appended (57, 58), read by ICO2._msgSender (ICO2.sol 15); buyTokens (ICO.sol 86) and claimTokens (215) are direct calls acting for _msgSender()"
  claims: "1505b67fcb1baf53265c5d8dbfbf4d54907a1f5c953fae7f33ec9406724e9800"
related: []
---

## What happens

This ICO2 sale lets a relayer run a buyer's call through executeMetaTransaction, which checks the buyer's ECDSA signature and acts as that buyer. A buyer whose account takes real code loses relayed calls, but can still call buyTokens directly; an EIP-7702 delegation keeps the relay.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x5da38614c318b9e24a16e7284932574bdd621ac9#code) requires the signature of userAddress, calls the contract itself and appends the user, which ICO2._msgSender reads inside the self-call.
- [buyTokens](https://etherscan.io/address/0x5da38614c318b9e24a16e7284932574bdd621ac9#code) and claimTokens act for _msgSender(), which is the caller on a direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (BasicMetaTransaction.sol, line 35) checks verify (BasicMetaTransaction.sol, line 40), which recovers the signer with ecrecover (94) and returns whether it is the owner named (96). It then calls address(this) (57) with the user appended (58). ICO2 overrides _msgSender (ICO2.sol 9) and reads the appended user when msg.sender is the contract (15). buyTokens (ICO.sol 86) and claimTokens (215) act for _msgSender(), so a direct call acts for the caller. buyTokensAllocation (307) checks a signature of the project signerAddress (320), not of the buyer. Neither isValidSignature selector is in the runtime code. Under EIP-8151 the recovery returns no address for an account with real code, so its relayed calls are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for buyers with code: neither selector is in the code.
- Ruled out: buyTokensAllocation as the buyer's signed path: it requires _msgSender() to be relayerAddress (312) and the project signer (320).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
