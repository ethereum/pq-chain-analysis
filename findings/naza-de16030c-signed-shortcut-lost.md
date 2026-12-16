---
id: naza-de16030c-signed-shortcut-lost
format: 2
title: NAZA's owner loses its signed trading switch if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner loses only the signed way, by moving its account to real code; the direct openTrading call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde16030c20f0b7dd2a149d338cf0ff7fafa2dcf7'
  name: NAZA
  code: verified
  code_url: https://etherscan.io/address/0xde16030c20f0b7dd2a149d338cf0ff7fafa2dcf7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1c09c0d2d5646adc48c72aa5523a9d28dd008827'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Open trading with a direct openTrading call from the owner's account if it takes real code; its signed message
  stops counting.
evidence_level: source
checks:
- id: permit-fn
  source: '0xde16030c20f0b7dd2a149d338cf0ff7fafa2dcf7'
  file: NAZA.sol
  line: 623
  has: function openTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: openTradingWithPermit is external and takes an ECDSA signature, with no check on the caller
  for:
  - evidence-1
  - what
- id: recover
  source: '0xde16030c20f0b7dd2a149d338cf0ff7fafa2dcf7'
  file: NAZA.sol
  lines:
  - 650
  - 651
  has: require(sender == owner(), "Invalid signature");
  says: the signature is recovered with ecrecover and must come from the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xde16030c20f0b7dd2a149d338cf0ff7fafa2dcf7'
  file: NAZA.sol
  lines:
  - 653
  - 654
  has: tradingActive = true;
  says: the signed path opens trading
  for:
  - evidence-2
  - what
- id: open-direct
  source: '0xde16030c20f0b7dd2a149d338cf0ff7fafa2dcf7'
  file: NAZA.sol
  lines:
  - 618
  - 620
  has: function openTrading() external onlyOwner {
  says: openTrading lets the owner open trading directly, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: trading-off
  call: '0xde16030c20f0b7dd2a149d338cf0ff7fafa2dcf7'
  fn: tradingActive()(bool)
  is: false
  says: trading has not been opened at the block
  for:
  - what
- id: owner
  call: '0xde16030c20f0b7dd2a149d338cf0ff7fafa2dcf7'
  fn: owner()(address)
  is: '0x1c09c0d2d5646adc48c72aa5523a9d28dd008827'
  says: the owner whose signature is checked
  for:
  - action
  - what
- id: owner-eoa
  code: '0x1c09c0d2d5646adc48c72aa5523a9d28dd008827'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
- id: owner-live
  nonce: '0x1c09c0d2d5646adc48c72aa5523a9d28dd008827'
  min: 19
  says: the owner's key has sent transactions
  for:
  - action
- id: owner-balance
  call: '0xde16030c20f0b7dd2a149d338cf0ff7fafa2dcf7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1c09c0d2d5646adc48c72aa5523a9d28dd008827'
  is: '100000000000000000000000000'
  says: the owner holds all the tokens
  for:
  - what
- id: supply
  call: '0xde16030c20f0b7dd2a149d338cf0ff7fafa2dcf7'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the supply is 100,000,000 tokens
  for:
  - what
- id: no-1271
  selector: '0xde16030c20f0b7dd2a149d338cf0ff7fafa2dcf7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0xde16030c20f0b7dd2a149d338cf0ff7fafa2dcf7'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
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
- who: r-de16030c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: NAZA token: the owner opens trading either with an ECDSA signature recovered to owner() (openTradingWithPermit)
    or directly with openTrading, which sets the same switches. Moved to signed-shortcut-lost (PQ-19), INFORMATIONAL:
    an owner whose account takes real code loses only the signed way. Dormant at the block: trading never opened;
    the owner is live without code. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: openTradingWithPermit ecrecovers an owner signature (NAZA.sol:650-651) and openTrading (618-620, onlyOwner) sets the same flags directly; tradingActive false, owner EOA"
  claims: "2107130770892c2c805725867dc70c1dd98aa28df4fc08113e733722baecfe92"
related: []
---

## What happens

The owner opens trading by calling openTrading, or anyone can open it with the owner's ECDSA signature of a fixed message. Trading is still closed and the owner holds the whole supply. An owner account with real code loses the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [openTradingWithPermit](https://etherscan.io/address/0xde16030c20f0b7dd2a149d338cf0ff7fafa2dcf7#code) recovers the signer with ECDSA and requires it to equal the owner.
- [openTrading](https://etherscan.io/address/0xde16030c20f0b7dd2a149d338cf0ff7fafa2dcf7#code) sets the same two flags when the owner calls it directly, without a signature.

## Reviewer notes

### Mechanism

openTradingWithPermit (NAZA.sol, lines 623-656) builds an EIP-712 digest of a fixed message ('Enable Trading', nonce 0), recovers it with the ecrecover built-in (line 650) and requires the result to equal owner() (line 651); it then sets tradingActive and swapEnabled (lines 653-654). openTrading (lines 618-621), onlyOwner, sets the same two flags with no signature. Under EIP-8151 the recovery returns no address for an owner account with real code, so only the signed path is lost; the owner keeps the direct call. At the block tradingActive is false, the owner 0x1c09c0d2d5646adc48c72aa5523a9d28dd008827 has no code and has sent 19 transactions, and it holds all 100,000,000 tokens; the Uniswap pair holds none.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither isValidSignature selector is in the runtime code, and the source has no such branch.
- Ruled out: another signed function: the source has one ecrecover (line 650); the pair interface's permit is a declaration, not called.
- Ruled out: the stored-signer notice this row was filed under: the signer compared is owner(), and the owner can do the same act by the direct openTrading call, so the signed path is a shortcut beside a direct call.
- Ruled out: a closed path: trading is not open at the block and the owner is an account without code that has sent transactions, so it can still open trading either way.
- Ruled out: a rated issue that breaks with nobody migrating: the recovery uses Solidity's ecrecover built-in (line 650), not a fixed gas amount, and nothing on the path checks a signature another party already acted on.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
