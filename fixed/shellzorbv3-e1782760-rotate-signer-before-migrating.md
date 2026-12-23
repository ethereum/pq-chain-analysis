---
id: shellzorbv3-e1782760-rotate-signer-before-migrating
format: 2
title: 'ShellzOrb: replace the mint signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is closed; if an upgrade reopens it, a signer with real code breaks minting until the key
  is replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe17827609ac34443b3987661f4e037642f6bd9ba'
  name: ShellzOrbV3
  project: shellz-orb
  code: verified
  code_url: https://etherscan.io/address/0x9ceba66215276558f084dc24a53634a114ddb825#code
  proxy_of: '0x9ceba66215276558f084dc24a53634a114ddb825'
  copies: 1
  upgradeable: 'yes'
  admin: '0x523422e7671b1f4cb148ec5bc8848d6175b8dcb0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the signer's account to real code, and before any upgrade
  reopens the sale.
evidence_level: source
checks:
- id: recover
  source: '0x9ceba66215276558f084dc24a53634a114ddb825'
  file: contracts/ShellzOrb.sol
  lines:
  - 230
  - 231
  has: if (ECDSAUpgradeable.recover(hash, signature) != signer) {
  says: mint recovers the signature with ECDSA and compares it with the stored signer, reverting on a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9ceba66215276558f084dc24a53634a114ddb825'
  file: contracts/ShellzOrb.sol
  lines:
  - 253
  - 255
  has: function setSigner(address signer_) external onlyOwner
  says: setSigner replaces the stored signer and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x9ceba66215276558f084dc24a53634a114ddb825'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9ceba66215276558f084dc24a53634a114ddb825'
  has: 20c13b0b
  absent: true
  says: the implementation's code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: signer
  call: '0xe17827609ac34443b3987661f4e037642f6bd9ba'
  fn: signer()(address)
  is: '0xde1736b2f811a1e43ef92f6a707b198b6c09faa8'
  says: the signer the proxy stores at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xde1736b2f811a1e43ef92f6a707b198b6c09faa8'
  is: empty
  says: the stored signer's account has no code
  for:
  - evidence-3
  - justification
- id: owner
  call: '0xe17827609ac34443b3987661f4e037642f6bd9ba'
  fn: owner()(address)
  is: '0x3b6312d78bc3bb215842d054627c3a2b22f2bd9c'
  says: the owner that can call setSigner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x3b6312d78bc3bb215842d054627c3a2b22f2bd9c'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x3b6312d78bc3bb215842d054627c3a2b22f2bd9c'
  min: 1
  says: the owner has sent transactions, so its key is live
  for:
  - evidence-2
- id: sale-quantity
  call: '0xe17827609ac34443b3987661f4e037642f6bd9ba'
  fn: saleQuantity()(uint256)
  is: 0
  says: the sale quantity is 0 at the block
  for:
  - justification
  - what
- id: supply
  call: '0xe17827609ac34443b3987661f4e037642f6bd9ba'
  fn: totalSupply()(uint256)
  is: 9000
  says: all 9,000 tokens are minted at the block
  for:
  - evidence-3
  - what
- id: cap
  call: '0xe17827609ac34443b3987661f4e037642f6bd9ba'
  fn: maxSupply()(uint256)
  is: 9000
  says: the cap is 9,000, so the supply is complete
  for:
  - evidence-3
  - what
- id: mint-closed
  call: '0xe17827609ac34443b3987661f4e037642f6bd9ba'
  fn: mint(uint256,uint256,uint256,uint256,bytes)()
  args:
  - 1
  - 100
  - 0
  - 0
  - 0x
  reverts_with: '0x1e186f72'
  says: a mint of one token reverts with ExceedMaxSupply on the sale quantity at the block
  for:
  - evidence-3
  - justification
  - what
- id: cap-check
  source: '0x9ceba66215276558f084dc24a53634a114ddb825'
  file: contracts/ShellzOrb.sol
  lines:
  - 199
  - 200
  has: if (quantity > saleQuantity) { revert ExceedMaxSupply();
  says: mint refuses every quantity above the sale quantity
  for:
  - what
- id: setup
  source: '0x9ceba66215276558f084dc24a53634a114ddb825'
  file: contracts/ShellzOrb.sol
  lines:
  - 71
  - 72
  has: signer = address(0xDe1736B2F811a1e43EF92f6A707b198B6C09FAa8); saleQuantity = 8000;
  says: the signer and the 8,000 sale quantity are set once when the contract is set up
  for:
  - notes
- id: devmint
  source: '0x9ceba66215276558f084dc24a53634a114ddb825'
  file: contracts/ShellzOrbSeadropUpgradeable.sol
  line: 64
  has: function devMint(address to, uint32 quantity) external override onlyOwner
  says: the devMint that runs is the SeaDrop variant, which does not write the sale quantity
  for:
  - notes
- id: ecrecover
  source: '0x9ceba66215276558f084dc24a53634a114ddb825'
  file: node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover call with all the gas available, not a fixed amount
  for:
  - notes
- id: mint-selector
  selector: '0x9ceba66215276558f084dc24a53634a114ddb825'
  fn: mint(uint256,uint256,uint256,uint256,bytes)
  says: the running implementation exposes mint
  for:
  - notes
- id: implementation
  storage: '0xe17827609ac34443b3987661f4e037642f6bd9ba'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009ceba66215276558f084dc24a53634a114ddb825'
  says: the proxy runs the ShellzOrbV3 implementation (EIP-1967 slot)
  for:
  - notes
- id: admin
  storage: '0xe17827609ac34443b3987661f4e037642f6bd9ba'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000523422e7671b1f4cb148ec5bc8848d6175b8dcb0'
  says: the proxy's admin is the ProxyAdmin 0x523422e7671b1f4cb148ec5bc8848d6175b8dcb0
  for:
  - evidence-2
- id: admin-owner
  call: '0x523422e7671b1f4cb148ec5bc8848d6175b8dcb0'
  fn: owner()(address)
  is: '0x3b6312d78bc3bb215842d054627c3a2b22f2bd9c'
  says: the admin is owned by the live owner account, so an upgrade can be made
  for:
  - action
  - evidence-2
  - justification
- id: upgrade-selector
  selector: '0x523422e7671b1f4cb148ec5bc8848d6175b8dcb0'
  fn: upgrade(address,address)
  says: the admin exposes upgrade, so it can replace the implementation
  for:
  - action
  - evidence-2
  - justification
- id: team-comment
  source: '0x9ceba66215276558f084dc24a53634a114ddb825'
  file: contracts/ShellzOrb.sol
  line: 2
  has: Built for Shellz Orb by Pagzi / NFTApi
  says: the source names Shellz Orb as the project it was built for
  for:
  - project
- id: team-uri
  source: '0x9ceba66215276558f084dc24a53634a114ddb825'
  file: contracts/ShellzOrb.sol
  line: 80
  has: https://shellzorb.nftapi.art/meta/
  says: the contract's metadata base names the project's own site
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e1782760, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ShellzOrbV3, a proxy at 0xe1782760 of 0x9ceba662 with verified source: the public mint accepts only
    an ECDSA signature of the stored signer 0xde17 (no code), which setSigner replaces, and the owner 0x3b63 (EOA,
    nonce 283) can call it. The sale is dormant: saleQuantity is 0 and totalSupply equals maxSupply at 9,000, so
    mint reverts ExceedMaxSupply 0x1e186f72 for any quantity. Only an upgrade reopens it: initialize cannot rerun
    (Initializable slot 0 = 3), the implementation has no UUPS upgradeTo, and ProxyAdmin 0x523422e7, owned by the
    same live owner, exposes upgrade. project shellz-orb is backed by the source''s own line 2 (Built for Shellz
    Orb by Pagzi / NFTApi) and its metadata URI. The refuter agreed after trying every angle. INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint recovers with ECDSA and compares the stored signer with no ERC-1271 path, the owner-only setSigner replaces it, and the sale is closed at the 9,000 cap with only an upgrade able to reopen it."
  claims: "4a3027784188e4d67ba193136dd823151f76832062cf7d60ac769f5c3dd8534f"
related: []
---

## What happens

ShellzOrb's public mint takes an ECDSA signature of the signer it stores; a signer whose account takes real code is refused until setSigner replaces it (an EIP-7702 delegation still works). The sale is over: all 9,000 tokens are minted and the sale quantity is 0, so mint reverts for any quantity.

## Evidence

- [mint](https://etherscan.io/address/0x9ceba66215276558f084dc24a53634a114ddb825#code) recovers the signature with ECDSA and compares it with the stored signer; the code has no ERC-1271 path.
- [setSigner](https://etherscan.io/address/0x9ceba66215276558f084dc24a53634a114ddb825#code) replaces that key, owner-only; the owner is a live account, and the proxy's admin can still upgrade the code.
- The stored signer [0xde17…faa8](https://etherscan.io/address/0xde1736b2f811a1e43ef92f6a707b198b6c09faa8) has no code; all 9,000 tokens of the 9,000 cap are minted, so mint reverts for any quantity.

## Reviewer notes

### Mechanism

The public mint (ShellzOrb.sol line 183) hashes msg.sender, allowedQuantity, startTime, endTime and address(this) (lines 218-228), recovers the signature with ECDSAUpgradeable.recover (line 230) and compares it with the signer storage variable, reverting with InvalidSignature on a mismatch (line 231). setSigner (line 253) writes it and is onlyOwner. No function asks the signer through ERC-1271: neither isValidSignature selector is in the implementation's code. At the block signer() is 0xde1736b2f811a1e43ef92f6a707b198b6c09faa8 (no code) and owner() is 0x3b6312d78bc3bb215842d054627c3a2b22f2bd9c (no code, nonce 283). The mint is dormant: saleQuantity is 0 and totalSupply equals maxSupply at 9,000, so line 199 reverts ExceedMaxSupply for any positive quantity. saleQuantity is written at setup (line 72, 8,000) and in mint (line 235, subtracted); the devMint that runs is ShellzOrbSeadropUpgradeable's (line 64), which does not touch it. The proxy's EIP-1967 admin 0x523422e7671b1f4cb148ec5bc8848d6175b8dcb0 is a ProxyAdmin with upgrade and upgradeAndCall, owned by that same EOA, so an upgrade can reopen the sale. Under EIP-8151 ecrecover returns nothing for an account with real code, so line 230 fails for every mint until the key is replaced; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-test path for a signer with code: neither isValidSignature selector is in the implementation's code, and mint compares the recovered address directly (lines 230-231) without calling it.
- Ruled out: The signed mint being live: saleQuantity is 0, totalSupply is 9,000 of a 9,000 cap, and mint(1, 100, 0, 0, 0x) reverts with ExceedMaxSupply at the block. The path is dormant, not running.
- Ruled out: A second writer of saleQuantity that raises it: the implementation sets it at setup (line 72, 8,000) and only subtracts in mint (line 235); the devMint that runs (ShellzOrbSeadropUpgradeable.sol line 64) does not touch it, and ShellzOrb's own devMint write (line 174) is overridden by it.
- Ruled out: This address being only the implementation behind a proxy: the EIP-1967 implementation slot holds 0x9ceba66215276558f084dc24a53634a114ddb825 and totalSupply through this proxy is 9,000, so this proxy is the address in use.
- Ruled out: A replay or trace of a real mint: the dossier holds none for this code, so the card rests on the verified source and the state at the block.
- Ruled out: A fixed gas amount given to the precompile: the source gives ECDSAUpgradeable.recover the whole gas, so no gas-limit fault is filed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
