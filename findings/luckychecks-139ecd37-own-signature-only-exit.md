---
id: luckychecks-139ecd37-own-signature-only-exit
format: 2
title: LuckyChecks payees lose un-cashed cheques when a payer account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until a payer's account takes real code; the payer can already cancel its cheques, so nothing
  is locked.
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x139ecd37e5998df9d1008b82deda9ca5e5387f6b'
  name: LuckyChecks
  code: verified
  code_url: https://etherscan.io/address/0x139ecd37e5998df9d1008b82deda9ca5e5387f6b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Honor or cancel your signed cheques before moving the paying account to real code.
evidence_level: source
checks:
- id: cash-recover
  source: '0x139ecd37e5998df9d1008b82deda9ca5e5387f6b'
  file: LuckyChecks.sol
  line: 834
  has: require(ECDSA.recover(ECDSA.toTypedDataHash(DOMAIN_SEPARATOR, hash), _signature) == checks.signer, "Signature
    invalid");
  says: the cash requires the cheque's signature to recover to the signer the cheque names, and reverts otherwise
  for:
  - evidence-1
  - justification
  - what
- id: pull
  source: '0x139ecd37e5998df9d1008b82deda9ca5e5387f6b'
  file: LuckyChecks.sol
  line: 840
  has: TransferHelper.safeTransferFrom(checks.token, checks.signer, msg.sender, checks.value);
  says: a passing cheque moves the cheque's token from the payer to the caller
  for:
  - evidence-1
  - what
- id: used
  source: '0x139ecd37e5998df9d1008b82deda9ca5e5387f6b'
  file: LuckyChecks.sol
  line: 830
  has: require(!userHasTake[checks.signer][checks.nonce] && checks.nonce >= userMinNonce[checks.signer], "Checks
    has used");
  says: a cheque is refused once its nonce is used or below the payer's minimum nonce
  for:
  - what
- id: cancel-nonces
  source: '0x139ecd37e5998df9d1008b82deda9ca5e5387f6b'
  file: LuckyChecks.sol
  lines:
  - 850
  - 858
  has: userHasTake[msg.sender][nonces[i]] = true;
  says: the payer can mark its own cheque nonces used, cancelling those cheques
  for:
  - action
  - evidence-2
- id: cancel-all
  source: '0x139ecd37e5998df9d1008b82deda9ca5e5387f6b'
  file: LuckyChecks.sol
  lines:
  - 863
  - 868
  has: userMinNonce[msg.sender] = minNonce;
  says: the payer can raise its minimum nonce, refusing its cheques below it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: expiry
  source: '0x139ecd37e5998df9d1008b82deda9ca5e5387f6b'
  file: LuckyChecks.sol
  line: 836
  has: require(checks.endTime >= block.timestamp, "Checks expired");
  says: a cheque also expires at its end time
  for:
  - notes
- id: no-erc1271
  bytecode: '0x139ecd37e5998df9d1008b82deda9ca5e5387f6b'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 signature-acceptance selector
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-139ecd37, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-176, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A signed-cheque token contract, verified source at the block: cashing a cheque requires the signature
    to recover to the payer the cheque names, and the payee submits the cash call. PQ-16, INFORMATIONAL migration
    notice, unfixed: third-party on the refuter''s fresh read: the payee loses, warming the payer fixes only the
    price, and only the payer''s own code can vouch - which it will not, because it gains from the failure and can
    already cancel any cheque (cancel lines 850-868), exactly the exit the pattern''s own not-covered line names.
    The refuter confirmed the pattern (not PQ-15: the payer can cancel) and the recovered-address comparison with
    the user named in the call. Open: dormancy and any un-cashed, un-expired cheque (only event logs list payees);
    the census counted 3 recoveries, the last at block 17493050. No project identifiable from source or chain, so
    the action addresses the cheque signers.'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The recovery-against-named-signer check, the allowance pull and the signature-free cancel paths settle the card; the vouch being the payer's to give settles the third-party reason."
  claims: "6a4837345d071e7636ebe65dcd2498c7c773bfd929f981e80ce7087ce3bc5781"
related: []
---

## What happens

The contract cashes signed cheques: the caller presents the payer's signature and pulls the cheque's tokens from the payer. A payer whose account takes real code makes its cheques un-cashable: its wallet would have to vouch, and the payer gains, keeping tokens it could already cancel.

## Evidence

- [cashThisChecks](https://etherscan.io/address/0x139ecd37e5998df9d1008b82deda9ca5e5387f6b#code) requires the cheque's signature to recover to the cheque's named signer and pulls the tokens from that signer to the caller; an EIP-7702 delegation still recovers.
- [cancelMultipleChecks and cancelAllChecks](https://etherscan.io/address/0x139ecd37e5998df9d1008b82deda9ca5e5387f6b#code) mark the payer's own cheques used at any time, with no signature.

## Reviewer notes

### Mechanism

cashThisChecks takes a cheque (token, value, endTime, signer, nonce) and one signature, refuses a used nonce, one below the payer's minimum nonce and a zero value, hashes the cheque under the EIP-712 domain LuckyChecks v1, recovers the signature through the precompile with OpenZeppelin's ECDSA.recover, requires the recovered address to equal the cheque's signer field and endTime not passed, marks the cheque used and moves value of token from the signer to the caller by transferFrom, on the payer's allowance to this contract. The compared address comes from the cheque data named in the call, not from storage; there is no owner, stored key or ERC-1271 path. cancelMultipleChecks marks the caller's own nonces used and cancelAllChecks raises the caller's minimum nonce: either cancels that payer's cheques on a direct call, with no signature. Under EIP-8151 as pinned, once the payer's account holds real code the recovery returns nothing and the cash fails for that payer; an EIP-7702 delegation still recovers. Under the amended text the payer's wallet could vouch, but the vouch is the payer's to give and the payer gains from the failure, so a payee cannot rely on it. A cheque also dies at its endTime.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for payers with code: the final ERC-1271 selector is absent from the runtime code, and the source has no signature-acceptance call.
- Ruled out: A stored or owner-set signer: the compared address is the cheque's signer field (line 834); the contract has no owner function and no stored key.
- Ruled out: A fixed gas amount at the recovery: the recovery runs with all remaining gas (line 573), so the new pricing does not touch it; the study lists no replay of this contract.
- Ruled out: A voucher whose signer cannot take it back: excluded, the payer can cancel an un-cashed cheque without migrating (lines 850-869), so migrating adds nothing.
- Ruled out: A second token-moving entry without the signature: the only transfer call is the cash (line 840); the cancel entries only mark nonces used, and the payer's plain token transfer lies outside this contract and does not restore the payee's right to pull.
- Ruled out: The amended text covering this card: the cash runs in the payee's transaction, the vouch is the payer's to give and the payer gains from the failure, so unfixed: third-party.

### Questions

- How long the contract has been quiet and whether a payee still holds an un-cashed, un-expired cheque: the census that added this row saw one caller and three recoveries of this code family, the last at block 17,493,050; the cash and cancel logs would date the dormancy and list the payees.
- Which app or team issued these cheques: the source names no project, so the card addresses cheque signers.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
