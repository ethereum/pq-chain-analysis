---
id: entrylogic-2ef5513e-rotate-signer-before-migrating
format: 2
title: Bridge entry stops taking transfers if its fee signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The fee signer's key breaks the check only if its account moves to real code, and a multisig can
  replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ef5513ed9c44ddff9ff10b5120426cabd27c49d'
  name: EntryLogic
  code: verified
  code_url: https://etherscan.io/address/0x90d4d7753a5d7d623f25927b4d30ff34b9246551#code
  proxy_of: '0x90d4d7753a5d7d623f25927b4d30ff34b9246551'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9c968a4007979040a2c3dbcdbc8e78bb2d0a4ad2'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 903
impact: liveness
action: Replace the fee signer with setFeeSigner before the fee service's key moves its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x90d4d7753a5d7d623f25927b4d30ff34b9246551'
  file: src/logic/EntryLogic.sol
  line: 238
  has: address recovered = ECDSA.recover(digest, feeQuote.signature);
  says: the fee quote's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x90d4d7753a5d7d623f25927b4d30ff34b9246551'
  file: src/logic/EntryLogic.sol
  lines:
  - 239
  - 241
  has: if (recovered != feeSigner) {
  says: the call reverts InvalidFeeSignature unless the recovered address equals the fee signer
  for:
  - evidence-1
  - justification
  - what
- id: getsigner
  source: '0x90d4d7753a5d7d623f25927b4d30ff34b9246551'
  file: src/logic/EntryLogic.sol
  line: 199
  has: address feeSigner = fc.getFeeSigner();
  says: the fee signer is read from the FeeCollector
  for:
  - evidence-1
  - what
- id: entry
  source: '0x90d4d7753a5d7d623f25927b4d30ff34b9246551'
  file: src/logic/EntryLogic.sol
  line: 419
  has: _validateFeeQuote(fc, targetChain, tokenTargetAddress, payloadTargetAddress, tokenId, amount, payload, feeQuote);
  says: emitMessage checks the fee quote before moving funds
  for:
  - evidence-1
  - what
- id: service
  source: '0x90d4d7753a5d7d623f25927b4d30ff34b9246551'
  file: src/logic/EntryLogic.sol
  line: 62
  has: Fee quote parameters signed by the fee service.
  says: the fee quote is signed by the bridge's fee service
  for:
  - action
  - what
- id: escrow
  source: '0x90d4d7753a5d7d623f25927b4d30ff34b9246551'
  file: src/logic/EntryLogic.sol
  line: 687
  has: IERC20(tokenAddress).safeTransferFrom(msg.sender, escrowAddress, amount);
  says: the funds bridged are the users' own, moved from the caller to escrow
  for:
  - whose
- id: fc-slot
  storage: '0x2ef5513ed9c44ddff9ff10b5120426cabd27c49d'
  slot: 4
  is: '0xa42011b424b5bfd6781e16c5cf72d2f0873754bf'
  says: the proxy's FeeCollector is 0xa420...54bf
  for:
  - evidence-2
  - what
- id: signer
  call: '0xa42011b424b5bfd6781e16c5cf72d2f0873754bf'
  fn: getFeeSigner()(address)
  is: '0x80dff35ffb88ee93fa98bedb4063c9d6fd015895'
  says: the fee signer at the block is set, so validation is on
  for:
  - what
- id: signer-code
  code: '0x80dff35ffb88ee93fa98bedb4063c9d6fd015895'
  is: empty
  says: the fee signer has no code at the block
  for:
  - notes
- id: signer-before
  call: '0xa42011b424b5bfd6781e16c5cf72d2f0873754bf'
  fn: getFeeSigner()(address)
  is: '0x363cf5c721a69a6ca6506701f058cc6263e6f35d'
  at: 26405903
  says: the fee signer was another key at block 26,405,903, so it has been replaced
  for:
  - notes
- id: setter-selector
  selector: '0xa42011b424b5bfd6781e16c5cf72d2f0873754bf'
  fn: setFeeSigner(address)
  says: the FeeCollector has setFeeSigner
  for:
  - action
- id: setter
  call: '0xa42011b424b5bfd6781e16c5cf72d2f0873754bf'
  data: '0x7e1aa1780000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd4090073472f02d860e65f71f8b96d3ac236d3ce'
  is: 0x
  says: setFeeSigner succeeds when the Safe calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-denied
  call: '0xa42011b424b5bfd6781e16c5cf72d2f0873754bf'
  data: '0x7e1aa1780000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x8e4a23d6'
  says: setFeeSigner reverts Unauthorized for another caller
  for:
  - action
  - evidence-2
- id: safe-role
  call: '0x9047d3093777adb3cb3406ba4a18a65310f030b5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xcfef6bd9ede5a6d8ccb5fc1db17ad9ccc21dbf54908d71a8ec37efdbd56ed636'
  - '0xd4090073472f02d860e65f71f8b96d3ac236d3ce'
  is: true
  says: the Safe holds MANAGE_FEE_ROLE on the bridge's Authorization contract
  for:
  - what
- id: safe-threshold
  call: '0xd4090073472f02d860e65f71f8b96d3ac236d3ce'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs 3 of its owners
  for:
  - evidence-2
  - justification
  - what
- id: safe-owners
  call: '0xd4090073472f02d860e65f71f8b96d3ac236d3ce'
  fn: getOwners()(address[])
  is:
  - '0xb47c72b96e495383302c7780d76a42174dfd3bda'
  - '0x7b845a87e7b892b5e58ab0c2e0620719b367bef5'
  - '0x4379b2fb78fc84b03bb9ccc7bebdbc3e232081f7'
  - '0x325157bbf176640750d975dd1be69ec4178ce782'
  - '0x9977d8c8023c9bef000a516162171879198913f8'
  says: the Safe has 5 owners
  for:
  - notes
- id: safe-nonce
  call: '0xd4090073472f02d860e65f71f8b96d3ac236d3ce'
  fn: nonce()(uint256)
  is: 18
  says: the Safe has executed 18 transactions, so it is live
  for:
  - justification
- id: paused
  call: '0x9047d3093777adb3cb3406ba4a18a65310f030b5'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - notes
- id: auth-slot
  storage: '0x2ef5513ed9c44ddff9ff10b5120426cabd27c49d'
  slot: 0
  is: '0x9047d3093777adb3cb3406ba4a18a65310f030b5'
  says: the proxy's Authorization contract is 0x9047...30b5
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2ef5513e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: under EIP-8151 alone a real emitMessage with an EOA fee signer fails (tight sender
    gas limit), so ''nothing breaks unless the signer migrates'' is false; it should limit itself to the migration
    consequence; breaks-by-itself: a separate breaks-at-activation card (PQ-18, the sender''s gas limit, LOW) is
    missing for this address (the card was edited after this answer)'
- who: reader-59, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Highway Bridge entry: transfers need a fee quote signed by the stored fee signer, and a 3-of-5 Safe
    can replace that signer (setFeeSigner, backed by calls at the block), so moved from signer-upgrade-only to rotate-signer-before-migrating,
    INFORMATIONAL PQ-17. Reader correction on the refuter''s objection: the justification no longer says nothing
    breaks unless the signer migrates; the replay that fails under EIP-8151 is the sender-gas-limits card of this
    address (kept, LOW PQ-18).'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and compare (EntryLogic.sol:238-241) need the stored fee signer; setter and setter-denied show the 3-of-5 Safe can replace it"
  claims: "aa1640a43972d44820f13987f2ec90ea6f28c02c29a5fc0a343a5f253c86b916"
related: []
---

## What happens

Bridge transfers here need a fee quote signed with ECDSA by the fee service's key, which must match the stored fee signer. If that key's account moves to real code, transfers revert until the multisig that manages fees sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [_validateFeeQuote](https://etherscan.io/address/0x90d4d7753a5d7d623f25927b4d30ff34b9246551#code) recovers the quote's signer with ECDSA and reverts unless it equals the fee signer.
- The [fee settings](https://etherscan.io/address/0xa42011b424b5bfd6781e16c5cf72d2f0873754bf) accept a new fee signer from a 3-of-5 [multisig](https://etherscan.io/address/0xd4090073472f02d860e65f71f8b96d3ac236d3ce) and refuse other callers.

## Reviewer notes

### Mechanism

emitMessage, emitMessagePayload and emitMessageToken (EntryLogic, behind this EIP-1967 proxy) all call _validateFeeQuote. It reads the fee signer from the FeeCollector at proxy slot 4 (0xa420...54bf), returns early when that signer is zero (validation off), checks the fee token and the quote's ttl, builds the EIP-712 digest bound to msg.sender and the message, recovers with OpenZeppelin ECDSA.recover and reverts InvalidFeeSignature unless it equals the fee signer (lines 199-241). At the block the fee signer is 0x80df...5895 (no code, nonce 0); at block 26,405,903 it was 0x363c...f35d, the key the study saw recovered 209 times, so the key has been replaced recently. FeeCollector.setFeeSigner succeeds in an eth_call from Safe 1.4.1 0xd409...d3ce (threshold 3 of 5 owners, Safe nonce 18) and reverts Unauthorized for another caller; that Safe holds MANAGE_FEE_ROLE and DEFAULT_ADMIN_ROLE on the Authorization contract at proxy slot 0, and owns the ProxyAdmin. Other guards: whenNotPaused reads Authorization.paused(), false at the block (pause and unpause are DEFAULT_ADMIN_ROLE); the target chain must be active. Setting the fee signer to zero also turns the signature check off.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only: the fee signer is not fixed in the code; FeeCollector.setFeeSigner replaces it without an upgrade, callable by the Safe that holds MANAGE_FEE_ROLE (eth_call from the Safe succeeds, from 0x...dead reverts Unauthorized).
- Ruled out: an ERC-1271 path for a fee signer with code: _validateFeeQuote has only ECDSA.recover and an equality test (lines 238-241).
- Ruled out: path closed: Authorization.paused() is false at the block and the fee signer is set (non-zero), so the signed path is open.
- Ruled out: the fee signer already has code: 0x80df...5895 has no code at the block.
- Ruled out: replay 0x82b7743ef592e01bdb8557a992103293b395069d7f8371b731eaa2fbf82f355d fails under EIP-8151 although its signer 0x363c...f35d has no code; that is a gas-limit effect with nobody migrating, a separate sender-gas-limits row on this address, not this notice.
- Ruled out: project: the source names the EIP-712 domain 'Highway Bridge' but no line names the team itself, so project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
