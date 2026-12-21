---
id: elemental-57b82acd-entry-by-own-signature-only
format: 2
title: ELEMENTAL's signed mints stop for buyers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a buyer that moves its account to real code; nothing a buyer already holds is affected.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  name: ELEMENTAL
  code: verified
  code_url: https://etherscan.io/address/0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcbe1d217837b7c1f1d33b4154eab4a9d1b36de71'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Warn buyers that signed mints stop once an account takes real code; the owner can open the public sale or
  gift tokens.
evidence_level: source
checks:
- id: sig-og
  source: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  file: Elemental.sol
  line: 68
  has: require(check(name, signature) == msg.sender, "Signature Invalid");
  says: mintOG requires the recovered signer to equal the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-allow
  source: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  file: Elemental.sol
  line: 84
  has: require(check(name, signature) == msg.sender, "Signature Invalid");
  says: mintAllowlist requires the recovered signer to equal the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  file: Elemental.sol
  lines:
  - 135
  - 138
  has: return ECDSA.recover(digest, signature);
  says: check recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: hash
  source: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  file: Elemental.sol
  lines:
  - 140
  - 145
  has: keccak256("Web3Struct(string name)")
  says: the signed message is an EIP-712 struct holding a caller-chosen name
  for:
  - what
- id: ecrec
  source: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  file: ECDSA.sol
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover builtin, which forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  file: ECDSA.sol
  lines:
  - 170
  - 172
  has: if (signer == address(0)) {
  says: an empty recovery is treated as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  file: ECDSA.sol
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts when the recovery returns nothing
  for:
  - justification
  - what
- id: public-fn
  source: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  file: Elemental.sol
  lines:
  - 98
  - 100
  has: function mintPublic(uint256 _tokenAmount) public payable {
  says: mintPublic has no signature parameter
  for:
  - action
  - evidence-2
  - what
- id: public-flag
  source: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  file: Elemental.sol
  line: 100
  has: require(publicStatus,"Public sale is not active");
  says: mintPublic runs only while the public sale flag is on
  for:
  - action
  - evidence-2
- id: public-off-call
  call: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  fn: mintPublic(uint256)
  args:
  - 1
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Public sale is not active
  says: a mintPublic call from another account reverts because the public sale is off
  for:
  - evidence-2
- id: og-off
  call: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  fn: OGStatus()(bool)
  is: false
  says: the OG sale is off at the block
  for:
  - what
- id: allow-off
  call: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  fn: allowlistStatus()(bool)
  is: false
  says: the allowlist sale is off at the block
  for:
  - what
- id: public-off
  call: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  fn: publicStatus()(bool)
  is: false
  says: the public sale is off at the block
  for:
  - evidence-2
  - what
- id: price-og
  storage: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  slot: '0xe'
  is: '0x2c68af0bb140000'
  says: the OG sale price is 0.2 ETH at the block
  for:
  - notes
- id: price-allow
  storage: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  slot: '0xf'
  is: '0x2c68af0bb140000'
  says: the allowlist sale price is 0.2 ETH at the block
  for:
  - notes
- id: price-public
  storage: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  slot: '0x10'
  is: '0x429d069189e0000'
  says: the public sale price is 0.3 ETH at the block
  for:
  - notes
- id: supply
  call: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  fn: totalSupply()(uint256)
  is: 1
  says: one token exists at the block
  for:
  - notes
- id: max-supply
  call: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  fn: maxSupply()(uint256)
  is: 2022
  says: the supply cap is 2,022
  for:
  - notes
- id: owner
  call: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  fn: owner()(address)
  is: '0xcbe1d217837b7c1f1d33b4154eab4a9d1b36de71'
  says: the owner at the block is 0xcbe1...de71
  for:
  - evidence-3
  - what
- id: owner-eoa
  code: '0xcbe1d217837b7c1f1d33b4154eab4a9d1b36de71'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - what
- id: owner-live
  nonce: '0xcbe1d217837b7c1f1d33b4154eab4a9d1b36de71'
  is: 86
  says: the owner has sent 86 transactions; it is a live key
  for:
  - evidence-3
  - what
- id: setters
  source: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  file: Elemental.sol
  lines:
  - 213
  - 221
  has: function setOG(bool _wlstatus) public onlyOwner {
  says: the owner switches the OG, allowlist and public sale flags with setOG, setAllowlist and setP
  for:
  - action
  - evidence-3
  - what
- id: gift
  source: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  file: Elemental.sol
  line: 114
  has: function gift(uint[] calldata gifts, address[] calldata recipient) external onlyOwner{
  says: the owner can mint tokens to chosen recipients with no signature
  for:
  - action
- id: withdraw
  source: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  file: Elemental.sol
  lines:
  - 228
  - 231
  has: function withdraw() public payable onlyOwner {
  says: the owner withdraws the contract's ETH without a signature
  for:
  - notes
- id: release
  source: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  file: Payment.sol
  line: 102
  has: function release(address payable account) public virtual {
  says: release pays a payee's share with no signature
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - notes
- id: no-proxy
  storage: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgrade function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: reader-166, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-166, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Re-rated from LOW PQ-20 to INFORMATIONAL PQ-21 (candidate): 0x57b82acd is ELEMENTAL, a verified
    ERC721A NFT sale, not account logic. mintOG and mintAllowlist require check(name, signature) == msg.sender (the
    caller), and all three sale flags are off at the block (the public mint needs no signature but is off and at
    a different price, while the owner can reopen sales), so joining by signature has no direct equivalent now;
    a buyer whose account takes real code loses those mints and keeps the delegation. Under the amended text the
    buyer sends the transaction and its own account can vouch, so no unfixed. Card elemental-57b82acd-entry-by-own-signature-only;
    refuter agreed.'
- who: "reader-166"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's pattern, signed-mint checks, dormant sale flags, owner controls, balances and amended-text coverage hold on the re-run checks."
  claims: "45a070638fd2991049396f79def38d9bbf1fd651c5af017c500919391740b2fb"
- who: "reader-166, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's pattern, signed-mint checks, dormant sale flags, owner controls, balances and amended-text coverage hold on the re-run checks."
  claims: "45a070638fd2991049396f79def38d9bbf1fd651c5af017c500919391740b2fb"
related: []
---

## What happens

ELEMENTAL's OG and allowlist mints need an ECDSA signature recovering to the caller itself. A buyer whose account takes real code cannot use them; an EIP-7702 delegation keeps working. All three sales are off at the block; the owner can reopen them, and the public mint needs no signature.

## Evidence

- [mintOG and mintAllowlist](https://etherscan.io/address/0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24#code) require the ECDSA-recovered signer to equal the caller.
- [mintPublic](https://etherscan.io/address/0x57b82acd5c52a5523c18447cf4cd4e3604d3fe24#code) needs no signature, but the public sale flag is off at the block.
- [The owner](https://etherscan.io/address/0xcbe1d217837b7c1f1d33b4154eab4a9d1b36de71) has no code and can call setOG, setAllowlist or setP to reopen a sale.

## Reviewer notes

### Mechanism

mintOG (Elemental.sol lines 66-80) and mintAllowlist (82-96) call check(name, signature) and require the result to equal msg.sender (68, 84). check (131-133) calls _verify (135-138), which hashes the caller-chosen name as EIP-712 Web3Struct(string name) (140-145) and calls OpenZeppelin ECDSA.recover; recover calls the ecrecover precompile (ECDSA.sol 169) and reverts with 'ECDSA: invalid signature' when it returns address(0) (ECDSA.sol 170-172, 26-27). Under EIP-8151 a caller whose account has real code recovers nothing, so these mints revert; an EIP-7702 delegation still recovers. mintPublic (98-111) has no signature parameter but requires publicStatus, false at the block; gift (114-129) is onlyOwner. All three sale flags are false at the block; the owner, an account without code (nonce 86), can call setOG, setAllowlist and setP (213-221) to reopen a sale. 1 of 2,022 tokens exists, the contract holds 0 ETH, and the public sale price (0.3 ETH) differs from the OG and allowlist prices (0.2 ETH).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code holds neither isValidSignature selector (0x1626ba7e, 0x20c13b0b).
- Ruled out: account logic of the account itself (the old root issue): the recovered address is compared with msg.sender, not with the address the code runs at (Elemental.sol 68, 84); this is an NFT sale, not EIP-7702 delegate code.
- Ruled out: a direct path at the block: mintPublic needs no signature, but publicStatus is false at the block and a mintPublic call reverts 'Public sale is not active'; it is a separate public sale at 0.3 ETH, not the 0.2 ETH OG and allowlist sales.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover builtin (ECDSA.sol 169), which forwards all remaining gas; the dossier lists no replay.
- Ruled out: a signature checked again after another party relied on it: the buyer signs a name of its own choosing and calls in the same transaction, so nothing was relied on earlier.
- Ruled out: a path closed for good: the sale flags are false at the block, but the owner is an account without code with 86 transactions and setOG, setAllowlist and setP can turn them on; 1 of 2,022 tokens exists.
- Ruled out: funds at stake: the contract holds 0 ETH at the block; sale proceeds go to the owner through withdraw and to the payees through release, neither of which needs a signature.
- Ruled out: an implementation not in use: this address is a plain contract set up by its own constructor, not a proxy target; the EIP-1967 implementation slot is empty and no upgrade function exists.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
