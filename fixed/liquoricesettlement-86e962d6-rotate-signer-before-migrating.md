---
id: liquoricesettlement-86e962d6-rotate-signer-before-migrating
format: 2
title: Liquorice settlement's own signature check refuses makers with real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a maker moves its account to real code; the allowlist's manager can add another maker
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86e962d69498fdbaf4b0cc5ce79ff431a7dc51ec'
  name: LiquoriceSettlement
  project: liquorice
  code: verified
  code_url: https://etherscan.io/address/0x86e962d69498fdbaf4b0cc5ce79ff431a7dc51ec#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a maker's new ECDSA key with addMaker before that maker's account moves to real code.
evidence_level: source
checks:
- id: valid
  source: '0x86e962d69498fdbaf4b0cc5ce79ff431a7dc51ec'
  file: src/contracts/settlement/LiquoriceSettlement.sol
  lines:
  - 235
  - 242
  has: if (AUTHENTICATOR.isMaker(recoveredSigner)) {
  says: isValidSignature returns the magic value only when the recovered address is a maker
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x86e962d69498fdbaf4b0cc5ce79ff431a7dc51ec'
  file: src/contracts/settlement/Signing.sol
  line: 483
  has: address signer = ECDSA.recover(_hash, _signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x86e962d69498fdbaf4b0cc5ce79ff431a7dc51ec'
  file: src/contracts/settlement/Signing.sol
  lines:
  - 465
  - 468
  has: IERC1271(_validationAddress).isValidSignature(_hash, _signature.signatureBytes) != _EIP1271_MAGICVALUE
  says: validateSignature can ask the named address by ERC-1271
  for:
  - evidence-2
- id: maker
  source: '0x86e962d69498fdbaf4b0cc5ce79ff431a7dc51ec'
  file: src/contracts/settlement/Signing.sol
  line: 510
  has: validateSignature(_signer, orderHash, _makerSignature);
  says: the maker's order signature goes through validateSignature
  for:
  - evidence-2
- id: auth
  call: '0x86e962d69498fdbaf4b0cc5ce79ff431a7dc51ec'
  fn: AUTHENTICATOR()(address)
  is: '0x7CD723CDD11773aA80B21748A0C6f411e93AeBee'
  says: the authenticator that keeps the maker allowlist
  for:
  - action
  - what
- id: addmaker
  selector: '0x7cd723cdd11773aa80b21748a0c6f411e93aebee'
  fn: addMaker(address)
  says: the authenticator has addMaker(address)
  for:
  - action
  - justification
- id: notmanager
  call: '0x7cd723cdd11773aa80b21748a0c6f411e93aebee'
  data: '0xd4ec1fc20000000000000000000000000000000000000000000000000000000000001234'
  from: '0x0000000000000000000000000000000000004321'
  reverts_with: '0xc0b2335a'
  says: addMaker reverts with OnlyManager for a caller without the manager role
  for:
  - action
  - justification
- id: mgr
  call: '0x7cd723cdd11773aa80b21748a0c6f411e93aebee'
  data: '0xd4ec1fc20000000000000000000000000000000000000000000000000000000000001234'
  from: '0x000438801500c89e225e8d6cb69d9c14dd05e000'
  is: 0x
  says: addMaker succeeds when called by the ACL manager's admin, which holds the manager role
  for:
  - action
  - justification
- id: role
  call: '0x8c9dc23cbd4fdee6688c5fb6ddfa543f7a5b75f8'
  fn: isManagerRole(address)(bool)
  args:
  - '0x000438801500c89e225e8d6cb69d9c14dd05e000'
  is: true
  says: the ACL manager lists 0x00043880... as a manager
  for:
  - action
  - justification
- id: mgrnonce
  nonce: '0x000438801500c89e225e8d6cb69d9c14dd05e000'
  is: 242
  says: the manager account has sent transactions
  for:
  - action
  - justification
- id: repo
  call: '0x86e962d69498fdbaf4b0cc5ce79ff431a7dc51ec'
  fn: REPOSITORY()(address)
  is: '0x8c9dC23cbD4fDEE6688c5fb6ddfA543F7A5b75f8'
  says: this settlement's repository
  for:
  - what
- id: current
  call: '0x8c9dc23cbd4fdee6688c5fb6ddfa543f7a5b75f8'
  fn: settlement()(address)
  is: '0x0448633eb8B0A42EfED924C42069E0DcF08fb552'
  says: the repository names another, newer settlement
  for:
  - what
- id: team
  source: '0x86e962d69498fdbaf4b0cc5ce79ff431a7dc51ec'
  file: src/contracts/settlement/Signing.sol
  line: 15
  has: Liquorice settlement
  says: the verified source names Liquorice
  for:
  - project
- id: maker-listed
  call: '0x7cd723cdd11773aa80b21748a0c6f411e93aebee'
  fn: isMaker(address)(bool)
  args:
  - '0xf090067f428da9791877e823b565363606094810'
  is: true
  says: 0xf090…4810 is one of the makers on the allowlist
  for:
  - what
- id: maker-code
  code: '0xf090067f428da9791877e823b565363606094810'
  is: empty
  says: that maker's account has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-86e962d6, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An older Liquorice settlement whose own isValidSignature counts only makers recovered by ECDSA; a
    live manager can add a new maker key. The reader answered the author''s questions from the logs: ten makers,
    no removal, no call from block 25,400,000 on. PQ-17, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature accepts only an ECDSA-recovered allowlisted maker; trades can still ask a maker by ERC-1271; a live manager adds keys; the registry names another settlement."
  claims: "b6d978071f69ee72d98793da6277d324958eb8c3c8390f2f54cc1bad0d5a868c"
related: []
---

## What happens

This Liquorice settlement answers ERC-1271 for itself: it accepts a signature only if ECDSA recovers a maker on its allowlist. A maker that moves its account to real code stops counting there; an EIP-7702 delegation keeps working. Liquorice's registry names another address as its settlement.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x86e962d69498fdbaf4b0cc5ce79ff431a7dc51ec#code) recovers the signer with ECDSA and returns the magic value only if the authenticator lists it as a maker.
- [validateSignature](https://etherscan.io/address/0x86e962d69498fdbaf4b0cc5ce79ff431a7dc51ec#code) takes EIP-712, eth_sign or an ERC-1271 call to the maker, so trades go on for a maker whose code answers ERC-1271.

## Reviewer notes

### Mechanism

isValidSignature (LiquoriceSettlement.sol, lines 235-242) calls recoverSignature (Signing.sol 482-486, OpenZeppelin ECDSA.recover, Solidity ecrecover with all gas forwarded) and returns the ERC-1271 magic value only when AUTHENTICATOR.isMaker(recovered) is true; there is no ERC-1271 or code-size branch for a maker with code. The authenticator (immutable 0x7cd723cd..., read at the block) keeps the maker allowlist; its addMaker reverts with OnlyManager for an ordinary caller and succeeds in a call from 0x00043880...e000, which the ACL manager 0x8c9dc23c... (the settlement's REPOSITORY, which the authenticator also points to) reports as holding the manager role; that account has no code and nonce 242. The trade paths settle, settleWithPermitsSignatures and settleSingle* check the maker named in the call through validateSignature (Signing.sol 446-472), which offers an ERC-1271 call to that address. The same contract 0x8c9dc23c... answers settlement() with 0x0448633e..., another settlement on the same authenticator and repository; its functions have no pause and stay callable. The authenticator's MakerAdded logs name ten makers and no MakerRemoved exists (XATU, blocks 21,000,000 to 26,439,000).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the trade paths: validateSignature accepts signature type EIP1271 for the same maker address (Signing.sol 465-468), and a taker can also call as effectiveTrader without a signature (Signing.sol 512-516, 546-550).
- Ruled out: a break with nobody migrating: the recovery is Solidity's ecrecover in OpenZeppelin ECDSA with all gas forwarded (ECDSA.sol 148), no fixed gas.
- Ruled out: an implementation behind proxies: the tool read no proxy slots and no DELEGATECALL; the address runs its own constructor-set immutables (AUTHENTICATOR, REPOSITORY, BALANCE_MANAGER answer at the block). The dossier lists no copies.
- Ruled out: the other settlement 0x0448633eb8b0a42efed924c42069e0dcf08fb552 is a separate deployment with its own review row; it is not a copy of this address.
- Ruled out: holdings: the tool read no ETH and zero balances of the priced tokens; unpriced tokens were not read, so the card makes no claim about what the address holds.
- Ruled out: a use today: this settlement has emitted no log in blocks 21,000,000 to 26,439,000 and got no call from block 25,400,000 on (XATU), so no contract is shown to ask its isValidSignature; it stays callable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
