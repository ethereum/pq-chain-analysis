---
id: token-fcb5df42-fixed-signer
format: 2
title: METH claims stop and claimers lose their payment if boss takes real code
status: confirmed
severity: CRITICAL
justification: Claims need the fixed key's signature; if that key takes real code, claimers lose their payment and
  cannot vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0xfcb5df42e06a39e233dc707bb3a80311efd11576#code
  copies: 1
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  basis: held
activity: {}
impact: funds-loss
unfixed: third-party
action: Keep the boss account free of real code while claims are used; only a new deployment can replace the signer.
evidence_level: source
checks:
- id: boss-decl
  source: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  file: Token.sol
  line: 20
  has: address public boss = 0x6847ABF4B740DB5cE169D1653B30fd087E9F6047;
  says: boss is initialized to 0x6847...6047 in its declaration
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: claim-fn
  source: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  file: Token.sol
  line: 68
  has: function claim(address claimer, bytes32 r,bytes32 s,uint8 v,string glump, uint256 value) public payable returns
    (string) {
  says: claim takes the signature, claimer and value and is payable
  for:
  - evidence-1
  - what
- id: hash
  source: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  file: Token.sol
  line: 71
  has: var chash = keccak256(abi.encodePacked(value,claimer,glump));
  says: the signed hash covers value, claimer and glump
  for:
  - evidence-1
  - what
- id: pay
  source: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  file: Token.sol
  line: 74
  has: boss.transfer(msg.value);
  says: claim sends the sent ETH to boss before the signature check
  for:
  - justification
  - what
- id: threshold
  source: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  file: Token.sol
  line: 76
  has: if(msg.value >= 1e16){
  says: a claim needs at least 0.01 ETH sent with it
  for:
  - what
- id: recover
  source: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  file: Token.sol
  line: 80
  has: if(ecrecover(chash, v, r, s) == boss){
  says: the recovered address must equal boss
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  file: Token.sol
  lines:
  - 83
  - 90
  has: balanceOf[claimer] += howmany;
  says: on a match claim records the hash and mints value times 1e5 to claimer and caller
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: supply-init
  source: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  file: Token.sol
  line: 19
  has: uint256 public totalSupply = 0;
  says: totalSupply starts at zero
  for:
  - evidence-3
- id: whole
  source: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  file: Token.sol
  lines:
  - 9
  - 120
  has: contract Token {
  says: the whole source writes boss only in its declaration; no setter, owner, pause or upgrade exists
  for:
  - action
  - evidence-2
  - justification
  - what
- id: boss-slot
  storage: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  slot: '0x6'
  is: '0x0000000000000000000000006847abf4b740db5ce169d1653b30fd087e9f6047'
  says: storage slot 6 holds boss 0x6847...6047 at the block
  for:
  - action
  - evidence-2
  - what
- id: boss-call
  call: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  fn: boss()(address)
  is: '0x6847abf4b740db5ce169d1653b30fd087e9f6047'
  says: the boss getter returns 0x6847...6047 at the block
  for:
  - notes
- id: no-setter
  selector: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  fn: setSigner(address)
  absent: true
  says: the runtime has no setSigner(address) function
  for:
  - action
  - evidence-2
- id: no-setboss
  selector: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  fn: setBoss(address)
  absent: true
  says: the runtime has no setBoss(address) function
  for:
  - action
  - evidence-2
- id: no-owner
  selector: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  fn: owner()
  absent: true
  says: the runtime has no owner() function
  for:
  - action
  - admin
  - evidence-2
- id: no-upgrade
  selector: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  fn: upgradeTo(address)
  absent: true
  says: the runtime has no upgradeTo(address) function
  for:
  - action
  - evidence-2
- id: no-1271
  selector: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime has no ERC-1271 isValidSignature function
  for:
  - notes
- id: impl-slot
  storage: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is zero at the block
  for:
  - action
  - admin
  - evidence-2
- id: admin-slot
  storage: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0'
  says: the EIP-1967 admin slot is zero at the block
  for:
  - action
  - admin
- id: boss-code
  code: '0x6847abf4b740db5ce169d1653b30fd087e9f6047'
  is: empty
  says: the boss account has no code at the block
  for:
  - evidence-3
- id: boss-nonce
  nonce: '0x6847abf4b740db5ce169d1653b30fd087e9f6047'
  is: 54
  says: the boss account has sent 54 transactions
  for:
  - evidence-3
- id: supply
  call: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  fn: totalSupply()(uint256)
  is: '470570852037200000'
  says: totalSupply is 470570852037200000 at the block
  for:
  - evidence-3
- id: symbol
  call: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  fn: symbol()(string)
  is: METH
  says: the token symbol is METH
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: token-balance
  call: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  is: '0'
  says: the contract holds none of its own METH at the block
  for:
  - notes
- id: code
  code: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  is: contract
  bytes: 5279
  says: the address runs 5,279 bytes of code itself, not a delegation
  for:
  - notes
- id: gas
  bytecode: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  has: 60206040516020810390808403906000865af1
  says: the ecrecover call loads GAS before CALL, forwarding all remaining gas
  for:
  - notes
- id: slot6read
  bytecode: '0xfcb5df42e06a39e233dc707bb3a80311efd11576'
  has: 600660009054906101000a900473ffffffffffffffffffffffffffffffffffffffff
  says: the runtime reads storage slot 6 and masks it to an address for the comparison
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless its own code vouches in the same transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fcb5df42, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: METH Token 0xfcb5df42 (verified, not a proxy): claim (Token.sol 68-94) sends msg.value to boss
    with boss.transfer (74) and mints METH only when ecrecover recovers boss (80), a key fixed at slot 6 with no
    setter, owner or upgrade; no ERC-1271 path. PQ-17 fixed-signer, INFORMATIONAL, impact funds-loss, unfixed: third-party:
    a claimer who submits boss''s signature pays boss before the check and gets no tokens once boss''s account takes
    real code, and cannot make boss vouch. boss has no code and nonce 54; totalSupply shows claims have minted;
    the contract holds 0 ETH. Refuter agreed with no objection; no reader correction.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed boss key recovered by ecrecover with no ERC-1271 path or setter; payment sent before the check; no other card."
  claims: "b7e8c521a01a84a29ddd373a152ad04a634369ce000d55a997bee53f734e658c"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed boss key recovered by ecrecover with no ERC-1271 path or setter; payment sent before the check; no other card."
  claims: "b7e8c521a01a84a29ddd373a152ad04a634369ce000d55a997bee53f734e658c"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 28 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "094a9c7c54c51e5dc49da4b05c26f8f91ef516b7dfad5e3a55388f58c347e943"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 28 checks and header facts re-ran ok, no other card covers this issue; a claimer's payment reaches boss before the check and no update frees it: CRITICAL by R3/R4."
  claims: "094a9c7c54c51e5dc49da4b05c26f8f91ef516b7dfad5e3a55388f58c347e943"
related: []
---

## What happens

claim() mints METH to the claimer and caller when ecrecover returns boss, a key fixed in the code; it needs at least 0.01 ETH paid to boss. If boss's account takes real code, recovery returns nothing and claims stop; a claimer pays boss first, gets no tokens, and cannot make boss vouch.

## Evidence

- [claim](https://etherscan.io/address/0xfcb5df42e06a39e233dc707bb3a80311efd11576#code) recovers the signer with ecrecover and mints only when it equals boss.
- [boss](https://etherscan.io/address/0xfcb5df42e06a39e233dc707bb3a80311efd11576#code) is set once in the code and held in slot 6 at the block; no function, owner or upgrade replaces it.
- [At the block](https://etherscan.io/address/0xfcb5df42e06a39e233dc707bb3a80311efd11576#readContract) boss has no code and has sent 54 transactions; totalSupply is 470570852037200000, so claims have minted.

## Reviewer notes

### Mechanism

Verified Token.sol (Solidity 0.4.24, 5,279 bytes, not a proxy). boss is declared at line 20 and initialized to 0x6847ABF4B740DB5cE169D1653B30fd087E9F6047; storage slot 6 holds it and no function writes it (no setter, owner or upgrade selector; EIP-1967 slots zero). claim (lines 68-94) hashes keccak256(abi.encodePacked(value, claimer, glump)) (71), sends msg.value to boss with boss.transfer (74), then, when msg.value >= 1e16 (76) and the hash is unclaimed (77), requires ecrecover(chash, v, r, s) == boss (80). On a match it marks the hash claimed and mints value * 1e5 to the claimer and to msg.sender (83-90). The precompile call forwards all gas. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so line 80 fails once boss's account takes real code: no tokens mint, while the payment at line 74 is sent to boss first. boss has no code and nonce 54 at the block; totalSupply is 470570852037200000, so claims have minted. Claimers send the call and cannot make boss vouch (only the value transfer calls it).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the runtime has no isValidSignature selector; claim compares ecrecover's output with boss directly (line 80).
- Ruled out: A way to replace boss: the source declares boss once (line 20) and assigns it nowhere else; no setBoss, setSigner, owner or upgradeTo selector, and the EIP-1967 slots are zero.
- Ruled out: A fixed gas amount: the ecrecover call forwards all remaining gas (GAS then CALL at 0x100d-0x100e), so nothing fails with nobody migrating.
- Ruled out: A signature another party relied on and the contract checks later: it is checked in the same call that mints; nothing earlier relies on it.
- Ruled out: A direct path without the signature: checkclaim is view only, transfer, approve and transferFrom do not mint, and only claim writes totalSupply.
- Ruled out: A closed or unused path: totalSupply is 470570852037200000, so claims have minted; boss has no code and nonce 54.
- Ruled out: the amended vouch: claimers send boss's signature themselves; nothing calls boss's account to vouch (only the 2,300-gas value transfer at line 74), so unfixed: third-party.
- Ruled out: An EIP-7702 delegation at boss keeps working: only an account with real code stops recovering.
- Ruled out: Copies: none; this address is the deployed contract itself, not an implementation (not a proxy; EIP-1967 slots zero).
- Ruled out: Held funds: the contract holds 0 ETH at the block and its own METH balance is 0; the loss is a claimer's payment sent to boss before the check, not funds held here.
- Ruled out: Warming: the amended warm price only changes gas; recovery still returns nothing for an account with real code, so a warm signer does not help.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: rewritten from re-run checks.
- 2026-12-25: INFORMATIONAL to CRITICAL (R3/R4, the owner, 2026-12-25).
