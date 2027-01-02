---
id: hashflowpool-ee39daec-pool-quote-signer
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
  address: '0xee39daecddf79749ea1cfd2dfbce9c2050f58c83'
  name: HashflowPool
  project: hashflow
  code: verified
  code_url: https://etherscan.io/address/0xee39daecddf79749ea1cfd2dfbce9c2050f58c83#code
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
action: "Through the operations contract, point the signer at a keyless address, then withdraw to a post-quantum account."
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
  call: '0xee39daecddf79749ea1cfd2dfbce9c2050f58c83'
  fn: operations()(address)
  is: '0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c'
  says: the market maker's operations account for this pool
  for:
  - whose
  - notes
- id: project-ref
  ref: "https://github.com/hashflownetwork/x-protocol/tree/e41cfaadac7d9bacfa368be904a93bd98b5a2df6/evm/deployed-contracts"
  says: Hashflow's own deployment record names its factory 0xdE828fdc and pool implementation 0xCa310B1B, which this pool runs
  for: [project]
- id: pool-name
  call: "0xee39daecddf79749ea1cfd2dfbce9c2050f58c83"
  fn: name()(string)
  is: "r0"
  says: "the maker's own name for this pool"
  for: [notes]
- id: signer
  call: "0xee39daecddf79749ea1cfd2dfbce9c2050f58c83"
  fn: signerConfiguration()(address,bool)
  is: ["0x0cb73e4c7216de9e4e85b7e927de7bc0d1f85826", true]
  says: "the one signer the pool trusts, switched on"
  for: [what, evidence-1]
- id: switch-off
  call: "0xee39daecddf79749ea1cfd2dfbce9c2050f58c83"
  data: "0xa7ecd37e000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c"
  is: "0x"
  says: "the operations account can point the signer at an address nobody has a key for"
  for: [evidence-3, justification, action]
- id: switch-off-other
  call: "0xee39daecddf79749ea1cfd2dfbce9c2050f58c83"
  data: "0xa7ecd37e000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account is refused"
  for: [evidence-3, notes]
- id: operations-code
  code: "0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c"
  is: contract
  says: "the operations account is a contract"
  for: [notes, action]
- id: withdraw-after
  call: "0xee39daecddf79749ea1cfd2dfbce9c2050f58c83"
  data: "0xd752fab2000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4240"
  from: "0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c"
  override:
    "0xee39daecddf79749ea1cfd2dfbce9c2050f58c83":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x000000000000000000000001000000000000000000000000000000000000dead"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0x1c20d003cabdba26cb0eae405ba2d316f44491cfb899f866f04cf448ffe927d6": "0x00000000000000000000000000000000000000000000000000000000000f4240"
  is: "0x"
  says: "with that signer set, the operations account takes out 1 USDC placed in the pool for this run"
  for: [justification, action, whose, notes]
- id: withdraw-other
  call: "0xee39daecddf79749ea1cfd2dfbce9c2050f58c83"
  data: "0xd752fab2000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4240"
  from: "0x1111111111111111111111111111111111111111"
  override:
    "0xee39daecddf79749ea1cfd2dfbce9c2050f58c83":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x000000000000000000000001000000000000000000000000000000000000dead"
    "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48":
      stateDiff:
        "0x1c20d003cabdba26cb0eae405ba2d316f44491cfb899f866f04cf448ffe927d6": "0x00000000000000000000000000000000000000000000000000000000000f4240"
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
- id: ops-add-pool
  call: "0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c"
  data: "0x356fbfe1000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ee39daecddf79749ea1cfd2dfbce9c2050f58c8300000000000000000000000000000000000000000000000000000000000000411b33cc5024e2f89614c95310479ef64dd5fef5d531b00aa969e98e48c9365d3ef744934815f33942dc83092d68d3d38fedcc4b3b66f39d8d52ee3b16dacc73ad760000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411b2e666cac1fe2b87166856af3c07367091d447d7108dcf526bf512c6da19974b73fd291f89f4db00907a01e610559ce95e3c9bea6898269a53f58719ca30a6ee500000000000000000000000000000000000000000000000000000000000000"
  from: "0xa100ba9c84a7b2044408dee058618ba4ef0a5859"
  override:
    "0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c":
      stateDiff:
        "0x58355700c9d69e12497697ce8a02bea7c3fe3dee51340be22caebbcf302b8299": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x0f251089ffb04f25c0a0c401abb6f33489e1aa559b3cb1257279b38a4972d1e7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: "with two test keys among its approvers, their two signatures put this pool on the operations contract's target list"
  for: [action, justification, notes]
- id: ops-add-refused
  call: "0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c"
  data: "0x356fbfe1000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ee39daecddf79749ea1cfd2dfbce9c2050f58c8300000000000000000000000000000000000000000000000000000000000000411b33cc5024e2f89614c95310479ef64dd5fef5d531b00aa969e98e48c9365d3ef744934815f33942dc83092d68d3d38fedcc4b3b66f39d8d52ee3b16dacc73ad760000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411b2e666cac1fe2b87166856af3c07367091d447d7108dcf526bf512c6da19974b73fd291f89f4db00907a01e610559ce95e3c9bea6898269a53f58719ca30a6ee500000000000000000000000000000000000000000000000000000000000000"
  from: "0xa100ba9c84a7b2044408dee058618ba4ef0a5859"
  reverts: true
  says: "signatures of accounts that are not approvers are refused"
  for: [notes]
