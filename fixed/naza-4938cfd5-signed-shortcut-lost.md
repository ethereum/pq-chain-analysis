---
id: naza-4938cfd5-signed-shortcut-lost
format: 2
title: NAZA owner loses the signed trading switch once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner loses only the signed way, and only by moving its account to real code; openTrading still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4938cfd5c2416cc6e11e2cc14055aab27b97c494'
  name: NAZA
  code: verified
  code_url: https://etherscan.io/address/0x4938cfd5c2416cc6e11e2cc14055aab27b97c494#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1c09c0d2d5646adc48c72aa5523a9d28dd008827'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Open trading with the direct openTrading call from the owner account; the signed way stops once that account
  has real code.
evidence_level: source
checks:
- id: permit-fn
  source: '0x4938cfd5c2416cc6e11e2cc14055aab27b97c494'
  file: NAZA.sol
  line: 623
  has: function openTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: anyone may submit the owner's signed message to open trading
  for:
  - what
- id: permit-recover
  source: '0x4938cfd5c2416cc6e11e2cc14055aab27b97c494'
  file: NAZA.sol
  lines:
  - 650
  - 651
  has: require(sender == owner(), "Invalid signature");
  says: the signature is recovered with ecrecover and must come from the owner
  for:
  - evidence-1
  - justification
  - what
- id: open-direct
  source: '0x4938cfd5c2416cc6e11e2cc14055aab27b97c494'
  file: NAZA.sol
  lines:
  - 618
  - 621
  has: function openTrading() external onlyOwner {
  says: openTrading sets the same two flags on a direct call from the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: only-owner
  source: '0x4938cfd5c2416cc6e11e2cc14055aab27b97c494'
  file: NAZA.sol
  lines:
  - 43
  - 45
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner admits only the owner as caller
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x4938cfd5c2416cc6e11e2cc14055aab27b97c494'
  fn: owner()(address)
  is: '0x1c09c0d2d5646adc48c72aa5523a9d28dd008827'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-code
  code: '0x1c09c0d2d5646adc48c72aa5523a9d28dd008827'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x1c09c0d2d5646adc48c72aa5523a9d28dd008827'
  is: 19
  says: the owner has sent 19 transactions
  for:
  - evidence-2
- id: trading-off
  call: '0x4938cfd5c2416cc6e11e2cc14055aab27b97c494'
  fn: tradingActive()(bool)
  is: 'false'
  says: trading is not open at the block
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x4938cfd5c2416cc6e11e2cc14055aab27b97c494'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x4938cfd5c2416cc6e11e2cc14055aab27b97c494'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: eth-sweep
  source: '0x4938cfd5c2416cc6e11e2cc14055aab27b97c494'
  file: NAZA.sol
  line: 733
  has: 'address(marketingWallet).call{ value: address(this).balance }'
  says: the ETH the contract holds is swept to the team's marketing wallet
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4938cfd5c2416cc6e11e2cc14055aab27b97c494'
  is: '10000000000000000'
  says: the contract holds 0.01 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-4938cfd5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: NAZA: openTradingWithPermit needs a signature recovering to owner(); the owner''s direct openTrading
    does the same act. Moved to signed-shortcut-lost, PQ-19, INFORMATIONAL. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: openTradingWithPermit requires recovery to owner (650-654); openTrading owner-only direct (618-621); tradingActive false"
  claims: "5759aeb4ac35b49a67e588c8990b19e84f9e02c0e6fb5b04b55e440aaaa157e6"
related: []
---

## What happens

NAZA is a token whose trading is not open yet; its owner can open it by a direct call or by an ECDSA-signed message anyone may submit. If the owner's account takes real code, the signed way stops; the direct call still works, and an EIP-7702 delegation keeps both.

## Evidence

- [openTradingWithPermit](https://etherscan.io/address/0x4938cfd5c2416cc6e11e2cc14055aab27b97c494#code) accepts only a signature that recovers to the owner; openTrading beside it needs only the owner's call.
- The [owner](https://etherscan.io/address/0x1c09c0d2d5646adc48c72aa5523a9d28dd008827) is an account without code that has sent 19 transactions, and trading is still closed.

## Reviewer notes

### Mechanism

openTradingWithPermit (lines 623-655) builds a fixed EIP-712 digest ('Enable Trading', nonce 0), recovers it with ecrecover (line 650) and requires the result to equal owner() (line 651); it then sets tradingActive and swapEnabled. openTrading (lines 618-621) does the same two writes behind onlyOwner (lines 43-45), so the owner keeps a direct call for the same act. The owner can hand over the role with transferOwnership (lines 52-55). At the block trading is closed and the owner is an account without code with nonce 19, so both paths can still open it. Nothing in the code sets tradingActive back to false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the runtime code holds neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) isValidSignature selector.
- Ruled out: a closed signed path: tradingActive is false at the block and the owner is a live account without code, so the signed call can still succeed.
- Ruled out: a lock: the only act behind the signature is opening trading, which openTrading also does for the owner; nothing of value waits on the signature.
- Ruled out: a stored signer key to rotate: the recovered address is compared with owner(), and the owner keeps the direct call, so this is a lost shortcut rather than a key to rotate.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
