---
id: mogwifhat-6b723020-signed-shortcut-lost
format: 2
title: Mogwifhat owner loses the signed open-trading permit after taking real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut is lost, and only by moving the owner account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b723020bf5560141de8f5e630520446860792fa'
  name: Mogwifhat
  code: verified
  code_url: https://etherscan.io/address/0x6b723020bf5560141de8f5e630520446860792fa#code
  copies: 5
  family: 70e92663a306a55ed23364fa0cd23281
  upgradeable: 'no'
  admin: '0x0b6bd06c4ecdac6432448619f00084b827fc9952'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call openTrading directly if the owner account takes real code; the signed permit then stops working and
  nothing is locked.
evidence_level: source
checks:
- id: ecrecover-line
  source: '0x6b723020bf5560141de8f5e630520446860792fa'
  file: Mogwifhat.sol
  line: 642
  has: address sender = ecrecover(digest, v, r, s);
  says: openTradingWithPermit recovers the signer with the ECDSA precompile
  for:
  - evidence-1
  - justification
  - what
- id: require-owner
  source: '0x6b723020bf5560141de8f5e630520446860792fa'
  file: Mogwifhat.sol
  line: 643
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must equal owner() or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-writes
  source: '0x6b723020bf5560141de8f5e630520446860792fa'
  file: Mogwifhat.sol
  lines:
  - 645
  - 646
  has: tradingActive = true; swapEnabled = true;
  says: the signed call sets tradingActive and swapEnabled to true
  for:
  - evidence-2
  - what
- id: direct-open
  source: '0x6b723020bf5560141de8f5e630520446860792fa'
  file: Mogwifhat.sol
  lines:
  - 610
  - 613
  has: function openTrading() external onlyOwner { tradingActive = true; swapEnabled = true; }
  says: openTrading is owner-only and sets the same two flags
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x6b723020bf5560141de8f5e630520446860792fa'
  file: Mogwifhat.sol
  line: 36
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be the stored owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-call
  call: '0x6b723020bf5560141de8f5e630520446860792fa'
  fn: owner()(address)
  is: '0x0b6bd06c4ecdac6432448619f00084b827fc9952'
  says: owner() is 0x0b6bd06c4ecdac6432448619f00084b827fc9952 at the block
  for:
  - what
- id: owner-code
  code: '0x0b6bd06c4ecdac6432448619f00084b827fc9952'
  is: empty
  says: the owner account has no code at the block, so the key is an EOA
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x0b6bd06c4ecdac6432448619f00084b827fc9952'
  is: 13
  says: 'the owner account has sent 13 transactions: a live key'
  for:
  - evidence-3
- id: trading-active
  call: '0x6b723020bf5560141de8f5e630520446860792fa'
  fn: tradingActive()(bool)
  is: true
  says: trading is already active at the block
  for:
  - evidence-3
  - what
- id: swap-enabled
  call: '0x6b723020bf5560141de8f5e630520446860792fa'
  fn: swapEnabled()(bool)
  is: true
  says: token swapping is already enabled at the block
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0x6b723020bf5560141de8f5e630520446860792fa'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-proxy
  storage: '0x6b723020bf5560141de8f5e630520446860792fa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: this address is not a proxy'
  for:
  - notes
- id: code-size
  code: '0x6b723020bf5560141de8f5e630520446860792fa'
  is: contract
  bytes: 10547
  says: the address runs 10,547 bytes of contract code
  for:
  - notes
- id: total-supply
  call: '0x6b723020bf5560141de8f5e630520446860792fa'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000
  says: 'the token has a 1,000,000 token supply at the block: it is in use here'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6b723020, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19): openTradingWithPermit recovers an ECDSA signer and requires
    owner(), while the onlyOwner openTrading() sets the same two flags directly (lines 610-613), so the signed shortcut
    is redundant; INFORMATIONAL migration notice since the owner can still open trading directly and trading is
    already active. Fix: call openTrading directly if the owner account takes real code. Correction: ruled-out wording
    on the owner key only; refuter agreed with the rest.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: openTradingWithPermit recovers with ecrecover and requires owner() (Mogwifhat.sol:642-643) while onlyOwner openTrading sets the same two flags (610-613); owner is a live EOA, no 1271, no proxy."
  claims: "56f23f727c3ab073d3097452fd919f624d3a4266855922470e4b2ecf6703bd18"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: openTradingWithPermit recovers with ecrecover and requires owner() (Mogwifhat.sol:642-643) while onlyOwner openTrading sets the same two flags (610-613); owner is a live EOA, no 1271, no proxy."
  claims: "56f23f727c3ab073d3097452fd919f624d3a4266855922470e4b2ecf6703bd18"
related: []
---

## What happens

Mogwifhat's openTradingWithPermit checks an ECDSA signature against the owner, then enables trading. An owner whose account takes real code loses this signed path; an EIP-7702 delegation keeps working. The owner can still call openTrading directly, and trading is already active at the block.

## Evidence

- [openTradingWithPermit](https://etherscan.io/address/0x6b723020bf5560141de8f5e630520446860792fa#code) recovers the signer with ECDSA and requires it to equal the owner.
- [openTrading](https://etherscan.io/address/0x6b723020bf5560141de8f5e630520446860792fa#code) is owner-only and sets the same two flags, so the owner can open trading without a signature.
- [The owner](https://etherscan.io/address/0x0b6bd06c4ecdac6432448619f00084b827fc9952) account has no code, and trading is already active at the block.

## Reviewer notes

### Mechanism

openTradingWithPermit (Mogwifhat.sol, lines 615-647) builds a fixed EIP-712 digest for 'Enable Trading' with nonce 0, recovers the signer on line 642 with ecrecover, and requires it to equal owner() on line 643. It then sets tradingActive and swapEnabled to true (lines 645-646). The owner can set the same two flags by calling openTrading() (lines 610-613), which onlyOwner (line 36) gates on msg.sender == owner(). The code contains no ERC-1271 call. Under EIP-8151 ecrecover returns no address once the recovered account has real code, so an owner whose account takes real code can no longer use the signed path; an EIP-7702 delegation still recovers. The direct call from the owner account still works. At the block, owner() is 0x0b6bd06c4ecdac6432448619f00084b827fc9952 (no code, nonce 13), and tradingActive and swapEnabled are both true.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: the isValidSignature selector 1626ba7e is absent from the runtime code, and the verified source has no such call.
- Ruled out: a fixed or capped gas amount on the recovery: line 642 calls ecrecover directly with no gas argument, and the verified source has only this one ecrecover call.
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty and the verified source has no delegatecall or upgrade function.
- Ruled out: the owner is a plain live account: owner() is 0x0b6bd06c4ecdac6432448619f00084b827fc9952, which has no code and has sent 13 transactions at the block.
- Ruled out: the signed path closed for good: openTradingWithPermit has no modifier or state gate, and the owner key is a live EOA; the two flags it sets are already true at the block, so its effect today is to rewrite the same values, and the owner can turn swapEnabled off again with updateSwapEnabled, after which the signed call would turn it back on.
- Ruled out: the old root issue, a stored signer to rotate: openTrading() does the same act directly for the owner, so the deciding rule picks the signed-shortcut notice; the owner key does not need rotating.
- Ruled out: a sender-gas-limits finding: the dossier lists no replays or recoveries for this address.
- Ruled out: an unused implementation or retired copy: this address is the token contract itself, with totalSupply 1,000,000 tokens at the block and 175,048.51 tokens held by the contract.
- Ruled out: other copies: the row lists 4 more addresses running this code; this card is about this address alone and they were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
