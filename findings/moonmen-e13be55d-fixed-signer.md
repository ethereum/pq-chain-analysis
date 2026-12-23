---
id: moonmen-e13be55d-fixed-signer
format: 2
title: Allowlist mints stop once the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works while the signer's account has no real code; the contract cannot take a new signer.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  name: MoonMen
  code: verified
  code_url: https://etherscan.io/address/0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1f0a4eb02d9befbd1538e8d230699d4e434cdbee'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code, since this contract cannot take another signer.
evidence_level: source
checks:
- id: src-decl
  source: '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  file: MoonMen.sol
  line: 1852
  has: address private signerAddress = 0x24a5950977af7A02eec4c31abF193CBdD936B798;
  says: the key is a private variable, set once to 0x24a5… where it is declared
  for:
  - evidence-1
  - justification
  - what
- id: src-compare
  source: '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  file: MoonMen.sol
  line: 1882
  has: require(recoverSigner(hash, signature) == signerAddress, "Address is not allowlisted");
  says: mintNFTs accepts a signature only when the recovered address equals the key
  for:
  - evidence-1
  - what
- id: src-mint
  source: '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  file: MoonMen.sol
  lines:
  - 1877
  - 1886
  has: function mintNFTs(uint _count, bytes32 hash, bytes memory signature) public payable {
  says: mintNFTs is public and takes a hash and a signature from its caller
  for:
  - what
- id: src-calls
  source: '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  file: MoonMen.sol
  line: 1884
  has: for (uint i = 0; i < _count; i++) _mintSingleNFT();
  says: the mint loop mints to the caller and calls nothing on the signer
  for:
  - what
- id: src-recover
  source: '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  file: MoonMen.sol
  line: 1868
  has: return ECDSA.recover(messageDigest, signature);
  says: the recovery is plain ECDSA, with no contract-signature branch
  for:
  - what
- id: src-zero
  source: '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  file: MoonMen.sol
  line: 1765
  has: if (signer == address(0)) {
  says: a zero recovery is treated as a failure
  for:
  - what
- id: src-throw
  source: '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  file: MoonMen.sol
  lines:
  - 1698
  - 1699
  has: _throwError(error);
  says: the recovery reverts on that failure
  for:
  - what
- id: src-ecrecover
  source: '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  file: MoonMen.sol
  line: 1764
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with no gas amount of its own
  for:
  - what
- id: src-price
  source: '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  file: MoonMen.sol
  line: 1848
  has: uint public constant PRICE = 0 ether;
  says: a mint costs 0 ETH
  for:
  - what
- id: src-max-mint
  source: '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  file: MoonMen.sol
  line: 1847
  has: uint public constant MAX_MINT = 1;
  says: one NFT per mint
  for:
  - what
- id: src-max
  source: '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  file: MoonMen.sol
  line: 1845
  has: uint public constant MAX_SUPPLY = 807;
  says: MAX_SUPPLY is 807
  for:
  - what
- id: src-owner
  source: '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  file: MoonMen.sol
  lines:
  - 1862
  - 1864
  has: baseTokenURI = _baseTokenURI;
  says: the owner's setBaseURI writes only the base URI
  for:
  - what
- id: supply
  call: '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  fn: totalSupply()(uint256)
  is: 38
  says: 38 NFTs had been minted at the block
  for:
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: signer-code
  code: '0x24a5950977af7a02eec4c31abf193cbdd936b798'
  is: empty
  says: the key's account has no code at the block, so its signatures recover today
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x24a5950977af7a02eec4c31abf193cbdd936b798'
  is: 0
  says: the key's account has sent no transaction at the block
  for:
  - evidence-2
  - what
- id: slot-key
  storage: '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  slot: 14
  is: '0x00000000000000000000000024a5950977af7a02eec4c31abf193cbdd936b798'
  says: the stored key at the block is 0x24a5…
  for:
  - what
- id: sel-mint
  selector: '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  fn: mintNFTs(uint256,bytes32,bytes)
  says: the deployed code exposes mintNFTs
  for:
  - notes
- id: no-set-1
  selector: '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  fn: setSignerAddress(address)
  absent: true
  says: the code has no setSignerAddress(address)
  for:
  - action
  - justification
  - what
- id: no-set-2
  selector: '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner(address)
  for:
  - action
  - justification
  - what
- id: no-upgrade-1
  selector: '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo(address)
  for:
  - action
  - justification
  - what
- id: no-upgrade-2
  selector: '0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall(address,bytes)
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-202, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MoonMen (verified, not a proxy): mintNFTs is public and accepts a signature only when ECDSA recovery
    equals signerAddress, a private key set once at declaration (0x24a5..., no setter, no upgrade, no ERC-1271);
    passing mints one NFT to the caller for free. Users submit the allowlist voucher and cannot make the key vouch,
    so unfixed: third-party, whose users, impact liveness. Path live at block: 38 of 807 minted, signer account
    no code nonce 0. Refuter was unsure about the broad ''buyers cannot make it vouch'' clause; reader narrowed
    what-3 and ruled_out to the mint call not calling the signer and recorded the owner''s third-party ruling for
    users submitting a fixed key''s voucher; corrected draft accepted.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: mintNFTs is public and accepts only an ECDSA signature recovering to the fixed signerAddress; users submit the voucher and cannot make the key vouch."
  claims: "0a3b5c20dcf4d6755f01168668f7d06ad920f76da42b58c5260d7075d4837558"
related: []
---

## What happens

One fixed key's allowlist signature lets anyone mint one free NFT. The key is set at deployment; nothing replaces it. If the key's account takes real code, signed mints revert; mint calls nothing on it, so it cannot make it vouch. Today that account has no code; 38 of 807 NFTs are minted.

## Evidence

- [The contract's code page](https://etherscan.io/address/0xe13be55d3c6b8714a4fa9ac969dc63401cefdbfb#code): the key is set in line 1852 and checked in line 1882 of the verified source.
- [The key's account](https://etherscan.io/address/0x24a5950977af7a02eec4c31abf193cbdd936b798): no code and no transaction sent at the block, so its signatures recover today.

## Reviewer notes

### Mechanism

mintNFTs (lines 1877-1886) checks the supply and the price, then recoverSigner (lines 1866-1869) runs ECDSA.recover on the Ethereum-signed hash; there is no other signature scheme. Line 1882 requires the recovered address to equal signerAddress. That is a private variable set once where it is declared (line 1852); no other line of the contract writes it (all of lines 1837-1906 were read). ECDSA.recover reverts on a zero result (lines 1698-1699 and 1764-1766), so a signer with real code fails every signed mint. The ecrecover call passes all the gas it is given (line 1764), so no fixed gas amount is the cause, and warming the signer does not help. The mint calls nothing on the signer, so the buyer's transaction cannot make it vouch. Unfixed, third-party: the buyer sends the signature and loses the mint, and the signer does not lose. No setter and no upgrade function exist in the deployed code (absent selectors). setBaseURI (lines 1862-1864) and withdraw (lines 1901-1906) do not write the key. The path is live at the block: 38 of 807 minted, price 0, one NFT per mint, and no pause in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Gas: the recovery takes all the gas it is given (line 1764), so no fixed amount is the cause; a warm signer still recovers nothing while it has real code and does not vouch.
- Ruled out: Vouch: the mint calls nothing on the signer (lines 1877-1886), so the mint call cannot make it vouch. What the signer's account would run if it took code is its own choice and is not known; users submitting a fixed key's voucher are third-party under the owner's ruling.
- Ruled out: Setters and upgrades: setSignerAddress, setSigner, upgradeTo and upgradeToAndCall are absent from the code, and the verified source writes the key nowhere but its declaration.
- Ruled out: Owner: setBaseURI and withdraw do not write the key; reserveNFTs mints MAX_RESERVE = 0 tokens and checks no signature.
- Ruled out: Signature scheme: ECDSA only, no ERC-1271 branch (line 1868).
- Ruled out: Voucher: the signature is checked in the same mint transaction that mints, and PRICE is 0, so nothing is paid or relied on before the check; not a signature checked later.
- Ruled out: Path state: 38 of 807 minted at the block (supply check), so the path is open; no pause in the source.
- Ruled out: Value: the contract holds 0 ETH at the block (eth-bal). No priced token is read, and no whose claim is made.
- Ruled out: Copies: the row names one address with this code; the dossier lists no copies or dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
