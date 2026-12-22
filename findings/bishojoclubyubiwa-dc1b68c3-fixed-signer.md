---
id: bishojoclubyubiwa-dc1b68c3-fixed-signer
format: 2
title: Bishojo Club's signed mints fail if the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer takes real code; it is fixed, and minters who submit its signature cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc1b68c32b11a591f25184e331c7e7a08fe5ba5e'
  name: BishojoClubYubiwa
  code: verified
  code_url: https://etherscan.io/address/0xdc1b68c32b11a591f25184e331c7e7a08fe5ba5e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2c1f21b5ed95c698c6f264a8411acf8eaf927b02'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the signer's account takes real code, plan to mint for members from the owner's account, which needs
  no signature.
evidence_level: source
checks:
- id: imm
  source: '0xdc1b68c32b11a591f25184e331c7e7a08fe5ba5e'
  file: BishojoClubYubiwa.sol
  line: 40
  has: address private immutable defender;
  says: the signer is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: keyin
  bytecode: '0xdc1b68c32b11a591f25184e331c7e7a08fe5ba5e'
  has: 7f0000000000000000000000000a0a08541f16bd683e7aa1bf2ee0a8190876f13c
  says: the signer 0x0a0a0854 is written in the code
  for:
  - notes
- id: compare
  source: '0xdc1b68c32b11a591f25184e331c7e7a08fe5ba5e'
  file: BishojoClubYubiwa.sol
  lines:
  - 125
  - 128
  has: ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), signature) == defender
  says: the recovered signer must be the defender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: give
  source: '0xdc1b68c32b11a591f25184e331c7e7a08fe5ba5e'
  file: BishojoClubYubiwa.sol
  line: 130
  has: _safeMint(msg.sender, MINT_PER_WALLET);
  says: the pass goes to the caller
  for:
  - what
- id: phase
  source: '0xdc1b68c32b11a591f25184e331c7e7a08fe5ba5e'
  file: BishojoClubYubiwa.sol
  line: 118
  has: require(currentSaleCounter < phaseSaleMax, "This phase is over");
  says: a mint needs room in the phase
  for:
  - what
- id: reset
  source: '0xdc1b68c32b11a591f25184e331c7e7a08fe5ba5e'
  file: BishojoClubYubiwa.sol
  lines:
  - 78
  - 81
  has: phaseSaleMax = _phaseSaleMax;
  says: the owner starts a new phase
  for:
  - what
- id: owner
  source: '0xdc1b68c32b11a591f25184e331c7e7a08fe5ba5e'
  file: BishojoClubYubiwa.sol
  lines:
  - 109
  - 115
  has: _safeMint(_receiver, _mintAmount);
  says: the owner mints to any address without a signature
  for:
  - action
- id: cnt
  call: '0xdc1b68c32b11a591f25184e331c7e7a08fe5ba5e'
  fn: currentSaleCounter()(uint64)
  is: 1
  says: one pass was taken in this phase
  for:
  - evidence-2
  - what
- id: max
  call: '0xdc1b68c32b11a591f25184e331c7e7a08fe5ba5e'
  fn: phaseSaleMax()(uint64)
  is: 1
  says: the phase allows one
  for:
  - evidence-2
  - what
- id: sup
  call: '0xdc1b68c32b11a591f25184e331c7e7a08fe5ba5e'
  fn: totalSupply()(uint256)
  is: 2
  says: 2 passes exist
  for:
  - notes
- id: paused
  call: '0xdc1b68c32b11a591f25184e331c7e7a08fe5ba5e'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: resetcall
  call: '0xdc1b68c32b11a591f25184e331c7e7a08fe5ba5e'
  data: '0x64bd72d40000000000000000000000000000000000000000000000000000000000000064'
  from: '0x2c1f21b5ed95c698c6f264a8411acf8eaf927b02'
  is: 0x
  says: the owner's call that starts a new phase succeeds
  for:
  - what
- id: keycode
  code: '0x0a0a08541f16bd683e7aa1bf2ee0a8190876f13c'
  is: empty
  says: the signer has no code
  for:
  - notes
- id: used
  tx: '0xad3387fa32d706a411ced04a1907cf282b4136bfd52d90a711bf799ca07e2a38'
  to: '0xdc1b68c32b11a591f25184e331c7e7a08fe5ba5e'
  ok: true
  says: a signed mint of January 2023 went through
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dc1b68c3, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-201, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed'
- who: "reader-201"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Refuter agreed"
  claims: "d67686053442b1c5342a17d02d93a1b554ce78594776898c6babff0f7841b3e6"
related: []
---

## What happens

This contract mints a club pass to a caller who submits a signature of one key, fixed at deployment. The signed mint is dormant: its phase of one pass is used up, and the owner can start another. If the key's account has real code then, signed mints fail: members cannot make it vouch.

## Evidence

- [mint](https://etherscan.io/address/0xdc1b68c32b11a591f25184e331c7e7a08fe5ba5e#code) reverts unless the signature recovers to the immutable defender.
- [One signed mint](https://etherscan.io/tx/0xad3387fa32d706a411ced04a1907cf282b4136bfd52d90a711bf799ca07e2a38) went through in January 2023; the [phase](https://etherscan.io/address/0xdc1b68c32b11a591f25184e331c7e7a08fe5ba5e#readContract) allows no more.

## Reviewer notes

### Mechanism

mint (BishojoClubYubiwa.sol lines 117-133) needs the contract unpaused, room in the current phase and under the cap, one mint for each wallet, a hash over the caller and the next token id, and a signature over it that OpenZeppelin's ECDSA recovers to defender (126). defender is immutable (40), described as OpenZeppelin Defender's relayer. An empty recovery reverts in the library. The minter is the caller, so the signer cannot send the mint for it and the minter cannot make the signer vouch: third-party.

State: dormant. currentSaleCounter and phaseSaleMax are both 1. The owner, an account without code that has sent 620 transactions, can call resetPhase (78-81), which succeeds from it at the block. 2 of 690 passes exist. The owner can also mint to any address without a signature (102-115).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: only the recovered address is compared.
- Ruled out: a setter or upgrade for the key: defender is immutable; not a proxy.
- Ruled out: closed for good: the phase is reset by the owner, the contract is not paused and 688 passes are left.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that uses it.
- Ruled out: a fixed gas amount: the recovery forwards all gas.
- Ruled out: payment: mint takes none.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
