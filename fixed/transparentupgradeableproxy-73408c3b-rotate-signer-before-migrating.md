---
id: transparentupgradeableproxy-73408c3b-rotate-signer-before-migrating
format: 2
title: USDT batch settler's signer key must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'A migration notice: the stored signer key works until its holder moves that account to real code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73408c3b4906b6f6e5cc04e03e5029455ac6a243'
  name: TransparentUpgradeableProxy
  code: bytecode
  code_url: https://etherscan.io/address/0x73408c3b4906b6f6e5cc04e03e5029455ac6a243#code
  proxy_of: '0x36486a834f20a0fa5415ac6d05c7de72d3aca989'
  copies: 1
  upgradeable: 'yes'
  admin: '0x060669d564220ac0284ea226890427bffe39b01d'
value:
  usd: 9
  basis: held
activity: {}
impact: liveness
action: Set a new signer with the owner-only function before that signer's account takes real code; the proxy admin
  can also upgrade the code.
evidence_level: bytecode
checks:
- id: proxy-code
  code: '0x73408c3b4906b6f6e5cc04e03e5029455ac6a243'
  is: contract
  says: the proxy is a deployed contract at the pinned block
  for:
  - notes
- id: impl-slot
  storage: '0x73408c3b4906b6f6e5cc04e03e5029455ac6a243'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x36486a834f20a0fa5415ac6d05c7de72d3aca989'
  says: the EIP-1967 slot names the implementation the proxy runs
  for:
  - notes
- id: impl-uninit
  call: '0x36486a834f20a0fa5415ac6d05c7de72d3aca989'
  data: '0x8da5cb5b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'owner() on the implementation alone reads zero: it was never initialized and the state lives in the proxy'
  for:
  - notes
- id: signer-value
  call: '0x73408c3b4906b6f6e5cc04e03e5029455ac6a243'
  data: '0xbf392524'
  is: '0x00000000000000000000000036efa50cba636258879e6201c900c8c76933eb5e'
  says: the contract's stored signer address
  for:
  - what
- id: signer-slot
  storage: '0x73408c3b4906b6f6e5cc04e03e5029455ac6a243'
  slot: '0x66'
  is: '0x36efa50cba636258879e6201c900c8c76933eb5e'
  says: the signer address sits in storage slot 0x66 of the proxy
  for:
  - notes
- id: signer-no-code
  code: '0x36efa50cba636258879e6201c900c8c76933eb5e'
  is: empty
  says: the signer's account has no code at the pinned block
  for:
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x36efa50cba636258879e6201c900c8c76933eb5e'
  is: 0
  says: the signer account has sent no transactions of its own
  for:
  - notes
- id: ecrecover
  bytecode: '0x36486a834f20a0fa5415ac6d05c7de72d3aca989'
  has: '0x6066546000855291840180845281905260ff89169284019290925260608301879052608083018690529092506001600160a01b03169060019060a0016020604051602081039080840390855afa15801561233e573d6000803e3d6000fd5b505050602060405103516001600160a01b031614'
  says: the signature check reads the stored signer slot, calls ecrecover with all gas and compares the recovered
    address with it
  for:
  - evidence-1
  - justification
  - what
- id: no-erc1271
  bytecode: '0x36486a834f20a0fa5415ac6d05c7de72d3aca989'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 isValidSignature selector appears nowhere in the code
  for:
  - notes
- id: no-erc1271-oz56
  bytecode: '0x36486a834f20a0fa5415ac6d05c7de72d3aca989'
  has: '0x0b135d3f'
  absent: true
  says: the OpenZeppelin 5.6 compiled ERC-1271 selector constant appears nowhere in the code
  for:
  - notes
- id: setter-owner-ok
  call: '0x73408c3b4906b6f6e5cc04e03e5029455ac6a243'
  data: '0x722f10160000000000000000000000000000000000000000000000000000000000000001'
  from: '0xa7c3b60426225bd00db10d80af5daf1c380a1109'
  is: ''
  says: the owner can call the signer setter (a read-only call succeeds and returns nothing)
  for:
  - action
  - evidence-2
  - what
- id: setter-other-reverts
  call: '0x73408c3b4906b6f6e5cc04e03e5029455ac6a243'
  data: '0x722f10160000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone but the owner is refused by the signer setter
  for:
  - action
  - evidence-2
- id: owner-eoa
  code: '0xa7c3b60426225bd00db10d80af5daf1c380a1109'
  is: empty
  says: the owner is an externally owned account
  for:
  - notes
- id: owner-live
  nonce: '0xa7c3b60426225bd00db10d80af5daf1c380a1109'
  min: 1
  says: the owner account is operated (its transaction count is not zero)
  for:
  - notes
- id: usdt-balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x73408c3b4906b6f6e5cc04e03e5029455ac6a243'
  is: 8515100
  says: 'the contract holds 8,515,100 units of USDT (6 decimals: 8.5151 USDT)'
  for:
  - evidence-3
  - what
- id: token-slot
  storage: '0x73408c3b4906b6f6e5cc04e03e5029455ac6a243'
  slot: '0x67'
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the token the contract keeps as its default is USDT
  for:
  - evidence-3
  - what
- id: erc20-transfer
  bytecode: '0x36486a834f20a0fa5415ac6d05c7de72d3aca989'
  has: '0xa9059cbb60e01b'
  says: the code pays tokens through the SafeERC20 transfer call pattern
  for:
  - what
