---
id: thecollectivecontract-72f3e998-rotate-signer-before-migrating
format: 2
title: NFT code sale stops if its whitelist signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A signer migration stops the sale; apart from that, a restarted sale mints only token 0 before ids
  clash.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72f3e99830c898fb54c6db6c4afa79824a1c4567'
  name: TheCollectiveContract
  code: verified
  code_url: https://etherscan.io/address/0x72f3e99830c898fb54c6db6c4afa79824a1c4567#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf3b021cd412a1e66cfd2992946737e31830bbdb4'
value:
  usd: 217
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the whitelist signer with setUpPresaleByCode before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x72f3e99830c898fb54c6db6c4afa79824a1c4567'
  file: gist-c2dd952f7525e468792bcc1defdec8df/contract_flat.sol
  line: 2096
  has: address recoveredAddress = ECDSA.recover(digest,signature);
  says: mintCodeSaleTokens recovers the buyer's signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x72f3e99830c898fb54c6db6c4afa79824a1c4567'
  file: gist-c2dd952f7525e468792bcc1defdec8df/contract_flat.sol
  lines:
  - 2097
  - 2100
  has: recoveredAddress == codeSaleConfig.whitelistSigner
  says: the recovered address must equal the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x72f3e99830c898fb54c6db6c4afa79824a1c4567'
  file: gist-c2dd952f7525e468792bcc1defdec8df/contract_flat.sol
  lines:
  - 2080
  - 2086
  has: require(isSalesCodeActive, "Sales by code not active.");
  says: the code sale needs a signer set and the code-sale flag on
  for:
  - what
