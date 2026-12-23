---
id: nftindexproxy-9940d40a-signed-shortcut-lost
format: 2
title: sNFT permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9940d40a6d648655da345976e820051f2b273534'
  name: NftIndexProxy
  code: verified
  code_url: https://etherscan.io/address/0xa24bb13a39efbab2fc6392047ad40cec931b91f8#code
  proxy_of: '0xa24bb13a39efbab2fc6392047ad40cec931b91f8'
  copies: 2
  family: 4f927e3d2629acc32e280dddf2d71a82
  upgradeable: 'yes'
  admin: '0xb264487a1dd28b9ee3e6027d505951f180f57078'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sNFT holders that permit stops once their account takes real code, and to call approve directly; an
  EIP-7702 delegation keeps permit.
evidence_level: source
checks:
- id: impl
  call: '0x9940d40a6d648655da345976e820051f2b273534'
  fn: implementation()(address)
  is: '0xa24bb13a39efbab2fc6392047ad40cec931b91f8'
  says: the proxy's implementation is 0xa24bb13a39efbab2fc6392047ad40cec931b91f8
  for:
  - proxy_of
  - what
- id: owner
  call: '0x9940d40a6d648655da345976e820051f2b273534'
  fn: owner()(address)
  is: '0xb264487a1dd28b9ee3e6027d505951f180f57078'
  says: the proxy's owner is 0xb264487a1dd28b9ee3e6027d505951f180f57078
  for:
  - upgradeable
- id: owner-live
  nonce: '0xb264487a1dd28b9ee3e6027d505951f180f57078'
  min: 1
  says: the owner is a live account that has sent transactions
  for:
  - upgradeable
- id: name
  call: '0x9940d40a6d648655da345976e820051f2b273534'
  fn: name()(string)
  is: Staked Fungify NFT Index
  says: the token's name is Staked Fungify NFT Index
  for:
  - what
- id: symbol
  call: '0x9940d40a6d648655da345976e820051f2b273534'
  fn: symbol()(string)
  is: sNFT
  says: the token's symbol is sNFT
  for:
  - what
- id: supply
  call: '0x9940d40a6d648655da345976e820051f2b273534'
  fn: totalSupply()(uint256)
  is: 555554297751341172217
  says: the token has 555.55 sNFT in supply at this proxy
  for:
  - evidence-3
  - what
- id: domain-sep
  call: '0x9940d40a6d648655da345976e820051f2b273534'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xb3b2f635258e1b1ecddf0e268150c302436cc906df37c27e6faf2f043d778d59'
  says: the permit domain separator is set, so permit is initialized
  for:
  - evidence-3
  - what
- id: underlying
  call: '0x9940d40a6d648655da345976e820051f2b273534'
  fn: LIQ()(address)
  is: '0x4268a135840e5273e9dcb3dc78303767d3964f43'
  says: the staked token is 0x4268a135840e5273e9dcb3dc78303767d3964f43
  for:
  - evidence-3
  - what
- id: staked-balance
  call: '0x4268a135840e5273e9dcb3dc78303767d3964f43'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9940d40a6d648655da345976e820051f2b273534'
  is: 555554297751341172217
  says: this proxy holds 555.55 of the staked token
  for:
  - evidence-3
  - what
- id: delegate
  source: '0x9940d40a6d648655da345976e820051f2b273534'
  file: contracts/proxies/Proxy2Step.sol
  line: 15
  has: let result := delegatecall(gas(), sload(implementation.slot), 0, calldatasize(), 0, 0)
  says: every call to the proxy delegatecalls the stored implementation
  for:
  - what