- id: proxy-name
  source: '0x73408c3b4906b6f6e5cc04e03e5029455ac6a243'
  file: TransparentUpgradeableProxy.sol
  lines:
  - 662
  - 662
  has: contract TransparentUpgradeableProxy is ERC1967Proxy
  says: the verified proxy source names the contract
  for:
  - name
- id: admin-slot
  storage: '0x73408c3b4906b6f6e5cc04e03e5029455ac6a243'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x060669d564220ac0284ea226890427bffe39b01d'
  says: the proxy's change-admin slot holds 0x060669d564220ac0284ea226890427bffe39b01d
  for:
  - notes
- id: admin-contract
  code: '0x060669d564220ac0284ea226890427bffe39b01d'
  is: contract
  says: the proxy admin is a contract that can send the upgrade call
  for:
  - notes
- id: upgrade-fn
  source: '0x73408c3b4906b6f6e5cc04e03e5029455ac6a243'
  file: TransparentUpgradeableProxy.sol
  lines:
  - 729
  - 729
  has: function upgradeTo(address newImplementation) external ifAdmin
  says: the verified proxy source shows the admin-gated upgradeTo
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-73408c3b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Transparent proxy over an unverified implementation: a signed batch is accepted only when ecrecover
    recovers the one stored signer (slot 0x66, a live key account; the check is at a fixed offset, compared by elimination
    from the bytecode pattern), and the owner (a live EOA) stores a new key with one setter while the proxy admin
    can also upgradeTo. INFORMATIONAL PQ-17 notice, not LOW: if that signer account takes real code, all batches
    stop until the key moves. It holds 8.5151 USDT and no ETH, state-read at the block. No project established and
    no events in the dossier''s window; two open questions keep it a candidate. Refuter agreed; no corrections.'
- who: "reader-48"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the signed batch verifies with a fixed-offset recovery compared against the stored signer slot, the signer account holds no code, and the owner-gated setter plus the proxy admin's upgrade give two rotation paths"
  claims: "df5a5069e8b57b89009794bf560fa1d128646a20c5aa412036cf3b07fd57dff2"
related: []
---

## What happens

The contract holds USDT and runs signed batches that pay accounts in it. A batch is accepted only when its signature recovers to one stored signer address. If the signer's account takes real code, recovery returns nothing and batches stop until the owner sets a new key; a delegation still works.

## Evidence

- The signature check reads the stored signer slot, recovers with ecrecover and compares: the [unverified implementation](https://etherscan.io/address/0x36486a834f20a0fa5415ac6d05c7de72d3aca989#code).
- At the pinned block the signer account has no code and [only the owner can set a new one](https://etherscan.io/address/0x73408c3b4906b6f6e5cc04e03e5029455ac6a243#code).
- The contract holds [8.5 USDT](https://etherscan.io/token/0xdac17f958d2ee523a2206206994597c13d831ec7) as its default token at the pinned block.

## Reviewer notes

### Mechanism

Signed entry (selector 0xb1a35a77) decodes six struct fields, a v/r/s signature and a list of items. It hashes a tag and requires it unused (mapping at slot 0x7b), then verifies: the message is keccak-hashed over a fixed typehash (0x10245bc4...), the deployment-time salt (slot 0x65), the struct fields and the item list; the code reads the stored signer from slot 0x66, masks it to 160 bits, calls the ecrecover precompile with all remaining gas, and reverts with panic(0x01) unless the recovered address equals that stored signer (the only address-typed value reaching the comparison: the six fields go into the hashed message, v/r/s into the precompile input). After a deadline check it marks the tag used and runs each item: cap checks, a basis-point fee to a referrer or the recipient in slot 0x69, per-account ledgers (mapping 0x7a), SafeERC20 transfers and a solvency assert; a read-only verifier (selector 0x9ff19b3d) runs the same check. The signer was written at deployment (initializer hardcodes 0x36efa50c...); only the owner (slot 0x33, an EOA) can change it with selector 0x722f1016: the owner's call succeeds, others get 'Ownable: caller is not the owner'. The proxy is OpenZeppelin TransparentUpgradeableProxy; its admin (slot 0xb531..., a contract) can upgradeTo a new implementation. Under EIP-8151 ecrecover returns nothing when the recovered account has real code (an EIP-7702 delegation still recovers), so signed batches revert until the owner stores a different signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 fallback: neither the final isValidSignature selector (0x1626ba7e) nor the OpenZeppelin 5.6 form (0x0b135d3f, PUSH1 0xe1, SHL) appears in the code.
- Ruled out: Not a fixed-gas failure: the precompile call forwards all remaining gas (GAS right before STATICCALL).
- Ruled out: Not a rechecked signature: the signature is verified in the same call that runs the batch.
- Ruled out: No sender-gas-limit claim: the dossier has no replay record for this address.
- Ruled out: The row is the proxy the study kept: its EIP-1967 slot names the implementation, the state lives in the proxy, and owner() on the implementation alone reads zero.

### Questions

- Which team operates this contract is not established: the implementation has no verified source and nothing read on the chain names a project.
- How often the signer signs and when the last signed batch ran are not established: the dossier has no trace window for this address, a log read wide enough to count its events is refused by the gateway, and the last 10,000 blocks to the pin show no events from it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
