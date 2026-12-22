---
id: contract-b744b06f-signed-shortcut-lost
format: 2
title: Signed listings of this NFT vault stop counting if its signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the listing signer takes real code; the owner can then approve listings on chain or set
  a new signer.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb744b06f05dba47c211e50a9e3052a69f9db53f7'
  code: bytecode
  code_url: https://etherscan.io/address/0xb744b06f05dba47c211e50a9e3052a69f9db53f7#code
  proxy_of: '0x6f5a95a5b4e5a1de550d3750b7a82d8c139f4f48'
  copies: 247
  family: f6adb0e04f92426dab9f568ca5ca52d6
  upgradeable: 'no'
  admin: '0x5510f211d91be5e78ad1591e2cf948cfceb67080'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new listing signer with setListingSigner, or approve listings on chain, before the listing signer's
  account takes real code.
evidence_level: bytecode
checks:
- id: clone-147
  call: '0x5510f211d91be5e78ad1591e2cf948cfceb67080'
  fn: cloneAt(uint256)(address)
  args:
  - 147
  is: '0xb744b06f05dba47c211e50a9e3052a69f9db53f7'
  says: the manager's clone number 147 is this address
  for:
  - what
- id: clone-count
  call: '0x5510f211d91be5e78ad1591e2cf948cfceb67080'
  data: '0x9529b922'
  is: '0x00000000000000000000000000000000000000000000000000000000000000c8'
  says: the manager counts 200 clones
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb744b06f05dba47c211e50a9e3052a69f9db53f7'
  is: 0
  says: the vault holds no ETH
  for:
  - what
- id: signer-path
  bytecode: '0x6f5a95a5b4e5a1de550d3750b7a82d8c139f4f48'
  has: 60418290036105d8575f7f0000000000000000000000005510f211d91be5e78ad1591e2cf948cfceb670806001600160a01b031663e6519432
  says: for a 65-byte signature the vault asks the manager for its signer (selector 0xe6519432)
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x6f5a95a5b4e5a1de550d3750b7a82d8c139f4f48'
  has: 6105b68686866108ba565b6001600160a01b0316145b156105d65750630b135d3f60e11b
  says: the vault returns the ERC-1271 magic value only when the recovered address equals that signer
  for:
  - evidence-1
  - what
- id: approved-path
  bytecode: '0x6f5a95a5b4e5a1de550d3750b7a82d8c139f4f48'
  has: 5460ff16156105025750630b135d3f60e11b6105e356
  says: a hash marked approved in storage returns the magic value without a signature
  for:
  - justification
  - what
- id: batch-approve
  bytecode: '0x5510f211d91be5e78ad1591e2cf948cfceb67080'
  has: 5b336001600160a01b037f000000000000000000000000fe191a3054ec412201c6506826254fbf9ba125f616148015906106d557506001546001600160a01b03163314155b1561
  says: the manager's approval function admits the owner constant or the stored operator before calling approveOrder
    on clones
  for:
  - action
  - evidence-2
  - justification
  - what
- id: operator
  storage: '0x5510f211d91be5e78ad1591e2cf948cfceb67080'
  slot: '0x1'
  is: '0x000000000000000000000000fe191a3054ec412201c6506826254fbf9ba125f6'
  says: the manager's operator is the owner's address
  for:
  - action
- id: set-signer
  bytecode: '0x5510f211d91be5e78ad1591e2cf948cfceb67080'
  has: 7f000000000000000000000000fe191a3054ec412201c6506826254fbf9ba125f61614611500576040516282b42960e81b815260040160405180910390fd5b600380546001600160a01b0319166001600160a01b0383169081179091556040519081527ff8a2ceaa72ebf7c2d3608d5862185766140521991fc18fd04249ccd3f4f4dab5
  says: only the owner constant can write a new listing signer to slot 3 (event ListingSignerSet)
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: owner-nonce
  nonce: '0xfe191a3054ec412201c6506826254fbf9ba125f6'
  is: 155
  says: the owner key has sent 155 transactions
  for:
  - action
  - whose
