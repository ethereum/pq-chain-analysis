---
id: d3generatorerc721-036da4d1-signer-upgrade-only
format: 2
title: NFT whitelist mints stop if the signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint at the signed price and can''t make it vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x036da4d136c0e0b62cbde71f88c346518b22a0c7'
  name: D3generatorERC721
  code: verified
  code_url: https://etherscan.io/address/0x524b35b479e1c77a988b2c72993e5ca7c0d7e3e4#code
  proxy_of: '0x524b35b479e1c77a988b2c72993e5ca7c0d7e3e4'
  copies: 14
  family: 58a19a4c7586dc2a70748104339c2bc3
  upgradeable: 'yes'
  admin: '0x1d25edc855d8651db3c29a482f9717d2d62ec152'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade the contract to replace the whitelist signer before the owner account that holds that key moves
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x524b35b479e1c77a988b2c72993e5ca7c0d7e3e4'
  file: contracts/D3generatorERC721.sol
  line: 188
  has: address signer = ECDSA.recover(
  says: mintWhitelist recovers the signer with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x524b35b479e1c77a988b2c72993e5ca7c0d7e3e4'
  file: contracts/D3generatorERC721.sol
  line: 195
  has: require(signer == signerAddress);
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setonce
  source: '0x524b35b479e1c77a988b2c72993e5ca7c0d7e3e4'
  file: contracts/D3generatorERC721.sol
  line: 57
  has: signerAddress = _signerAddress;
  says: the signer is written in initialize
  for:
  - evidence-1
  - justification
  - what
- id: initialized
  storage: '0x036da4d136c0e0b62cbde71f88c346518b22a0c7'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized, so initialize cannot run again
  for:
  - justification
  - what
- id: ecrec
  source: '0x524b35b479e1c77a988b2c72993e5ca7c0d7e3e4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library (v4.8.0) calls ecrecover and nothing else
  for:
  - evidence-1
  - what
- id: signer
  storage: '0x036da4d136c0e0b62cbde71f88c346518b22a0c7'
  slot: '0x102'
  is: '0x000000000000000000000000a478b0b49c1131599ff16eb70d61f7926e9a9249'
  says: the stored signer (slot 258) is 0xa478b0b49c1131599ff16eb70d61f7926e9a9249
  for:
  - action
  - what
- id: owner
  call: '0x036da4d136c0e0b62cbde71f88c346518b22a0c7'
  fn: owner()(address)
  is: '0xa478b0b49c1131599ff16eb70d61f7926e9a9249'
  says: the owner is the same account as the signer
  for:
  - action
  - what
- id: signercode
  code: '0xa478b0b49c1131599ff16eb70d61f7926e9a9249'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: signernonce
  nonce: '0xa478b0b49c1131599ff16eb70d61f7926e9a9249'
  is: 9
  says: the signer account has a nonce of 9
  for:
  - what
- id: supply
  call: '0x036da4d136c0e0b62cbde71f88c346518b22a0c7'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token has been minted
  for:
  - what
- id: paused
  call: '0x036da4d136c0e0b62cbde71f88c346518b22a0c7'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: publicmint
  source: '0x524b35b479e1c77a988b2c72993e5ca7c0d7e3e4'
  file: contracts/D3generatorERC721.sol
  line: 199
  has: function mint(uint256 _mintAmount) public payable whenNotPaused {
  says: anyone can mint at mintCost while the contract is not paused
  for:
  - what
- id: withdraw
  source: '0x524b35b479e1c77a988b2c72993e5ca7c0d7e3e4'
  file: contracts/D3generatorERC721.sol
  line: 214
  has: '(bool os, ) = payable(owner()).call{value: address(this).balance}("");'
  says: mint payments are withdrawn to the owner
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x036da4d136c0e0b62cbde71f88c346518b22a0c7'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: proxyadmin
  storage: '0x036da4d136c0e0b62cbde71f88c346518b22a0c7'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000001d25edc855d8651db3c29a482f9717d2d62ec152'
  says: the proxy's admin is the ProxyAdmin 0x1d25edc855d8651db3c29a482f9717d2d62ec152
  for:
  - action
  - what
- id: upgradesel
  selector: '0x1d25edc855d8651db3c29a482f9717d2d62ec152'
  fn: upgrade(address,address)
  says: the ProxyAdmin has an upgrade function
  for:
  - action
- id: pacheck
  call: '0x1d25edc855d8651db3c29a482f9717d2d62ec152'
  fn: getProxyAdmin(address)(address)
  args:
  - '0x036da4d136c0e0b62cbde71f88c346518b22a0c7'
  is: '0x1d25edc855d8651db3c29a482f9717d2d62ec152'
  says: the ProxyAdmin reports itself as this proxy's admin
  for:
  - action
- id: paowner
  call: '0x1d25edc855d8651db3c29a482f9717d2d62ec152'
  fn: owner()(address)
  is: '0xdf467d8bb9add0f86283f8d19a696b66774db0ce'
  says: the ProxyAdmin's owner can upgrade the proxy
  for:
  - action
- id: paownernonce
  nonce: '0xdf467d8bb9add0f86283f8d19a696b66774db0ce'
  is: 416
  says: the ProxyAdmin's owner is a live account with a nonce of 416
  for:
  - action
- id: "who-sends"
  source: "0x524b35b479e1c77a988b2c72993e5ca7c0d7e3e4"
  file: "contracts/D3generatorERC721.sol"
  line: 196
  has: "_mintLoop(msg.sender, _mintAmount);"
  says: "mintWhitelist acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-036da4d1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: D3generatorERC721 proxy: whitelist signer set only at initialize, replaceable only by upgrade; moved
    to signer-upgrade-only, PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proxy runs verified D3generatorERC721. mintWhitelist requires the OZ 4.8 ECDSA.recover result to equal signerAddress, which only initialize writes and which is already set, so only an upgrade through the live ProxyAdmin owner replaces it. Public mint stays open. PQ-17 INFORMATIONAL under signer-upgrade-only fits."
  claims: "d62d59ec4bc8fea7617fcbe0001dfea42fdc2bc678978cff8bba0cc8dc38180a"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only the signed whitelist mint stops (public mint stays open); supply 0, 0 ETH; signer written once in initialize, only an upgrade replaces it, so third-party holds."
  claims: "d69cc67b66d2dd7661d6fbf519489ef7dade8e7e6553192eb6ac9ac7fd2ba938"
related: []
---

## What happens

This NFT collection mints to a buyer at a price its signer key, the owner's account, approves with an ECDSA signature. If that account takes real code, signed mints fail until an upgrade and buyers can't make it vouch; public minting stays open. No token is minted yet.

## Evidence

- [mintWhitelist](https://etherscan.io/address/0x524b35b479e1c77a988b2c72993e5ca7c0d7e3e4#code) recovers the signer with ECDSA and requires it to equal the stored signer, which only initialize sets.

## Reviewer notes

### Mechanism

The proxy (a transparent proxy whose admin is a ProxyAdmin contract) runs D3generatorERC721. mintWhitelist (lines 181-197) recovers an address with OpenZeppelin ECDSA 4.8.0 (ECDSA.recover over an eth-signed hash of buyer, amount and price; the library calls ecrecover at line 152 and has no ERC-1271 path) and requires it to equal signerAddress (line 195), then mints. signerAddress is written only in initialize (line 57), an initializer that already ran (slot 0 is 1). At the block it equals the owner, an account with no code and a nonce of 9. mintWhitelist has no pause guard; the contract is not paused and its supply is 0 of 10,000. The ProxyAdmin, owned by a live account with an EIP-7702 delegation and a nonce of 416, can upgrade the implementation to set a new signer. Amended text: buyers need the key's signature and lose the mint at the signed price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: an ERC-1271 or code-first check: the library is OpenZeppelin ECDSA 4.8.0, which only calls ecrecover (line 152); nothing asks the signer's code.
- Ruled out: a function that replaces the signer: signerAddress is assigned only in initialize (line 57), and initialize cannot run again (slot 0 is 1), so the row's old issue (a key a function can replace) is changed to a key only an upgrade can replace.
- Ruled out: a signed shortcut (the holder keeping the same act by a direct call): the signer's act is approving one buyer at a chosen price; public mint is open to all at mintCost (0.001 ETH) and owner airDrop mints for free, neither grants a signed price, so this stays a stored-key notice.
- Ruled out: a fixed gas amount: the recovery goes through the ECDSA library's ecrecover with all gas forwarded; no replays are listed for this code.
- Ruled out: a closed path: the contract is initialized, not paused, and its supply is 0 of 10,000, so signed mints remain open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
