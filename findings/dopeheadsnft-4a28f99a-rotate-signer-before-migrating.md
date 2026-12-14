---
id: dopeheadsnft-4a28f99a-rotate-signer-before-migrating
format: 2
title: DopeHeads whitelist mint stops if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can rotate the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a28f99a98d92da40c31135cbc918a8ea96af878'
  name: DopeHeadsNFT
  code: verified
  code_url: https://etherscan.io/address/0x4a28f99a98d92da40c31135cbc918a8ea96af878#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb3661d21fecdab6632625d8d2dd15f64f6534ff1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the whitelist signer keys with setSigners before either signer account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4a28f99a98d92da40c31135cbc918a8ea96af878'
  file: DopeHeadsNFT.sol
  line: 306
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: compare
  source: '0x4a28f99a98d92da40c31135cbc918a8ea96af878'
  file: DopeHeadsNFT.sol
  line: 1680
  has: require(getRecoverAddress(signature) == signer1, "Not Whitelisted 1");
  says: the recovered address must equal the stored key signer1
  for:
  - evidence-1
  - justification
  - what
- id: compare2
  source: '0x4a28f99a98d92da40c31135cbc918a8ea96af878'
  file: DopeHeadsNFT.sol
  line: 1686
  has: require(getRecoverAddress(signature) == signer2, "Not Whitelisted 2");
  says: the recovered address must equal the stored key signer2
  for:
  - what
- id: gate
  source: '0x4a28f99a98d92da40c31135cbc918a8ea96af878'
  file: DopeHeadsNFT.sol
  line: 1815
  has: external payable onlyWhitelist1(sign)
  says: the whitelist mint carries the stored-key check
  for:
  - what
- id: setter
  source: '0x4a28f99a98d92da40c31135cbc918a8ea96af878'
  file: DopeHeadsNFT.sol
  lines:
  - 1667
  - 1670
  has: function setSigners(address _signer1, address _signer2) external onlyOwner
  says: setSigners replaces both keys and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stored1
  storage: '0x4a28f99a98d92da40c31135cbc918a8ea96af878'
  slot: '0x9'
  is: '0x00000000000000000000000079fba1ed64c8c9f0ebdba014eb162448e90480ad'
  says: signer1 is 0x79fba1ed64c8c9f0ebdba014eb162448e90480ad at the block
  for:
  - evidence-1
  - what
- id: stored2
  storage: '0x4a28f99a98d92da40c31135cbc918a8ea96af878'
  slot: '0xa'
  is: '0x000000000000000000000000176f184146a1cb7017ce33f9bbc5e62c104d7b96'
  says: signer2 is 0x176f184146a1cb7017ce33f9bbc5e62c104d7b96 at the block
  for:
  - what
- id: owner
  call: '0x4a28f99a98d92da40c31135cbc918a8ea96af878'
  fn: owner()(address)
  is: '0xb3661d21fecdab6632625d8d2dd15f64f6534ff1'
  says: the owner that can replace the keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xb3661d21fecdab6632625d8d2dd15f64f6534ff1'
  is: empty
  says: the owner is an account with no code, so it can call the setter
  for:
  - action
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0xb3661d21fecdab6632625d8d2dd15f64f6534ff1'
  min: 1
  says: the owner account has sent transactions of its own
  for:
  - evidence-2
- id: signer1-code
  code: '0x79fba1ed64c8c9f0ebdba014eb162448e90480ad'
  is: empty
  says: signer1 holds no real code at the block, so its signatures count today
  for:
  - justification
  - what
- id: signer2-code
  code: '0x176f184146a1cb7017ce33f9bbc5e62c104d7b96'
  is: empty
  says: signer2 holds no real code at the block
  for:
  - what
- id: sale-wl
  call: '0x4a28f99a98d92da40c31135cbc918a8ea96af878'
  fn: saleWLOpen()(bool)
  is: false
  says: the whitelist sale is closed at the block
  for:
  - what
- id: sale
  call: '0x4a28f99a98d92da40c31135cbc918a8ea96af878'
  fn: saleOpen()(bool)
  is: false
  says: the public sale is closed at the block
  for:
  - what
- id: reopen-wl
  source: '0x4a28f99a98d92da40c31135cbc918a8ea96af878'
  file: DopeHeadsNFT.sol
  lines:
  - 1751
  - 1753
  has: function startWLSale() external onlyOwner
  says: the owner can reopen the whitelist sale
  for:
  - what
- id: reopen
  source: '0x4a28f99a98d92da40c31135cbc918a8ea96af878'
  file: DopeHeadsNFT.sol
  lines:
  - 1743
  - 1745
  has: function startSale() external onlyOwner
  says: the owner can reopen the public sale
  for:
  - what
- id: supply-left
  storage: '0x4a28f99a98d92da40c31135cbc918a8ea96af878'
  slot: '0x11'
  is: '0x3eb'
  says: _currentId is 1,003, so a reopened sale can still mint below the cap
  for:
  - notes
- id: cap
  source: '0x4a28f99a98d92da40c31135cbc918a8ea96af878'
  file: DopeHeadsNFT.sol
  line: 1781
  has: require (_currentId + totalMint <= maxSupply, "You cannot mint any more");
  says: minting stops when _currentId reaches maxSupply
  for:
  - notes
- id: maxsupply
  call: '0x4a28f99a98d92da40c31135cbc918a8ea96af878'
  fn: maxSupply()(uint256)
  is: 10000
  says: the supply cap is 10,000
  for:
  - notes
