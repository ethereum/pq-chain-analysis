---
id: contract8x8-c8b1bb87-signed-shortcut-lost
format: 2
title: 8x8 holders who move their accounts to real code lose the signed relay
status: candidate
severity: INFORMATIONAL
justification: ecrecover returns nothing once an account holds real code, so the signed relay stops; a direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8b1bb870672dddaf52f1ff612c6f55751a98eca'
  name: Contract8x8
  project: 8x8
  code: verified
  code_url: https://etherscan.io/address/0xc8b1bb870672dddaf52f1ff612c6f55751a98eca#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe4bf1c7adb6bb1e8569fad3dcacd61e215fc5452'
value:
  usd: 7
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that the signed relay stops for accounts that take real code, and that a direct call keeps
  working.
evidence_level: source
checks:
- id: relay-user
  source: '0xc8b1bb870672dddaf52f1ff612c6f55751a98eca'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 49
  has: require( verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the relay takes the user's address as an argument and requires the signature to verify against it
  for:
  - evidence-1
  - what
- id: relay-ecrecover
  source: '0xc8b1bb870672dddaf52f1ff612c6f55751a98eca'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 89
  - 104
  has: signer == ecrecover(
  says: verify() recovers the signature with ecrecover and requires the recovered address to equal the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-self
  source: '0xc8b1bb870672dddaf52f1ff612c6f55751a98eca'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 60
  - 64
  has: address(this).call( abi.encodePacked(functionSignature, userAddress)
  says: the relay runs the named function through an internal call with the user's address appended to the calldata
  for:
  - evidence-1
  - what
- id: direct-sender
  source: '0xc8b1bb870672dddaf52f1ff612c6f55751a98eca'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 23
  has: sender = payable(msg.sender);
  says: a caller that is not the contract itself is its own sender, so a direct call needs no signature
  for:
  - evidence-2
  - justification
  - what
- id: transfer-public
  source: '0xc8b1bb870672dddaf52f1ff612c6f55751a98eca'
  file: contracts/Contract8x8.sol
  line: 84
  has: function safeTransferFromBatch(address from, address to, uint256[] memory sortedAndDedupedTokenIds) public
    {
  says: batch transfer is a public function, open to a direct call
  for:
  - action
  - evidence-2
  - what
- id: not-paused
  call: '0xc8b1bb870672dddaf52f1ff612c6f55751a98eca'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: supply
  call: '0xc8b1bb870672dddaf52f1ff612c6f55751a98eca'
  fn: totalSupply()(uint256)
  is: 25
  says: 25 tokens are minted at the block, so holders have live assets
  for:
  - what
- id: project-8x8
  source: '0xc8b1bb870672dddaf52f1ff612c6f55751a98eca'
  file: contracts/Contract8x8.sol
  lines:
  - 10
  - 14
  has: 8x8.page
  says: the contract's header names the 8x8 project and its site
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c8b1bb87, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-48, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Contract8x8 (verified source): the signed relay (executeMetaTransaction) requires ecrecover to
    match the user named in the call, with no ERC-1271 selector and no code-size branch, so a holder whose account
    takes real code loses that gasless path; the public batch transfers (gated only by owner-or-approved) keep working
    and nothing locks. INFORMATIONAL PQ-19 notice, not LOW. Live but unused lately (0 transactions in 90 days, not
    paused, 25 tokens minted with non-project holders among them); the relay path is filed as available, not as
    used. project 8x8 from the contract''s own header comment (the strongest evidence reachable); whose is an open
    question (0.004 ETH with no withdraw path), which keeps the card a candidate. Refuter agreed; no corrections.'
- who: "reader-48"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: verify() is a bare signer-equals-recovery comparison with no ERC-1271 selector, the relay runs the transfer as the holder, and safeTransferFromBatch is public so the same act stays open by direct call"
  claims: "d70e1236fc7f1713c0208c24db8196b7f3242276d62e9545a20b2e0218a0a67c"
related: []
---

## What happens

A relayer submits a holder's signature and the contract runs the transfer as that holder. Once a holder's account takes real code, ecrecover returns nothing and the relay stops for that holder. The same transfer is open to a direct call; the contract is live, with 25 tokens minted.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xc8b1bb870672dddaf52f1ff612c6f55751a98eca#code) requires the recovered signer to equal the user named in the call, then runs the named function as that user.
- [safeTransferFromBatch](https://etherscan.io/address/0xc8b1bb870672dddaf52f1ff612c6f55751a98eca#code) is public, so the same act stays open to a direct call without a signature.

## Reviewer notes

### Mechanism

executeMetaTransaction takes the user's address, a function calldata and v,r,s. It builds MetaTransaction(nonce, from, functionSignature) with the user's current nonce and requires verify(userAddress, ...) to pass: verify() recovers the signature over the contract's EIP-712 domain with ecrecover and requires the recovered address to equal the userAddress argument, else the call reverts 'Signer and signature do not match'. On success it bumps the user's nonce and calls address(this) with the function calldata and the user's address appended; ContextMixin.msgSender() returns that appended address when the caller is the contract itself, so the named function runs as the user. Under EIP-8151, ecrecover returns nothing for an account that holds real code (an EIP-7702 delegation still recovers), so verify() is false and the relay rejects that user's own signature. The transfer functions are public and authorize the direct sender, so the same act stays open to a direct call. Owner-only functions check msg.sender, which is the contract itself in a relayed call, so the relay cannot act as the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: verify() compares ecrecover straight to the named user (lines 89-104); no isValidSignature exists in the code.
- Ruled out: No gas amount is fixed for the precompile in the code (the scanner found none), so the fixed-gas issue does not apply.
- Ruled out: Not an unused implementation or a retired copy: the address is the token itself, not paused, with 25 tokens minted at the block.
- Ruled out: The direct path does not depend on the signature: the public functions authorize the direct sender, so the loss is only the relay.

### Questions

- Whose the 0.004 ETH held is: the code has no withdraw or sweep path, so its owner could not be established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
