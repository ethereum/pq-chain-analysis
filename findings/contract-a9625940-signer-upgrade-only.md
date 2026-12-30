---
id: contract-a9625940-signer-upgrade-only
format: 2
title: 'Buyers'' paid mints stay undelivered if the sale''s signer takes real code'
status: confirmed
severity: HIGH
justification: 'If the signer takes real code, buyers can''t collect mints they paid for or make it vouch; only an owner''s upgrade helps.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa96259408d26f2693e8d017cd2908e6726cb43e5'
  code: bytecode
  code_url: https://etherscan.io/address/0xa96259408d26f2693e8d017cd2908e6726cb43e5#code
  proxy_of: '0x244e6a0f274b1b40b364b083fbe08d890f69bc23'
  copies: 1
  upgradeable: 'yes'
  admin: '0x117972bce574ec4df255075affb837dcfa5a7600'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
unfixed: third-party
action: Upgrade the implementation to trust a new signer key before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: actor
  code: '0x117972bce574ec4df255075affb837dcfa5a7600'
  is: empty
  says: "the owner that can upgrade is a plain key"
  for: [justification, action, notes]
- id: claim-signer
  bytecode: '0x244e6a0f274b1b40b364b083fbe08d890f69bc23'
  has: 5b610163546108f7908390839086906001600160a01b0316610f1c565b
  says: the claim passes the signer at slot 0x163 to the signature check 0x0f1c
  for:
  - evidence-1
  - justification
  - what
- id: verify-compare
  bytecode: '0x244e6a0f274b1b40b364b083fbe08d890f69bc23'
  has: 5b90611da1565b9050806001600160a01b0316846001600160a01b031614
  says: 0x0f1c recovers the signer of the prefixed hash and compares it with the address passed in
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x244e6a0f274b1b40b364b083fbe08d890f69bc23'
  has: 60019060a0016020604051602081039080840390855afa15
  says: recovery is a staticcall to the precompile at 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: treasury-transfer
  bytecode: '0x244e6a0f274b1b40b364b083fbe08d890f69bc23'
  has: 637921219560e11b81526001600160a01b039384169363f242432a
  says: the claim calls safeTransferFrom on the ERC-1155 token
  for:
  - evidence-1
  - what
- id: wl-signer
  bytecode: '0x244e6a0f274b1b40b364b083fbe08d890f69bc23'
  has: 610163549091506001600160a01b038083169116141561185f57
  says: the whitelist check compares the address recovered from the caller's pass with the signer at slot 0x163
  for:
  - what
- id: init-store
  bytecode: '0x244e6a0f274b1b40b364b083fbe08d890f69bc23'
  has: 61016380546001600160a01b038a81166001600160a01b03199283161790925561
  says: the initializer writes the signer into slot 0x163
  for:
  - action
  - evidence-2
  - what
- id: no-setsigner
  selector: '0x244e6a0f274b1b40b364b083fbe08d890f69bc23'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner function
  for:
  - action
  - what
- id: upgrade-auth
  bytecode: '0x244e6a0f274b1b40b364b083fbe08d890f69bc23'
  has: 5b6097546001600160a01b0316331461078157
  says: the upgrade authorisation requires the caller to be the owner at slot 0x97
  for:
  - action
  - evidence-2
  - justification
  - what
- id: initialized
  storage: '0xa96259408d26f2693e8d017cd2908e6726cb43e5'
  slot: '0x0'
  is: 1
  says: the proxy is initialized, so the initializer cannot run again
  for:
  - evidence-2
- id: signer-call
  call: '0xa96259408d26f2693e8d017cd2908e6726cb43e5'
  fn: signer()(address)
  is: '0x117972bce574ec4df255075affb837dcfa5a7600'
  says: the signer at the block
  for:
  - evidence-2
  - justification
- id: signer-slot
  storage: '0xa96259408d26f2693e8d017cd2908e6726cb43e5'
  slot: '0x163'
  is: '0x117972bce574ec4df255075affb837dcfa5a7600'
  says: slot 0x163 holds the signer
  for:
  - evidence-2
