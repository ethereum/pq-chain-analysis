---
id: etftsubscription-3cd6bed3-rotate-signer-before-migrating
format: 2
title: ETFT subscription stops settling if a signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer account takes real code, and the owner can replace each signer key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3cd6bed320270e8701d78350f511471d73b654b8'
  name: ETFTSubscription
  code: verified
  code_url: https://etherscan.io/address/0x3cd6bed320270e8701d78350f511471d73b654b8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc0f691afcd93323aeddb686da5be670ed129e472'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace each signer key with its setter (for example setRedeemSigner) before that signer's account takes
  real code.
evidence_level: source
checks:
- id: settle
  source: '0x3cd6bed320270e8701d78350f511471d73b654b8'
  file: src/ETFTSubscription.sol
  lines:
  - 676
  - 678
  has: require(manual || recovered == autoSubscribeSigner, InvalidSignature());
  says: settle recovers the signer with ECDSA and accepts only the manual or automatic subscribe signer
  for:
  - evidence-1
  - justification
  - what
- id: redeemsig
  source: '0x3cd6bed320270e8701d78350f511471d73b654b8'
  file: src/ETFTSubscription.sol
  line: 1329
  has: valid = ECDSA.recover(digest, signature) == redeemSigner;
  says: claims and both refunds accept only a signature recovering to redeemSigner
  for:
  - evidence-1
  - justification
  - what
- id: setauto
  source: '0x3cd6bed320270e8701d78350f511471d73b654b8'
  file: src/ETFTSubscription.sol
  lines:
  - 853
  - 857
  has: autoSubscribeSigner = newSigner;
  says: the owner replaces the automatic subscribe signer
  for:
  - action
  - evidence-2
  - justification
- id: setmanual
  source: '0x3cd6bed320270e8701d78350f511471d73b654b8'
  file: src/ETFTSubscription.sol
  lines:
  - 860
  - 864
  has: manualSubscribeSigner = newSigner;
  says: the owner replaces the manual subscribe signer
  for:
  - action
  - evidence-2
  - justification
- id: setredeem
  source: '0x3cd6bed320270e8701d78350f511471d73b654b8'
  file: src/ETFTSubscription.sol
  lines:
  - 867
  - 871
  has: redeemSigner = newSigner;
  says: the owner replaces the redeem signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x3cd6bed320270e8701d78350f511471d73b654b8'
  fn: owner()(address)
  is: '0xc0f691afcd93323aeddb686da5be670ed129e472'
  says: the owner that can call the signer setters
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0xc0f691afcd93323aeddb686da5be670ed129e472'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs two signatures
  for:
  - evidence-2
- id: pull
  source: '0x3cd6bed320270e8701d78350f511471d73b654b8'
  file: src/ETFTSubscription.sol
  line: 580
  has: IERC20(_token).safeTransferFrom(msg.sender, address(this), amount);
  says: subscribers pay in their own tokens
  for:
  - whose
- id: pay
  source: '0x3cd6bed320270e8701d78350f511471d73b654b8'
  file: src/ETFTSubscription.sol
  line: 765
  has: withdrawVault.transfer(_token, msg.sender, tokenAmount);
  says: claims pay the user from the withdraw vault
  for:
  - whose
- id: phase
  call: '0x3cd6bed320270e8701d78350f511471d73b654b8'
  fn: subscriptionPhase()(uint8)
  is: '1'
  says: the subscription phase is Whitelist
  for:
  - what
- id: paused
  call: '0x3cd6bed320270e8701d78350f511471d73b654b8'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: subnonce
  call: '0x3cd6bed320270e8701d78350f511471d73b654b8'
  fn: subscribeNonce()(uint256)
  is: '0'
  says: no subscription has been made
  for:
  - what
- id: rednonce
  call: '0x3cd6bed320270e8701d78350f511471d73b654b8'
  fn: redeemNonce()(uint256)
  is: '0'
  says: no redemption has been made
  for:
  - what