- id: setter
  source: '0x72f3e99830c898fb54c6db6c4afa79824a1c4567'
  file: gist-c2dd952f7525e468792bcc1defdec8df/contract_flat.sol
  lines:
  - 1911
  - 1918
  has: codeSaleConfig.whitelistSigner = wls;
  says: setUpPresaleByCode replaces the whitelist signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x72f3e99830c898fb54c6db6c4afa79824a1c4567'
  file: gist-c2dd952f7525e468792bcc1defdec8df/contract_flat.sol
  line: 1913
  has: ) external onlyOwner {
  says: only the owner can call setUpPresaleByCode
  for:
  - action
  - evidence-2
  - justification
  - what
- id: activate
  source: '0x72f3e99830c898fb54c6db6c4afa79824a1c4567'
  file: gist-c2dd952f7525e468792bcc1defdec8df/contract_flat.sol
  lines:
  - 2127
  - 2129
  has: isSalesCodeActive = _isActive;
  says: the owner switches the code sale on or off with setSalesCodeIsActive
  for:
  - what
- id: withdraw
  source: '0x72f3e99830c898fb54c6db6c4afa79824a1c4567'
  file: gist-c2dd952f7525e468792bcc1defdec8df/contract_flat.sol
  lines:
  - 2143
  - 2147
  has: 'require(owner() == msg.sender || treasury ==msg.sender, "Forbidden: Caller is not authorized");'
  says: 'the ETH the contract holds goes to the owner or the treasury on withdraw: sale proceeds'
  for:
  - whose
- id: owner
  call: '0x72f3e99830c898fb54c6db6c4afa79824a1c4567'
  fn: owner()(address)
  is: '0xf3b021cd412a1e66cfd2992946737e31830bbdb4'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner-code
  code: '0xf3b021cd412a1e66cfd2992946737e31830bbdb4'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0xf3b021cd412a1e66cfd2992946737e31830bbdb4'
  is: 16
  says: the owner has sent 16 transactions
  for:
  - notes
- id: config
  call: '0x72f3e99830c898fb54c6db6c4afa79824a1c4567'
  fn: codeSaleConfig()(uint32,uint32,address)
  is:
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000'
  says: no whitelist signer is set
  for:
  - evidence-2
  - what
- id: sale-off
  call: '0x72f3e99830c898fb54c6db6c4afa79824a1c4567'
  fn: isSalesCodeActive()(bool)
  is: false
  says: the code sale is switched off
  for:
  - evidence-2
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x72f3e99830c898fb54c6db6c4afa79824a1c4567'
  is: 120000000000000000
  says: the contract holds 0.12 ETH
  for:
  - whose
- id: next-id
  call: '0x72f3e99830c898fb54c6db6c4afa79824a1c4567'
  fn: nextTokenId()(uint256)
  is: 0
  says: the code sale would number its next token 0
  for:
  - justification
  - what
- id: token-1
  call: '0x72f3e99830c898fb54c6db6c4afa79824a1c4567'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xf3b021cd412a1e66cfd2992946737e31830bbdb4'
  says: token 1 already exists
  for:
  - justification
  - what
- id: token-0
  call: '0x72f3e99830c898fb54c6db6c4afa79824a1c4567'
  fn: ownerOf(uint256)(address)
  args:
  - 0
  reverts_with: 'ERC721: owner query for nonexistent token'
  says: token 0 does not exist yet
  for:
  - what
- id: mint-id
  source: '0x72f3e99830c898fb54c6db6c4afa79824a1c4567'
  file: gist-c2dd952f7525e468792bcc1defdec8df/contract_flat.sol
  line: 2109
  has: _safeMint(msg.sender, _nextTokenId + ind);
  says: the code sale mints ids starting at nextTokenId
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-72f3e998, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''nothing breaks unless a signer migrates'' is false; nextTokenId is 0 and token
    1 already exists, so the code sale breaks after its first token with nobody migrating; what-2: ''the owner can
    set both'' must add that a restarted code sale can sell only token 0 (count 1); every later code-sale mint reverts
    ''ERC721: token already minted'' (the card was edited after this answer)'
- who: reader-37, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Code sale needs an ECDSA signature from a whitelist signer the owner (live, no code) sets; sale
    off and signer unset, so dormant. Refuter objected that nextTokenId is 0 while token 1 exists, so a restarted
    sale mints only token 0 before ids clash; the reader rewrote the justification and second line to say so and
    added the refuter''s check. INFORMATIONAL PQ-17 migration notice.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stored whitelist signer is the only key: mintCodeSaleTokens (contract_flat.sol:2096-2100) requires it, owner EOA can reset it (1911-1918); unset, sale off, nextTokenId 0, token 1 exists"
  claims: "89ae29e770d7865331286717a6d8f77f26c98a63bece43eaae00c127b7594074"
related: []
---

## What happens

This NFT's code sale mints to a buyer with an ECDSA signature from a whitelist signer the owner sets. The sale is off and no signer is set; the owner can set both, but a restarted sale mints only token 0. A signer whose account takes real code stops counting; EIP-7702 delegation keeps working.

## Evidence

- [mintCodeSaleTokens](https://etherscan.io/address/0x72f3e99830c898fb54c6db6c4afa79824a1c4567#code) recovers the buyer's signature with ECDSA and requires the stored whitelist signer.
- The [owner](https://etherscan.io/address/0xf3b021cd412a1e66cfd2992946737e31830bbdb4) sets the signer with setUpPresaleByCode; it is unset and the code sale is off.

## Reviewer notes

### Mechanism

mintCodeSaleTokens requires a non-zero whitelistSigner and isSalesCodeActive, builds an EIP-712 digest of (buyer, maxCount), recovers it with OpenZeppelin ECDSA.recover (the ecrecover precompile, all gas forwarded) and requires the result to equal codeSaleConfig.whitelistSigner. There is no ERC-1271 branch. setUpPresaleByCode (onlyOwner) writes a new non-zero whitelistSigner; setSalesCodeIsActive (onlyOwner) switches the code sale on. At the block whitelistSigner is zero and isSalesCodeActive is false, so the path is dormant; the owner is an account without code that has sent 16 transactions, so it can reopen the path by setting a signer and switching the sale on.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: mintCodeSaleTokens compares the recovered address with the stored signer and has no other branch (lines 2096-2100).
- Ruled out: a path closed for good: the signer is unset and the code sale off, but the owner, an account without code, can set both with setUpPresaleByCode and setSalesCodeIsActive.
- Ruled out: a failure under the change with nobody migrating: the recovery goes through Solidity's ecrecover with all gas forwarded, and no replays are listed for this code.
- Ruled out: a direct path for the signer: the signer has no function of its own; the owner can mint without a signature through sendPrepaid and gift, and buyers can mint through the regular sale (isActive is true), but these are not the signer's act.
- Ruled out: an independent defect, not caused by the change: the code sale numbers tokens from nextTokenId, which is 0, while token 1 already exists, so at most one code-sale token can be minted before the next mint reverts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
