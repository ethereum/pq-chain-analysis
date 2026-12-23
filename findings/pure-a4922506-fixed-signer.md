---
id: pure-a4922506-fixed-signer
format: 2
title: Pure minters lose their mints if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only if the fixed signer's account takes real code; minters lose their mints and no function replaces
  the key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa49225065f360c379f32256a4191490eae4d0034'
  name: Pure
  code: verified
  code_url: https://etherscan.io/address/0xa49225065f360c379f32256a4191490eae4d0034#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdd8b6fb4c5fd3ef7a45b08aa64bde01ddc1b207e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new collection with a replaceable signer before the signer's account takes real code.
evidence_level: source
checks:
- id: code
  code: '0xa49225065f360c379f32256a4191490eae4d0034'
  is: contract
  bytes: 17210
  says: the address holds 17,210 bytes of contract code
  for:
  - what
- id: signer-decl
  source: '0xa49225065f360c379f32256a4191490eae4d0034'
  file: Pure.sol
  line: 22
  has: address private constant SignerAddress = 0x4AeA7b69ABb482e34BDd1D8C7A6B8dcA44F65775;
  says: the trusted signer is a constant fixed in the code
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xa49225065f360c379f32256a4191490eae4d0034'
  file: Pure.sol
  line: 68
  has: return ECDSA.recover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", keccak256(abi.encode(_to,
    _tokenURI, _timestamp)))), v, r, s);
  says: signatureSignerMint recovers the voucher signer with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xa49225065f360c379f32256a4191490eae4d0034'
  file: Pure.sol
  line: 77
  has: require(signerMint == SignerAddress, "Not authorized to mint");
  says: mint requires the recovered signer to equal the fixed address
  for:
  - evidence-1
  - justification
  - what
