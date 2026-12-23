---
id: dopechievements-f4c3521a-fixed-signer
format: 2
title: Dopechievements signed mints stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints fail once the signer's account takes real code, and no function can replace the signer.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4c3521afbba0e421e50b48e16ca2b58835bced5'
  name: Dopechievements
  code: verified
  code_url: https://etherscan.io/address/0xf4c3521afbba0e421e50b48e16ca2b58835bced5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa43786a5d589d32cb43d9fa36bbc875bed4458d6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code while signed mints are open; only a new deployment changes the
  key.
evidence_level: source
checks:
- id: signer-recover
  source: '0xf4c3521afbba0e421e50b48e16ca2b58835bced5'
  file: Dopechievements.sol
  line: 1242
  has: return recoverSigner(ethSignedMessageHash, signature) == signer;
  says: a signature passes only when the recovered address equals signer
  for:
  - evidence-1
  - justification
  - what
- id: recover-ec
  source: '0xf4c3521afbba0e421e50b48e16ca2b58835bced5'
  file: Dopechievements.sol
  line: 1263
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the recovery is plain ecrecover
  for:
  - notes
- id: signer-set
  source: '0xf4c3521afbba0e421e50b48e16ca2b58835bced5'
  file: Dopechievements.sol
  lines:
  - 1232
  - 1234
  has: constructor(address _signer) { signer = _signer;
  says: signer is set from the constructor argument
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0xf4c3521afbba0e421e50b48e16ca2b58835bced5'
  file: Dopechievements.sol
  line: 1584
  has: msg.sender,
  says: the signed message names the caller, the user who sends the mint
  for:
  - what
- id: check-first
  source: '0xf4c3521afbba0e421e50b48e16ca2b58835bced5'
  file: Dopechievements.sol
  line: 1588
  has: require(verify(messageHash, signature), "Invalid Signature");
  says: the signature check runs before any token is minted or paid
  for:
  - what
- id: pay
  source: '0xf4c3521afbba0e421e50b48e16ca2b58835bced5'
  file: Dopechievements.sol
  line: 1592
  has: dopes.safeTransferFrom(msg.sender, templeSink, price);
  says: the price is taken only after the checks pass
  for:
  - what
- id: no-call
  source: '0xf4c3521afbba0e421e50b48e16ca2b58835bced5'
  file: Dopechievements.sol
  lines:
  - 1582
  - 1594
  has: emit SignedMint(msg.sender,tokenID,price);
  says: the body of signedMint ends here; it calls the token contract and mints, and never calls the signer
  for:
  - what
- id: mint-owner
  source: '0xf4c3521afbba0e421e50b48e16ca2b58835bced5'
  file: Dopechievements.sol
  lines:
  - 1553
  - 1558
  has: bytes memory data ) public onlyOwner {
  says: mint is restricted to the owner and takes no signature
  for:
  - what
- id: no-setter
  selector: '0xf4c3521afbba0e421e50b48e16ca2b58835bced5'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner(address) function
  for:
  - action
  - justification
  - what
- id: upgrade-to
  selector: '0xf4c3521afbba0e421e50b48e16ca2b58835bced5'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo(address) function
  for:
  - action
  - justification
  - what
- id: upgrade-to-call
  selector: '0xf4c3521afbba0e421e50b48e16ca2b58835bced5'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall(address,bytes) function
  for:
  - what
- id: no-1271
  bytecode: '0xf4c3521afbba0e421e50b48e16ca2b58835bced5'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the runtime code
  for:
  - notes
- id: signer-value
  call: '0xf4c3521afbba0e421e50b48e16ca2b58835bced5'
  fn: signer()(address)
  is: '0x72de1521bd49ac29a8bfcadbb7293bb8db4cb7ad'
  says: the signer at the block is this key, not the zero address
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x72de1521bd49ac29a8bfcadbb7293bb8db4cb7ad'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
  - evidence-2
- id: live
  call: '0xf4c3521afbba0e421e50b48e16ca2b58835bced5'
  data: '0x4c8e85b80000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a11ce'
  reverts_with: Invalid Signature
  says: a mint with a bad signature reverts at the signature check at the block
  for:
  - action
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f4c3521a, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title, justification, what-2: ''mints stop'' / ''mints fail'' is wrong, since the owner''s mint
    and mintBatch (lines 1553-1569) keep minting without a signature; the card should say signed mints stop (e.g.
    title ''Dopechievements signed mints stop if the signer''s account takes real code''). (the card was edited
    after this answer)'
- who: reader-202, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Dopechievements (verified, not a proxy): signedMint is public and requires a signature recovering
    to signer, set only in the constructor (no setter, no upgrade, no ERC-1271); the sender loses and the mint calls
    nothing on the signer. unfixed: third-party, whose users, impact liveness. Signer account no code at block;
    path open at block (bad-signature call reverts at the signature check). Refuter objected that title/justification/what-2
    said mints stop while owner-only mint/mintBatch still mint; reader rewrote them to signed mints and shortened
    what-0; corrected draft accepted.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: signedMint requires an ECDSA signature recovering to the constructor-set signer; the sender loses and the mint cannot make the key vouch."
  claims: "7ff81c4a81a58c4a5fe3544064af9b1002cbb623d32d39abf32083f5c0ef1052"
related: []
---

## What happens

Users mint with the signer's signature. If the signer takes real code, its signatures stop recovering, so signed mints fail. No function replaces the signer, which the constructor sets once. The mint never calls the signer, so it cannot vouch; the sender loses. A failed mint takes no dopes.

## Evidence

- The [signature check](https://etherscan.io/address/0xf4c3521afbba0e421e50b48e16ca2b58835bced5#code) compares the recovered address with `signer`, which only the constructor sets.
- The [signer's account](https://etherscan.io/address/0x72de1521bd49ac29a8bfcadbb7293bb8db4cb7ad#code) has no code at the block, so its signatures recover to it today.
- A [call](https://etherscan.io/address/0xf4c3521afbba0e421e50b48e16ca2b58835bced5#code) with a bad signature reverts at the signature check at the block, so the path is open.

## Reviewer notes

### Mechanism

signedMint (lines 1582-1594) hashes the caller, the token id and the message (1583-1587). verify (1236-1243) recovers the signer with ecrecover (1256-1264) and requires the result to equal signer (1242). signer is set only in the constructor (1232-1234): its one assignment is line 1233, and no function assigns it; setMax (1549-1551) changes the token range only. The contract has no upgrade function. Under EIP-8151 a signer with real code recovers nothing, so verify fails and the mint reverts. The amended text lets a code-owning signer vouch only when its own code runs first in the same transaction. signedMint never calls the signer, and the user submits the transaction, so the user who submits the signature loses the mint: third-party. Warming the signer changes only its gas cost, not the result for an account with real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not zero: signer() returns the key at the block, so a failed recovery (which gives zero) cannot match it (signer_value).
- Ruled out: No ERC-1271 path: the check uses ecrecover only (recover_ec), and the runtime code has no 1271 selector (no_1271).
- Ruled out: Not upgradeable: no upgradeTo or upgradeToAndCall selector (upgrade_to, upgrade_to_call), and no setter (no_setter).
- Ruled out: The owner's mint and mintBatch are direct mints by the owner (mint_owner). They skip the signature and do not touch the signer.
- Ruled out: The path is open at the block: a call with a bad signature reverts at the first require, the signature check (live).
- Ruled out: The signer's account has no code at the block (signer_code), so the migration has not happened yet.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
