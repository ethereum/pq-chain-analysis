---
id: chronosupportairshipv2-98582296-rotate-signer-before-migrating
format: 2
title: Whitelist mints fail once the signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's holder moves that account to real code, and the admin can install
  another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98582296f119d8a2ef805397aef0c98ba2af2d1a'
  name: ChronoSupportAirshipv2
  code: verified
  code_url: https://etherscan.io/address/0xaeda8d788d0200a8de871ce8748b91eff1489f2e#code
  proxy_of: '0xaeda8d788d0200a8de871ce8748b91eff1489f2e'
  copies: 2
  family: 47b1896a0b593b18f4c070c63d23a974
  upgradeable: 'yes'
  admin: '0x653d08acc6c3ec4405e6b26d1a5e673f2afad16d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 57
impact: liveness
action: Call setTxSigner with a new signer on an EOA or an EIP-7702 delegation before the current signer's account
  takes real code.
evidence_level: source
checks:
- id: sigcheck
  source: '0xaeda8d788d0200a8de871ce8748b91eff1489f2e'
  file: contracts/ChronoSupportAirshipv2.sol
  line: 120
  has: return ECDSA.recover(ethSignedMessageHash, signature) == signerAddress;
  says: the recovered address is compared with the stored signer address
  for:
  - evidence-1
  - what