- id: public-mint
  source: '0xa49225065f360c379f32256a4191490eae4d0034'
  file: Pure.sol
  line: 71
  has: function mint(address _to, string[] memory _tokensURI, uint256 _timestamp, uint8 v, bytes32 r, bytes32 s)
    public payable {
  says: mint is public and payable, called by the minter
  for:
  - justification
  - what
- id: mints-to
  source: '0xa49225065f360c379f32256a4191490eae4d0034'
  file: Pure.sol
  lines:
  - 81
  - 83
  has: _mintAnElement(_to, _tokensURI[i]);
  says: mint mints the tokens to the recipient named in the voucher
  for:
  - justification
  - what
- id: oz-zero
  source: '0xa49225065f360c379f32256a4191490eae4d0034'
  file: ECDSA.sol
  lines:
  - 169
  - 172
  has: return (address(0), RecoverError.InvalidSignature);
  says: ECDSA.tryRecover treats a zero recovery as an invalid signature
  for:
  - justification
  - what
- id: oz-revert
  source: '0xa49225065f360c379f32256a4191490eae4d0034'
  file: ECDSA.sol
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'ECDSA.recover reverts with ECDSA: invalid signature'
  for:
  - justification
  - what
- id: signer-code
  code: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: empty
  bytes: 0
  says: the fixed signer is an account with no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: 0
  says: the fixed signer has never sent a transaction
  for:
  - notes
- id: no-1271
  bytecode: '0xa49225065f360c379f32256a4191490eae4d0034'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xa49225065f360c379f32256a4191490eae4d0034'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: minted
  storage: '0xa49225065f360c379f32256a4191490eae4d0034'
  slot: 7
  is: 1348
  says: 1,348 tokens are minted at the block
  for:
  - evidence-3
- id: max-supply
  storage: '0xa49225065f360c379f32256a4191490eae4d0034'
  slot: 10
  is: 4085
  says: the supply cap is 4,085 at the block
  for:
  - evidence-3
- id: mint-call
  call: '0xa49225065f360c379f32256a4191490eae4d0034'
  fn: mint(address,string[],uint256,uint8,bytes32,bytes32)
  args:
  - '0x1dAC5Bf20722e462B3c388d4D1153836926C9b5C'
  - - x
  - 1794969479
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: a mint call passes the cap checks and reverts at the signature check
  for:
  - evidence-3
  - what
- id: owner
  call: '0xa49225065f360c379f32256a4191490eae4d0034'
  fn: owner()(address)
  is: '0xdd8b6fb4c5fd3ef7a45b08aa64bde01ddc1b207e'
  says: the owner is the creator address
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0xdd8b6fb4c5fd3ef7a45b08aa64bde01ddc1b207e'
  min: 1
  says: the owner is an account that has sent transactions
  for:
  - evidence-3
- id: set-supply
  source: '0xa49225065f360c379f32256a4191490eae4d0034'
  file: Pure.sol
  lines:
  - 50
  - 52
  has: function setMaxSupply(uint256 _maxSupply) public onlyOwner {
  says: only the owner can change the supply cap
  for:
  - evidence-3
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa49225065f360c379f32256a4191490eae4d0034'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: impl-slot
  storage: '0xa49225065f360c379f32256a4191490eae4d0034'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - evidence-2
  - what
- id: signer-in-code
  bytecode: '0xa49225065f360c379f32256a4191490eae4d0034'
  has: 4aea7b69abb482e34bdd1d8c7a6b8dca44f65775
  says: the fixed signer address is embedded in the runtime code
  for:
  - action
  - evidence-2
  - what
- id: no-upgrade
  selector: '0xa49225065f360c379f32256a4191490eae4d0034'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code has no upgradeToAndCall selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: payout
  source: '0xa49225065f360c379f32256a4191490eae4d0034'
  file: Pure.sol
  lines:
  - 85
  - 93
  has: transfer(KoalaMintDevAddress, _feeCreator);
  says: mint forwards value only to the dev and creator addresses
  for:
  - what
- id: transfer-call
  source: '0xa49225065f360c379f32256a4191490eae4d0034'
  file: Pure.sol
  lines:
  - 107
  - 110
  has: '(bool success, ) = to.call{value: value}("");'
  says: the payout helper calls the address mint passes it
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP returns empty output for real code and vouches only where the account's code ran first
  for:
  - action
  - justification
  - what
- id: mint-only
  source: '0xa49225065f360c379f32256a4191490eae4d0034'
  file: Pure.sol
  lines:
  - 96
  - 105
  has: function _mintAnElement(address _to, string memory _tokenURI) private {
  says: the minting helper is private, called only from mint
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa4922506, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-197, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pure mints NFTs only when ECDSA recovers a voucher signer equal to the constant SignerAddress. Kept
    as PQ-17 fixed-signer, INFORMATIONAL, impact liveness, unfixed third-party: minters submit the voucher and lose
    their mints if the signer''s account takes real code; the signer loses nothing and cannot vouch in the minter''s
    call. SignerAddress is a constant in the runtime code with no setter, upgrade or ERC-1271 path. At the block
    1,348 of 4,085 tokens are minted and the owner (EOA nonce 232) can change the cap. The refuter agreed; no corrections
    by the reader.'
- who: "reader-197"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint recovers the voucher with ECDSA and requires the SignerAddress constant; no setter, upgrade or ERC-1271 exists, so once the signer takes real code minters lose their mints while the signer loses nothing (unfixed third-party); the cap is open at the block (1,348 of 4,085)."
  claims: "3466dc02992f0447b38a024363415997708f25d4cab8a2079ebab3b31d0b186c"
related: []
---

## What happens

Pure mints NFTs on vouchers signed by a fixed key, checked with ECDSA against that key. If the signer's account takes real code, recovery fails; minters lose their mints and no function replaces the key. Minters send mint, which never calls the signer, so it cannot vouch; warming changes only gas.

## Evidence

- [mint](https://etherscan.io/address/0xa49225065f360c379f32256a4191490eae4d0034#code) recovers the voucher with ECDSA and requires the recovered address to equal the SignerAddress constant.
- [The signer](https://etherscan.io/address/0x4AeA7b69ABb482e34BDd1D8C7A6B8dcA44F65775) is an account with no code; the verified source declares it a constant and has no function that replaces it.
- [State](https://etherscan.io/address/0xa49225065f360c379f32256a4191490eae4d0034#readContract): 1,348 of 4,085 minted; the owner can change the cap, and a mint call reaches the signature check.

## Reviewer notes

### Mechanism

Pure is a verified ERC-721 contract, not a proxy. signatureSignerMint (Pure.sol line 68) calls ECDSA.recover on keccak256("\x19Ethereum Signed Message:\n32", keccak256(abi.encode(_to, _tokensURI[0], _timestamp))). mint (lines 71-94) requires the recovered address to equal SignerAddress (line 22, the constant 0x4AeA7b69ABb482e34BDd1D8C7A6B8dcA44F65775), checks a 300-second timestamp window (line 79), mints the tokens to _to (lines 81-83) and forwards msg.value (lines 85-93: 5% to KoalaMintDevAddress, rest to CreatorAddress). OpenZeppelin ECDSA.tryRecover (ECDSA.sol lines 169-172) treats a zero recovery as InvalidSignature; recover reverts with 'ECDSA: invalid signature' (lines 26-27). Under EIP-8151 ecrecover returns empty output once the recovered account has real code (an EIP-7702 delegation still recovers), so mint reverts. SignerAddress is a Solidity constant and no function assigns it; the owner can only set maxSupply (lines 50-52) and the base URI (lines 41-48). At the block the token counter is 1,348 against maxSupply 4,085, the signer has no code and nonce 0, the owner is an EOA with nonce 232, and the contract holds no ETH. The voucher names _to and the minter calls mint; mint calls only the precompile and the two payout addresses, never the signer, so it cannot vouch and warming changes only gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the signer: signatureSignerMint calls only ECDSA.recover (line 68), and neither 1626ba7e nor 20c13b0b (nor the shifted 630b135d3f60e11b) appears in the runtime code.
- Ruled out: a function that replaces SignerAddress: it is a Solidity constant (line 22) embedded in the runtime code, the source never assigns it, and the owner setters write only maxSupply and the base URI; the EIP-1967 implementation slot is zero and no upgradeToAndCall selector exists.
- Ruled out: the signer losing or sending the checking call: the signer pays nothing and keeps its key; minters holding vouchers lose the mint. The minter sends mint, which never calls the signer, so its code does not run and cannot vouch; warming only changes gas. With real code, EIP-3607 disables transaction origination from it.
- Ruled out: a direct mint without the signature: _mintAnElement is private and mint is its only caller (line 82); mint checks the signature before minting.
- Ruled out: the signed path being closed: 1,348 tokens are minted against a cap of 4,085, the owner (an EOA, nonce 232) can change the cap, and a mint call with a dummy signature reverts at the signature check, not the cap. The contract holds no ETH.
- Ruled out: the signer already holding code: its code is empty and nonce 0 at the block. No replay or scan lead exists for this row, so the finding rests on source and state at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
