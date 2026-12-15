---
id: reunitpresale-32b7c4d3-rotate-signer-before-migrating
format: 2
title: Reunit presale signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Whitelist passes fail only once the signer's account takes real code; the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32b7c4d32a94ebee77d388b73d86daeee1655c87'
  name: reunitPresale
  code: verified
  code_url: https://etherscan.io/address/0x32b7c4d32a94ebee77d388b73d86daeee1655c87#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new whitelist signer with updateDAOSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x32b7c4d32a94ebee77d388b73d86daeee1655c87'
  file: presale.sol
  lines:
  - 40
  - 43
  has: return REUNIT_DAO       ==  messageHash.toEthSignedMessageHash().recover(signature);
  says: the pass is recovered with ECDSA and compared with the stored signer REUNIT_DAO
  for:
  - evidence-1
  - justification
  - what
- id: buy
  source: '0x32b7c4d32a94ebee77d388b73d86daeee1655c87'
  file: presale.sol
  lines:
  - 60
  - 70
  has: require(isWhitelisted(signature, msg.sender), "You are not whitelisted");
  says: buyPresale takes a deposit only with a valid whitelist pass
  for:
  - evidence-1
  - what
- id: setter
  source: '0x32b7c4d32a94ebee77d388b73d86daeee1655c87'
  file: presale.sol
  lines:
  - 50
  - 53
  has: REUNIT_DAO  =   DAOSigner;
  says: updateDAOSigner, owner only, replaces the signer
  for:
  - action
  - evidence-2
  - justification
- id: setlock
  source: '0x32b7c4d32a94ebee77d388b73d86daeee1655c87'
  file: presale.sol
  lines:
  - 80
  - 86
  has: if(conf == 1)       {   if(lock_option == 1)  {   PRESALE_OPEN    =   1;
  says: setLock, owner only, opens or closes the presale
  for:
  - what
- id: signer-slot
  storage: '0x32b7c4d32a94ebee77d388b73d86daeee1655c87'
  slot: '0x0'
  is: '0x00000000000000000000000029034ec720d00ed51cf29f4332602612450da0a4'
  says: the stored signer is 0x29034ec720d00ed51cf29f4332602612450da0a4
  for:
  - what
- id: signer-code
  code: '0x29034ec720d00ed51cf29f4332602612450da0a4'
  is: empty
  says: the signer's account has no code at the block, so its passes recover today
  for:
  - what
- id: presale-off
  call: '0x32b7c4d32a94ebee77d388b73d86daeee1655c87'
  fn: PRESALE_OPEN()(uint256)
  is: '0'
  says: the presale is closed at the block
  for:
  - what
- id: owner
  call: '0x32b7c4d32a94ebee77d388b73d86daeee1655c87'
  fn: OWNER()(address)
  is: '0x3Ef9962A422727D9d70f1d8CFfAc63C0D4ac0fDe'
  says: the owner who can call the setters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x3ef9962a422727d9d70f1d8cffac63c0d4ac0fde'
  is: empty
  says: the owner is an account without code, able to call the setters
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-32b7c4d3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL (migration notice): buyPresale needs a whitelist pass signed by one stored
    ECDSA key the live owner replaces with updateDAOSigner; presale closed but reopenable with setLock. Refuter
    agrees.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: isWhitelisted (presale.sol:40-43) compares ECDSA recovery with slot-0 REUNIT_DAO; buyPresale:63 requires it; owner-only updateDAOSigner (50-53) rotates it; no ERC-1271 path; presale dormant, not closed for good."
  claims: "75a37cde38f775c77eea8623a0d6791791b950d5cbd8a7c1531caa2f3d152d49"
related: []
---

## What happens

Reunit's presale lets a buyer deposit stablecoins only with a whitelist pass that one stored key signs with ECDSA. If that key's account takes real code, passes stop verifying; an EIP-7702 delegation keeps working. The presale is closed at the block; the owner can reopen it.

## Evidence

- [isWhitelisted](https://etherscan.io/address/0x32b7c4d32a94ebee77d388b73d86daeee1655c87#code) recovers the pass with ECDSA and compares it with the stored signer; buyPresale requires it.
- [updateDAOSigner](https://etherscan.io/address/0x32b7c4d32a94ebee77d388b73d86daeee1655c87#code) lets the owner, an account without code, replace the signer.

## Reviewer notes

### Mechanism

buyPresale (presale.sol, lines 60-72) requires PRESALE_OPEN == 1 and isWhitelisted(signature, msg.sender). isWhitelisted (lines 40-43) hashes the buyer's address, applies the eth_signed prefix, recovers with OpenZeppelin ECDSA 4.8.1 and compares with REUNIT_DAO (storage slot 0). updateDAOSigner (lines 50-53), owner only, replaces REUNIT_DAO. setLock (lines 80-86), owner only, opens or closes the presale and the claim. At the block the signer is 0x29034ec720d00ed51cf29f4332602612450da0a4 (no code, nonce 0), the owner is 0x3ef9962a422727d9d70f1d8cffac63c0d4ac0fde (no code, nonce 263), the presale is closed and the claim is open. claimReuni (lines 88-107) needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isWhitelisted only compares the ECDSA-recovered address (lines 40-43).
- Ruled out: path closed for good: PRESALE_OPEN is 0, but the owner, a live account without code, can reopen it with setLock (lines 80-86).
- Ruled out: claims: claimReuni (lines 88-107) uses no signature, so participants' claims do not depend on the signer.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which forwards all gas via the Solidity ecrecover builtin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