- id: approver-1
  storage: "0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c"
  slot: "0x07739aa3bba5579deb25c5aaaef19db7f53b78041cbd0b9a2730d854240c0f63"
  is: 1
  says: "0x511c8033 is on the list of approvers"
  for: [action, notes]
- id: approver-1-key
  code: "0x511c8033d3d97b82d0fd70f28f8f996cb8330bb8"
  is: empty
  says: "this approver has no code: it is a plain key"
  for: [action, notes]
- id: approver-2
  storage: "0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c"
  slot: "0x8f75585bd667ba6aedf917cc2552509041f08b710fe11ffd715ecdcafd0d2e6d"
  is: 1
  says: "0x2af882e8 is on the list of approvers"
  for: [action, notes]
- id: approver-2-key
  code: "0x2af882e890ecc3f2c40feef190baf3b36ec21b12"
  is: empty
  says: "this approver has no code: it is a plain key"
  for: [action, notes]
- id: approver-3
  storage: "0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c"
  slot: "0x19b6c090f6a852b1b9d634cade8e2f5b57b590101442f9cb25380cab0e46ec77"
  is: 1
  says: "0x0c79c0ee is on the list of approvers"
  for: [action, notes]
- id: approver-3-key
  code: "0x0c79c0ee45851f922adf9abb3082ee1bda3cd557"
  is: empty
  says: "this approver has no code: it is a plain key"
  for: [action, notes]
- id: caller-listed
  storage: "0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c"
  slot: "0x89c1758a2a37bc0f9bcec9e44dc3dbec154b8f45ed69ae162e9beac869e02ad6"
  is: 1
  says: "0x712aab0c is on the list of accounts that may make the contract call a target"
  for: [action, notes]
- id: caller-key
  code: "0x712aab0c5ba2d82f7ac27d66a3cde5e6be27ae9c"
  is: empty
  says: "that caller has no code: it is a plain key"
  for: [action, notes]
- id: caller-live
  nonce: "0x712aab0c5ba2d82f7ac27d66a3cde5e6be27ae9c"
  min: 78
  says: "that caller has sent transactions"
  for: [action, notes]
- id: caller-switches
  call: "0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c"
  data: "0x7bbd208a000000000000000000000000ee39daecddf79749ea1cfd2dfbce9c2050f58c83000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000024a7ecd37e000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000"
  from: "0x712aab0c5ba2d82f7ac27d66a3cde5e6be27ae9c"
  override:
    "0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c":
      stateDiff:
        "0xfbd448fe73afc62b426ca68cf1b40a0547c7f73ab0ffdad3b2d23704b5a7bb0f": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: "with the pool on the target list, that caller points its signer at an address nobody has a key for"
  for: [justification, action, notes]
- id: caller-switches-other
  call: "0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c"
  data: "0x7bbd208a000000000000000000000000ee39daecddf79749ea1cfd2dfbce9c2050f58c83000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000024a7ecd37e000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  override:
    "0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c":
      stateDiff:
        "0xfbd448fe73afc62b426ca68cf1b40a0547c7f73ab0ffdad3b2d23704b5a7bb0f": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "another account cannot"
  for: [notes]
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
- [updateSigner](https://etherscan.io/address/0xca310b1b942a30ff4b40a5e1b69ab4607ec79bc1#code) lets the [operations account](https://etherscan.io/address/0x829f3eb4ca4f7519228a79f5b0cdc45b4e58d40c) put any address in the signer's place; anyone else is refused.

## Reviewer notes

### Mechanism

The same code family as 0x478eca1b93865dca0b9f325935eb123c8a4af011 (the same code), whose reviewed card (hashflowpool-478eca1b-pool-quote-signer) gives the path through the code and the judgment.

The fix. The operations account is a contract without published source. Two of its approvers, plain keys, sign to put a target on its list; a listed caller, 0x712aab0c, then makes it call that target. The lists are read from its storage (approvers in slot 6, callers in 3, targets in 2), found by replaying its own transactions. This pool is not on the target list yet. The pool cannot hand the role to another account: initialize sets it (line 91) and no other line of the pool writes it. The pool only compares the caller's address with it (line 97), so this contract keeps the role. Its approvers recover with ECDSA, so they can't become post-quantum accounts: the fix is to act once, before the keys can be forged, and move the money away. It points the signer at an address nobody has a key for, which ends the forgery, and takes the tokens out: removeLiquidity (lines 381-408) checks the caller and not the signer. Both runs pass. One known operator changing its own setting, with the funds withdrawable after it: LOW.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (operations) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-17: copied from hashflowpool-478eca1b-pool-quote-signer, the reviewed card of the same code. Since 2026-12-29 a card of its own, because its operations account is a contract.
- 2026-12-17: project check added by hand for #3362: a ref to Hashflow's deployment record of the factory, as tools/copies.py does not carry one.
- 2026-12-29: title made to fit this pool, which calls itself "r0"; its operations account, a contract, read and its updateSigner call run.
- 2026-12-29: runs added: after the switch the operations account still withdraws, and another account cannot; the fix rests on that account, whose role the pool cannot hand over.
- 2026-12-30: MEDIUM to LOW by the census's ruling on this family (#6532): the operator points the signer at an address without a key, and still withdraws.
