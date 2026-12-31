---
id: contract-95a65f96-signer-upgrade-only
format: 2
title: Signed claims, presale buys and NFT burns stop if the signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim or signed buy and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95a65f9610b2d3b52097c9ea9c4931549e67574e'
  code: bytecode
  code_url: https://etherscan.io/address/0x95a65f9610b2d3b52097c9ea9c4931549e67574e#code
  proxy_of: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  copies: 1
  upgradeable: 'yes'
  admin: '0x24573c44467422ebf3b61292eccbdbcfe0aa57d4'
value:
  usd: 159
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the proxy to code that names a new signer before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: claimcmp
  bytecode: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  has: 336040516020016112af93929190613620565b60405160208183030381529060405280519060200120905061010060009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1661130b828461216d565b73ffffffffffffffffffffffffffffffffffffffff161461136157
  says: claim hashes the amount, nonce and caller, recovers the signer and requires it to equal the address in slot
    0x100
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  has: 600186848484604051600081526020016040526040516121ab9493929190613693565b6020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: mint
  bytecode: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  has: 6113fa33856121e256
  says: after the signature and nonce checks, claim mints the amount to the caller
  for:
  - what
- id: sigstr
  bytecode: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  has: 5369676e6174757265206973206e6f742076616c6964
  says: the revert reason 'Signature is not valid' is in the code
  for:
  - evidence-1
- id: initstore
  bytecode: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  has: 5b8560fc819055508460fd819055508360ff819055508260fe819055508161010060006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055508015611b0257
  says: initialize stores its arguments in slots 0xfc, 0xfd, 0xff, 0xfe and the signer address in slot 0x100
  for:
  - action
  - what
- id: initrevert
  call: '0x95a65f9610b2d3b52097c9ea9c4931549e67574e'
  fn: initialize(uint256,uint256,uint256,uint256,address)()
  args:
  - '1'
  - '1'
  - '1'
  - '1'
  - '0x5cc216e0be9a32cc324786a5557d79fa871dcd0c'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot run again at this proxy
  for:
  - action
  - justification
  - what
- id: signer
  storage: '0x95a65f9610b2d3b52097c9ea9c4931549e67574e'
  slot: '0x100'
  is: '0x0000000000000000000000005cc216e0be9a32cc324786a5557d79fa871dcd0c'
  says: the stored signer is 0x5cc216e0be9a32cc324786a5557d79fa871dcd0c
  for:
  - evidence-2
  - what
- id: signercode
  code: '0x5cc216e0be9a32cc324786a5557d79fa871dcd0c'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
  - what
- id: signernonce
  nonce: '0x5cc216e0be9a32cc324786a5557d79fa871dcd0c'
  is: 0
  says: the signer has sent no transaction
  for:
  - evidence-2
- id: padmin
  call: '0x24573c44467422ebf3b61292eccbdbcfe0aa57d4'
  fn: getProxyAdmin(address)(address)
  args:
  - '0x95a65f9610b2d3b52097c9ea9c4931549e67574e'
  is: '0x24573c44467422ebf3b61292eccbdbcfe0aa57d4'
  says: 0x24573c44 is the proxy's admin, a ProxyAdmin that can upgrade it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: padminowner
  call: '0x24573c44467422ebf3b61292eccbdbcfe0aa57d4'
  fn: owner()(address)
  is: '0x44e125bf2bb6236b7a4df57968088d8616f61c46'
  says: the ProxyAdmin's owner, who can upgrade the proxy
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x44e125bf2bb6236b7a4df57968088d8616f61c46'
  is: 32
  says: the ProxyAdmin's owner is an account that has sent 32 transactions
  for:
  - notes
- id: sel-c006
  bytecode: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  has: 6107d660048036038101906107d19190613104565b61179b56
  says: selector 0xc00637f4 decodes its arguments and jumps to the routine at 0x179b
  for:
  - what