- id: replace-impl
  source: '0x9940d40a6d648655da345976e820051f2b273534'
  file: contracts/proxies/Upgradeable2Step.sol
  line: 17
  has: function replaceImplementation(address impl_) public onlyOwner {
  says: the owner starts an implementation replacement
  for:
  - upgradeable
- id: accept-impl
  source: '0x9940d40a6d648655da345976e820051f2b273534'
  file: contracts/proxies/Upgradeable2Step.sol
  lines:
  - 23
  - 30
  has: implementation = msg.sender;
  says: the pending implementation becomes the implementation when it accepts
  for:
  - upgradeable
- id: permit-fn
  source: '0xa24bb13a39efbab2fc6392047ad40cec931b91f8'
  file: contracts/staking/liqStaking/sNFTIndex.sol
  line: 67
  has: function permit(
  says: permit is the token's signed approval function
  for:
  - what
- id: permit-recover
  source: '0xa24bb13a39efbab2fc6392047ad40cec931b91f8'
  file: contracts/staking/liqStaking/sNFTIndex.sol
  line: 83
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xa24bb13a39efbab2fc6392047ad40cec931b91f8'
  file: contracts/staking/liqStaking/sNFTIndex.sol
  line: 84
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) {
  says: a zero recovery or any address other than the holder reverts
  for:
  - evidence-1
  - justification
  - what
- id: permit-revert
  source: '0xa24bb13a39efbab2fc6392047ad40cec931b91f8'
  file: contracts/staking/liqStaking/sNFTIndex.sol
  line: 85
  has: revert InvalidPermitSignature();
  says: permit reverts when recovery does not return the holder
  for:
  - evidence-1
  - what
- id: permit-approve
  source: '0xa24bb13a39efbab2fc6392047ad40cec931b91f8'
  file: contracts/staking/liqStaking/sNFTIndex.sol
  line: 87
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance to the spender
  for:
  - what
- id: approve-direct
  source: '0xa24bb13a39efbab2fc6392047ad40cec931b91f8'
  file: contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 134
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stake
  source: '0xa24bb13a39efbab2fc6392047ad40cec931b91f8'
  file: contracts/staking/liqStaking/sNFTIndex.sol
  line: 108
  has: LIQ.transferFrom(msg.sender, address(this), liqAmount);
  says: stake pulls the staked token from the caller into this contract
  for:
  - what
- id: unstake
  source: '0xa24bb13a39efbab2fc6392047ad40cec931b91f8'
  file: contracts/staking/liqStaking/sNFTIndex.sol
  line: 129
  has: LIQ.transfer(msg.sender, liqAmount);
  says: unstake returns the staked token to the holder
  for:
  - what
- id: no-1271
  bytecode: '0xa24bb13a39efbab2fc6392047ad40cec931b91f8'
  has: 1626ba7e
  absent: true
  says: the implementation bytecode has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xa24bb13a39efbab2fc6392047ad40cec931b91f8'
  has: 20c13b0b
  absent: true
  says: the implementation bytecode has no legacy isValidSignature selector
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-9940d40a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This NftIndexProxy runs the verified sNftIndex implementation (0xa24bb13a) and is upgradeable
    through replaceImplementation and acceptImplementation, with a live owner. Its permit is live (the domain separator
    is set and the proxy holds 555.55 Fungify NFT Index tokens against 555.55 sNFT supply); permit recovers the
    signer with ECDSA and requires the holder, with no ERC-1271 path, while direct approve acts for msg.sender.
    A holder whose account takes real code loses permit and keeps approve: migration notice, PQ-19, INFORMATIONAL
    (the study''s LOW is replaced). The fix is a notice: use approve directly once the account takes real code.
    Corrections to the author''s draft: none; the refuter agreed without objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the proxy runs sNftIndex's permit, which recovers with ECDSA and requires the holder with no ERC-1271 selector, approve acts for msg.sender, and the proxy holds 555.55 index tokens against 555.55 supply."
  claims: "83d2835f09f1a766a90685f436f0314ccaa9f10552e82294f65aed402309d5ff"
related: []
---

## What happens

This proxy is the Staked Fungify NFT Index token; it holds the staked tokens for its 555.55 sNFT supply. A holder approves a spender with an ECDSA permit or by calling approve directly. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps it.

## Evidence

- [permit](https://etherscan.io/address/0xa24bb13a39efbab2fc6392047ad40cec931b91f8#code) recovers the signer with ecrecover and reverts unless the recovered address equals the holder.
- [approve](https://etherscan.io/address/0xa24bb13a39efbab2fc6392047ad40cec931b91f8#code) lets the holder set the same allowance by a direct call, with no signature.
- This [proxy](https://etherscan.io/address/0x9940d40a6d648655da345976e820051f2b273534) is initialized and holds the staked tokens for its 555.55 sNFT supply.

## Reviewer notes

### Mechanism

sNftIndex.permit (contracts/staking/liqStaking/sNFTIndex.sol, lines 67-88) builds an EIP-712 digest from DOMAIN_SEPARATOR and nonces[owner], recovers the signer with ecrecover (line 83) and reverts with InvalidPermitSignature when the result is address(0) or differs from the owner argument (lines 84-85); on success it calls _approve(owner, spender, value) (line 87). The NftIndexProxy at 0x9940d40a6d648655da345976e820051f2b273534 delegatecalls the implementation returned by implementation() (0xa24bb13a39efbab2fc6392047ad40cec931b91f8, Proxy2Step.sol line 15), so this code runs at the proxy. ERC20.approve (ERC20.sol lines 132-134) sets the caller's own allowance directly, with no signature. Under EIP-8151 ecrecover returns no address when the recovered account has real code, so permit reverts for that holder; approve still works, and an EIP-7702 delegation still recovers. No ERC-1271 selector is in the implementation bytecode.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the implementation bytecode and permit never calls the holder's account.
- Ruled out: another signed path: the only ecrecover call in the implementation's source is in permit, and the proxy's own source has none; stake, unstake and addRewards take no signature.
- Ruled out: a fixed gas amount: permit calls Solidity's ecrecover with the gas the call forwards, no constant gas limit.
- Ruled out: a signature another party re-checks later (PQ-15): permit checks the signature and sets the allowance in the same call.
- Ruled out: the path closed: DOMAIN_SEPARATOR is set at the block, so permit is initialized; totalSupply is 555.55 sNFT at this proxy.
- Ruled out: a replay: the dossier has no scan, use or replay leads; this finding rests on the verified source and state reads at the block.
- Ruled out: the row's family counts one other address running this proxy code; this card covers 0x9940d40a6d648655da345976e820051f2b273534 alone, which holds the supply.
- Ruled out: what the address holds: the tool reads 0 ETH and no priced tokens ($0); it holds 555.55 of the Fungify NFT Index token (0x4268a135840e5273e9dcb3dc78303767d3964f43), which the tool does not price.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
