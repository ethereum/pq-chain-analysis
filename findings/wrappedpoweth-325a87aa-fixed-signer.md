---
id: wrappedpoweth-325a87aa-fixed-signer
format: 2
title: WPOWETH deposits lock if its fixed relayer key moves to real code
status: candidate
severity: CRITICAL
justification: If the relayer migrates, later deposits can't be minted; no function replaces its key and no upgrade
  exists.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x325a87aabeaa1097011f4838d9152ba44e7f282b'
  name: WrappedPoWETH
  code: verified
  code_url: https://etherscan.io/address/0x325a87aabeaa1097011f4838d9152ba44e7f282b#code
  copies: 1
value:
  usd: 9
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Keep the relayer key's account free of real code; deploy a bridge with a replaceable relayer before moving
  it.
evidence_level: source
checks:
- id: recover
  source: '0x325a87aabeaa1097011f4838d9152ba44e7f282b'
  file: contracts/WrappedPoWETH.sol
  line: 104
  has: require(relayer == ECDSA.recover(stateRoot, signature));
  says: relayStateRoot accepts a root only if ECDSA recovers the relayer
  for:
  - evidence-1
  - justification
  - what
- id: store
  source: '0x325a87aabeaa1097011f4838d9152ba44e7f282b'
  file: contracts/WrappedPoWETH.sol
  line: 105
  has: stateRoots[blockNumber] = stateRoot;
  says: a root that passes is stored
  for:
  - evidence-1
  - what
- id: public
  source: '0x325a87aabeaa1097011f4838d9152ba44e7f282b'
  file: contracts/WrappedPoWETH.sol
  lines:
  - 99
  - 104
  has: ) public {
  says: relayStateRoot is public, with no check of the caller
  for:
  - what
- id: immutable
  source: '0x325a87aabeaa1097011f4838d9152ba44e7f282b'
  file: contracts/WrappedPoWETH.sol
  line: 22
  has: address public immutable relayer;
  says: the relayer is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x325a87aabeaa1097011f4838d9152ba44e7f282b'
  file: contracts/WrappedPoWETH.sol
  line: 45
  has: relayer = _relayer;
  says: the relayer is set in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: needroot
  source: '0x325a87aabeaa1097011f4838d9152ba44e7f282b'
  file: contracts/WrappedPoWETH.sol
  line: 52
  has: require(stateRoot != bytes32(0), "ERR_STATE_ROOT_NOT_AVAILABLE");
  says: a deposit contract storage root is proven only against a relayed state root
  for:
  - what
- id: needstorage
  source: '0x325a87aabeaa1097011f4838d9152ba44e7f282b'
  file: contracts/WrappedPoWETH.sol
  line: 69
  has: require(accountStorageRoot != bytes32(0), "ERR_STORAGE_ROOT_NOT_AVAILABLE");
  says: mint needs a storage root proven from a relayed state root
  for:
  - what
- id: noowner
  selector: '0x325a87aabeaa1097011f4838d9152ba44e7f282b'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - justification
- id: relayer
  call: '0x325a87aabeaa1097011f4838d9152ba44e7f282b'
  fn: relayer()(address)
  is: '0x3c35c56a1899b521cb1258747f750105e0de5aa6'
  says: the relayer key at the block
  for:
  - action
  - evidence-2
- id: relayercode
  code: '0x3c35c56a1899b521cb1258747f750105e0de5aa6'
  is: empty
  says: the relayer's account has no code at the block
  for:
  - action
  - evidence-2
- id: relayernonce
  nonce: '0x3c35c56a1899b521cb1258747f750105e0de5aa6'
  is: 0
  says: the relayer has sent no transaction on this chain
  for:
  - evidence-2
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-325a87aa, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: refuted
  note: 'disagree: severity: the card says unfixed third-party (depositors lose, no update path), so by the 2026-12-25
    ruling it is rated by the CRITICAL/HIGH rows, CRITICAL with no owner or upgrade, not INFORMATIONAL; justification:
    it justifies a notice while naming depositors, not the key holder, as the losers; it should say no update path
    and third parties'' deposits are left unmintable; impact: liveness understates it; PoW-chain deposits after
    the last relayed root cannot be minted (funds-locked unless the PoW (the card was edited after this answer)'
- who: reader-192, the reader who settled the row (also its author)
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: WrappedPoWETH mints for ETHPoW deposits proven against roots that one immutable relayer signed.
    The author had it INFORMATIONAL; the refuter objected and is right: depositors lose, not the key holder, and
    nothing updates the contract, so CRITICAL with funds-locked. I narrowed the text to deposits after the last
    stored root. It stays a candidate, because whether the ETHPoW contract refunds a deposit cannot be checked on
    Ethereum; I read no refund function there.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relayStateRoot, open to anyone, requires the immutable relayer's signature; mint needs a stored root; the refund on the other chain is left as a question"
  claims: "83a0e2a26a255fb39030d8cbc991160ffcb0935405a60ac47fed0991a0f9003d"
related: []
---

## What happens

This token mints WPOWETH for deposits proven against state roots signed by one relayer key fixed at deployment. Anyone submits them, and depositors can't make the relayer vouch: if its account takes real code, deposits after the last stored root can't be minted.

## Evidence

- [relayStateRoot](https://etherscan.io/address/0x325a87aabeaa1097011f4838d9152ba44e7f282b#code) stores a root only if ECDSA recovers the immutable relayer, set only in the constructor.
- The [relayer](https://etherscan.io/address/0x3c35c56a1899b521cb1258747f750105e0de5aa6) has no code and has sent no transaction on this chain.

## Reviewer notes

### Mechanism

relayStateRoot (WrappedPoWETH.sol, lines 99-107) is public with no caller check; it requires ECDSA.recover(stateRoot, signature) to equal the immutable relayer (line 104) and then stores the root (line 105). updateDepositContractStorageRoot (lines 50-59) needs a stored state root and proves the deposit contract's storage root against it; mint (lines 61-85) needs that storage root (line 69) and proves the deposit record. relayer is set only in the constructor (line 45) and the contract has no owner or setter. If the relayer's account takes real code, ECDSA.recover gets nothing back and reverts, so no new root is stored and deposits that need a new root cannot be minted. A depositor who submits the signature cannot make the relayer's account vouch; only the relayer sending its own transaction could. withdraw (lines 87-91) burns without a signature, so WPOWETH holders still exit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA 4.7.3 calls the ecrecover builtin, which forwards all gas.
- Ruled out: an ERC-1271 path or second key: relayStateRoot compares only with the immutable relayer (line 104).
- Ruled out: a setter or upgrade: the relayer is immutable (line 22), set only in the constructor (line 45); owner() is absent from the code.
- Ruled out: the key already unusable: the relayer has no code at the block.
- Ruled out: a rating as a notice: the depositor loses, not the key holder, and nothing can update the contract (the owner's ruling of 2026-12-25). Deposits under roots already stored can still be minted.
- Ruled out: use today: a public trace table lists 141 root relays, the last in block 15,796,458 (October 2022), and withdrawals up to block 24,065,689. The key is still the only way to relay a root.

### Questions

- Can a deposit on the ETHPoW chain be taken back when no new root is relayed? The deposit contract there has this same address. Read on 2026-12-26 through a public ETHPoW node, its code has deposit and withdraw functions but no refund, it is not paused and it holds 1,619 ETHW; no check here can read that chain.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
