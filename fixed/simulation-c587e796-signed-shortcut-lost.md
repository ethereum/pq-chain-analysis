---
id: simulation-c587e796-signed-shortcut-lost
format: 2
title: Token's signed trading switch fails if its owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Only the owner's signed shortcut is lost; it can still open trading by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc587e7967af9485fe74b1117feba37652ded9028'
  name: Simulation
  code: verified
  code_url: https://etherscan.io/address/0xc587e7967af9485fe74b1117feba37652ded9028#code
  copies: 14
  family: f5d0dab70e1ce6b7f600b5fdb8304c1c
  upgradeable: 'no'
  admin: '0x90a581b219061d03c33db96cc5d40af1d8274315'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Open trading with openTrading from the owner's account if it moves to real code; the signed switch then
  fails.
evidence_level: source
checks:
- id: entry
  source: '0xc587e7967af9485fe74b1117feba37652ded9028'
  file: contracts/ERC20/Simulation.sol
  line: 595
  has: function enableTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: the signed switch is external and has no modifier
  for:
  - evidence-1
  - what
- id: recover
  source: '0xc587e7967af9485fe74b1117feba37652ded9028'
  file: contracts/ERC20/Simulation.sol
  line: 622
  has: address sender = ecrecover(digest, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc587e7967af9485fe74b1117feba37652ded9028'
  file: contracts/ERC20/Simulation.sol
  line: 623
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: sets
  source: '0xc587e7967af9485fe74b1117feba37652ded9028'
  file: contracts/ERC20/Simulation.sol
  lines:
  - 625
  - 626
  has: tradingActive = true;
  says: a valid signature opens trading and the fee swap
  for:
  - what
- id: twin
  source: '0xc587e7967af9485fe74b1117feba37652ded9028'
  file: contracts/ERC20/Simulation.sol
  line: 590
  has: function openTrading() external onlyOwner {
  says: the owner can open trading by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: twinsets
  source: '0xc587e7967af9485fe74b1117feba37652ded9028'
  file: contracts/ERC20/Simulation.sol
  lines:
  - 591
  - 592
  has: swapEnabled = true;
  says: openTrading sets the same two flags
  for:
  - evidence-1
  - what
- id: trading
  call: '0xc587e7967af9485fe74b1117feba37652ded9028'
  fn: tradingActive()(bool)
  is: false
  says: trading is not open at the block
  for:
  - evidence-2
  - what
- id: swap
  call: '0xc587e7967af9485fe74b1117feba37652ded9028'
  fn: swapEnabled()(bool)
  is: false
  says: the fee swap is not enabled at the block
  for:
  - what
- id: limits
  call: '0xc587e7967af9485fe74b1117feba37652ded9028'
  fn: limitsInEffect()(bool)
  is: true
  says: launch limits are in effect, so the trading flag gates transfers
  for:
  - evidence-2
- id: owner
  call: '0xc587e7967af9485fe74b1117feba37652ded9028'
  fn: owner()(address)
  is: '0x90a581b219061d03c33db96cc5d40af1d8274315'
  says: the owner whose signature opens trading and who can call openTrading
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: ownercode
  code: '0x90a581b219061d03c33db96cc5d40af1d8274315'
  is: empty
  says: the owner is an account without code, so it can sign today
  for:
  - what
- id: ownernonce
  nonce: '0x90a581b219061d03c33db96cc5d40af1d8274315'
  min: 64
  says: the owner key has sent transactions
  for:
  - justification
- id: supply
  call: '0xc587e7967af9485fe74b1117feba37652ded9028'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000'
  says: the supply is 1,000 tokens
  for:
  - evidence-2
  - what
  - whose
- id: ownerbal
  call: '0xc587e7967af9485fe74b1117feba37652ded9028'
  fn: balanceOf(address)(uint256)
  args:
  - '0x90a581b219061d03c33db96cc5d40af1d8274315'
  is: '1000000000000000000000'
  says: the owner holds the whole supply
  for:
  - evidence-2
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c587e796, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Token whose owner can enable trading by a signed message or directly with openTrading(), which sets
    the same flags. If the owner''s account takes real code only the signed shortcut stops, so this is a PQ-19 notice
    (signed-shortcut-lost), INFORMATIONAL, not rotate-signer-before-migrating. Live: trading off, owner a codeless
    key (nonce 64) holding the supply. whose is operator. Refuter agreed; card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enableTradingWithPermit (Simulation.sol:595-626) ecrecovers against owner() and sets both flags as onlyOwner openTrading (590-592) does; node reads show the path live"
  claims: "ace0ad631186001c2a56d84d80be01c126d73985bd32393942d14306f687902f"
related: []
---

## What happens

This token opens trading when its owner calls openTrading, or when anyone submits the owner's ECDSA signature. If the owner's account takes real code, the signature fails; the direct call still works, as does an EIP-7702 delegation. Trading has never been opened; the owner holds every token.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0xc587e7967af9485fe74b1117feba37652ded9028#code) checks a message with ecrecover against the owner; openTrading does the same act directly.
- Trading is off at the block and the [owner](https://etherscan.io/address/0x90a581b219061d03c33db96cc5d40af1d8274315) holds all 1,000 tokens of the supply.

## Reviewer notes

### Mechanism

enableTradingWithPermit (Simulation.sol, lines 595-627) is external with no modifier. It builds a fixed EIP-712 digest (domain 'Trading Token', struct Permit with content 'Enable Trading' and nonce 0), recovers it with the ecrecover precompile (line 622), requires the result to equal owner() (line 623) and sets tradingActive and swapEnabled (lines 625-626). openTrading (lines 590-593, onlyOwner) sets the same two flags by a direct call. Nothing sets either flag back to false. tradingActive gates transfers between non-exempt parties while limitsInEffect is true (lines 706, 715); swapEnabled gates the fee swap (line 745). The owner is Ownable's _owner, replaced by transferOwnership (lines 45-48) or renounceOwnership (lines 41-43). At the block both flags are false, limits are in effect and the owner is an account without code, so the signed path is live: it can still run and would open trading.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: the source has no isValidSignature call and no signature library; the comparison is a plain equality with owner() (line 623).
- Ruled out: a pinned-key notice (stored signer the holder must rotate): the owner keeps the same act through openTrading (lines 590-593), so the signed function is a shortcut beside a direct call.
- Ruled out: a closed path: tradingActive and swapEnabled are false at the block and the owner is set and has sent transactions, so the signed function can still run.
- Ruled out: use through other addresses: the address is not a proxy and its own constructor set it up (owner, supply, pair); other copies of this code are separate deployments with their own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
