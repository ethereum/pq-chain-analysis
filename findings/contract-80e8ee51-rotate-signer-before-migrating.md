---
id: contract-80e8ee51-rotate-signer-before-migrating
format: 2
title: Signer keys must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A signer that takes real code stops counting here; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80e8ee519fdbfd4975fd57c2d8f1f0b94ea02c39'
  code: bytecode
  code_url: https://etherscan.io/address/0x80e8ee519fdbfd4975fd57c2d8f1f0b94ea02c39#code
  proxy_of: '0xde9ddc20ee0f7f654f4354d51efa90e210dafe06'
  copies: 2
  family: 49b980308f4e3126cea23414f6df7f55
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 72
impact: liveness
action: Replace each signer key with a new one before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: proxy
  code: '0x80e8ee519fdbfd4975fd57c2d8f1f0b94ea02c39'
  is: contract
  bytes: 109
  says: the address runs the 109-byte ERC-1967 proxy
  for:
  - notes
- id: impl
  storage: '0x80e8ee519fdbfd4975fd57c2d8f1f0b94ea02c39'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xde9ddc20ee0f7f654f4354d51efa90e210dafe06'
  says: the proxy runs the code at 0xde9ddc20ee0f7f654f4354d51efa90e210dafe06
  for:
  - notes
- id: erc1271
  selector: '0xde9ddc20ee0f7f654f4354d51efa90e210dafe06'
  fn: isValidSignature(bytes32,bytes)
  says: the code behind the proxy implements ERC-1271 signature validation
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0xde9ddc20ee0f7f654f4354d51efa90e210dafe06'
  has: 7f7292c1183e2a96abca28243108cd17d54a2a685fe38b68790c055bf674ba3923
  says: the validated digest is the EIP-712 UpdateState hash of the priority-update registry
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0xde9ddc20ee0f7f654f4354d51efa90e210dafe06'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature check calls the recovery precompile with an 80-byte input and a 32-byte output
  for:
  - evidence-1
  - justification
  - what
- id: whitelist
  bytecode: '0xde9ddc20ee0f7f654f4354d51efa90e210dafe06'
  has: 6001600160a01b0381165f9081526011602052604090205460ff16155b
  says: the recovered address is looked up in the mapping at slot 0x11
  for:
  - evidence-1
  - justification
  - what
- id: setter
  bytecode: '0xde9ddc20ee0f7f654f4354d51efa90e210dafe06'
  has: 5f546001600160a01b0316331461221b5760405163d72be64560e01b81526103ed6004820152602401610932565b612225825f614070565b6001600160a01b0382165f81815260116020908152604091829020805460ff1916851515908117909155
  says: the signer setter requires caller == slot 0 and writes the mapping at slot 0x11
  for:
  - action
  - justification
  - what
- id: owner
  storage: '0x80e8ee519fdbfd4975fd57c2d8f1f0b94ea02c39'
  slot: '0x0'
  is: '0xa011c991555673132c7996dd474cc0979619822c'
  says: the owner that the setter checks is 0xa011c991555673132c7996dd474cc0979619822c
  for:
  - action
  - what
- id: owner-eoa
  code: '0xa011c991555673132c7996dd474cc0979619822c'
  is: empty
  says: the owner is an account, not a contract, so it calls the setter itself
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0xa011c991555673132c7996dd474cc0979619822c'
  min: 1
  says: the owner has sent transactions and can still sign
  for:
  - notes
- id: registry
  storage: '0x80e8ee519fdbfd4975fd57c2d8f1f0b94ea02c39'
  slot: '0xe'
  is: '0xda7afeed021eafc1c1af9c362de477dad0396b81'
  says: slot 0x0e holds the priority-update registry at 0xda7afeed021eafc1c1af9c362de477dad0396b81
  for:
  - notes
- id: getstate
  selector: '0xde9ddc20ee0f7f654f4354d51efa90e210dafe06'
  fn: getState(uint256,uint32,uint32)
  says: the contract reads its per-block state from the registry
  for:
  - notes
