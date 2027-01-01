---
id: contract-d33398d4-signer-key
format: 2
title: Uniswap v4 hook admits traders on one approver's forgeable ECDSA approval
status: confirmed
severity: LOW
justification: A forged approval only lets someone trade at pool prices; the hook cannot change swap amounts.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd33398d46cb5749c7319ae1fabc498cdeb0f0fc0'
  code: decompiled
  code_url: code/0x502cea18a3b198c235a8e5ab046819cb38381d4096f0693bb806cae5f51857f6.sol
  proxy_of: '0xba7b889588d6c449a30066344dd47759cfcb4fc0'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc5d3c245acb2f3eb41e19a609f9bf06ef77dd21d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10531
impact: liveness
action: Upgrade the hook so that it checks a post-quantum approval instead of an ECDSA signature from the approver
  key.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0xba7b889588d6c449a30066344dd47759cfcb4fc0'
  has: 60019060a0016020604051602081039080840390855afa158015611a47573d5f803e3d5ffd5b5050604051601f1901516004549092506001600160a01b038084169116149050611a9d57
  says: the code calls the ecrecover precompile and compares the recovered address with storage slot 4, reverting
    otherwise
  for:
  - evidence-1
  - justification
  - what
- id: len
  bytecode: '0xba7b889588d6c449a30066344dd47759cfcb4fc0'
  has: 5b6004546001600160a01b0316156115d3
  says: the signature step runs whenever slot 4 (the approver) is non-zero
  for:
  - what
- id: nonce
  bytecode: '0xba7b889588d6c449a30066344dd47759cfcb4fc0'
  has: 5b6001600160a01b039099165f90815260036020526040902098909855
  says: after a valid approval the trader's nonce in the mapping at slot 3 is stored
  for:
  - what
- id: approver
  call: '0xd33398d46cb5749c7319ae1fabc498cdeb0f0fc0'
  fn: approver()(address)
  is: '0x9af2ea5565594df91d14c95f48de6b59ea2fae45'
  says: the approver key at the block is 0x9af2ea55
  for:
  - evidence-1
  - what
- id: setappr
  bytecode: '0xba7b889588d6c449a30066344dd47759cfcb4fc0'
  has: 5b6109416110b2565b6004805473ffffffffffffffffffffffffffffffffffffffff19166001600160a01b0392909216919091179055
  says: setApprover runs the owner check and then writes the new approver to slot 4
  for:
  - evidence-2
- id: owner
  call: '0xd33398d46cb5749c7319ae1fabc498cdeb0f0fc0'
  fn: owner()(address)
  is: '0xc5d3c245acb2f3eb41e19a609f9bf06ef77dd21d'
  says: the hook's owner at the block is 0xc5d3c245
  for:
  - action
  - evidence-2
- id: owner-del
  code: '0xc5d3c245acb2f3eb41e19a609f9bf06ef77dd21d'
  is: delegation
  says: the owner is a key account with an EIP-7702 delegation, so it can still act
  for:
  - action
- id: sel-upgrade
  selector: '0xba7b889588d6c449a30066344dd47759cfcb4fc0'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation has the UUPS upgrade function
  for:
  - action
  - evidence-2
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd33398d46cb5749c7319ae1fabc498cdeb0f0fc0'
  is: '0'
  says: the hook holds no ETH
  for:
  - justification
  - what
- id: flags
  ref: https://github.com/Uniswap/v4-core/blob/bea7f6d1c11cd5dc4f0d5151ffa37a1c239feee6/src/libraries/Hooks.sol#L29-L47
  says: 'hook permissions are the address''s low 14 bits; this one ends in 0x0fc0: bits 6 to 11, no return-delta
    bit (0 to 3)'
  for:
  - justification
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review02 (registry review)
  date: 2026-11-17
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d33398d4-x, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: A gated Uniswap v4 hook (unverified, upgradeable by its owner 0xc5d3c245): swaps pass only when ecrecover
    returns the approver 0x9af2ea55, so forging that key admits unapproved traders, but the hook holds no ETH and
    has no return-delta permission, so nothing can be taken through the check. LOW under PQ-4, as filed; a candidate
    on bytecode evidence. The refuter agreed, noting zeroForOne swaps under mode 2 also need the trader allowlist.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rec/len/nonce bytecode checks and the decompiled beforeSwap show ecrecover against slot 4 (approver 0x9af2ea55, set by owner via setApprover); enabled() is true at the block"
  claims: "def125013b646bb3e37f55f3605ae4e34cfbb86b099f6acd48ed0e024667dd47"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: re-run: two real swaps pass, and are refused once another approver is stored; the hook's address has no permission to change amounts, and it holds nothing."
  claims: "6515e80d2bd1cfd83cc439b6adf5c65460985f3a773733c221569e5da0bb4e97"
related: []
---

## What happens

This Uniswap v4 hook lets a trade through its pools only with an approval that ECDSA recovers to its approver key, 0x9af2ea55, with a nonce per trader. A quantum attacker who recovers that key can sign approvals and trade without the operator's consent. The hook cannot change swap amounts.

## Evidence

- The [hook code](https://etherscan.io/address/0xba7b889588d6c449a30066344dd47759cfcb4fc0#code) recovers the approval with ecrecover and reverts unless it matches the stored approver.
- The owner, 0xc5d3c245, can replace the approver and upgrade the [hook](https://etherscan.io/address/0xd33398d46cb5749c7319ae1fabc498cdeb0f0fc0#code).

## Reviewer notes

### Mechanism

ERC1967 proxy over unverified implementation 0xba7b8895 (UUPS). In the swap hook, when slot 4 (approver) is non-zero the hook data must be 97 bytes (0x61); it builds abi.encode of the trader returned by the trusted router's msgSender(), the trader's nonce (mapping at slot 3) and swap parameters, hashes it with the eth_sign prefix, calls the ecrecover precompile with all remaining gas, and reverts 0x7f1d2664 unless the result equals slot 4; it then stores the incremented nonce. setApprover writes slot 4 after the OwnableUpgradeable owner check (slot 0x9016d0...). When slot 4 is zero the signature step is skipped and a different, owner-configured gate applies. The hook address ends in 0x0fc0: before/after add liquidity, remove liquidity and swap callbacks only, no return-delta flag, so the PoolManager does not let the hook change amounts. A forged approval admits a trade at pool prices; nothing is taken through the check itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: funds at the hook: it holds no ETH or priced token at the block.
- Ruled out: a hook that changes swap amounts: the address carries no return-delta permission bit.
- Ruled out: an ERC-1271 path for the approver: the recovered address is compared with slot 4 and nothing else.
- Ruled out: the EIP-8151 effect (the gate stops if the approver takes real code) is a separate migration notice on this address, contract-d33398d4-rotate-signer-before-migrating.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
