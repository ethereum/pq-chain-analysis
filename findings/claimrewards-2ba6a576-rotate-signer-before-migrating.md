---
id: claimrewards-2ba6a576-rotate-signer-before-migrating
format: 2
title: Reward claims stop if a ticket signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer's account takes real code; the owner can replace both keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ba6a57659a40a1868250ab9dcb996b4bcaafe0a'
  name: ClaimRewards
  code: verified
  code_url: https://etherscan.io/address/0x2ba6a57659a40a1868250ab9dcb996b4bcaafe0a#code
  copies: 1
  admin: '0x49981000704f9485a53d37262a99cc3a261ea028'
value:
  usd: 8
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the batch and ticket signer keys with setSigners before moving either signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2ba6a57659a40a1868250ab9dcb996b4bcaafe0a'
  file: EIP712.sol
  lines:
  - 47
  - 48
  has: address recoveredAddress = digest.recover(signature);
  says: each signature is recovered with ECDSA and compared with the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: validate
  source: '0x2ba6a57659a40a1868250ab9dcb996b4bcaafe0a'
  file: ClaimRewards.sol
  lines:
  - 181
  - 182
  has: _isValidSignature(_hashTicket(ticket), ticket.ticketProofSignature, ticketSigner)
  says: every ticket needs a signature of the stored batch signer and of the stored ticket signer
  for:
  - evidence-1
  - what
- id: setters
  source: '0x2ba6a57659a40a1868250ab9dcb996b4bcaafe0a'
  file: ClaimRewards.sol
  lines:
  - 118
  - 121
  has: function setSigners(address _batchSigner, address _ticketSigner) external onlyOwner {
  says: the owner replaces both signer keys with setSigners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x2ba6a57659a40a1868250ab9dcb996b4bcaafe0a'
  file: ClaimRewards.sol
  lines:
  - 284
  - 285
  has: payable(msg.sender).transfer(address(this).balance);
  says: the owner can withdraw all the ETH the contract holds
  for:
  - whose
- id: owner
  call: '0x2ba6a57659a40a1868250ab9dcb996b4bcaafe0a'
  fn: owner()(address)
  is: '0x49981000704f9485a53d37262a99cc3a261ea028'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: owner-eoa
  code: '0x49981000704f9485a53d37262a99cc3a261ea028'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: batch-signer
  call: '0x2ba6a57659a40a1868250ab9dcb996b4bcaafe0a'
  fn: batchSigner()(address)
  is: '0x0a69fb8f098977f2b62a0b471c670c965ddb699f'
  says: the stored batch signer
  for:
  - notes
- id: ticket-signer
  call: '0x2ba6a57659a40a1868250ab9dcb996b4bcaafe0a'
  fn: ticketSigner()(address)
  is: '0x89f247add9d06bb4b77ac8a93f7d891de2373f63'
  says: the stored ticket signer
  for:
  - notes
- id: batch-signer-eoa
  code: '0x0a69fb8f098977f2b62a0b471c670c965ddb699f'
  is: empty
  says: the batch signer has no code
  for:
  - notes
- id: ticket-signer-eoa
  code: '0x89f247add9d06bb4b77ac8a93f7d891de2373f63'
  is: empty
  says: the ticket signer has no code
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2ba6a57659a40a1868250ab9dcb996b4bcaafe0a'
  is: '4700000000000000'
  says: the contract holds 0.0047 ETH
  for:
  - notes
- id: claim-tx
  tx: '0x8eef1a52b54cf05450859347c5b67e8aa03861304c2cfaa4addacb447369f868'
  to: '0x2ba6a57659a40a1868250ab9dcb996b4bcaafe0a'
  ok: true
  says: a recorded call to this contract that recovered signatures succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2ba6a576, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ClaimRewards: each ticket is checked against a stored batch signer and ticket signer (ECDSA only);
    the owner can replace both with setSigners. INFORMATIONAL PQ-17 notice, not LOW; the PQ-15 reading was ruled
    out because the owner can already void tickets without migrating. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateTicket (ClaimRewards.sol:181-182) checks ECDSA recovery against stored batchSigner and ticketSigner for both claim paths; setSigners is onlyOwner; owner has no code on the node"
  claims: "d41d09b56941cf9a50c623eeddf7fdf60abbf6d9fc18f7f233a957b09c672b8f"
related: []
---

## What happens

This contract pays rewards to claimers whose tickets carry ECDSA signatures from two stored keys, a batch signer and a ticket signer. If either key's account takes real code, every claim fails until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x2ba6a57659a40a1868250ab9dcb996b4bcaafe0a#code) recovers each ticket signature with ECDSA and compares it with the stored batch or ticket signer.
- The [owner](https://etherscan.io/address/0x49981000704f9485a53d37262a99cc3a261ea028), an account without code, can replace both signer keys at any time with setSigners.

## Reviewer notes

### Mechanism

claimETH and claimERC20 call _validateTicket for each ticket (ClaimRewards.sol 181-182), which calls _isValidSignature twice: once on the batch hash against batchSigner and once on the ticket hash against ticketSigner. _isValidSignature (EIP712.sol 37-49) recovers the digest with the ECDSA library (plain ecrecover, no ERC-1271 branch) and requires equality with the stored key. Under EIP-8151 a signer whose account has real code recovers nothing, so every claim reverts with INVALID_BATCH_SIGNATURE or INVALID_TICKET_SIGNATURE. setBatchSignerAddress, setTicketSignerAddress and setSigners (onlyOwner, lines 107-121) replace the keys. At the block the owner 0x4998...a028 has no code and nonce 8; batchSigner 0x0a69...699f (nonce 14) and ticketSigner 0x89f2...3f63 (nonce 0, presumed live) have no code. The contract holds 0.0047 ETH, which the owner can take out with withdraw (line 284). A recorded claim (tx 0x8eef1a52...f868) called this address and succeeded; the study's tables show 76 recoveries between blocks 14,980,062 and 15,665,310, both current signers, and no calls in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for signers with code: _isValidSignature has none (EIP712.sol 37-49), and the ECDSA library only calls ecrecover (ECDSA.sol 169).
- Ruled out: a rated signature finding: a ticket is a reward voucher the operator issues, and the owner can already void every outstanding ticket without migrating, by replacing the signers or withdrawing the ETH, so migrating adds nothing.
- Ruled out: a fixed gas amount: the code uses the Solidity ecrecover built-in, which forwards the gas it needs; the scanner found no gas constant.
- Ruled out: a direct path: no function pays a claimer without both signatures; only the owner moves the ETH directly with withdraw.
- Ruled out: copies: the dossier lists none; this address is the only one running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
