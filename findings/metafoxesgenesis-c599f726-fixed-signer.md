---
id: metafoxesgenesis-c599f726-fixed-signer
format: 2
title: Users cannot mint if the contract's fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Fixed signer key: if its account takes real code, users cannot mint; the signer loses nothing and
  it cannot be replaced.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  name: MetaFoxesGenesis
  code: verified
  code_url: https://etherscan.io/address/0xc599f72644140fe4d00ef9574100f636a30d923d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe8161c68c6c83f36c5eb44f9bb67f2ad8cdd321d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code while minting is open, or redeploy with a replaceable signer.
evidence_level: source
checks:
- id: recover-src
  source: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  file: contracts/MetaFoxesGenesis.sol
  line: 44
  has: return hash.toEthSignedMessageHash().recover(token);
  says: the voucher is recovered with ECDSA over the Ethereum signed-message hash
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-src
  source: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: verify-src
  source: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  file: contracts/MetaFoxesGenesis.sol
  line: 40
  has: return (_recover(hash, token) == signer);
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: hash-src
  source: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  file: contracts/MetaFoxesGenesis.sol
  lines:
  - 35
  - 37
  has: return keccak256(abi.encode(salt, address(this), _address));
  says: the voucher hash binds the salt, this contract and the caller
  for:
  - evidence-1
  - justification
  - what
- id: mint-src
  source: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  file: contracts/MetaFoxesGenesis.sol
  line: 54
  has: require(_verify(_hash(salt, msg.sender), token), "Invalid token.");
  says: mint requires a voucher bound to the caller
  for:
  - evidence-1
  - what
- id: mint-to-src
  source: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  file: contracts/MetaFoxesGenesis.sol
  line: 58
  has: _safeMint(msg.sender, quantity);
  says: a passing mint sends the token to the caller
  for:
  - what
- id: eoa-src
  source: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  file: contracts/MetaFoxesGenesis.sol
  line: 53
  has: require(tx.origin == msg.sender, "Only EOA.");
  says: mint requires the caller to send the transaction itself
  for:
  - justification
  - what
- id: pause-src
  source: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  file: contracts/MetaFoxesGenesis.sol
  line: 52
  has: require(!paused(), "Paused.");
  says: mint reverts while the contract is paused
  for:
  - notes
- id: cap-src
  source: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  file: contracts/MetaFoxesGenesis.sol
  line: 56
  has: require(totalSupply() + quantity <= maxSupply, "No more left.");
  says: mint requires the supply to stay within maxSupply
  for:
  - evidence-3
  - what
- id: qty-src
  source: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  file: contracts/MetaFoxesGenesis.sol
  line: 55
  has: require(numberMinted(msg.sender) + quantity <= maxMint, "Invalid quantity.");
  says: each caller is limited by maxMint
  for:
  - notes
- id: value-src
  source: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  file: contracts/MetaFoxesGenesis.sol
  line: 65
  has: require(msg.value >= total, "Invalid value.");
  says: mint requires payment of at least price times quantity
  for:
  - notes
- id: signer-src
  source: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  file: contracts/MetaFoxesGenesis.sol
  line: 28
  has: signer = _signer;
  says: the constructor sets signer once
  for:
  - action
  - evidence-2
  - justification
- id: no-set-signer
  selector: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner function
  for:
  - action
  - evidence-2
  - justification
- id: no-update-signer
  selector: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  fn: updateSigner(address)
  absent: true
  says: the code has no updateSigner function
  for:
  - action
  - evidence-2
  - justification
- id: no-set-signer-key
  selector: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  fn: setSignerKey(address)
  absent: true
  says: the code has no setSignerKey function
  for:
  - evidence-2
- id: no-1271
  selector: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - evidence-2
- id: no-1271-legacy
  selector: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature function
  for:
  - evidence-2
- id: no-upgrade
  selector: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: no-upgrade-2
  selector: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - notes
- id: impl-slot
  storage: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty, so the contract is not a proxy
  for:
  - notes
- id: admin-slot
  storage: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0'
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: signer
  call: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  fn: signer()(address)
  is: '0xe8161c68c6c83f36c5eb44f9bb67f2ad8cdd321d'
  says: signer() returns 0xe8161c68... at the block
  for:
  - action
  - evidence-2
  - what
- id: signer-code
  code: '0xe8161c68c6c83f36c5eb44f9bb67f2ad8cdd321d'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0xe8161c68c6c83f36c5eb44f9bb67f2ad8cdd321d'
  is: 316
  says: the signer's account has sent 316 transactions
  for:
  - action
  - evidence-2
  - evidence-3
  - what
- id: owner
  call: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  fn: owner()(address)
  is: '0xe8161c68c6c83f36c5eb44f9bb67f2ad8cdd321d'
  says: owner() is the same account as signer at the block
  for:
  - action
  - evidence-3
  - what
- id: paused
  call: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  fn: paused()(bool)
  is: false
  says: paused() is false at the block
  for:
  - evidence-3
- id: total-supply
  call: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  fn: totalSupply()(uint256)
  is: 224
  says: totalSupply() is 224 at the block
  for:
  - evidence-3
  - what
- id: max-supply
  call: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  fn: maxSupply()(uint256)
  is: 224
  says: maxSupply() is 224 at the block
  for:
  - evidence-3
  - what
- id: max-mint
  call: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  fn: maxMint()(uint256)
  is: 1
  says: maxMint() is 1 at the block
  for:
  - notes
- id: price
  call: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  fn: price()(uint256)
  is: 200000000000000000
  says: price() is 0.2 ETH at the block
  for:
  - notes
