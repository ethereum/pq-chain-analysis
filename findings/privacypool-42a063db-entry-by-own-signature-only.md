---
id: privacypool-42a063db-entry-by-own-signature-only
format: 2
title: Whitelisted employers with real code can no longer deposit through disburse
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a whitelisted employer moves its own account to real code; its tokens stay in its
  wallet.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  name: PrivacyPool
  code: verified
  code_url: https://etherscan.io/address/0x42a063dba24d2e9b02db9e393bed5921e520bac8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x53127719c4a3e24aeaa751a6e76055140db80593'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell whitelisted employers to deposit their tokens before moving their account to real code; only the relayer
  can send disburse.
evidence_level: source
checks:
- id: ecrecover
  source: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  file: contracts/PrivacyPoolClear.sol
  line: 254
  has: return ecrecover(messageDigest, v, r, s);
  says: verifyHash recovers the signer with a plain ecrecover call
  for:
  - evidence-2
  - what
- id: disburse-sig
  source: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  file: contracts/PrivacyPoolClear.sol
  lines:
  - 321
  - 323
  has: require(employerAddress == _senderAddress, "Employer signature verification failed");
  says: disburse requires the recovered signer to be the employer named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: disburse-pull
  source: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  file: contracts/PrivacyPoolClear.sol
  lines:
  - 327
  - 332
  has: token.safeTransferFrom(_senderAddress, address(this), _value);
  says: after the checks disburse pulls the employer's tokens into the pool and inserts leaves
  for:
  - action
  - justification
  - what
- id: disburse-whitelist
  source: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  file: contracts/PrivacyPoolClear.sol
  line: 312
  has: require(whitelistEmployer[_senderAddress], "employer is not whitelisted");
  says: disburse requires the named employer to be whitelisted
  for:
  - evidence-1
  - what