- id: autokey
  call: '0x3cd6bed320270e8701d78350f511471d73b654b8'
  fn: autoSubscribeSigner()(address)
  is: '0xbed42738af680c32f0ecde470222892bb63d6c5b'
  says: the automatic subscribe signer is set
  for:
  - what
- id: autocode
  code: '0xbed42738af680c32f0ecde470222892bb63d6c5b'
  is: empty
  says: the automatic subscribe signer has no code
  for:
  - what
- id: manualkey
  call: '0x3cd6bed320270e8701d78350f511471d73b654b8'
  fn: manualSubscribeSigner()(address)
  is: '0xb565104df1a7546ceb48f5ad14ac1eff7b117219'
  says: the manual subscribe signer is set
  for:
  - what
- id: manualcode
  code: '0xb565104df1a7546ceb48f5ad14ac1eff7b117219'
  is: empty
  says: the manual subscribe signer has no code
  for:
  - what
- id: redeemkey
  call: '0x3cd6bed320270e8701d78350f511471d73b654b8'
  fn: redeemSigner()(address)
  is: '0xfd857a72a32093b0c01c15568251640c575ff4f5'
  says: the redeem signer is set
  for:
  - what
- id: redeemcode
  code: '0xfd857a72a32093b0c01c15568251640c575ff4f5'
  is: empty
  says: the redeem signer has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3cd6bed3, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ETFTSubscription: settle and claim or refund payouts pass only on ECDSA signatures from one of
    three stored signer keys, with no ERC-1271 path; the owner, a 2-of-2 Safe, can replace each key with its setter.
    In its whitelist phase with no subscriptions yet. A key-rotation notice: re-rated from the study''s LOW to INFORMATIONAL
    (PQ-17). whose users backed. Refuter agreed.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d44571afbcdab3fc65d3f35e366edc5c79e26e5fd5eb33a244514cd88a8d8e41"
related: []
---

## What happens

This contract mints ETFT to subscribers and pays claims and refunds only with an ECDSA signature from one of three stored signer keys. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. It is open to whitelisted users and has no subscription yet.

## Evidence

- [settle and _isValidSignature](https://etherscan.io/address/0x3cd6bed320270e8701d78350f511471d73b654b8#code) compare the recovered address with the stored subscribe and redeem signers.
- [The owner](https://etherscan.io/address/0xc0f691afcd93323aeddb686da5be670ed129e472), a 2-of-2 Safe, can replace each signer key with its own setter.

## Reviewer notes

### Mechanism

settle (lines 658-687) recovers the signature with OpenZeppelin ECDSA.recover (line 676) and accepts it only if it equals manualSubscribeSigner or autoSubscribeSigner (lines 677-678), then mints ETFT. claim, markRefundable and markRedeemRefundable call _isValidSignature (lines 1328-1329), which requires the recovered address to equal redeemSigner. Under EIP-8151 a signer account with real code recovers nothing, so its signatures fail. The owner (a Safe 1.5.0, threshold 2) replaces each key through setAutoSubscribeSigner, setManualSubscribeSigner and setRedeemSigner (lines 853-872, onlyOwner). At the block all three signer addresses hold no code and have sent no transaction; the contract is not paused, the phase is Whitelist (1), and subscribeNonce and redeemNonce are 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: settle and _isValidSignature use ECDSA.recover only (lines 676-678, 1328-1329).
- Ruled out: a fixed gas amount to the precompile: OpenZeppelin ECDSA.recover uses the ecrecover builtin with all gas, so nothing breaks with nobody migrating.
- Ruled out: a signature another party holds and acts on later: the signatures are issued per request to the record's user and checked once; the owner can replace the signer and the team can sign again, so this is a notice.
- Ruled out: a direct path without a signature: ETFT mint is restricted to MINTER_ROLE (ETFTToken.sol line 81) and this contract mints only in settle; the owner's emergencyWithdraw moves tokens this contract holds, not claims paid from the withdraw vault.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
