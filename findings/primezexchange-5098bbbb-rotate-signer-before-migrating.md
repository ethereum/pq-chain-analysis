---
id: primezexchange-5098bbbb-rotate-signer-before-migrating
format: 2
title: Owner signing key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signature must recover to owner(); the owner can hand ownership over before its account takes
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5098bbbb2162502c930e3b02510faaf5d3a2e6b5'
  name: PrimezExchange
  code: verified
  code_url: https://etherscan.io/address/0x5098bbbb2162502c930e3b02510faaf5d3a2e6b5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new address before the owner's account takes real code.
evidence_level: source
checks:
- id: cmp
  source: '0x5098bbbb2162502c930e3b02510faaf5d3a2e6b5'
  file: PrimezExchange.sol
  has: require(messageHash.recover(signature) == owner(), "Invalid signature");
  says: the modifier compares the recovered address with owner()
  line: 1762
  for:
  - evidence-1
  - justification
  - what
- id: mod
  source: '0x5098bbbb2162502c930e3b02510faaf5d3a2e6b5'
  file: PrimezExchange.sol
  has: modifier verifySignature(
  says: 'the whole modifier: one recovery and one comparison with owner(), then the nonce lines'
  lines:
  - 1745
  - 1766
  for:
  - what
- id: use1
  source: '0x5098bbbb2162502c930e3b02510faaf5d3a2e6b5'
  file: PrimezExchange.sol
  has: ) external verifySignature(nonce, _tradeAddress, _attributes, signature) {
  says: a function whose header runs the modifier
  line: 1794
  for:
  - what
- id: use2
  source: '0x5098bbbb2162502c930e3b02510faaf5d3a2e6b5'
  file: PrimezExchange.sol
  has: verifySignature(nonce, _tradeAddress, _attributes, signature)
  says: a payable function runs the modifier
  line: 1857
  for:
  - what
- id: use3
  source: '0x5098bbbb2162502c930e3b02510faaf5d3a2e6b5'
  file: PrimezExchange.sol
  has: ) external verifySignature(nonce, _tradeAddress, _attributes, signature) {
  says: a function whose header runs the modifier
  line: 1981
  for:
  - what
- id: owner-fn
  source: '0x5098bbbb2162502c930e3b02510faaf5d3a2e6b5'
  file: PrimezExchange.sol
  has: function owner() public view virtual returns (address) {
  says: owner() is a public getter
  line: 522
  for:
  - evidence-1
- id: transfer
  source: '0x5098bbbb2162502c930e3b02510faaf5d3a2e6b5'
  file: PrimezExchange.sol
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: transferOwnership replaces the owner and is onlyOwner
  line: 549
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x5098bbbb2162502c930e3b02510faaf5d3a2e6b5'
  fn: owner()(address)
  is: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  says: the owner the modifier compares with at the block
  for:
  - action
  - what
- id: owner-code
  code: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  min: 1
  says: the owner account has sent transactions
  for:
  - what
- id: guard
  call: '0x5098bbbb2162502c930e3b02510faaf5d3a2e6b5'
  fn: transferOwnership(address)
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: another caller is refused with the contract's own message
  for:
  - action
  - justification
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
- who: r-0x5098bbbb, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signature must recover to owner(); the owner can hand ownership over
    before its account takes real code. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Modifier compares recover() with owner() (PrimezExchange.sol:1762); owner EOA nonce 3667; transferOwnership is onlyOwner; three uses at 1794/1857/1981; no ERC-1271 fallback."
  claims: "a54ba52a9acc14eb901f7a612fe7cccb5203a87600b6aea2105930a67b27d683"
related: []
---

## What happens

Three functions run a modifier that requires the signature to recover to owner(). The owner is an account with no code that has sent transactions. Its owner can pass ownership on with transferOwnership. Whether the signed functions can run now was not read here.

## Evidence

- [The modifier](https://etherscan.io/address/0x5098bbbb2162502c930e3b02510faaf5d3a2e6b5#code) compares the recovered address with owner() at line 1762.

## Reviewer notes

### Mechanism

The modifier (cmp, mod) recovers the signature and compares the address with owner(); use1, use2 and use3 show three headers that run it. owner reads the account in owner; transfer and guard show the replacement path and its guard.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Copies: the dossier lists no other address running this code.

### Questions

- Whether a given signature can pass depends on the caller's nonce mapping and on approvals read from other contracts, which are caller inputs not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
