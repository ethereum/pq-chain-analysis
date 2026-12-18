---
id: estate-d3b125b0-rotate-signer-before-migrating
format: 2
title: 'Estate: replace the whitelist admin before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the admin moves its account to real code, and the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3b125b04eb96e78542a8adaacf12831da10895e'
  name: Estate
  code: verified
  code_url: https://etherscan.io/address/0xd3b125b04eb96e78542a8adaacf12831da10895e#code
  copies: 2
  family: 7046c596a4a6a45584d4b71906cec222
  upgradeable: 'no'
  admin: '0x30b8015fe8b9b562044d8454dfef2b9d2684c6da'
value:
  usd: 36
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the whitelist admin with setWLAdmin before moving its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd3b125b04eb96e78542a8adaacf12831da10895e'
  file: contracts/Estate.sol
  line: 134
  has: data.toEthSignedMessageHash().recover(signature) == signerAddress;
  says: _isvalidsig recovers a signer with ECDSA and compares it with the address it is given
  for:
  - evidence-1
  - justification
  - what
- id: use
  source: '0xd3b125b04eb96e78542a8adaacf12831da10895e'
  file: contracts/Estate.sol
  line: 192
  has: whitelistAdmin
  says: privateMint passes the stored whitelistAdmin as the expected signer
  for:
  - what
- id: no-1271
  bytecode: '0xd3b125b04eb96e78542a8adaacf12831da10895e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd3b125b04eb96e78542a8adaacf12831da10895e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd3b125b04eb96e78542a8adaacf12831da10895e'
  file: contracts/Estate.sol
  line: 303
  has: function setWLAdmin(address _whitelistAdmin) external onlyOwner {
  says: setWLAdmin replaces the whitelist admin and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd3b125b04eb96e78542a8adaacf12831da10895e'
  fn: whitelistAdmin()(address)
  is: '0x8ced808ecfaadffea2930826fd556d81943b2ef2'
  says: the whitelist admin is 0x8ced808ecfaadffea2930826fd556d81943b2ef2 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8ced808ecfaadffea2930826fd556d81943b2ef2'
  is: empty
  says: 'the admin''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0xd3b125b04eb96e78542a8adaacf12831da10895e'
  fn: owner()(address)
  is: '0x30b8015fe8b9b562044d8454dfef2b9d2684c6da'
  says: the owner is 0x30b8015fe8b9b562044d8454dfef2b9d2684c6da at the block
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: owner-code
  code: '0x30b8015fe8b9b562044d8454dfef2b9d2684c6da'
  is: empty
  says: the owner's account has no code, so a key can call setWLAdmin
  for:
  - justification
  - what
- id: sale
  call: '0xd3b125b04eb96e78542a8adaacf12831da10895e'
  fn: WLSaleActive()(bool)
  is: true
  says: the whitelist sale is active at the block
  for:
  - evidence-3
- id: withdraw
  source: '0xd3b125b04eb96e78542a8adaacf12831da10895e'
  file: contracts/Estate.sol
  line: 345
  has: function withdraw() external onlyOwner {
  says: the owner withdraws the sale proceeds held by the contract
  for:
  - whose
- id: sale-on
  call: '0xd3b125b04eb96e78542a8adaacf12831da10895e'
  fn: WLSaleActive()(bool)
  is: true
  says: the whitelist sale flag is still on
  for:
  - what
- id: supply
  call: '0xd3b125b04eb96e78542a8adaacf12831da10895e'
  fn: totalSupply()(uint256)
  is: '2'
  says: only 2 tokens exist of 8888
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d3b125b0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3 / What happens: the card shows the sale as on but never says the contract is dormant:
    2 of 8888 minted, last call 9 Aug 2022 (a test setup). Say so, and that the owner could restart it, as the dormancy
    rule requires. (the card was edited after this answer)'
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Estate: its whitelist mint (privateMint) checks an ECDSA signature against the stored whitelist
    admin (no code, no ERC-1271); the owner replaces it with setWLAdmin first. A migration notice (PQ-17), re-rated
    from the old LOW to INFORMATIONAL. The refuter objected that the card did not say the contract is dormant (2
    of 8,888 tokens exist, sale flag still on, owner live): the reader added ''dormant, but the owner can restart
    it'' with the refuter''s checks, without a date (no state check backs one). The study''s second code hash could
    not be resolved to an address.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privateMint checks _isvalidsig (Estate.sol:134, ECDSA recover == whitelistAdmin), no ERC-1271, setWLAdmin onlyOwner (line 303); adminMint/publicMint are other acts."
  claims: "81e4dc06d05702b7db53ef3041c26e7fdc2bae957be89862fc326de7e69314a3"
related: []
---

## What happens

Estate's whitelist mint takes an ECDSA signature from a stored admin. If that account takes real code, its signatures are refused; a 7702 delegation still works. The owner can replace the admin. Only 2 of 8,888 tokens exist and the sale flag is on: dormant, but the owner can restart it.

## Evidence

- [_isvalidsig](https://etherscan.io/address/0xd3b125b04eb96e78542a8adaacf12831da10895e#code) recovers the signature with ECDSA and compares it with the stored admin; the code never asks that account.
- [setWLAdmin](https://etherscan.io/address/0xd3b125b04eb96e78542a8adaacf12831da10895e#code) changes the admin; only the owner can call it.
- The admin at the block is [0x8ced…2ef2](https://etherscan.io/address/0x8ced808ecfaadffea2930826fd556d81943b2ef2), an account without code; the whitelist sale is on.

## Reviewer notes

### Mechanism

privateMint (contracts/Estate.sol, lines 161-195) requires _isvalidsig over keccak(contract, caller, option) against whitelistAdmin. _isvalidsig (line 134) recovers with ECDSA and compares with the stored address; neither isValidSignature selector is in the code, so that account is never asked. setWLAdmin (line 303) writes whitelistAdmin, onlyOwner. Under EIP-8151 the recovery returns no address for an account with real code, so privateMint reverts until the owner names a new admin; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for an admin with code: neither selector is in the code, and _isvalidsig has no such branch.
- Ruled out: Another path to the same act: publicMint needs no signature but only works when the owner opens the public sale (publicSaleActive is false at the block); the owner can also adminMint without any signature.
- Ruled out: The same key gates nothing else: whitelistAdmin is read only in privateMint; upgrades and withdrawals belong to the owner (the contract is not upgradeable).
- Ruled out: Dormancy: not shown. totalSupply is 2 at blocks 26,300,000 and 26,438,999, but a mint of the whitelist sale could still come; the sale is on at the block. A recovery of this admin's address by this contract is on record in 2022 (block 15,288,011).
- Ruled out: The only other address running this code was not read here; the study counts 2 addresses with this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