- id: update-supply
  source: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  file: contracts/MetaFoxesGenesis.sol
  lines:
  - 96
  - 99
  has: function updateSupply(uint256 newSupply) external onlyOwner {
  says: updateSupply is owner-only and raises maxSupply
  for:
  - action
  - evidence-3
  - what
- id: update-supply-set
  source: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  file: contracts/MetaFoxesGenesis.sol
  line: 98
  has: maxSupply = newSupply;
  says: updateSupply writes the new cap
  for:
  - evidence-3
  - what
- id: onlyowner
  source: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 42
  - 45
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be the owner
  for:
  - action
  - evidence-3
  - what
- id: reserve-src
  source: '0xc599f72644140fe4d00ef9574100f636a30d923d'
  file: contracts/MetaFoxesGenesis.sol
  line: 88
  has: function reserve(address[] calldata recipients) external onlyOwner {
  says: reserve mints only for the owner and takes no signature
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a warm recovery costs 3,000 gas; a delegation still
    recovers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc599f72644140fe4d00ef9574100f636a30d923d'
  is: 0
  says: the contract holds 0 ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c599f726, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-200, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MetaFoxes Genesis 0xc599f726: the mint takes an ECDSA signature recovering to a signer fixed in the
    constructor (no setter, ERC-1271 or upgrade); the cap is reached at the block (totalSupply 224 = maxSupply 224)
    and the live owner key can reopen mint through onlyOwner updateSupply. Migration notice (PQ-17, INFORMATIONAL,
    impact liveness, unfixed third-party): if the signer account takes real code, users who submit its vouchers
    cannot mint while the signer loses nothing; an EIP-7702 delegation still recovers. Fix: have the owner rotate
    to a new deployment with a new signer, or keep the signer''s account an EOA or EIP-7702 delegation, before it
    takes real code. Author and refuter agree; no correction.'
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: mint recovers the voucher by ECDSA to the constructor-fixed signer, no setter or ERC-1271, cap reached but owner updateSupply reopens it; users lose, third-party"
  claims: "c4380da841750a668392d36e5e3d3002577f5ff7f5d9146addb57fd99722d445"
related: []
---

## What happens

MetaFoxesGenesis mints to a caller with a voucher signed by one signer. If that key takes real code, recovery returns nothing and users cannot mint; warming the signer does not help and the signer does not vouch. All 224 are minted at the block; the owner's updateSupply can reopen mint.

## Evidence

- The [verified source](https://etherscan.io/address/0xc599f72644140fe4d00ef9574100f636a30d923d#code) recovers the voucher with ECDSA, compares it with the stored signer, and binds it to the caller.
- The [verified source](https://etherscan.io/address/0xc599f72644140fe4d00ef9574100f636a30d923d#code) sets the signer only in the constructor, with no setter and no ERC-1271 path; the signer account has no code at the block, and an EIP-7702 delegation keeps working.
- All 224 tokens are minted at the block and the contract is not paused; [the owner](https://etherscan.io/address/0xe8161c68c6c83f36c5eb44f9bb67f2ad8cdd321d) can call updateSupply to raise the cap and reopen mint.

## Reviewer notes

### Mechanism

MetaFoxesGenesis is a direct ERC721A contract, not a proxy (EIP-1967 slots empty). mint (contracts/MetaFoxesGenesis.sol lines 47-62) requires !paused() (52), tx.origin == msg.sender (53), _verify(_hash(salt, msg.sender), token) (54), numberMinted(msg.sender) + quantity <= maxMint (55), totalSupply() + quantity <= maxSupply (56), and msg.value >= price * quantity (65). keccak256(abi.encode(salt, address(this), msg.sender)) (35-37) is the hash; _recover (43-45) calls toEthSignedMessageHash().recover(token), reaching ecrecover at ECDSA.sol line 169 with all remaining gas; _verify (39-41) requires the recovered address to equal signer. signer is written only in the constructor (28); no function writes it, with no ERC-1271 path. Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover reverts and mint fails for users with vouchers; an EIP-7702 delegation still recovers. At the block paused() is false, totalSupply() = maxSupply() = 224, maxMint() = 1 and price() = 0.2 ETH, so the path is closed by the cap; owner() is the same account as signer (0xe816...), no code, nonce 316; updateSupply (96-99, onlyOwner) can raise maxSupply and reopen mint. Users who submit vouchers lose the mint; the signer loses nothing, the minter sends the call directly (tx.origin == msg.sender) and the signer does not vouch, and warming does not change the empty return.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-test path: neither isValidSignature selector is in the code, and no function tests code size.
- Ruled out: A replaceable signer: signer is assigned only in the constructor (28); no setSigner, updateSigner or setSignerKey selector.
- Ruled out: An upgrade: EIP-1967 slots are empty, the code has no DELEGATECALL, and no upgradeTo or upgradeToAndCall selector.
- Ruled out: A fixed gas amount: recovery reaches ecrecover with all remaining gas (ECDSA.sol line 169), so the amended price does not stop it.
- Ruled out: A closed path for good: mint is closed by the cap (totalSupply 224 = maxSupply 224), but paused() is false and the live owner (0xe816..., no code, nonce 316) can call updateSupply (onlyOwner) to raise maxSupply and reopen it.
- Ruled out: A vouch: only the signer's own code can vouch; the minter sends the call directly (tx.origin == msg.sender) and the voucher hash binds msg.sender, so the signer's code does not run and the signer, who loses nothing, does not vouch.
- Ruled out: Who loses: users who submit vouchers lose the mint; the signer loses nothing.
- Ruled out: Other mint paths: reserve mints only for the owner; no other function mints, and no other function recovers a signature.
- Ruled out: Value and activity: the contract holds 0 ETH at the block and 0 USD in priced tokens; activity is not established.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
