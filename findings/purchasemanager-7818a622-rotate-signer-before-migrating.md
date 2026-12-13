---
id: purchasemanager-7818a622-rotate-signer-before-migrating
format: 2
title: Lazy Cubs allowlist mint fails if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7818a622b17a338951a9d1441695a9a3744c4c76'
  name: PurchaseManager
  code: verified
  code_url: https://etherscan.io/address/0x7818a622b17a338951a9d1441695a9a3744c4c76#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1876071eba65c9905bc2386a8cd05dc8913ac8fe'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Replace the allowlist signer with setSignerAccount before moving that key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7818a622b17a338951a9d1441695a9a3744c4c76'
  file: contracts/PurchaseManager.sol
  lines:
  - 206
  - 208
  has: 'require(signer == signerAccount, "ECDSA: invalid signature");'
  says: mintAllowlist recovers the signature with ecrecover and requires it to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: title
  source: '0x7818a622b17a338951a9d1441695a9a3744c4c76'
  file: contracts/PurchaseManager.sol
  line: 12
  has: Purchase Manager for Lazy Cubs Collection
  says: the source names the contract the purchase manager of the Lazy Cubs collection
  for:
  - what
- id: signer
  storage: '0x7818a622b17a338951a9d1441695a9a3744c4c76'
  slot: '0x1'
  is: '0x000000000000000000000000e7593eec036793d98792435bd2e9a48dd011e8f6'
  says: the stored signer key is 0xe7593eec036793d98792435bd2e9a48dd011e8f6
  for:
  - what
- id: signer-code
  code: '0xe7593eec036793d98792435bd2e9a48dd011e8f6'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: closed
  call: '0x7818a622b17a338951a9d1441695a9a3744c4c76'
  fn: isAllowlistSaleOpen()(bool)
  is: false
  says: the allowlist sale is closed at the block
  for:
  - what
- id: minted
  call: '0x7818a622b17a338951a9d1441695a9a3744c4c76'
  fn: totalMintedDuringAllowlistSale()(uint256)
  is: 998
  says: 998 allowlist mints are used
  for:
  - what
- id: cap
  call: '0x7818a622b17a338951a9d1441695a9a3744c4c76'
  fn: MAX_CUBS_ALLOWLIST()(uint256)
  is: 2000
  says: the allowlist cap is 2,000
  for:
  - what
- id: reopen
  source: '0x7818a622b17a338951a9d1441695a9a3744c4c76'
  file: contracts/PurchaseManager.sol
  lines:
  - 77
  - 79
  has: function setOpenAllowlistTimestamp(uint256 _timestamp) public onlyOwner {
  says: the owner sets the time the allowlist sale opens
  for:
  - evidence-2
  - what
- id: rotate
  source: '0x7818a622b17a338951a9d1441695a9a3744c4c76'
  file: contracts/PurchaseManager.sol
  lines:
  - 69
  - 71
  has: signerAccount = _newSigner;
  says: setSignerAccount, owner only, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x7818a622b17a338951a9d1441695a9a3744c4c76'
  fn: owner()(address)
  is: '0x1876071eba65c9905bc2386a8cd05dc8913ac8fe'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0x1876071eba65c9905bc2386a8cd05dc8913ac8fe'
  is: 23
  says: the owner account has sent 23 transactions, so it is a live key
  for:
  - justification
- id: claim
  source: '0x7818a622b17a338951a9d1441695a9a3744c4c76'
  file: '@metacrypt/contracts/src/access/OwnableClaimable.sol'
  lines:
  - 10
  - 12
  has: payable(owner()).transfer(address(this).balance);
  says: sale proceeds the contract receives go to the owner
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7818a622b17a338951a9d1441695a9a3744c4c76'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: mutate-tx
  tx: '0x99c99d9cf6e9728e3a5374aec23ce0e19e7c868d9e35f74eab0ba76365cf8e16'
  to: '0x7818a622b17a338951a9d1441695a9a3744c4c76'
  ok: true
  says: a mutate call to the contract succeeded in October 2026, so it still mints
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7818a622, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Lazy Cubs PurchaseManager: mintAllowlist accepts only a signature that ecrecover matches to the
    stored signer (slot 1), no ERC-1271; setSignerAccount lets the owner (account without code, 23 transactions)
    replace it. Allowlist sale closed at the block (998 of 2,000), reopenable by the owner. Migration notice, PQ-17,
    INFORMATIONAL (from LOW). Refuter agreed; no corrections by the reader.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PurchaseManager.sol 192-217 requires ecrecover to equal signerAccount; setSignerAccount (69-71) is the owner's; closed and minted read the sale shut at 998 of 2,000"
  claims: "d9ec62d741d65beaf0397f173cc2b5ab781aa5973fce3db2358628ce01bfdc1b"
related: []
---

## What happens

This Lazy Cubs sale contract mints allowlist cubs only with an ECDSA signature from one stored signer key. The allowlist sale is closed at this block, 998 of 2,000 mints used; the owner can reopen it. If the signer's account takes real code, these mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [mintAllowlist](https://etherscan.io/address/0x7818a622b17a338951a9d1441695a9a3744c4c76#code) recovers the signature with ecrecover and requires the stored signer key.
- The [owner](https://etherscan.io/address/0x1876071eba65c9905bc2386a8cd05dc8913ac8fe) can replace the key with setSignerAccount and reopen the sale with setOpenAllowlistTimestamp.

## Reviewer notes

### Mechanism

mintAllowlist (PurchaseManager.sol, lines 192-217) requires the allowlist window open, payment, a per-buyer limit of mintingLimitAllowlist and a cap of 2,000. It hashes Data(address target) with msg.sender under an EIP-712 domain, calls ecrecover and requires the result to equal signerAccount (storage slot 1), then mints through LazyCubs.safeMint. setSignerAccount (lines 69-71, onlyOwner) replaces the key; setOpenAllowlistTimestamp (lines 77-79, onlyOwner) opens or closes the window. At block 26,438,999 the window timestamp is 0 (closed), 998 allowlist mints are used, the signer 0xe759...e8f6 has no code and nonce 0, and the owner 0x1876...c8fe is an account with no code and nonce 23. The contract still mints: a mutate transaction in October 2026 succeeded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: mintAllowlist compares the ecrecover result directly with signerAccount (lines 206-208).
- Ruled out: a closed path: the window is closed, but the owner, an account with no code that has sent 23 transactions, can reopen it, and 1,002 allowlist mints remain under the cap.
- Ruled out: a direct path without signature: mintPublic sells without a signature, but it is a separate public sale, also closed at the block.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call that forwards all gas; no replay of this contract is listed.
- Ruled out: funds at stake: the contract holds no ETH at the block, and the owner sweeps ETH and tokens with claimNative and claimToken.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
