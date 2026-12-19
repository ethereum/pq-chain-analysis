---
id: paymentrouter-e50342e0-rotate-signer-before-migrating
format: 2
title: PaymentRouter stops taking payments if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account moves to real code, and the owner can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe50342e06ab270dfecc69c3b1ee6da7e2e2d02f0'
  name: PaymentRouter
  code: verified
  code_url: https://etherscan.io/address/0xe50342e06ab270dfecc69c3b1ee6da7e2e2d02f0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb6bb80d3737bd98a07d424e7fdde95eae40dbab8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the signer key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe50342e06ab270dfecc69c3b1ee6da7e2e2d02f0'
  file: src/PaymentRouter.sol
  line: 100
  has: return ECDSA.recover(_hashTypedDataV4(structHash), signature);
  says: the payment approval is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xe50342e06ab270dfecc69c3b1ee6da7e2e2d02f0'
  file: src/PaymentRouter.sol
  line: 146
  has: require(recovered == signer, InvalidSignature());
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - what
- id: move
  source: '0xe50342e06ab270dfecc69c3b1ee6da7e2e2d02f0'
  file: src/PaymentRouter.sol
  lines:
  - 149
  - 170
  has: params.erc20.safeTransfer(params.receiver, amountAfterFee);
  says: after the check the payment is sent to the receiver, less a fee to feeRecipient
  for:
  - what
- id: zero
  source: '0xe50342e06ab270dfecc69c3b1ee6da7e2e2d02f0'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: a zero recovery is an error, which recover turns into a revert
  for:
  - what
- id: rotate
  source: '0xe50342e06ab270dfecc69c3b1ee6da7e2e2d02f0'
  file: src/PaymentRouter.sol
  lines:
  - 87
  - 90
  has: function changeSigner(address newSigner) external onlyOwner {
  says: the owner can set a new signer
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xe50342e06ab270dfecc69c3b1ee6da7e2e2d02f0'
  fn: signer()(address)
  is: '0x92d7ccf47e7b431718456d5e270ae3ced07c17f6'
  says: the stored signer key
  for:
  - what
- id: signercode
  code: '0x92d7ccf47e7b431718456d5e270ae3ced07c17f6'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: owner
  call: '0xe50342e06ab270dfecc69c3b1ee6da7e2e2d02f0'
  fn: owner()(address)
  is: '0xb6bb80d3737bd98a07d424e7fdde95eae40dbab8'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xb6bb80d3737bd98a07d424e7fdde95eae40dbab8'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xb6bb80d3737bd98a07d424e7fdde95eae40dbab8'
  min: 20
  says: the owner has sent transactions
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
- who: r-e50342e0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PaymentRouter 0xe50342e0 (verified, not upgradeable). pay, payETH and payERC20 all go through
    _pay. _pay recovers an EIP-712 payment approval with OpenZeppelin 5.1 ECDSA.recover and requires the result
    to equal the stored signer before it sends the funds to the receiver, less a fee. A zero recovery reverts. The
    signer is 0x92d7ccf4, an account without code. The owner, 0xb6bb80d3, is an account without code with nonce
    20, and can replace the signer through onlyOwner changeSigner. There is no pause, so the contract is live at
    block 26438999. The contract holds 0 ETH. Payers sign nothing, so a payer''s account type does not matter. Rated
    INFORMATIONAL, PQ-17 rotate-signer-before-migrating, impact liveness: rotate the signer with changeSigner before
    the signer key''s account moves to real code. Deployed at block 22961384. No Payment logs in the five 2,000-block
    windows read. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: PaymentRouter.sol gates every payment on ECDSA recovery; pinned reads confirm a live signer and owner able to rotate it, with no bypass or duplicate finding."
  claims: "7a9c4c835bef0a96b1330ad1f1f3a3ef7a15446e164d3e06c6bf459e94e0b30a"
related: []
---

## What happens

PaymentRouter forwards a payer's ETH or tokens to a receiver, less a fee, only with a payment approval signed by its stored signer key. If that key's account takes real code, every payment reverts; an EIP-7702 delegation keeps working.

## Evidence

- [_pay](https://etherscan.io/address/0xe50342e06ab270dfecc69c3b1ee6da7e2e2d02f0#code) recovers the approval with ECDSA and requires it to match the stored signer before moving funds.
- [changeSigner](https://etherscan.io/address/0xe50342e06ab270dfecc69c3b1ee6da7e2e2d02f0#code) lets the owner, an account without code at block 26,438,999, replace the signer key.

## Reviewer notes

### Mechanism

pay, payETH and payERC20 all call _pay (lines 36-84). _pay hashes the payment (id, token, msg.sender, receiver, amount, fee rate, expiry) as EIP-712 data, recovers it with OpenZeppelin ECDSA.recover (line 100) and requires the result to equal the stored signer (line 146). Only then does it mark the id used and send the fee to feeRecipient and the rest to the receiver (lines 149-170). OpenZeppelin 5.1 ECDSA reverts when ecrecover returns zero (ECDSA.sol lines 148-151), so under EIP-8151 a signer whose account has real code makes every payment revert. changeSigner (lines 87-90) is onlyOwner and sets any non-zero address. At block 26,438,999 the signer is 0x92d7ccf47e7b431718456d5e270ae3ced07c17f6, an account without code, and the owner is 0xb6bb80d3737bd98a07d424e7fdde95eae40dbab8, an account without code that has sent 20 transactions. The contract has no pause.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _pay uses ECDSA.recover only (line 100) and compares the result with the stored signer (line 146).
- Ruled out: payers with code: the payer is msg.sender and signs nothing here (line 131), so a payer's account type does not matter.
- Ruled out: a direct path: a payer can send funds straight to a receiver, but that skips the fee and the payment id, a different act.
- Ruled out: a key that is unset or already a contract: signer() returns a non-zero account without code at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover, which forwards all remaining gas (ECDSA.sol line 148).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