- id: owner-call
  call: '0xa96259408d26f2693e8d017cd2908e6726cb43e5'
  fn: owner()(address)
  is: '0x117972bce574ec4df255075affb837dcfa5a7600'
  says: the owner, who can upgrade, is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
- id: signer-code
  code: '0x117972bce574ec4df255075affb837dcfa5a7600'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: reserved-4
  storage: '0xa96259408d26f2693e8d017cd2908e6726cb43e5'
  slot: '0x41580398ce9541921ff7738004e4deebea68f5da6f62e17dd18fa89d6ad204f8'
  is: '0x157c1db2230eaad2d3e74bd199ef2bd496d05821'
  says: mint index 4 is still reserved for its buyer
  for:
  - evidence-3
  - what
- id: reserved-14
  storage: '0xa96259408d26f2693e8d017cd2908e6726cb43e5'
  slot: '0x96773e087d3238f934cfdfbcd22a9ca1bac3bc273c9a6fabba8b05d9ac4bc1ce'
  is: '0x117972bce574ec4df255075affb837dcfa5a7600'
  says: mint index 14 is still reserved, for the signer's own account
  for:
  - evidence-3
- id: reserved-16
  storage: '0xa96259408d26f2693e8d017cd2908e6726cb43e5'
  slot: '0xae5790d0b83c295348bf467de7e054211e6b0d0554ebce8f3276ae42a790b41a'
  is: '0xb9edee0c65d17a3838d1c4b510bd5e3038982986'
  says: mint index 16 is still reserved for its buyer
  for:
  - evidence-3
- id: approval
  call: '0x59e437b41c3bf012e892dcd676611f225c3f7f43'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0x66d7345ce9e4ed804bc311e1c491240ab45d122f'
  - '0xa96259408d26f2693e8d017cd2908e6726cb43e5'
  is: false
  says: the treasury has not approved the sale to move its tokens
  for:
  - evidence-3
- id: treasury-code
  code: '0x66d7345ce9e4ed804bc311e1c491240ab45d122f'
  is: empty
  says: the treasury is an account with no code, which can still approve
  for:
  - evidence-3
- id: pub-mint-open
  call: '0xa96259408d26f2693e8d017cd2908e6726cb43e5'
  fn: mint(uint256)
  args:
  - '1'
  from: '0x157c1db2230eaad2d3e74bd199ef2bd496d05821'
  reverts_with: Mint costs 0.1 eth per mint
  says: mint(1) from an ordinary account passes 'Mint not started' and the amount check, and stops only at the 0.1
    ETH price
  for:
  - what
- id: mint-start
  bytecode: '0x244e6a0f274b1b40b364b083fbe08d890f69bc23'
  has: 5b61016a5442101580156113ef5750336000908152610166602052604090205460ff165b806113fd5750610168544210155b806114135750610164546001600160a01b031633145b
  says: mint(uint256) starts for anyone once block time reaches slot 0x168, with no signature
  for:
  - what
- id: cap-lifted
  bytecode: '0x244e6a0f274b1b40b364b083fbe08d890f69bc23'
  has: 5b1115806115c157504261016954105b
  says: in mint(uint256), the 15-per-wallet cap applies only until block time passes slot 0x169
  for:
  - what
- id: window-end
  storage: '0xa96259408d26f2693e8d017cd2908e6726cb43e5'
  slot: '0x169'
  is: 1648864800
  says: the cap ended on 2022-04-02
  for:
  - what
- id: not-paused
  storage: '0xa96259408d26f2693e8d017cd2908e6726cb43e5'
  slot: '0x16b'
  is: 0
  says: the sale is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a9625940, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''whitelisted mints fail'' misleads. The public mint(uint256) takes the same 0.1 ETH
    reservation with no pass and is open to anyone at the block, so the card should say only claims stop and that
    mints stay open. (the card was edited after this answer)'
