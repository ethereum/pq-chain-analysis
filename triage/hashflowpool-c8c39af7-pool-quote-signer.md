---
id: hashflowpool-c8c39af7-pool-quote-signer
format: 2
title: Hashflow maker pool pays out on quotes a quantum attacker could forge
status: candidate
severity: LOW
justification: "A forged signer key signs away pool tokens and approvals; the operator's own setting ends that, and it still withdraws."
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8c39af7983bf329086de522229a7be5fc4e41cc'
  name: HashflowPool
  project: hashflow
  code: verified
  code_url: https://etherscan.io/address/0xc8c39af7983bf329086de522229a7be5fc4e41cc#code
  proxy_of: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  copies: 51
  family: '0xca28fad3051a7f14abc7d795428753921b4b36ee93f908cbc1519a8ac3cb8685'
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: "Give the operations Safe post-quantum owners, point the signer at a keyless address, then withdraw."
evidence_level: source
checks:
- id: c1
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  line: 131
  has: quoteHash.recover(quote.signature) == signerConfig.signer,
  says: tradeRFQT requires ECDSA recovery to the configured signer.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  line: 176
  has: quoteHash.recover(quote.makerSignature) == signerConfig.signer,
  says: tradeRFQM requires ECDSA recovery to the configured signer.
  for:
  - what
- id: c6
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: Recovery uses ecrecover (secp256k1).
  for:
  - what
- id: c7
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  line: 423
  has: function updateSigner(address newSigner)
  says: updateSigner sets a new signer address.
  for:
  - action
  - evidence-3
  - justification
