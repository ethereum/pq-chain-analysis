---
id: cointoken-e61fdaf4-signed-shortcut-lost
format: 2
title: COIN holders whose accounts take real code lose relayed signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay path stops for a holder with real code; direct transfer and approve keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe61fdaf474fac07063f2234fb9e60c1163cfa850'
  name: CoinToken
  code: verified
  code_url: https://etherscan.io/address/0xe61fdaf474fac07063f2234fb9e60c1163cfa850#code
  copies: 1
  admin: '0x0e3a7dbe3354cbcb697c4989788467f86518ab67'
value:
  usd: 406
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Tell holders to use transfer and approve directly once their accounts take real code; an EIP-7702 delegation
  keeps signed calls working.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe61fdaf474fac07063f2234fb9e60c1163cfa850'
  file: CoinToken.sol
  line: 669
  has: return ecrecover(hash, v, r, s);
  says: the signer is recovered with the ecrecover precompile, with no ERC-1271 path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  source: '0xe61fdaf474fac07063f2234fb9e60c1163cfa850'
  file: CoinToken.sol
  line: 355
  has: require(from != address(0), "Invalid signature provided.");
  says: a recovery that returns nothing reverts the signed transfer
  for:
  - justification
  - what
- id: presigned-transfer
  source: '0xe61fdaf474fac07063f2234fb9e60c1163cfa850'
  file: CoinToken.sol
  line: 354
  has: address from = recoverPreSigned(_signature, transferSig, _to, _value, "", _gasPrice, _nonce);
  says: transferPreSigned takes the sender from the signature
  for:
  - evidence-1
  - what
- id: presigned-move
  source: '0xe61fdaf474fac07063f2234fb9e60c1163cfa850'
  file: CoinToken.sol
  line: 363
  has: require(_transfer(from, _to, _value));
  says: the recovered signer's tokens are moved
  for:
  - evidence-1
- id: fee
  source: '0xe61fdaf474fac07063f2234fb9e60c1163cfa850'
  file: CoinToken.sol
  line: 369
  has: require(_transfer(from, tx.origin, _gasPrice.mul(gas)), "Gas cost could not be paid.");
  says: the signer pays the submitter a fee in COIN
  for:
  - evidence-1
  - what
- id: direct-transfer
  source: '0xe61fdaf474fac07063f2234fb9e60c1163cfa850'
  file: CoinToken.sol
  line: 186
  has: require(_transfer(msg.sender, _to, _amount));
  says: transfer moves the caller's tokens without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0xe61fdaf474fac07063f2234fb9e60c1163cfa850'
  file: CoinToken.sol
  line: 216
  has: require(_approve(msg.sender, _spender, _amount));
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e61fdaf4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CoinToken: pre-signed relay functions check signatures only with ecrecover; holders keep direct
    transfer, approve and revokeHash. PQ-19, INFORMATIONAL (re-rated from LOW). Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferPreSigned recovers the signer via ecrecover (CoinToken.sol:354-369, 669) with no ERC-1271 path, and transfer/approve act for msg.sender (lines 186, 216)"
  claims: "3df7c82b1fd3c0ca2524138411a2aa500bdfb961049cc487f2c33ee537dfd606"
related: []
---

## What happens

The COIN token lets a holder sign a transfer or approval with ECDSA; a relayer submits it and is paid in COIN. Once a holder's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. Direct transfer and approve still work.

## Evidence

- [transferPreSigned](https://etherscan.io/address/0xe61fdaf474fac07063f2234fb9e60c1163cfa850#code) moves the tokens of the address that ecrecover returns, and charges it a fee in COIN.
- [transfer and approve](https://etherscan.io/address/0xe61fdaf474fac07063f2234fb9e60c1163cfa850#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

transferPreSigned, approvePreSigned, increaseApprovalPreSigned, decreaseApprovalPreSigned, approveAndCallPreSigned and revokeHashPreSigned (lines 341-553) hash their arguments with this address, add the Ethereum Signed Message prefix and recover the signer through ecrecoverFromSig (lines 649-670), which calls the ecrecover precompile with all remaining gas. The recovered address is the account whose balance or allowance changes; a zero address reverts with 'Invalid signature provided.'. Each signed hash is marked used per signer. Under EIP-8151 a signer with real code recovers to nothing, so these calls revert for it. The same acts are open by direct call: transfer, approve, increaseApproval, decreaseApproval, approveAndCall and revokeHash (lines 182-259, 515-521) act for msg.sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: ecrecoverFromSig (lines 649-670) has none.
- Ruled out: a fixed gas amount for the recovery: the Solidity ecrecover builtin forwards the remaining gas, and the scan records no gas constant.
- Ruled out: a signature another party already acted on: a relayer is paid only when it submits the signed call, and the holder can void any signed hash with revokeHash (line 519) without a signature, so nothing is relied upon before submission.
- Ruled out: a fault usable by anyone through receiveApproval's delegatecall to this address: it requires msg.sender to differ from this address (line 170), and a delegatecall keeps the caller, so a caller can only act for itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
