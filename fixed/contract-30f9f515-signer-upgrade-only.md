---
id: contract-30f9f515-signer-upgrade-only
format: 2
title: Wallet proxy can lose its upgrade path if signers move to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless signers move to real code; only an upgrade that they sign can replace their
  keys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30f9f515c4b6078b8576e23ce7e4df83353ea3d7'
  code: bytecode
  code_url: https://etherscan.io/address/0x30f9f515c4b6078b8576e23ce7e4df83353ea3d7#code
  proxy_of: '0x7547921ef95f9e3b31e4e53dabf2748cfccc766e'
  copies: 2
  family: fb4a161067a11add9a3d47c4e18dd083
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a signer moves its account to real code, have the signers upgrade the proxy to code that replaces
  that signer's key.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x30f9f515c4b6078b8576e23ce7e4df83353ea3d7'
  has: 5b600060018d86868660405160008152602001604052604051610c569493929190611b04565b6020604051602081039080840390855afa
  says: execute calls the recovery precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: signer-set
  bytecode: '0x30f9f515c4b6078b8576e23ce7e4df83353ea3d7'
  has: 610dee8160017f7205e0ddcd03ff98b0b963b522f08ebeccd4c4e6629f42d0d907ae576afb651e60001c610de6919061131a565b60001b610efc565b8015610df75750865b
  says: each recovered address is looked up in a mapping at a fixed storage slot
  for:
  - action
  - evidence-1
  - justification
  - what
- id: all-signers
  bytecode: '0x30f9f515c4b6078b8576e23ce7e4df83353ea3d7'
  has: 5b506001151581151514610e5357
  says: the call reverts unless every recovered address is in the set
  for:
  - evidence-1
  - what
- id: threshold-code
  bytecode: '0x30f9f515c4b6078b8576e23ce7e4df83353ea3d7'
  has: 5b610a97610eb6565b811015610ad957
  says: the number of signatures must reach the stored threshold
  for:
  - evidence-1
  - what
- id: threshold
  storage: '0x30f9f515c4b6078b8576e23ce7e4df83353ea3d7'
  slot: '0x1f71be69acaa5df5987e50b91490798dd3eff1b2ddec8c46b73c371070a2c588'
  is: 2
  says: the stored threshold is 2 signatures
  for:
  - evidence-1
  - what
- id: execute-self
  bytecode: '0x30f9f515c4b6078b8576e23ce7e4df83353ea3d7'
  has: 5b60003073ffffffffffffffffffffffffffffffffffffffff168673ffffffffffffffffffffffffffffffffffffffff161461077457
  says: execute reverts unless its target is the proxy itself
  for:
  - action
  - upgradeable
  - what
- id: upgrade-guard
  bytecode: '0x30f9f515c4b6078b8576e23ce7e4df83353ea3d7'
  has: 5b3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461038757
  says: upgradeTo reverts unless the caller is the proxy itself
  for:
  - action
  - evidence-1
  - justification
  - upgradeable
  - what
- id: upgrade-and-call-guard
  bytecode: '0x30f9f515c4b6078b8576e23ce7e4df83353ea3d7'
  has: 5b3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461052057
  says: upgradeToAndCall reverts unless the caller is the proxy itself
  for:
  - what
- id: upgrade-sel
  selector: '0x30f9f515c4b6078b8576e23ce7e4df83353ea3d7'
  fn: upgradeTo(address)
  says: the proxy has an upgradeTo function
  for:
  - upgradeable
- id: impl-slot
  storage: '0x30f9f515c4b6078b8576e23ce7e4df83353ea3d7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x7547921ef95f9e3b31e4e53dabf2748cfccc766e'
  says: the proxy runs the logic at 0x7547...766e
  for:
  - evidence-2
- id: logic-no-slot
  bytecode: '0x7547921ef95f9e3b31e4e53dabf2748cfccc766e'
  has: 7205e0ddcd03ff98b0b963b522f08ebeccd4c4e6629f42d0d907ae576afb651e
  absent: true
  says: the logic behind the proxy holds no reference to the signer-set slot
  for:
  - action
  - evidence-2
  - justification
  - what
- id: logic-no-slot-2
  bytecode: '0x7547921ef95f9e3b31e4e53dabf2748cfccc766e'
  has: 7205e0ddcd03ff98b0b963b522f08ebeccd4c4e6629f42d0d907ae576afb651d
  absent: true
  says: nor to the slot number the proxy derives from it
  for:
  - evidence-2
- id: no-1271
  selector: '0x30f9f515c4b6078b8576e23ce7e4df83353ea3d7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the proxy has no ERC-1271 call for signers with code
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x30f9f515c4b6078b8576e23ce7e4df83353ea3d7'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
- id: execute-nonce
  storage: '0x30f9f515c4b6078b8576e23ce7e4df83353ea3d7'
  slot: '0x05c410410b7fbb14e05a13d481c27587a62ba9161ea30bddc6a28788cc5f6196'
  is: 0
  says: the counter that each signed execute call raises is 0
  for:
  - notes
- id: initialized
  storage: '0x30f9f515c4b6078b8576e23ce7e4df83353ea3d7'
  slot: 7
  is: 1
  says: the wallet logic's initialized flag is set in the proxy's storage
  for:
  - notes
- id: signer-1
  storage: '0x30f9f515c4b6078b8576e23ce7e4df83353ea3d7'
  slot: '0x55a92003b9db9d40000065412e27ec95981a590181e8f86a2167cfef4973db50'
  is: 1
  says: 0xc8634b2c, the deployer, is in the signer set at the block (its mapping entry is 1)
  for:
  - evidence-3
