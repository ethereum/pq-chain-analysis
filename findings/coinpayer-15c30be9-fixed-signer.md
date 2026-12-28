---
id: coinpayer-15c30be9-fixed-signer
format: 2
title: Coinpayer refuses all payments if its fixed signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the payment and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15c30be906702e291d8abb565bc63c07f6b4f6e9'
  name: Coinpayer
  code: verified
  code_url: https://etherscan.io/address/0x15c30be906702e291d8abb565bc63c07f6b4f6e9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbf89e87b4bf528b484887e0feb259f1efe565b65'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new contract with another signer before moving the hot wallet's account to real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x15c30be906702e291d8abb565bc63c07f6b4f6e9'
  file: contracts/Coinpayer.sol
  lines:
  - 32
  - 35
  has: require(signer == hotwallet, "bad-signer");
  says: purchase recovers the signer with ecrecover and requires it to be the hotwallet
  for:
  - evidence-1
  - justification
  - what
- id: hash
  source: '0x15c30be906702e291d8abb565bc63c07f6b4f6e9'
  file: contracts/Coinpayer.sol
  line: 31
  has: keccak256(abi.encodePacked(_receiver, _buyID, msg.value))
  says: the signed message covers the receiver, the payment id and the ETH paid
  for:
  - what
  - whose
- id: const
  source: '0x15c30be906702e291d8abb565bc63c07f6b4f6e9'
  file: contracts/Coinpayer.sol
  line: 10
  has: address constant hotwallet = address(0xbF89E87B4BF528b484887E0fEb259F1Efe565b65);
  says: the trusted signer is a constant fixed at compile time
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fwd
  source: '0x15c30be906702e291d8abb565bc63c07f6b4f6e9'
  file: contracts/Coinpayer.sol
  lines:
  - 40
  - 45
  has: '_receiver.call{ value : msg.value.sub(f)}'
  says: the buyer's ETH minus the fee goes to the receiver in the same call
  for:
  - justification
  - what
  - whose
- id: nosetter
  source: '0x15c30be906702e291d8abb565bc63c07f6b4f6e9'
  file: contracts/Coinpayer.sol
  lines:
  - 49
  - 53
  has: function setFee(uint256 _feep) external onlyOwner {
  says: the only owner function sets the fee; none replaces the signer
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x15c30be906702e291d8abb565bc63c07f6b4f6e9'
  fn: owner()(address)
  is: '0xbF89E87B4BF528b484887E0fEb259F1Efe565b65'
  says: the owner is the hotwallet address itself
  for:
  - evidence-2
- id: hwcode
  code: '0xbf89e87b4bf528b484887e0feb259f1efe565b65'
  is: empty
  says: the hotwallet key is an account without code at the block
  for:
  - action
  - justification
- id: hwnonce
  nonce: '0xbf89e87b4bf528b484887e0feb259f1efe565b65'
  is: 23
  says: the hotwallet key has sent 23 transactions
  for:
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x15c30be906702e291d8abb565bc63c07f6b4f6e9'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - justification
  - whose
- id: "who-sends"
  tx: "0x0694b2e29f8ffdbd3c8edbb7505c66cb4bedefa1f97f507a7513388d6c7b58c9"
  to: "0x15c30be906702e291d8abb565bc63c07f6b4f6e9"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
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
- who: r-15c30be9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Coinpayer (verified): payments need a signature from one hot-wallet key that is a constant in
    the code; the owner (the same live key) can only change the fee, so only a new deployment changes the signer.
    Migration notice (PQ-17), re-rated from MEDIUM to INFORMATIONAL; all ETH is passed on in the same call and it
    holds 0 ETH, so nothing is locked. Refuter agreed; no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: all claims settled: source shows ecrecover vs constant hotwallet (Coinpayer.sol:10,32-35), no signer setter (setFee only); node: hotwallet codeless, is owner, 0 ETH held \u2014 fits PQ-17"
  claims: "bf95ee8339e0e858d9040a9e8f45132a62d977e089685701e8e56b01e5b2661b"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: payments are refused, but the contract forwards all ETH in the same call and holds 0; signer is a compile-time constant with no setter, so third-party holds."
  claims: "0feaf28da839aabfe08bfbdd0a26ebf3d0c3578bce6d33cee7b3ab1a794c4310"
related: []
---

## What happens

Coinpayer forwards a buyer's ETH to a receiver, minus a fee, when the payment carries an ECDSA signature of one hot wallet key. That key is a constant in the code and nothing can replace it. If its account takes real code, every payment is refused. Buyers cannot make it vouch.

## Evidence

- [purchase](https://etherscan.io/address/0x15c30be906702e291d8abb565bc63c07f6b4f6e9#code) recovers the signer with ecrecover and requires it to equal the constant hotwallet address.
- [The contract](https://etherscan.io/address/0x15c30be906702e291d8abb565bc63c07f6b4f6e9#code) has no upgrade or signer setter: its owner can only change the fee.

## Reviewer notes

### Mechanism

purchase (Coinpayer.sol lines 20-47) checks a deadline and a one-time id, hashes receiver, id and msg.value, recovers the signer with ecrecover (line 32), rejects address(0) (line 34) and requires it to equal the constant hotwallet 0xbf89e87b4bf528b484887e0feb259f1efe565b65 (lines 10, 35). It then sends msg.value minus feep percent to the receiver and the fee to the hotwallet. The only owner function is setFee (lines 49-52); Ownable adds transferOwnership and renounceOwnership. There is no proxy and no signer setter, so only a new deployment changes the key. Under EIP-8151 a hotwallet with real code recovers nothing, ecrecover yields address(0) and purchase reverts. At the block the hotwallet is an account without code (nonce 23), is also the owner, and the contract holds 0 ETH. Amended text: buyers need the key's signature and lose the payment when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: purchase has none (lines 20-47).
- Ruled out: funds locked: the contract forwards all of msg.value in the same call and holds 0 ETH at the block, so nothing is stuck if payments stop.
- Ruled out: a proxy or upgrade: the tool found no delegatecall or upgrade selector; the only setter is setFee.
- Ruled out: a break with nobody migrating: ecrecover is called with all gas by Solidity's built-in, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