- who: reader-16, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An NFT sale proxy (unverified implementation 0x244e…bc23): a claim of a paid, reserved mint and
    the whitelist mint need an ECDSA signature by the stored signer, set only by the initializer, so only an owner
    upgrade can replace it; the signer is the owner, an account without code. Re-rated from LOW to INFORMATIONAL
    PQ-17 on the same root issue; claims are dormant because the treasury has not approved the sale. Reader correction
    on the refuter''s objection: the public mint(uint256) needs no signature and is open at the block (not paused,
    wallet cap lifted after 2022-04-02), so only claims and the whitelist mint stop; the card now says so with the
    refuter''s checks.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claim and whitelist compare ecrecover with the slot 0x163 signer; the bytecode writes 0x163 only in the initializer, upgrade is owner-only (same EOA), and all node checks pass"
  claims: "7064265b3920d89b5af748544b50a6534374a5463e54d3fd0be0851013f7b72d"
- who: "skylenet:T-01a2bf16-75a5-750a-9101-17ab179dd4f3, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks (claim-signer, verify-compare, ecrecover, treasury-transfer, init-store, upgrade-auth) back the signed claim; signer=owner plain key can upgrade; treasury approval false; no duplicate."
  claims: "7db78993f77248802adeb603684c29b4069cd973df48fb980b1b87973b8fd2b0"
related: []
---

## What happens

This sale takes 0.1 ETH a mint and hands the token over later, by a claim that needs an ECDSA signature of one stored key. If that key's account takes real code, buyers can't collect what they paid for until the owner upgrades, and can't make it vouch. 11 paid mints were undelivered at the block.

## Evidence

- The [implementation](https://etherscan.io/address/0x244e6a0f274b1b40b364b083fbe08d890f69bc23#code) recovers the signature with ecrecover and requires the stored signer before it delivers a reserved mint.
- The [signer](https://etherscan.io/address/0x117972bce574ec4df255075affb837dcfa5a7600) is also the owner, an account with no code; the key is set at initialization and the owner can upgrade.
- [The sale](https://etherscan.io/address/0xa96259408d26f2693e8d017cd2908e6726cb43e5#code) still holds undelivered reservations; its treasury has not approved it on the token, so claims wait on that.

## Reviewer notes

### Mechanism

Unverified UUPS implementation behind an EIP-1967 proxy, read from bytecode. mintWhitelist(uint256,bytes) and the public mint(uint256) take 0.1 ETH per mint, forward it to a treasury fixed at initialization, and record each mint index against the buyer (mapping at slot 0x160). mintWhitelist also requires a signature: function 0x1803 hashes abi.encode(msg.sender), adds the eth_sign prefix, recovers with the precompile (all gas forwarded) and compares with the signer at slot 0x163. Delivery is function 0x27324f32 (and 0x67a75d57, which loops over it): it requires a reserved index, a Merkle proof against merkleRoot, and a signature over two arguments that function 0x0f1c recovers and compares with the slot 0x163 signer; it then clears the reservation and calls safeTransferFrom on the ERC-1155 token at slot 0x165, from the treasury to the buyer. Slot 0x163 is written once, in the initializer (initialized flag set at slot 0); no setter writes it. upgradeTo and upgradeToAndCall check msg.sender against the owner at slot 0x97, which is the same account as the signer. No ERC-1271 selector is in the code. At the block: not paused (slot 0x16b is 0), 17 indexes sold, 11 of them still reserved (indexes 4, 5, 6, 9 to 16; two held by the signer itself), and the treasury, an account with no code, has not approved the sale on the token, so a claim reverts until it does. Two of the 11 belong to the signer itself; the others are buyers' who paid the treasury. Unfixed: third-party. Rated HIGH: people who paid would lose what they bought, and an upgrade by the live owner prevents it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation.
- Ruled out: a setter for the signer: no setSigner selector, and the only write to slot 0x163 is in the initializer, which slot 0 marks as done; the minter-role functions set times and whitelists, not the signer.
- Ruled out: a closed path: claims need the treasury's approval on the token (false at the block), but the treasury is an account with no code and 135 transactions, so it can approve again; the card states the dormancy.
- Ruled out: a direct path for buyers: the public mint replaces the whitelisted mint without a signature, but delivery of a reservation has no unsigned path in this contract; the treasury could send the tokens itself, outside this contract.
- Not established: which project runs the sale. Neither contract names it. It does not change the rating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: the open questions were answered or stated as not established, so the card can be confirmed (#6034).