- id: ext
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  has: _transferFromExternalAccount(
  line: 156
  says: tradeRFQT pays from the quote's external account.
  for:
  - evidence-2
  - what
  - whose
- id: upd
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  has: signerConfig.signer = newSigner;
  line: 434
  says: updateSigner only replaces the signer address.
  for:
  - evidence-3
- id: ops-only
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  line: 97
  has: _msgSender() == operations,
  says: only the pool's operations account withdraws or changes the signer
  for:
  - whose
  - notes
- id: withdraw
  source: '0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1'
  file: contracts/pools/HashflowPool.sol
  line: 385
  has: ) external override authorizedOperations {
  says: removeLiquidity is limited to the operations account
  for:
  - whose
  - notes
- id: operations
  call: '0xc8c39af7983bf329086de522229a7be5fc4e41cc'
  fn: operations()(address)
  is: '0xaf3803348f4f1f527a8b6f611c30c8702bacd2af'
  says: the market maker's operations account for this pool
  for:
  - whose
  - notes
- id: project-ref
  ref: "https://github.com/hashflownetwork/x-protocol/tree/e41cfaadac7d9bacfa368be904a93bd98b5a2df6/evm/deployed-contracts"
  says: Hashflow's own deployment record names its factory 0xdE828fdc and pool implementation 0xCa310B1B, which this pool runs
  for: [project]
- id: pool-name
  call: "0xc8c39af7983bf329086de522229a7be5fc4e41cc"
  fn: name()(string)
  is: "R"
  says: "the maker's own name for this pool"
  for: [notes]
- id: signer
  call: "0xc8c39af7983bf329086de522229a7be5fc4e41cc"
  fn: signerConfiguration()(address,bool)
  is: ["0xa0f1898fb62aee04f9aa1aa5866bc48e6b4cb1d8", true]
  says: "the one signer the pool trusts, switched on"
  for: [what, evidence-1]
- id: switch-off
  call: "0xc8c39af7983bf329086de522229a7be5fc4e41cc"
  data: "0xa7ecd37e000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xaf3803348f4f1f527a8b6f611c30c8702bacd2af"
  is: "0x"
  says: "the operations account can point the signer at an address nobody has a key for"
  for: [evidence-3, justification, action]
- id: switch-off-other
  call: "0xc8c39af7983bf329086de522229a7be5fc4e41cc"
  data: "0xa7ecd37e000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account is refused"
  for: [evidence-3, notes]
- id: operations-code
  code: "0xaf3803348f4f1f527a8b6f611c30c8702bacd2af"
  is: contract
  says: "the operations account is a contract"
  for: [notes, action]
- id: operations-threshold
  call: "0xaf3803348f4f1f527a8b6f611c30c8702bacd2af"
  fn: getThreshold()(uint256)
  is: 4
  says: "it is a Safe that needs this many of its owners"
  for: [justification, action, notes]
- id: withdraw-after
  call: "0xc8c39af7983bf329086de522229a7be5fc4e41cc"
  data: "0xd752fab2000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4240"
  from: "0xaf3803348f4f1f527a8b6f611c30c8702bacd2af"
  override:
    "0xc8c39af7983bf329086de522229a7be5fc4e41cc":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x000000000000000000000001000000000000000000000000000000000000dead"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0xd56835b3b44b8ab2fd6195b7c36161e00e22c73e6b2447de4345298f13fcab25": "0x00000000000000000000000000000000000000000000000000000000000f4240"
  is: "0x"
  says: "with that signer set, the operations account takes out 1 USDC placed in the pool for this run"
  for: [justification, action, whose, notes]
- id: withdraw-other
  call: "0xc8c39af7983bf329086de522229a7be5fc4e41cc"
  data: "0xd752fab2000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4240"
  from: "0x1111111111111111111111111111111111111111"
  override:
    "0xc8c39af7983bf329086de522229a7be5fc4e41cc":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x000000000000000000000001000000000000000000000000000000000000dead"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0xd56835b3b44b8ab2fd6195b7c36161e00e22c73e6b2447de4345298f13fcab25": "0x00000000000000000000000000000000000000000000000000000000000f4240"
  reverts: true
  says: "another account cannot take that USDC out"
  for: [whose, notes]
- id: operations-set-once
  source: "0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1"
  file: contracts/pools/HashflowPool.sol
  line: 91
  has: "operations = _operations;"
  says: "the pool sets its operations account when it is initialized, on this line"
  for: [justification, action, notes]
- id: operations-owners
  call: "0xaf3803348f4f1f527a8b6f611c30c8702bacd2af"
  fn: "getOwners()(address[])"
  is: ["0x7300b36d2e7bf097b8dc1c394c306d6d0dead549", "0x2466a85341e3a7f24bde0d7e1e055b15617fef91", "0x81d2b644b64296725a7de123b965b699a165aa79", "0xf68480ec8ac7dac0b42b4f44df44879a764885a9", "0x4b3f1048c55faa0c0873e249e541139360501f2a", "0xfccfa21c85ec20adc29cec579532fe88d3ac9a97", "0xb6da1c45f1aa80173c3ee4ae20af03564b1f8abf", "0xbbb9e4126a792a08f28b52f1b1a4cb642e04bb05"]
  says: "the operations Safe has these 8 owners"
  for: [action, notes]
- id: operations-owner-1
  code: "0x7300b36d2e7bf097b8dc1c394c306d6d0dead549"
  is: empty
  says: "this owner has no code: it is a plain key"
  for: [action, notes]
- id: operations-owner-2
  code: "0x2466a85341e3a7f24bde0d7e1e055b15617fef91"
  is: empty
  says: "this owner has no code: it is a plain key"
  for: [action, notes]
- id: operations-owner-3
  code: "0x81d2b644b64296725a7de123b965b699a165aa79"
  is: empty
  says: "this owner has no code: it is a plain key"
  for: [action, notes]
- id: operations-owner-4
  code: "0xf68480ec8ac7dac0b42b4f44df44879a764885a9"
  is: empty
  says: "this owner has no code: it is a plain key"
  for: [action, notes]
- id: operations-owner-5
  code: "0x4b3f1048c55faa0c0873e249e541139360501f2a"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its key still signs"
  for: [action, notes]
- id: operations-owner-6
  code: "0xfccfa21c85ec20adc29cec579532fe88d3ac9a97"
  is: empty
  says: "this owner has no code: it is a plain key"
  for: [action, notes]
- id: operations-owner-7
  code: "0xb6da1c45f1aa80173c3ee4ae20af03564b1f8abf"
  is: empty
  says: "this owner has no code: it is a plain key"
  for: [action, notes]
- id: operations-owner-8
  code: "0xbbb9e4126a792a08f28b52f1b1a4cb642e04bb05"
  is: empty
  says: "this owner has no code: it is a plain key"
  for: [action, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review22)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews: []
related:
- hashflowpool-478eca1b-pool-quote-signer
---

## What happens

This pool pays out RFQ trades when the quote's ECDSA signature recovers to the configured signer. A quantum attacker who derives the signer key from its public signatures can sign quotes that send the pool's or an approving external account's tokens to themselves.

## Evidence

- [tradeRFQT](https://etherscan.io/address/0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1#code) requires the quote signature to recover to the configured signer.
- [tradeRFQT](https://etherscan.io/address/0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1#code) pays from the quote's external account when one is named.
- [updateSigner](https://etherscan.io/address/0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1#code) lets the [operations account](https://etherscan.io/address/0xaf3803348f4f1f527a8b6f611c30c8702bacd2af) put any address in the signer's place; anyone else is refused.

## Reviewer notes

### Mechanism

The same code family as 0x478eca1b93865dca0b9f325935eb123c8a4af011 (the same code), whose reviewed card (hashflowpool-478eca1b-pool-quote-signer) gives the path through the code and the judgment.

The fix. The operations account is a Safe that needs 4 of its owners. The pool cannot hand the role to another account: initialize sets it (line 91) and no other line of the pool writes it. The pool only compares the caller's address with it (line 97), so the account keeps the role if it moves to post-quantum keys at the same address. It then points the signer at an address nobody has a key for, which ends the forgery (a keyless address has no key to recover), and takes the tokens out: removeLiquidity (lines 381-408) checks the caller and not the signer. Both runs pass. One known operator changing its own setting, with the funds withdrawable after it: LOW.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (operations) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-17: copied from hashflowpool-478eca1b-pool-quote-signer, the reviewed card of the same code. Since 2026-12-29 a card of its own, because its operations account is a contract.
- 2026-12-17: project check added by hand for #3362: a ref to Hashflow's deployment record of the factory, as tools/copies.py does not carry one.
- 2026-12-29: title made to fit this pool, which calls itself "R"; its operations account, a Safe, read and its updateSigner call run.
- 2026-12-29: runs added: after the switch the operations account still withdraws, and another account cannot; the fix rests on that account, whose role the pool cannot hand over.
- 2026-12-30: MEDIUM to LOW by the census's ruling on this family (#6532): the operator points the signer at an address without a key, and still withdraws.