- id: burn-nft
  bytecode: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  has: 6118fc846111f0565b60fb60009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1663582ed8e933
  says: after its signature and nonce checks, the routine at 0x179b burns the caller's tokens and calls the NFT
    contract
  for:
  - what
- id: sel-1ddb
  bytecode: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  has: 61036a6004803603810190610365919061316b565b610bc856
  says: payable selector 0x1ddb057e jumps to the routine at 0xbc8, the signed presale purchase
  for:
  - what
- id: presale-pay
  bytecode: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  has: 8385610d8c9190613c44565b3414
  says: after the signature check in the routine at 0xbc8, msg.value must equal amount times price
  for:
  - whose
  - what
- id: presale-reopen
  bytecode: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  has: 8160ff819055508060fe819055505050
  says: an owner-only setter writes slots 0xff and 0xfe (the presale cap and end), so the owner can reopen the presale
  for:
  - notes
- id: second-claimant
  tx: "0x657e6bec5ec77e220aa5af709e93a0c787330f3fbd500d97c60abb190f9b3e7b"
  to: "0x95a65f9610b2d3b52097c9ea9c4931549e67574e"
  ok: true
  says: "a second account, also not the key, sent a signed claim that succeeded"
  for:
  - notes
- id: not-paused
  call: "0x95a65f9610b2d3b52097c9ea9c4931549e67574e"
  fn: "paused()(bool)"
  is: false
  says: "the contract is not paused, so claims can go on"
  for:
  - notes
- id: "who-sends"
  tx: "0x132163dbb72580007d0c60b7f4d6ed40f679b42a33dd6fe84510771c8969b25d"
  to: "0x95a65f9610b2d3b52097c9ea9c4931549e67574e"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
- id: upgrade-runs
  call: "0x24573c44467422ebf3b61292eccbdbcfe0aa57d4"
  data: "0x99a88ec400000000000000000000000095a65f9610b2d3b52097c9ea9c4931549e67574e000000000000000000000000630e60345c9ae55effe671bfee2349ecad3cb936"
  from: "0x44e125bf2bb6236b7a4df57968088d8616f61c46"
  is: "0x"
  says: "the ProxyAdmin's owner can upgrade the proxy by a direct call"
  for: [action, justification, what, notes]
- id: upgrade-other
  call: "0x24573c44467422ebf3b61292eccbdbcfe0aa57d4"
  data: "0x99a88ec400000000000000000000000095a65f9610b2d3b52097c9ea9c4931549e67574e000000000000000000000000630e60345c9ae55effe671bfee2349ecad3cb936"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "Ownable: caller is not the owner"
  says: "nobody else can"
  for: [justification, notes]