- id: passsigner
  source: '0xaeda8d788d0200a8de871ce8748b91eff1489f2e'
  file: contracts/ChronoSupportAirshipv2.sol
  lines:
  - 147
  - 151
  has: keccak256(abi.encodePacked(msg.sender, _allowedNumberOfMints)), _signature, txSigner
  says: the whitelist mint requires a signature that recovers to the stored txSigner
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xaeda8d788d0200a8de871ce8748b91eff1489f2e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) {
  says: the recovery is the ecrecover precompile, and an empty result is an error
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xaeda8d788d0200a8de871ce8748b91eff1489f2e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 88
  - 91
  has: _throwError(error); return recovered;
  says: a failed recovery reverts the call instead of returning a wrong address
  for:
  - justification
  - what
- id: signer
  call: '0x98582296f119d8a2ef805397aef0c98ba2af2d1a'
  fn: txSigner()(address)
  is: '0x5d1266e2B7eAc3fe473a50a53Cf7CacF341fb505'
  says: the signer the whitelist mint trusts, as stored at the block
  for:
  - evidence-3
  - what
- id: signercode
  code: '0x5d1266e2b7eac3fe473a50a53cf7cacf341fb505'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-3
- id: signernonce
  nonce: '0x5d1266e2b7eac3fe473a50a53cf7cacf341fb505'
  is: 0
  says: the signer has never sent a transaction, so it only signs off chain
  for:
  - notes
- id: rotate
  source: '0xaeda8d788d0200a8de871ce8748b91eff1489f2e'
  file: contracts/ChronoSupportAirshipv2.sol
  lines:
  - 408
  - 410
  has: function setTxSigner(address _newTxSigner) external onlyRole(ADMIN_ROLE) { txSigner = _newTxSigner; }
  says: the admin role alone can install a new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminrole
  call: '0x98582296f119d8a2ef805397aef0c98ba2af2d1a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x17A45F80eFd20594afE2c59D7e1Ae7AB0c6954Cc'
  is: true
  says: the admin role is held by that account at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admineoa
  code: '0x17a45f80efd20594afe2c59d7e1ae7ab0c6954cc'
  is: empty
  says: the admin is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminnonce
  nonce: '0x17a45f80efd20594afe2c59d7e1ae7ab0c6954cc'
  min: 1
  says: the admin account has sent transactions, so it can call setTxSigner
  for:
  - action
- id: wloff
  call: '0x98582296f119d8a2ef805397aef0c98ba2af2d1a'
  fn: wlSaleActive()(bool)
  is: false
  says: the whitelist sale is off at the block
  for:
  - evidence-3
  - what
- id: setsale
  source: '0xaeda8d788d0200a8de871ce8748b91eff1489f2e'
  file: contracts/ChronoSupportAirshipv2.sol
  lines:
  - 332
  - 334
  has: function setWlSaleActive(bool _wlSaleActive) external onlyRole(ADMIN_ROLE) { wlSaleActive = _wlSaleActive;
    }
  says: the admin can switch the whitelist sale back on
  for:
  - notes
- id: cap
  call: '0x98582296f119d8a2ef805397aef0c98ba2af2d1a'
  fn: maxSupply()(uint16)
  is: 2500
  says: the supply cap at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0x98582296f119d8a2ef805397aef0c98ba2af2d1a'
  fn: totalSupply()(uint256)
  is: 2500
  says: all 2,500 airships are minted at the block
  for:
  - evidence-3
  - what
- id: minted
  storage: '0x98582296f119d8a2ef805397aef0c98ba2af2d1a'
  slot: '0x2569078dfb4b0305704d3008e7403993ae9601b85f7ae5e742de3de8f8011c40'
  is: '0x9c5'
  says: the next token id is 2,501, so 2,500 were minted with the first id at 1
  for:
  - what
- id: burned
  storage: '0x98582296f119d8a2ef805397aef0c98ba2af2d1a'
  slot: '0x2569078dfb4b0305704d3008e7403993ae9601b85f7ae5e742de3de8f8011c41'
  is: 0
  says: no airship has been burned, so the 2,500 minted are all still counted
  for:
  - what
- id: startid
  source: '0xaeda8d788d0200a8de871ce8748b91eff1489f2e'
  file: contracts/ChronoSupportAirshipv2.sol
  lines:
  - 291
  - 293
  has: function _startTokenId() internal view virtual override returns (uint256) { return 1; }
  says: the first token id is 1
  for:
  - what
- id: capped
  source: '0xaeda8d788d0200a8de871ce8748b91eff1489f2e'
  file: contracts/ChronoSupportAirshipv2.sol
  lines:
  - 159
  - 160
  has: if (_totalMinted() + _numberOfMints > maxSupply) revert ExceedsMaxSupply();
  says: a mint over the supply cap reverts
  for:
  - what
- id: decrease
  source: '0xaeda8d788d0200a8de871ce8748b91eff1489f2e'
  file: contracts/ChronoSupportAirshipv2.sol
  lines:
  - 340
  - 344
  has: function decreaseSupply(uint16 _newSupply) external onlyRole(ADMIN_ROLE) { if (_newSupply > maxSupply) revert
    InvalidSupplyUpdate();
  says: the only supply function lowers the cap; no function raises it
  for:
  - what
- id: mintreverts
  call: '0x98582296f119d8a2ef805397aef0c98ba2af2d1a'
  fn: mintAirshipWL(uint16,uint16,bytes)
  args:
  - 1
  - 1
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0x17A45F80eFd20594afE2c59D7e1Ae7AB0c6954Cc'
  reverts_with: '0x087bd140'
  says: a whitelist mint reverts at the block with the sale-inactive error
  for:
  - notes
- id: publicmint
  source: '0xaeda8d788d0200a8de871ce8748b91eff1489f2e'
  file: contracts/ChronoSupportAirshipv2.sol
  line: 173
  has: function mintAirship(uint16 _numberOfMints) external payable {
  says: the public mint takes no signature parameter
  for:
  - notes
- id: no1271
  selector: '0xaeda8d788d0200a8de871ce8748b91eff1489f2e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry point for a signer with code
  for:
  - notes
- id: implslot
  storage: '0x98582296f119d8a2ef805397aef0c98ba2af2d1a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xaeda8d788d0200a8de871ce8748b91eff1489f2e'
  says: the proxy runs this implementation at the block
  for:
  - notes
- id: proxyupgrade
  source: '0x653d08acc6c3ec4405e6b26d1a5e673f2afad16d'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  line: 62
  has: function upgrade(TransparentUpgradeableProxy proxy, address implementation) public virtual onlyOwner {
  says: the proxy's admin can replace the implementation, and only its owner can
  for:
  - what
- id: proxyowner
  call: '0x653d08acc6c3ec4405e6b26d1a5e673f2afad16d'
  fn: owner()(address)
  is: '0x17A45F80eFd20594afE2c59D7e1Ae7AB0c6954Cc'
  says: the proxy admin's owner is that same live account
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-98582296, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ChronoSupportAirshipv2: a PQ-17 migration notice, kept. mintAirshipWL is the only signed function
    and compares ECDSA.recover with the stored txSigner (lines 120, 147-151); the signer 0x5d12b505 has no code
    and nonce 0, and setTxSigner (onlyRole ADMIN) can replace it, the role held by a live EOA 0x17A4...54Cc. The
    sale is off and all 2,500 airships are minted, so no mint runs today (stated); the proxy admin 0x653d... can
    upgrade. The refuter agreed.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintAirshipWL is the only signed path and compares ECDSA.recover with the stored txSigner (lines 120, 147-151); the signer has no code, the admin role is a live EOA that can call setTxSigner, and the card states that the sale is off and all 2,500 are minted."
  claims: "d9f59f3bf5ab2d42e47175af4964fd6b6c75b3cf43906b861d29320c25363ba7"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok at the block: whitelist mints recover with ECDSA against the stored txSigner (0x5d12\u2026, no code, nonce 0), setTxSigner is ADMIN_ROLE-only and that admin is a live EOA, the selector 0x1626ba7e is absent, and the sale is off with all 2,500 minted, the dormant state the card states."
  claims: "d9f59f3bf5ab2d42e47175af4964fd6b6c75b3cf43906b861d29320c25363ba7"
related: []
---

## What happens

Whitelist mints take a signature from a stored signer key. If that key's account takes real code, signatures stop recovering and whitelist mints revert until an admin sets a new key. The sale is off and all 2,500 airships are minted, so none can be minted today; only an upgrade could change that.

## Evidence

- [The verified source](https://etherscan.io/address/0xaeda8d788d0200a8de871ce8748b91eff1489f2e#code) recovers each whitelist signature with ECDSA and compares it with the stored signer.
- Only the admin role can replace that key, with setTxSigner; the role is held by [0x17A4…54Cc](https://etherscan.io/address/0x17A45F80eFd20594afE2c59D7e1Ae7AB0c6954Cc), an account without code.
- At the block the signer is [0x5d12…b505](https://etherscan.io/address/0x5d1266e2B7eAc3fe473a50a53Cf7CacF341fb505), an account without code; the sale is off and all 2,500 airships are minted.

## Reviewer notes

### Mechanism

mintAirshipWL (ChronoSupportAirshipv2.sol lines 136-163) is the contract's one signed function: a buyer pays wlMintPrice and passes an allowed number of mints plus a signature. Line 147 checks _isValidSig over keccak256(msg.sender, _allowedNumberOfMints) against the stored txSigner (line 150). _isValidSig (111-121) builds the eth-signed hash and returns ECDSA.recover(hash, signature) == signerAddress (line 120). OpenZeppelin 4.9's recover (ECDSA.sol 88-91) reverts on an error, and tryRecover (139-144) counts an empty ecrecover result as InvalidSignature. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so a signer whose account takes real code makes every whitelist mint revert until setTxSigner (408-410, onlyRole(ADMIN_ROLE)) installs another; an EIP-7702 delegation still recovers. At block 26,438,999 txSigner is 0x5d1266e2b7eac3fe473a50a53cf7cacf341fb505 (no code, nonce 0), the ADMIN_ROLE holder is 0x17A45F80eFd20594afE2c59D7e1Ae7AB0c6954Cc (no code, 199 transactions), the whitelist sale is off, and all 2,500 airships are minted (next id 2,501, no burns, cap 2,500), so no mint runs; only an upgrade could raise the cap, since decreaseSupply only lowers it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a signer whose account has code: the check is ECDSA.recover only (lines 111-121) and the runtime code holds no isValidSignature selector (no1271).
- Ruled out: The path closed for good: the sale is off and the cap is reached, but the sale flag is a setter the admin can flip (setsale) and the proxy's admin, owned by the same live account, can replace the implementation (implslot, proxyupgrade); dormant, not closed.
- Ruled out: A direct path for the buyers: mintAirship (publicmint) needs no signature, but it is another act at another price and the cap blocks it too; only the admin's adminMintAirship mints without a pass.
- Ruled out: A fixed gas amount on the recovery: the call is ECDSA.recover over Solidity's ecrecover, which forwards all gas (ecrecover, line 139); nothing fails on activation day with nobody migrating, so no gas finding.
- Ruled out: A real transaction failing only on its sender's gas limit: the dossier's trace window holds no recovery by this code and lists no replay, so none is cited.
- Ruled out: The earlier row's reading: it named grantRole and revokeRole as the setters of the signer; the signer is a plain address written only by setTxSigner (rotate), and no role holds it (signer, adminrole).
- Ruled out: This address is in use (57 calls in the 90 days to the block), so the card is its own; the row stands for 2 addresses running this code, and nothing about the other is claimed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
