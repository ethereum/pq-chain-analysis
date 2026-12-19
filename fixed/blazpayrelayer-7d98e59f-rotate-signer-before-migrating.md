---
id: blazpayrelayer-7d98e59f-rotate-signer-before-migrating
format: 2
title: Blazpay relayer swaps stop if its signer account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer account moves to real code; the owner can name a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d98e59fabfbadd5ecb61cc2cf876aa97f505531'
  name: BlazpayRelayer
  code: verified
  code_url: https://etherscan.io/address/0x97bbe816ca1c7444695613096c16555e7e7c5f13#code
  proxy_of: '0x97bbe816ca1c7444695613096c16555e7e7c5f13'
  copies: 2
  family: 012d1cc3e266b44089915564c32e8453
  upgradeable: 'yes'
  admin: '0x75a8b522fc3195e3a3570f11f111ac89c0d35975'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Name a separate signer key with setSigner before moving the owner and signer account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x97bbe816ca1c7444695613096c16555e7e7c5f13'
  file: contracts/BlazpayRelayer.sol
  line: 147
  has: address recovered = ECDSA.recover(metaTxHash, signature);
  says: the swap's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x97bbe816ca1c7444695613096c16555e7e7c5f13'
  file: contracts/BlazpayRelayer.sol
  line: 149
  has: 'require(s != address(0) && recovered == s, "BlazpayRelayer: Invalid signature");'
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: setter
  source: '0x97bbe816ca1c7444695613096c16555e7e7c5f13'
  file: contracts/BlazpayRelayer.sol
  lines:
  - 233
  - 237
  has: function setSigner(address _newSigner) external onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x97bbe816ca1c7444695613096c16555e7e7c5f13'
  file: contracts/BlazpayRelayer.sol
  lines:
  - 239
  - 245
  has: function withdrawEth() external onlyOwner {
  says: the owner withdraws all ETH the contract holds
  for:
  - whose
- id: signer
  call: '0x7d98e59fabfbadd5ecb61cc2cf876aa97f505531'
  fn: signer()(address)
  is: '0x75a8b522fc3195e3a3570f11f111ac89c0d35975'
  says: the stored signer at the block
  for:
  - action
  - what
- id: owner
  call: '0x7d98e59fabfbadd5ecb61cc2cf876aa97f505531'
  fn: owner()(address)
  is: '0x75a8b522fc3195e3a3570f11f111ac89c0d35975'
  says: the owner is the same account as the signer
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x75a8b522fc3195e3a3570f11f111ac89c0d35975'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: paused
  call: '0x7d98e59fabfbadd5ecb61cc2cf876aa97f505531'
  fn: paused()(bool)
  is: false
  says: the relayer is not paused
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7d98e59fabfbadd5ecb61cc2cf876aa97f505531'
  is: 998500000000000
  says: the relayer holds 0.0009985 ETH
  for:
  - whose
- id: tx
  tx: '0x41efa3971bfc3506e12eebae592101f8586c78429c3398bdd46ec8d60e09ddee'
  to: '0x7d98e59fabfbadd5ecb61cc2cf876aa97f505531'
  ok: true
  says: a user's signed swap through the relayer succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7d98e59f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it, re-rated from the old LOW to INFORMATIONAL. BlazpayRelayer (a proxy
    over verified implementation 0x97bb..5f13) runs swaps only with an ECDSA signature from one stored signer, with
    no ERC-1271 and no fixed gas; the owner, the same code-less account 0x75a8..5975 (7 transactions), can replace
    it with setSigner, an msg.sender check: PQ-17 migration notice. The relayer is not paused; the ~0.001 ETH it
    holds can be withdrawn only by the owner, so whose is operator. The refuter agreed with no objections. No corrections
    by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransactionSwap requires ECDSA.recover == signer (BlazpayRelayer.sol:147-149), no ERC-1271; setSigner onlyOwner (233-237); signer=owner, no code; tx selector 0xf479a080 succeeded"
  claims: "54906fd6d0b0356067f34639bec52fef39960ed0494b72fc8283c4e63f043cdf"
related: []
---

## What happens

This relayer runs a user's swap only with an ECDSA signature from one stored signer key. If that account moves to real code, swaps stop; an EIP-7702 delegation keeps working. The owner, the same account, can replace the signer with setSigner.

## Evidence

- The [verified source](https://etherscan.io/address/0x97bbe816ca1c7444695613096c16555e7e7c5f13#code) recovers the signer with ECDSA and requires it to equal the stored signer; setSigner is owner-only.
- A [swap](https://etherscan.io/tx/0x41efa3971bfc3506e12eebae592101f8586c78429c3398bdd46ec8d60e09ddee) a user sent with the signer's signature succeeded.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to BlazpayRelayer. executeMetaTransactionSwap (lines 137-222) checks the deadline and the caller's nonce, hashes the EIP-712 MetaTransaction, recovers the signer with OpenZeppelin ECDSA.recover (line 147) and requires it to be non-zero and equal to the stored signer (line 149), then pulls the user's tokens or ETH and calls the target. setSigner (lines 233-237, onlyOwner) replaces the signer. At the block the signer and the owner are both 0x75a8b522fc3195e3a3570f11f111ac89c0d35975, an account with no code; the contract is not paused. The owner check uses msg.sender, so the owner can still call setSigner after its account takes real code. The owner withdraws the ETH and tokens held with withdrawEth and withdrawToken.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: executeMetaTransactionSwap uses ECDSA.recover only (lines 147-149).
- Ruled out: a pause or unset signer: paused() is false and signer() is set at the block.
- Ruled out: a rechecked signature: the user who holds the signature has moved nothing before submitting it, and the signature carries a deadline, so a void signature costs the user nothing.
- Ruled out: the copy of this code (the row counts 2 addresses) is not this card's; the dossier lists no copy address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
