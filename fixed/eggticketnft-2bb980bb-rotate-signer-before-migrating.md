---
id: eggticketnft-2bb980bb-rotate-signer-before-migrating
format: 2
title: Egg ticket sales stop if the quote signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the quote signer's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2bb980bb3931c10079079e0490e95e15b631f567'
  name: EggTicketNft
  code: verified
  code_url: https://etherscan.io/address/0x2bb980bb3931c10079079e0490e95e15b631f567#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7b9634c706100c456cff4306aa61dec399af2b1d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the quote-signing key with setTrustedSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2bb980bb3931c10079079e0490e95e15b631f567'
  file: contracts/EggTicketNft.sol
  line: 131
  has: require(ECDSA.recover(digest, signature) == trustedSigner, "bad signature");
  says: a purchase goes through only if the quote's ECDSA signer is the stored trusted signer
  for:
  - evidence-1
  - justification
  - what
- id: pull
  source: '0x2bb980bb3931c10079079e0490e95e15b631f567'
  file: contracts/EggTicketNft.sol
  line: 137
  has: eggT.transferFrom(msg.sender, vault, q.eggtAmount);
  says: the buyer's EGGT is pulled to the vault on a valid quote
  for:
  - what
  - whose
- id: rotate
  source: '0x2bb980bb3931c10079079e0490e95e15b631f567'
  file: contracts/EggTicketNft.sol
  lines:
  - 187
  - 191
  has: function setTrustedSigner(address signer) external onlyOwner {
  says: the owner replaces the trusted signer with a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: backend
  source: '0x2bb980bb3931c10079079e0490e95e15b631f567'
  file: contracts/EggTicketNft.sol
  line: 46
  has: address public trustedSigner; // backend key that signs price quotes
  says: the signer is the team's backend key
  for:
  - action
- id: owner
  call: '0x2bb980bb3931c10079079e0490e95e15b631f567'
  fn: owner()(address)
  is: '0x7b9634c706100c456cff4306aa61dec399af2b1d'
  says: the owner that can replace the signer
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x7b9634c706100c456cff4306aa61dec399af2b1d'
  min: 95
  says: the owner is a live account that has sent transactions
  for:
  - justification
  - what
- id: signer
  call: '0x2bb980bb3931c10079079e0490e95e15b631f567'
  fn: trustedSigner()(address)
  is: '0x8a1802d87e380fc07279f111867da89a5b5b3d84'
  says: the trusted signer at the block
  for:
  - evidence-2
  - what
- id: signercode
  code: '0x8a1802d87e380fc07279f111867da89a5b5b3d84'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: paused
  call: '0x2bb980bb3931c10079079e0490e95e15b631f567'
  fn: paused()(bool)
  is: 'false'
  says: sales are not paused
  for:
  - notes
- id: supply
  call: '0x2bb980bb3931c10079079e0490e95e15b631f567'
  fn: totalSupply()(uint256)
  is: '0'
  says: no ticket exists at the block
  for:
  - what
- id: eggt
  call: '0x096cc1544fe972039353f3401bce92f8e3978693'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2bb980bb3931c10079079e0490e95e15b631f567'
  is: '0'
  says: the contract holds no EGGT
  for:
  - notes
- id: settx
  tx: '0xfecd159c064815ea36989bf8429d4cafb3f556a2c5c666bd60e4aa33ba51febb'
  to: '0x2bb980bb3931c10079079e0490e95e15b631f567'
  ok: true
  says: the owner's setTrustedSigner transaction succeeded
  for:
  - evidence-2
- id: setlog
  logs: '0x2bb980bb3931c10079079e0490e95e15b631f567'
  topic: '0x65b80efdb610be9fc8e0cc1ab30c9f0b98b538c1392f298ec6ff69ae0768b74e'
  from: 25536118
  to: 25538000
  has: 8a1802d87e380fc07279f111867da89a5b5b3d84
  says: TrustedSignerSet named the current signer right after deployment
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2bb980bb, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EggTicketNft sells tickets on quotes signed by one stored key, which its live owner can replace.
    No ticket sold yet. PQ-17, INFORMATIONAL. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyWithQuote requires the recovered signer to equal trustedSigner; the live owner replaces it directly; no ticket sold: PQ-17."
  claims: "20977e8fc8c9877cdfecc98b1c4b8997ec4240e5127a844b6579d7accdf421cd"
related: []
---

## What happens

EggTicketNft sells ticket NFTs for EGGT only on a price quote that its stored trusted signer signs with ECDSA. If that signer's account moves to real code, every purchase is refused until the owner sets a new key; an EIP-7702 delegation keeps working. No ticket has been sold at this block.

## Evidence

- [buyWithQuote](https://etherscan.io/address/0x2bb980bb3931c10079079e0490e95e15b631f567#code) requires the recovered signer to equal trustedSigner; the owner replaces it with setTrustedSigner.
- The owner [set the current signer](https://etherscan.io/tx/0xfecd159c064815ea36989bf8429d4cafb3f556a2c5c666bd60e4aa33ba51febb) right after deployment.

## Reviewer notes

### Mechanism

buyWithQuote (lines 103-150) checks the buyer is the caller, the deadline, the nonce and the menu, builds an EIP-712 digest of the Quote and requires ECDSA.recover(digest, signature) == trustedSigner (line 131). Only then does it consume the nonce, pull eggtAmount EGGT from the buyer to the vault (line 137) and mint the tickets. trustedSigner is a storage variable described as the backend key that signs price quotes (line 46); setTrustedSigner (lines 187-191, onlyOwner) replaces it with any non-zero address. At the block the owner is 0x7b96...2b1d, an account without code that has sent 95 transactions, and the signer is 0x8a18...3d84, an account without code that has sent none. The contract is not paused, holds no ETH and no EGGT, and totalSupply is 0. The owner set the token, vault and signer in transactions at blocks 25,536,129 to 25,536,132, right after deployment at 25,536,118.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: line 131 compares only the ECDSA recovery with trustedSigner.
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA.recover calls the precompile through ecrecover with all gas.
- Ruled out: a check another party relies on later: the signature is checked once, in the buyer's own purchase, before anything moves.
- Ruled out: a closed path: the contract is not paused and the owner, an account that sends transactions, can set the signer and menus.
- Ruled out: funds at stake: the contract holds no ETH and no EGGT; payments go straight to the vault, and the buyer pays only when the purchase succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