- id: disburse-onlyrelayer
  source: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  file: contracts/PrivacyPoolClear.sol
  line: 311
  has: ) public onlyRelayer {
  says: disburse carries the onlyRelayer modifier
  for:
  - action
  - evidence-1
  - evidence-3
  - what
- id: disburse-relayer-sig
  source: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  file: contracts/PrivacyPoolClear.sol
  line: 316
  has: bool verified = verifyHash(_hashRelayer, _v[0], _r[0], _s[0]) == signer1;
  says: disburse also checks a signature against the stored signer1
  for:
  - notes
- id: onlyrelayer
  source: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  file: contracts/PrivacyPoolClear.sol
  lines:
  - 231
  - 234
  has: require(msg.sender == RELAYER_ADDRESS, "Caller is not the relayer");
  says: only the RELAYER_ADDRESS account can call a function with the modifier
  for:
  - action
  - evidence-1
  - evidence-3
  - what
- id: relayer
  call: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  fn: getRELAYER_ADDRESS()(address)
  is: '0x2a385426fb84b1948dbd9e3fafcb28fe23c9b8ee'
  says: the relayer address at the block is 0x2a385426fb84b1948dbd9e3fafcb28fe23c9b8ee
  for:
  - evidence-3
  - what
- id: relayer-code
  code: '0x2a385426fb84b1948dbd9e3fafcb28fe23c9b8ee'
  is: empty
  says: the relayer account has no code at the block
  for:
  - evidence-3
- id: wl-relayer
  call: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  fn: whitelistEmployer(address)(bool)
  args:
  - '0x2a385426fb84b1948dbd9e3fafcb28fe23c9b8ee'
  is: false
  says: the relayer is not a whitelisted employer at the block
  for:
  - evidence-3
- id: wl-owner
  call: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  fn: whitelistEmployer(address)(bool)
  args:
  - '0x53127719c4a3e24aeaa751a6e76055140db80593'
  is: true
  says: the owner is a whitelisted employer at the block
  for:
  - justification
  - what
- id: wl-zero
  call: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  fn: whitelistEmployer(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: address zero is not a whitelisted employer at the block
  for:
  - what
- id: owner
  call: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  fn: owner()(address)
  is: '0x53127719c4a3e24aeaa751a6e76055140db80593'
  says: the owner at the block is 0x53127719c4a3e24aeaa751a6e76055140db80593
  for:
  - notes
- id: owner-code
  code: '0x53127719c4a3e24aeaa751a6e76055140db80593'
  is: delegation
  bytes: 23
  target: '0x2e13de8763a53a6af340930fadcad966ee79c845'
  says: the owner holds a 23-byte EIP-7702 delegation at the block, not real code
  for:
  - notes
- id: signer1
  call: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  fn: getSigner1()(address)
  is: '0x53127719c4a3e24aeaa751a6e76055140db80593'
  says: the stored signer1 is the owner at the block
  for:
  - notes
- id: set-signer1
  source: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  file: contracts/PrivacyPoolClear.sol
  lines:
  - 240
  - 242
  has: function setSigner1(address _signer) public onlyOwner {
  says: only the owner can replace signer1
  for:
  - notes
- id: withdraw-sig
  source: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  file: contracts/PrivacyPoolClear.sol
  line: 276
  has: bool verifiedRelayer = verifyHash(_hash1, _v, _r, _s) == signer1;
  says: withdraw checks a signature against the stored signer1
  for:
  - notes
- id: shield-onlyrelayer
  source: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  file: contracts/PrivacyPoolClear.sol
  line: 338
  has: ) public onlyRelayer {
  says: shield carries the onlyRelayer modifier
  for:
  - notes
- id: shield-pull
  source: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  file: contracts/PrivacyPoolClear.sol
  lines:
  - 339
  - 341
  has: token.safeTransferFrom(senderAddress, address(this), _commitment.value);
  says: shield pulls tokens from a sender address the relayer names, with no signature check
  for:
  - notes
- id: no-1271
  selector: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - evidence-2
- id: no-1271-legacy
  selector: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: a vouch needs the signer's own code to run first in the transaction; warming changes only the price
  for:
  - action
  - what
- id: tree
  call: '0x42a063dba24d2e9b02db9e393bed5921e520bac8'
  fn: levelSize(uint256)(uint256)
  args:
  - 0
  is: 16
  says: the pool's tree holds 16 leaves at level 0 at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-42a063db, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-183, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PrivacyPool: disburse compares the second recovered signer with the named employer (_senderAddress)
    and requires ECDSA recovery to equal it; only the relayer (RELAYER_ADDRESS 0x2a385426, a code-less account)
    can send, so an employer whose account takes real code cannot vouch and the call reverts before pulling its
    tokens; verifyHash calls ecrecover directly and no ERC-1271 selector is in the runtime code; the contract holds
    0 ETH. PQ-21, INFORMATIONAL, liveness. Kept in findings/ with unfixed: no-vouch, by the lead''s ruling of 2026-12-21
    15:00 on #4194: the signer loses, and another party (the relayer) sends the checking call, which the card''s
    check names; until the owner rules, such rows do not move to fixed/. The refuter agreed with no objection.'
- who: "reader-183"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PrivacyPoolClear.sol 231-234, 303-333: disburse is onlyRelayer (msg.sender == RELAYER_ADDRESS 0x2a385426, code-less), requires whitelistEmployer[_senderAddress] and verifyHash recovery == _senderAddress (lines 321-323, ecrecover at 254), then pulls the employer's tokens; no ERC-1271 selector; contract holds 0 ETH; PQ-21 INFORMATIONAL, unfixed no-vouch per the 2026-12-21 ruling (relayer sends, employer cannot vouch)."
  claims: "409a716ef4fed704f8676800c47aaef69805fe60f98218d6f00f8389525235c2"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The relayer sends the call and is paid nothing, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "4dc1fed12d866738906d5f6e1205fe4884adf799b9749523322adfccff23d85c"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: disburse-onlyrelayer shows only the relayer sends disburse and it is paid nothing on it: no-vouch holds"
  claims: "4dc1fed12d866738906d5f6e1205fe4884adf799b9749523322adfccff23d85c"
related: []
---

## What happens

Disburse pulls a whitelisted employer's tokens in only if ECDSA recovers the employer it names; only the relayer sends it. An employer with real code recovers nothing, so disburse reverts before pulling its tokens. Warming does not help, and the employer cannot send the call to vouch first.

## Evidence

- [disburse](https://etherscan.io/address/0x42a063dba24d2e9b02db9e393bed5921e520bac8#code) requires ECDSA to recover the employer named in the call, and only the relayer can call it.
- [verifyHash](https://etherscan.io/address/0x42a063dba24d2e9b02db9e393bed5921e520bac8#code) calls ecrecover directly; the runtime code has no ERC-1271 function.
- [PrivacyPool](https://etherscan.io/address/0x42a063dba24d2e9b02db9e393bed5921e520bac8#code) sets the relayer to an account without code, so the employer cannot send the call itself.

## Reviewer notes

### Mechanism

disburse (PrivacyPoolClear.sol lines 303-333) is onlyRelayer (line 311; modifier 231-234 requires msg.sender == RELAYER_ADDRESS) and requires whitelistEmployer[_senderAddress] (line 312). It checks a signature against the stored signer1 (line 316) and then verifyHash(keccak256(abi.encode(_nc)), _v[1], _r[1], _s[1]) == _senderAddress (lines 322-323); verifyHash (lines 245-255) is a plain ecrecover. After those checks it pulls _value from _senderAddress with safeTransferFrom (line 328) and inserts the leaves (lines 329-332). Under EIP-8151 ecrecover returns empty output for an account with real code (an EIP-7702 delegation still recovers), so verifyHash returns address(0); whitelistEmployer[address(0)] is false and every whitelisted employer is nonzero, so disburse reverts before any token moves. Only the relayer can send disburse, and the employer's tokens go to the pool, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. At the block the relayer 0x2a385426fb84b1948dbd9e3fafcb28fe23c9b8ee has no code and is not a whitelisted employer; the owner 0x53127719c4a3e24aeaa751a6e76055140db80593 is a whitelisted employer with an EIP-7702 delegation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verifyHash calls ecrecover directly (line 254), and neither isValidSignature selector is in the runtime code.
- Ruled out: an empty recovery that passes: ecrecover returns address(0) for an account with real code, and whitelistEmployer(address(0)) is false at the block, so the whitelist require (line 312) reverts before the employer compare (line 323).
- Ruled out: a fixed gas amount: verifyHash forwards all gas to ecrecover (line 254); the dossier has no replay and no transaction is cited, so no sender gas limit applies.
- Ruled out: a signature rechecked later: disburse checks the employer's signature in the same call that pulls the tokens (lines 322-328); nothing is stored.
- Ruled out: a direct call by the employer for the same act: shield (lines 335-347) is onlyRelayer and takes any senderAddress with no signature, so the relayer can still pull a sender's tokens in after approval, but the employer cannot call it itself.
- Ruled out: the stored signer1: withdraw (lines 257-300, line 276) and disburse's first check (line 316) compare a recovery with signer1, which only the owner can replace (setSigner1, lines 240-242); that is a stored-signer issue, separate from this employer-signature notice.
- Ruled out: a closed path: the relayer and owner are set at the block; whitelistEmployer(owner) is true, whitelistEmployer(relayer) is false, and the tree holds 16 leaves at level 0.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's sender ruling of 2026-12-23: the relayer sends the call and is paid nothing, so it stays no-vouch.