- id: sig-ok
  call: '0x4a28f99a98d92da40c31135cbc918a8ea96af878'
  fn: mintWL1(uint256,uint256,uint256,bytes)
  args:
  - 1
  - 0
  - 0
  - '0x970220d70c480da004aa986cf7c65735a9125cbe5097083bb5fc01a9211c266354849a9321670606456832cb04a3c2288de6893cde36be8bfadbec881dc1a19b1c'
  from: '0x3Cf2C4bDE76F62FB7fEe2030a1b8225dA16BD622'
  reverts_with: Insufficient payment
  says: the real mint's signature passes the signer check at the block and the call stops at the payment check
  for:
  - evidence-3
- id: sig-bound
  call: '0x4a28f99a98d92da40c31135cbc918a8ea96af878'
  fn: mintWL1(uint256,uint256,uint256,bytes)
  args:
  - 1
  - 0
  - 0
  - '0x970220d70c480da004aa986cf7c65735a9125cbe5097083bb5fc01a9211c266354849a9321670606456832cb04a3c2288de6893cde36be8bfadbec881dc1a19b1c'
  from: '0xb3661d21fecdab6632625d8d2dd15f64f6534ff1'
  reverts_with: Not Whitelisted 1
  says: the same signature from another sender fails the signer check
  for:
  - evidence-3
- id: mint-tx
  tx: '0x2af2933b7fd5ab8079209c49303b524139bb72c0a1933703ad42baed0beb74cc'
  to: '0x4a28f99a98d92da40c31135cbc918a8ea96af878'
  ok: true
  says: a real whitelist mint called this contract and succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4a28f99a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DopeHeadsNFT''s whitelist mints recover the caller''s signature and require it to equal signer1 or
    signer2, which setSigners replaces for the owner alone (owner 0xb3661d..., a live EOA, nonce 84). INFORMATIONAL,
    PQ-17: nothing fails unless a signer''s account takes real code, and the owner can replace it first. The whitelist
    sale is closed at the block with 1,003 of 10,000 minted and the owner can reopen it, so the card states dormancy.
    mint() needs no signature, so only the whitelist path is at issue. Refuter agreed, re-running the 2022 mint''s
    signature against the stored keys.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The whitelist mints recover the caller's signature and require it to equal signer1 or signer2, which setSigners replaces for the owner alone; the sale is closed with 1,003 of 10,000 minted and the owner can reopen it. PQ-17 and INFORMATIONAL fit."
  claims: "e9beb07619c9c1e74f400c0067b6485b41cfd5dba5542787edca07c64b774ba0"
related: []
---

## What happens

A whitelist mint of these NFTs passes only when the caller's signature recovers to the stored key for that sale. Both sales are closed now; the owner can reopen them. If a signer's account takes real code, its signature recovers nothing, so that mint stops for everyone until the key is replaced.

## Evidence

- The [verified source](https://etherscan.io/address/0x4a28f99a98d92da40c31135cbc918a8ea96af878#code) recovers the signature with ecrecover and requires it to equal the stored key.
- [setSigners](https://etherscan.io/address/0x4a28f99a98d92da40c31135cbc918a8ea96af878#code) replaces both keys and only the [owner](https://etherscan.io/address/0xb3661d21fecdab6632625d8d2dd15f64f6534ff1#code) can call it; that account has sent transactions.
- A [real whitelist mint](https://etherscan.io/tx/0x2af2933b7fd5ab8079209c49303b524139bb72c0a1933703ad42baed0beb74cc) called this contract and succeeded; its signature still passes the whitelist check.

## Reviewer notes

### Mechanism

Whitelist.getRecoverAddress (DopeHeadsNFT.sol lines 1672-1676) hashes this contract's address with msg.sender, applies the EIP-191 prefix and recovers with ECDSA.recover, which calls the ecrecover precompile (line 306). The modifiers onlyWhitelist1 and onlyWhitelist2 (lines 1678-1688) require the recovered address to equal the storage variables signer1 and signer2 (slots 9 and 10); mintWL1 and mintWL2 (lines 1815 and 1827) carry them, and the modifier runs before the payment and sale checks. setSigners (lines 1667-1670) is onlyOwner and needs no signature from the old key. At block 26,438,999: signer1 0x79fba1ed..., signer2 0x176f1841..., owner 0xb3661d21... with nonce 84, both sales closed, _currentId 1,003 of maxSupply 10,000, so a reopened sale can still mint. A real mintWL1 transaction's signature still passes the modifier at the block (the call stops at 'Insufficient payment'), and the same call from another sender stops at 'Not Whitelisted 1'.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or another route for a signer whose account has code: there is none; the only test is the ECDSA recovery compared with the stored address (lines 1672-1688).
- Ruled out: A direct path that makes the signer unnecessary: mint() needs no signature and mintAirdrop is onlyOwner, so the card speaks of the whitelist mint alone and does not call it the only way to mint.
- Ruled out: Path closed for good: no; both sales are off at the block, but startSale and startWLSale are onlyOwner, the owner is a live account with no code, and _currentId (1,003) is below maxSupply (10,000).
- Ruled out: Already broken with nobody migrating: no; both signer accounts hold no code at the block, so the recovery works today and the mint only stops if a signer's account takes real code.
- Ruled out: A signature another party re-checks later (a re-checked signature): the signature is checked in the same call that uses it, so this is a notice, not a rated signature finding.
- Ruled out: A fixed gas amount: the library calls the ecrecover builtin (line 306), which forwards the remaining gas, so nothing is capped below the new price.
- Ruled out: Other addresses running this code: the code family holds one address, this one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