- id: signer-slot
  storage: '0x80e8ee519fdbfd4975fd57c2d8f1f0b94ea02c39'
  slot: '0xca991a661ac270a65b33372a174df0bbd6edeada63570353406082f4448cae1c'
  is: 0
  says: the signer mapping entry for the key 0x1016… that the setter's two calls name is zero at the block
  for:
  - evidence-3
  - what
- id: signer-add
  tx: '0x2a4259086a7c638d1190b31b86af2804f79ee979955b7ada0920c03b9a1befad'
  to: '0x80e8ee519fdbfd4975fd57c2d8f1f0b94ea02c39'
  ok: true
  says: the setter call that added the key succeeded
  for:
  - evidence-2
  - what
- id: signer-remove
  tx: '0x2d83ab52f756c5647d3345c54f380eb06a674bc48819bf004f3e2bdb5674f5c5'
  to: '0x80e8ee519fdbfd4975fd57c2d8f1f0b94ea02c39'
  ok: true
  says: the setter call that removed the key succeeded
  for:
  - evidence-3
  - what
- id: no-updater
  selector: '0xde9ddc20ee0f7f654f4354d51efa90e210dafe06'
  fn: addUpdater(address)
  absent: true
  says: the contract never registers a direct updater with the registry
  for:
  - notes
- id: gate
  bytecode: '0xde9ddc20ee0f7f654f4354d51efa90e210dafe06'
  has: 60019060a0016020604051602081039080840390855afa158015610ee7573d5f803e3d5ffd5b5050604051601f1901519150506001600160a01b0381161580610f2257506001600160a01b0381165f9081526011602052604090205460ff16155b15
  says: 'no call between the precompile and the slot-0x11 lookup: it rejects zero and requires the set entry'
  for:
  - what
- id: signer-set-after-add
  storage: '0x80e8ee519fdbfd4975fd57c2d8f1f0b94ea02c39'
  slot: '0xca991a661ac270a65b33372a174df0bbd6edeada63570353406082f4448cae1c'
  is: 1
  at: 26318929
  says: the key the add names is in the set in the block of the add
  for:
  - evidence-2
- id: signer-cleared
  storage: '0x80e8ee519fdbfd4975fd57c2d8f1f0b94ea02c39'
  slot: '0xca991a661ac270a65b33372a174df0bbd6edeada63570353406082f4448cae1c'
  is: 0
  at: 26338706
  says: the key is out of the set in the block of the removal
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-80e8ee51, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/evidence-3: the signer-slot check reads keccak(0xa011c991555673132c7996dd474cc0979619822c,
    0x11), the owner''s slot, not the signer''s keccak(0x10168749958f03a7c95432bd934058c77be787b0, 0x11) = 0xca991a661ac270a65b33372a174df0bbd6edeada63570353406082f4448cae1c;
    the owner''s slot reads 0 at every block, even at 26,318,930 when the signer was set, so the check cannot show
    the removal. Cite 0xca99... (1 just after the add, 0 at the block) instead.; what-3: the reject check''s 128-byte
    signature  (the card was edited after this answer)'
- who: reader-69, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The proxy 0x80e8ee51 runs unverified code at 0xde9ddc20 (EIP-1967 slot read at the block) whose
    isValidSignature recovers a signer with ecrecover and requires signers[recovered] at slot 0x11; the owner EOA
    0xa011c991 can set and unset that mapping, and the only key its two setter calls name is out of the set at the
    block (in at 26,318,929, out at 26,338,706). A signer whose account takes real code stops counting until the
    owner replaces it, so this is a PQ-17 migration notice, INFORMATIONAL rather than the study''s LOW. The refuter
    disagreed on three points and the reader resolved each in draft.json: the signer-slot check now reads the signer''s
    own slot 0xca99... (the owner''s slot 0x8842... read 0 at every block), the rejected-call check is replaced
    by the bytecode fragment that runs from the precompile call through the slot-0x11 lookup, and the sentence about
    the set is scoped to the one key the setter''s transactions name. Two checks at 26,318,929 and 26,338,706 were
    added so the add and the removal each show in state. Card checked with tools/verify_card.py; unverified code,
    so it stays a candidate.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the proxy runs code that recovers a signer with ecrecover and requires signers[recovered] at slot 0x11, the owner EOA sets it, and the named key reads 0 at the block."
  claims: "89f10e2482ed05a5d5d4d086304af6094a22942d4db12722547397d02f41f70f"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the proxy's code recovers a signer and requires the slot-0x11 set, the owner EOA writes it, and the named key reads 1 at its add and 0 at the block."
  claims: "89f10e2482ed05a5d5d4d086304af6094a22942d4db12722547397d02f41f70f"
