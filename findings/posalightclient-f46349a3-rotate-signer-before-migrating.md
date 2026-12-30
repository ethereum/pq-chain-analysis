---
id: posalightclient-f46349a3-rotate-signer-before-migrating
format: 2
title: Darwinia light client stops importing if three relayers take real code
status: confirmed
severity: INFORMATIONAL
justification: Imports and set changes stop if three relayers take real code and cannot vouch; users cannot make
  them.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  name: POSALightClient
  code: verified
  code_url: https://etherscan.io/address/0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Replace a relayer's key with swap_relayer, signed by three relayers, before that relayer's account takes
  real code.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: ecdsa
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 464
  has: current = ECDSA.recover(dataHash, signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - what
- id: zero
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 166
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a signature recovered as the zero address reverts
  for:
  - evidence-1
  - justification
  - what
- id: signers
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 465
  has: require(current > last && relayers[current] != address(0) && current != SENTINEL, "!signer");
  says: each signer must be a listed relayer, in ascending order
  for:
  - evidence-1
  - what
- id: count
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 459
  has: require(signatures.length >= requiredSignatures, "signatures");
  says: at least the threshold number of signatures is required
  for:
  - what
- id: import-check
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 538
  has: _check_relayer_signatures(commitment_hash, signatures);
  says: the import checks the relayers' signatures
  for:
  - what
- id: import-fn
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 529
  has: function import_message_commitment(
  says: the import takes the commitment and its signatures as arguments
  for:
  - what
- id: upd-add
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 307
  has: _verify_relayer_signatures(ADD_RELAYER_SIG,
  says: add_relayer checks the current set's signatures first
  for:
  - what
- id: upd-remove
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 334
  has: _verify_relayer_signatures(REMOVE_RELAYER_SIG,
  says: remove_relayer checks the current set's signatures first
  for:
  - what
- id: upd-swap
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 363
  has: _verify_relayer_signatures(SWAP_RELAYER_SIG,
  says: swap_relayer checks the current set's signatures first
  for:
  - action
  - what
- id: upd-threshold
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 377
  has: _verify_relayer_signatures(CHANGE_THRESHOLD_SIG,
  says: change_threshold checks the current set's signatures first
  for:
  - what
- id: nonce-src
  source: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  file: POSALightClient.sol
  line: 429
  has: nonce++;
  says: the nonce rises only after a signed update passes
  for:
  - notes
- id: relayers
  call: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  fn: get_relayers()(address[])
  is:
  - '0x953d65e6054b7eb1629f996238c0aa9b4e2dbfe9'
  - '0x7c9b3d4cfc78c681b7460acde2801452aef073a9'
  - '0x717c38fd5fdecb1b105a470f861b33a6b0f9f7b8'
  - '0x3e25247cff03f99a7d83b28f207112234fee73a6'
  - '0x2eabe5c6818731e282b80de1a03f8190426e0dd9'
  says: the relayer set is these five addresses
  for:
  - action
  - evidence-2
  - what
- id: threshold
  call: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  fn: get_threshold()(uint256)
  is: 3
  says: three signatures are required
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonce0
  call: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  fn: nonce()(uint256)
  is: 0
  says: 'the nonce is 0: no signed update has run'
  for:
  - evidence-2
- id: newest
  call: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  fn: block_number()(uint256)
  is: 13383660
  says: the newest imported Darwinia block is 13,383,660
  for:
  - evidence-2
- id: owner-reverts
  call: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  fn: owner()(address)
  reverts: true
  says: 'owner() reverts: the contract has no owner function'
  for:
  - notes
- id: sel-1271
  selector: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: no ERC-1271 selector is in the code
  for:
  - notes
- id: sel-legacy
  selector: '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  fn: isValidSignature(bytes,bytes)(bytes4)
  absent: true
  says: no legacy ERC-1271 selector is in the code
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code, unless its own code vouches for that
    signature
  for:
  - evidence-3
  - justification
  - what
- id: code-1
  code: '0x953d65e6054b7eb1629f996238c0aa9b4e2dbfe9'
  is: empty
  says: relayer 0x953d has no real code
  for:
  - notes
- id: code-2
  code: '0x7c9b3d4cfc78c681b7460acde2801452aef073a9'
  is: empty
  says: relayer 0x7c9b has no real code
  for:
  - notes
- id: code-3
  code: '0x717c38fd5fdecb1b105a470f861b33a6b0f9f7b8'
  is: empty
  says: relayer 0x717c has no real code
  for:
  - notes
- id: code-4
  code: '0x3e25247cff03f99a7d83b28f207112234fee73a6'
  is: empty
  says: relayer 0x3e25 has no real code
  for:
  - notes
- id: code-5
  code: '0x2eabe5c6818731e282b80de1a03f8190426e0dd9'
  is: empty
  says: relayer 0x2eab has no real code
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f46349a3, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-202, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: POSALightClient (verified, not a proxy): import_message_commitment and the four set-change functions
    require threshold (3 of 5) ECDSA signatures from listed relayers (lines 459-466, 538); the set changes only
    by signatures of the current set (swap_relayer lines 363-366, nonce line 429); no owner, no upgrade, no ERC-1271.
    At the block five relayers all have no code, threshold 3, nonce 0, block_number 13,383,660, 0 ETH and no priced
    tokens. Users who submit roots cannot make a relayer vouch: unfixed third-party, INFORMATIONAL, impact liveness.
    Issue moved from fixed-signer to rotate-signer-before-migrating because the relayer set is stored and replaced
    by a quorum of the current set, not fixed in code. Refuter agreed; settled moved.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: import_message_commitment and set changes check ECDSA signatures from the relayer set (threshold 3 of 5), with no ERC-1271 or owner; the set changes only by signatures of the current set, so users submitting roots lose and cannot make a relayer vouch: unfixed: third-party is right."
  claims: "4c8bf3369f3b23d0e4f3c033dc4d12305588dfbf43c889d835ef8d5a99946092"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The reader search names DarwiniaMessageVerifier for lane 0x4e210866, and the token bridge behind that lane has moved to a newer one."
  claims: "4338243341c2bb3025eaa0d51af9c08ec6b6583c840161a7ae91b2550d01ca69"
related: []
---

## What happens

A root is imported only when three of five relayers sign it with ECDSA. A relayer with real code fails that check unless its own code vouches for the signature. If three relayers have real code and no vouch, no root or set change can pass. Users who submit a root cannot make a relayer vouch.

## Evidence

- [Source](https://etherscan.io/address/0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19#code): a zero recovery reverts (line 166), and only listed relayers count (line 465).
- [Relayer set](https://etherscan.io/address/0xf46349a32ca70c0b9ffbd19937fb1623e7f3db19#readContract): five relayers, threshold 3, nonce 0, so no change has run; newest imported Darwinia block 13,383,660.
- [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md): real code returns nothing, unless its own code vouches for that signature.

## Reviewer notes

### Mechanism

import_message_commitment (lines 529-544) hashes the commitment, requires its nonce to equal the set's nonce (536), and calls _check_relayer_signatures (538). That requires at least threshold signatures (459), reads the first threshold of them, recovers each with ECDSA (464) and requires each signer to be a relayer, in ascending order (465). ECDSA.recover reverts when ecrecover returns the zero address (line 166 of the ECDSA library). The set changes only through add_relayer, remove_relayer, swap_relayer and change_threshold (lines 298-379); each checks the current set's signatures first (307, 334, 363, 377), then nonce++ (429). Reading the whole file, no other line writes the relayers, the threshold or the nonce outside the constructor. At block 26,438,999: five relayers, all with empty code, threshold 3, nonce 0, owner() reverts, newest imported block 13,383,660, 0 ETH. With three relayers unable to sign, two remain against a threshold of three, so no root and no change can pass. The amended text lets a signer's own code vouch for one signature inside the transaction that uses it; the users who submit a root do not control a relayer's code, so the loss falls on them.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): DarwiniaMessageVerifier 0x16328222, for the lane 0x4e210866; the token bridge behind that lane has moved to a newer one. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a relayer with code: neither isValidSignature selector (0x1626ba7e or the legacy 0x20c13b0b) is in the code, and the recovery is ECDSA only (sel-1271, sel-legacy).
- Ruled out: Owner or upgrade path: owner() reverts at the block (owner-reverts), and the facts show no proxy slot.
- Ruled out: Direct update by a caller: each of the four update functions checks the current set's signatures before it changes anything (upd-add, upd-remove, upd-swap, upd-threshold).
- Ruled out: Relayers with real code now: none. All five relayers have empty code at the block (code-1 to code-5), so the failure is not live yet.
- Ruled out: Fixed gas on the recovery (line 165): the ecrecover call forwards the gas left, as Solidity's builtin does, so no fixed amount applies.
- Ruled out: Value: 0 ETH at the block (eth-balance). No token balance is claimed on the card.
- Ruled out: Signature checked later on chain: no. The relayers' signatures are checked in the same call that imports the root (line 538), not by a later check, so this is not a rated signature finding.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: its readers named from a search; the rating stays (#6070).