- id: signer-now
  call: '0x5510f211d91be5e78ad1591e2cf948cfceb67080'
  data: '0xe6519432'
  is: '0x000000000000000000000000018655ac38979179b5c9e01cf97f2bbb13fc29aa'
  says: the listing signer at the block is 0x018655ac...
  for:
  - what
- id: signer-code
  code: '0x018655ac38979179b5c9e01cf97f2bbb13fc29aa'
  is: empty
  says: the listing signer has no code today
  for:
  - what
- id: exec-only-manager
  bytecode: '0x6f5a95a5b4e5a1de550d3750b7a82d8c139f4f48'
  has: 6060336001600160a01b037f0000000000000000000000005510f211d91be5e78ad1591e2cf948cfceb670801614610634576040516282b42960e81b
  says: the vault's execute function admits only the manager
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-b744b06f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT vault clone 147 of 200 under manager 0x5510f211 (unverified, bytecode): its ERC-1271 check accepts
    a listing ECDSA-signed by the manager''s listing signer (0x018655ac, no code, 740 txs) or a hash the manager
    approved on chain; the owner (155 txs) can replace the signer or approve on chain. All 200 clones hold no ETH,
    WETH, USDC or USDT. Candidate. PQ-19, INFORMATIONAL. Refuter agreed.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NFT vault clone 147 of 200 under manager 0x5510f211 (unverified, bytecode): its ERC-1271 check accepts a listing ECDSA-signed by the manager's listing signer (0x018655ac, no code, 740 txs) or a has..."
  claims: "3f0bd6494e6c9351bd434dcdc088a461bdd555ee6e90be1945a91640d8e52f70"
related: []
---

## What happens

This vault is one of 200 clones of a manager contract; it holds no ETH. It accepts a listing when the manager's listing signer signed it with ECDSA, or the manager approved its hash on chain. If the signer's account takes real code, its signatures stop counting; an EIP-7702 delegation still works.

## Evidence

- [The vault's code](https://etherscan.io/address/0x6f5a95a5b4e5a1de550d3750b7a82d8c139f4f48#code) asks the manager for its listing signer and compares it with the ECDSA signer of the listing.
- [The manager](https://etherscan.io/address/0x5510f211d91be5e78ad1591e2cf948cfceb67080#code) lets its owner replace the listing signer and approve listing hashes on chain.

## Reviewer notes

### Mechanism

The clone (EIP-1167, implementation 0x6f5a95a5...) answers ERC-1271 isValidSignature(hash, sig). If the hash is marked approved in its storage, it returns the magic value. Otherwise, for a 65-byte signature, it reads the signer from manager 0x5510f211... (selector 0xe6519432, slot 3), requires it non-zero and compares it with the address the ecrecover precompile returns (all gas forwarded); a match returns the magic value, else 0xffffffff. The hash flag is set by approveOrder (0xf115b1c1), callable only by the manager; the manager's function 0x24881008 (owner or operator, both 0xfe191a30... at the block) loops over clones calling approveOrder. The manager's setListingSigner (0xca0776b6), callable only by the owner constant 0xfe191a30... (an EOA with nonce 155), writes slot 3 and emits ListingSignerSet. The listing signer at the block is 0x018655ac..., an account without code and nonce 740.

### Checks

- Header facts: this address alone, at block 26,438,999; 247 addresses run this code.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL to the precompile with all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path for a signer with code: the vault only compares the recovered address with the signer the manager returns.
- Ruled out: a closed path: the listing signer is set (0x018655ac..., no code) and the owner key that can replace it has sent 155 transactions.
- Ruled out: copies: the manager's cloneAt(0) to cloneAt(199) return 200 clones, this one at index 147; each holds 0 ETH and has nonce 1 at the block, so none holds more ETH than this one.

### Questions

- Does this vault hold NFTs or have open listings at block 26,438,999, and which of the manager's 200 clones holds the most? Every clone holds 0 ETH; NFT holdings show only in token transfer logs.
- The study counted 247 addresses running this code while the manager lists 200 clones: what deployed the other 47, and are any in use?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