related: []
---

## What happens

The contract accepts a signed update only from a key in a stored set, recovered by ECDSA. The owner can add or remove signers; the key its two setter calls name was removed before this block. A signer whose account takes real code stops counting until the owner replaces it.

## Evidence

- [The code behind the proxy](https://etherscan.io/address/0xde9ddc20ee0f7f654f4354d51efa90e210dafe06#code) recovers the signer and requires it in the stored set.
- [Block 26,318,929](https://etherscan.io/tx/0x2a4259086a7c638d1190b31b86af2804f79ee979955b7ada0920c03b9a1befad) adds a signer.
- [Block 26,338,706](https://etherscan.io/tx/0x2d83ab52f756c5647d3345c54f380eb06a674bc48819bf004f3e2bdb5674f5c5) removes it.

## Reviewer notes

### Mechanism

isValidSignature(bytes32,bytes), selector 0x1626ba7e, is implemented by the code behind the proxy (0xde9ddc20ee0f7f654f4354d51efa90e210dafe06). The signature bytes carry the priority-update fields (target, laneIndex, updateTimestamp, slots[]); the function rebuilds the EIP-712 digest with the DOMAIN_SEPARATOR read from the address in slot 0x0e and the UpdateState typehash 0x7292c1183e2a96abca28243108cd17d54a2a685fe38b68790c055bf674ba3923, requires it to equal the hash argument, calls ecrecover (0x80-byte input, 0x20-byte output, address 1) and requires signers[recovered] (mapping at slot 0x11) to be true, then returns 0x1626ba7e. The setter, selector 0xcd07c683, requires caller == slot 0 and writes signers[addr] = bool at 0x21ed-0x224f. No other code writes slot 0x11. The owner is the EOA 0xa011c991555673132c7996dd474cc0979619822c. At the block the set is empty: the only setter call that added a key (0x2a4259086a7c638d1190b31b86af2804f79ee979955b7ada0920c03b9a1befad, block 26,318,929) was undone by 0x2d83ab52f756c5647d3345c54f380eb06a674bc48819bf004f3e2bdb5674f5c5 (block 26,338,706), and signers[0x10168749958f03a7c95432bd934058c77be787b0] reads 0. The contract reads per-block state from the priority-update registry held in slot 0x0e with getState(uint256,uint32,uint32).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for the signer: none; the check recovers with ecrecover and compares the address with the stored set, and never calls isValidSignature on the signer (checks ecrecover, whitelist).
- Ruled out: a direct call for the same update: the implementation never calls the registry's addUpdater (selector 0x43d24a5e absent), so no EOA is an authorized updater for this target (check no-updater).
- Ruled out: a dead setter: the owner is an EOA (no code, 75 transactions at the block) that can call the setter (checks owner, owner-eoa, owner-nonce).
- Ruled out: a signer set at the block: the only add the contract's own transactions show is undone and the slot reads 0 (checks signer-add, signer-remove, signer-slot).
- Ruled out: funds at stake: the contract holds 0 ETH and no priced tokens at the block (dossier value), so this is a liveness notice, not funds.
- Ruled out: a replay: the dossier lists no replay for this code family, so no gas claim is made and the evidence stays bytecode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