- id: whose-money
  call: "0x44e125bf2bb6236b7a4df57968088d8616f61c46"
  data: "0x31c91117"
  override:
    "0x44e125bf2bb6236b7a4df57968088d8616f61c46":
      code: "0x365f5f375f5f365f5f7395a65f9610b2d3b52097c9ea9c4931549e67574e5af17395a65f9610b2d3b52097c9ea9c4931549e67574e315f5260205260405ff3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001"
  says: "the owner's call to 0x31c91117 goes through and leaves the contract with no ETH: what it holds is the operator's"
  for: [whose, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-95a65f96, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/title: the signer gates three functions, not just claim: claim, a paid signed presale
    purchase (0x1ddb057e, closed but owner-reopenable), and a signed burn of the caller''s tokens for an NFT (0xc00637f4).
    The card should say that signed claims, signed presale purchases and signed token-for-NFT burns all stop. (the
    card was edited after this answer)'
- who: reader-39, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signer-upgrade-only: the Dino token proxy (unverified implementation 0x630e6034) mints
    on claims, signed presale buys and token-for-NFT burns only with an ECDSA signature from the signer in slot
    0x100, written only by initialize, which reverts once run; only a ProxyAdmin upgrade replaces it. PQ-17 INFORMATIONAL,
    candidate (bytecode; the signer key''s holder is open). Refuter objection adopted: the card now names all three
    signed functions, with the refuter''s bytecode checks; mintNFT() still burns without a signature.'
- who: "reader-39"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; one signer set only by a spent initialize gates three signed functions, so only an upgrade replaces it: a PQ-17 notice at INFORMATIONAL."
  claims: "56fe6403cda921f64126bc96a857aa5894488dddea141db643fd28c5c2443161"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Notice holds: claim, signed buy and NFT burn share one stored signer, recovery forwards all gas, initialize reverts, the ProxyAdmin owner upgrades; breaks only if the signer migrates; INFORMATIONAL."
  claims: "4553b8a2e4a0e59b65c52301339ad835e4a41c8203777c01a0554564ecdc9f31"
related: []
---

## What happens

Claims, signed presale buys and token-for-NFT burns need an ECDSA signature from one stored signer key, set once at initialization. If its account takes real code, all three stop until a proxy upgrade, and claimants can't make it vouch; a 7702 delegation still works.

## Evidence

- The [unverified code](https://etherscan.io/address/0x630e60345c9ae55effe671bfee2349ecad3cb936#code) behind the proxy compares the recovered address with the stored signer, else "Signature is not valid".
- The [signer](https://etherscan.io/address/0x5cc216e0be9a32cc324786a5557d79fa871dcd0c) has no code and no transactions; the [proxy admin](https://etherscan.io/address/0x24573c44467422ebf3b61292eccbdbcfe0aa57d4) can upgrade.

## Reviewer notes

### Mechanism

The proxy (TransparentUpgradeableProxy) runs unverified implementation 0x630e6034. claim (selector 0x5eddd157, uint256,uint256,bytes) at offset 0x1250: requires not paused, hashes abi.encodePacked(amount, nonce, msg.sender), recovers it (0x216d -> STATICCALL to precompile 1 with all gas, 0x21bc) and requires equality with the address at storage slot 0x100, else reverts 'Signature is not valid'; then marks the nonce used (mapping at slot 0x101) and mints amount to msg.sender (0x21e2). Two other functions use the same check against slot 0x100: 0x1ddb057e at 0x0bc8 (payable signed purchase, also bounded by slots 0xff and 0xfe) and 0xc00637f4 at 0x179b (burns the caller's tokens, then calls mintWithToken on the NFT contract at slot 0xfb). The only write sequence for slot 0x100 in the code is at 0x1a69, inside initialize (0xccd65296, its fifth argument), guarded by the initializer; slot 0 is 1 and initialize reverts 'already initialized'. So only an implementation upgrade through ProxyAdmin 0x24573c44 (owner 0x44e125bf, an account with 32 transactions) can replace the signer. Amended text: claimants need the key's signature and lose the claim or signed buy when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer: the slot 0x100 write sequence occurs once in the runtime code, in initialize, which reverts at the block.
- Ruled out: an ERC-1271 or code-size branch for the signer: the recovered address is compared directly with the stored value (offsets 0x12c8-0x1326); no isValidSignature selector 0x1626ba7e is in the code.
- Ruled out: an unset key: slot 0x100 holds 0x5cc216e0, an account with no code.
- Ruled out: a direct path without a signature: mint (0x40c10f19) is owner-only per the decompiler; it is not a path for users, so it does not replace the signed claim.
- Ruled out: the implementation 0x630e6034 itself: its row was removed as not in use; this proxy is the copy in use.
- Who holds the signer key 0x5cc216e0 is not read, and the finding doesn't rest on it: claim hashes its own caller, and accounts other than the key sent the four claims on record (blocks 16,077,251 to 16,090,797).
- Last use: no call to this address after block 16,090,858 was found. The contract is not paused, so claims can go on.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: #6037: the open question is answered from the claims on record.
- 2026-12-29: screened for a reader: the upgrade was run, and the ETH held was traced to the owner (#209).