- id: signer-2
  storage: '0x30f9f515c4b6078b8576e23ce7e4df83353ea3d7'
  slot: '0x92100e1a4fb3386f7f68d6a5e788caec0f242647a49a16b59ff3291a61a8f9b6'
  is: 1
  says: 0x9fd28291 is in the signer set at the block (its mapping entry is 1)
  for:
  - evidence-3
- id: signer-1-code
  code: '0xc8634b2c8a11403232b9bc88917b75cd8f6b0c1e'
  is: empty
  says: 'the first signer''s account has no code: an ECDSA key controls it'
  for:
  - evidence-3
- id: signer-2-code
  code: '0x9fd282917196f5e10292fd50011e26dfbb7a36a5'
  is: empty
  says: 'the second signer''s account has no code: an ECDSA key controls it'
  for:
  - evidence-3
- id: creation
  tx: '0x5a4d3905bbe89192936061e322447fe2e796ece1ff721de46ccbd88a9bbd4509'
  ok: true
  says: the transaction that created the proxy, whose constructor arguments name these two signers and a threshold
    of 2
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: reader-16, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A 2-of-2 multisig proxy (unverified code): execute recovers ECDSA signatures and needs every
    one in a stored signer set with at least the threshold of 2; upgradeTo only accepts calls from the proxy itself,
    and neither the proxy nor its logic has a function that changes the set, so only a signed upgrade can replace
    a key. PQ-17 migration notice, INFORMATIONAL (was HIGH): a signer that moves to real code stops counting and,
    with two of two needed, the wallet and its upgrade path stop. Fix: upgrade, by signed execute, to logic that
    can replace a signer before either moves. Reader''s correction answering the refuter''s unsure verdict: the
    creation transaction''s constructor arguments name the two signers (0xc8634b2c, the deployer, and 0x9fd28291);
    storage checks show both in the set at the block and code checks show neither has code; the open question is
    removed. whose stays empty: the wallet holds nothing at the block. Stays a candidate: bytecode evidence only.'
- who: "reader-16"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Proxy bytecode: upgradeTo/ToAndCall need msg.sender==self, reached only via execute (ECDSA, all signers in set, >=2); SSTOREs only impl+nonce; logic calls only ETH sends and transfer"
  claims: "79e154005da8da9156d5782a4c0fb61287ac3da00d1f325a1d2993f3ef80a7b5"
related: []
---

## What happens

This wallet proxy accepts an upgrade only from itself, through a call that needs ECDSA signatures from at least two keys of a stored signer set. Nothing but an upgrade changes that set. A signer whose account takes real code stops counting; with too few left, the proxy can never be upgraded.

## Evidence

- The [proxy's code](https://etherscan.io/address/0x30f9f515c4b6078b8576e23ce7e4df83353ea3d7#code) recovers each signature, needs every signer in its stored set and at least two of them; upgradeTo takes calls only from the proxy itself.
- The [logic behind the proxy](https://etherscan.io/address/0x7547921ef95f9e3b31e4e53dabf2748cfccc766e#code) never refers to the signer set's storage slot, so none of its functions can change the set.
- The signer set holds [0xc863…0c1e](https://etherscan.io/address/0xc8634b2c8a11403232b9bc88917b75cd8f6b0c1e) and [0x9fd2…36a5](https://etherscan.io/address/0x9fd282917196f5e10292fd50011e26dfbb7a36a5), two accounts without code.

## Reviewer notes

### Mechanism

Bytecode only; no verified source. The proxy (EIP-1967 slot points at 0x7547...766e) has its own functions: execute(address,bytes,bytes), upgradeTo, upgradeToAndCall, getMessageHash, getDomainTypeHash and a counter getter. execute requires the target to be the proxy itself, no ETH and at least 4 bytes of call data. It splits the signatures into 65-byte pieces, requires their number to reach the threshold kept at a fixed slot (2 at the block), rejects high s and bad v, calls the precompile at address 1 with all remaining gas, rejects a zero result, requires strictly ascending signers, and looks each one up in a mapping whose base slot is a fixed hash; one signer outside the set fails the call. It then raises its counter and calls the proxy itself with the data. upgradeTo and upgradeToAndCall revert unless the caller is the proxy, so an upgrade needs this signed call. The proxy's runtime writes only the implementation slot and the counter; the logic behind it uses low slots and never refers to the signer-set slot. Its own calls are ETH sends with empty data and token transfers, so it cannot reach upgradeTo either. A new implementation, installed through a signed execute, could write the set. The creation transaction's constructor arguments name two signers, 0xc8634b2c (the deployer) and 0x9fd28291, and a threshold of 2; both are in the set at the block and have no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 for a signer with code: the proxy has no isValidSignature selector and its only static call is the recovery.
- Ruled out: A fixed gas amount: the recovery call passes all remaining gas, so the price change alone breaks nothing.
- Ruled out: An implementation used alone: this address is the proxy, and the wallet logic was initialized through it (slot 7 set, a domain separator in slot 8).
- Ruled out: The logic behind the proxy keeps a second, separate owner set (a mapping at slot 0, threshold 2 in slot 5) with its own ECDSA checks and functions that add and remove owners; that set can be rotated by function and is a separate notice, not this one.
- Ruled out: A replay: no transaction ever ran the signed execute call (counter 0), so there is nothing to replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
