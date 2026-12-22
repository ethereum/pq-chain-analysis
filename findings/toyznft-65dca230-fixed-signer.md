---
id: toyznft-65dca230-fixed-signer
format: 2
title: ToyzNFT whitelist mints stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its own account to real code; no function replaces it and minters
  cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  name: ToyzNFT
  project: toyznft
  code: verified
  code_url: https://etherscan.io/address/0x65dca230a9a4933ace65f79cecf1fdccceffd5ab#code
  copies: 1
  upgradeable: 'no'
  admin: '0x57b6194f0a79f83fc13949bbb88861527541fdbc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the whitelist signer's account a plain key, or deploy a new contract with another signer before that
  account takes real code.
evidence_level: source
checks:
- id: immutable
  source: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  file: contracts/ToyzNFT.sol
  line: 45
  has: address public immutable whitelistSigner;
  says: whitelistSigner is an immutable fixed in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  file: contracts/ToyzNFT.sol
  line: 86
  has: whitelistSigner = whitelistSigner_;
  says: the constructor sets the whitelist signer once
  for:
  - action
  - evidence-2
  - justification
- id: recover
  source: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  file: contracts/ToyzNFT.sol
  line: 164
  has: address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(keccak256(abi.encode(_msgSender(), maximum))),
    v, r, s);
  says: mintWhitelist recovers an ECDSA signature over the caller and maximum
  for:
  - evidence-1
  - what
- id: caller
  source: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  file: contracts/ToyzNFT.sol
  line: 164
  has: keccak256(abi.encode(_msgSender(), maximum))
  says: the signed hash binds the caller, so the minter named in the voucher sends the call
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  file: contracts/ToyzNFT.sol
  line: 167
  has: if (signer != whitelistSigner) {
  says: the recovered address must equal the whitelist signer
  for:
  - evidence-1
  - what
- id: mint-to
  source: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  file: contracts/ToyzNFT.sol
  line: 175
  has: _safeMint(_msgSender(), quantity);
  says: a passing call mints the tokens to the caller
  for:
  - what
- id: mintbody
  source: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  file: contracts/ToyzNFT.sol
  lines:
  - 130
  - 176
  has: _safeMint(_msgSender(), quantity);
  says: mintWhitelist only recovers the signature and mints to the caller; it makes no call to the signer
  for:
  - justification
  - what
- id: wl-max
  source: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  file: contracts/ToyzNFT.sol
  line: 149
  has: if (maximum > MAX_PER_ACCOUNT) {
  says: the whitelist maximum cannot exceed MAX_PER_ACCOUNT
  for:
  - what
- id: wl-price
  source: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  file: contracts/ToyzNFT.sol
  line: 154
  has: if (msg.value != PRICE * quantity) {
  says: the whitelist mint charges PRICE per token
  for:
  - notes
- id: pub-fn
  source: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  file: contracts/ToyzNFT.sol
  line: 180
  has: function mintPublic(uint256 quantity) external payable whenNotPaused nonReentrant {
  says: mintPublic is the public mint, taking no signature
  for:
  - evidence-3
  - what
- id: pub-price
  source: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  file: contracts/ToyzNFT.sol
  line: 188
  has: if (msg.value != PRICE * quantity) {
  says: the public mint charges the same PRICE per token
  for:
  - evidence-3
  - what
- id: pub-cap
  source: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  file: contracts/ToyzNFT.sol
  line: 198
  has: if (mintBalance[_msgSender()] + quantity > MAX_PER_ACCOUNT) {
  says: the public mint caps each account at MAX_PER_ACCOUNT
  for:
  - evidence-3
  - what
- id: pub-mint
  source: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  file: contracts/ToyzNFT.sol
  line: 206
  has: _safeMint(_msgSender(), quantity);
  says: the public mint mints the same tokens to the caller
  for:
  - what
- id: paused
  call: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - evidence-3
  - what
- id: unpause
  source: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  file: contracts/ToyzNFT.sol
  line: 122
  has: function unpause() public onlyMultiSigOwner {
  says: only the multisig owner can unpause
  for:
  - admin
  - evidence-3
  - what
- id: msowner-mod
  source: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  file: contracts/MultiSigOwnable.sol
  line: 53
  has: 'require(multisigOwner() == _msgSender(), "MultiSigOwnable: caller is not the owner");'
  says: only the multisig owner passes onlyMultiSigOwner
  for:
  - admin
  - evidence-3
  - what
- id: msowner
  call: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  fn: multisigOwner()(address)
  is: '0x57b6194f0a79f83fc13949bbb88861527541fdbc'
  says: the multisig owner at the block is 0x57b6...41fdbc
  for:
  - admin
  - evidence-3
  - what
- id: msowner-code
  code: '0x57b6194f0a79f83fc13949bbb88861527541fdbc'
  is: contract
  says: the multisig owner is a contract with code
  for:
  - notes
- id: msowner-nonce
  nonce: '0x57b6194f0a79f83fc13949bbb88861527541fdbc'
  is: 1
  says: the multisig owner has sent 1 transaction
  for:
  - notes
- id: signer
  call: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  fn: whitelistSigner()(address)
  is: '0x7f686f9b2740e09469a4a5a0f2ede2d317d4aee5'
  says: the whitelist signer at the block is 0x7f68...aee5
  for:
  - evidence-2
- id: signer-code
  code: '0x7f686f9b2740e09469a4a5a0f2ede2d317d4aee5'
  is: empty
  says: the whitelist signer account has no code at the block
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x7f686f9b2740e09469a4a5a0f2ede2d317d4aee5'
  is: 8
  says: the whitelist signer account has sent 8 transactions
  for:
  - evidence-2
- id: signer-bytes
  bytecode: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  has: 7f686f9b2740e09469a4a5a0f2ede2d317d4aee5
  says: the runtime code embeds the whitelist signer address
  for:
  - notes
- id: total
  call: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  fn: totalSupply()(uint256)
  is: '1054'
  says: 1,054 tokens exist at the block
  for:
  - evidence-3
- id: max-supply
  call: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  fn: MAX_SUPPLY()(uint256)
  is: '5555'
  says: the supply cap is 5,555
  for:
  - evidence-3
- id: price
  call: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  fn: PRICE()(uint256)
  is: '70000000000000000'
  says: the price is 0.07 ETH per token
  for:
  - evidence-3
  - what
- id: max-account
  call: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  fn: MAX_PER_ACCOUNT()(uint256)
  is: '3'
  says: the per-account cap is 3
  for:
  - evidence-3
  - what
- id: wl-time
  call: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  fn: whitelistReleaseTime()(uint256)
  is: '1650049200'
  says: the whitelist release time is 1650049200 (2022-04-15)
  for:
  - notes
- id: pub-time
  call: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  fn: publicReleaseTime()(uint256)
  is: '1650074400'
  says: the public release time is 1650074400 (2022-04-16)
  for:
  - notes
- id: ecdsa-zero
  source: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 175
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature, so recover reverts
  for:
  - what
- id: no-1271
  selector: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime has no ERC-1271 function
  for:
  - notes
- id: no-1271-legacy
  selector: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime has no legacy ERC-1271 function
  for:
  - notes
- id: no-upgrade
  selector: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  fn: upgradeTo(address)
  absent: true
  says: the runtime has no upgradeTo function
  for:
  - action
- id: eip1967
  storage: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero
  for:
  - action
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: team
  source: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  file: contracts/ToyzNFT.sol
  line: 24
  has: /// @author ToyzNFT Team
  says: the verified source names the ToyzNFT team
  for:
  - project
- id: withdraw
  source: '0x65dca230a9a4933ace65f79cecf1fdccceffd5ab'
  file: contracts/ToyzNFT.sol
  line: 231
  has: function withdraw() external onlyMultiSigOwner {
  says: only the multisig owner can withdraw the contract's ETH
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: amended EIP-8151 returns nothing for an account with real code unless its code vouched in that transaction;
    a 7702 delegation recovers
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-65dca230, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-194, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: ToyzNFT: mintWhitelist recovers an ECDSA signature from the immutable whitelistSigner over
    _msgSender() and requires the recovered address to equal it; the minter sends the call and the signer cannot
    send that mint (only a self-mint) nor vouch: PQ-17 INFORMATIONAL migration notice, impact liveness, unfixed
    no-vouch under the lead''s interim on #209. mintPublic sells the same tokens at the same price without a signature,
    but it is the separate paused public phase; the contract is paused with a live 3-of-3 Safe admin (0x57b6...41fdbc)
    able to unpause, so it stays a notice. admin stated as multisigOwner (the onlyMultiSigOwner role) rather than
    owner(); project toyznft from the verified @author line. No setter for the signer, no ERC-1271. Refuter r-65dca230
    agreed; no correction.'
- who: "reader-194"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelist recovers via ECDSA to an immutable signer, minter sends the call so no-vouch holds; public mint survives and multisig owner can unpause; checks match."
  claims: "9a27ecef180daf04281ab37eb32212125f88e4dea153859644b614dd131ec76c"
- who: "skylenet:T-01a299c0-032d-778d-9797-c9c90956a155, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Minters submit the whitelist voucher and lose the mint; the signer does not lose, so third-party holds under the lead's clarification on #4368 and PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "9d3318bfb783cda8af3f00eff7486adf587fd5c5025c4007cf19a5ce870cfa8d"
related: []
---

## What happens

ToyzNFT's whitelist mint takes an ECDSA voucher from its fixed signer. Real code at that signer makes its vouchers recover nothing and mints revert: minters lose the mint, the signer does not lose. The public mint sells the same tokens at the same price; paused, its multisig owner can unpause.

## Evidence

- [The whitelist mint](https://etherscan.io/address/0x65dca230a9a4933ace65f79cecf1fdccceffd5ab#code) recovers an ECDSA signature over the caller and a maximum and requires it to equal the immutable whitelist signer.
- [The signer](https://etherscan.io/address/0x7f686f9B2740e09469a4A5A0F2eDE2d317D4aeE5) has no code at the block and has sent 8 transactions; the constructor sets it once.
- [The public mint](https://etherscan.io/address/0x65dca230a9a4933ace65f79cecf1fdccceffd5ab#code) sells the same tokens at the same price, up to 3 per account, without a signature; the contract is paused, 1,054 of 5,555 minted, and its multisig owner can unpause.

## Reviewer notes

### Mechanism

mintWhitelist (ToyzNFT.sol lines 130-176) requires block.timestamp >= whitelistReleaseTime, totalSupply() + quantity <= MAX_SUPPLY (5555), maximum <= MAX_PER_ACCOUNT (3), msg.value == PRICE * quantity (0.07 ETH each) and mintBalance[msg.sender] + quantity <= maximum (lines 139-161). It recovers signer = ECDSA.recover(toEthSignedMessageHash(keccak256(abi.encode(_msgSender(), maximum))), v, r, s) (line 164), reverts InvalidWhitelistSigner unless signer == whitelistSigner (lines 167-169), and mints to _msgSender() (line 175). Minters lose the mint and the signer does not lose. whitelistSigner is immutable (line 45), set only in the constructor (line 86), embedded in the runtime code; no setter, no proxy (EIP-1967 slot zero), no upgradeTo. OpenZeppelin ECDSA.tryRecover returns InvalidSignature when ecrecover yields address(0) (ECDSA.sol lines 173-176), so recover reverts. mintPublic (lines 180-207) needs no signature, charges PRICE * quantity, caps mintBalance at MAX_PER_ACCOUNT = 3, from publicReleaseTime (1650074400); both release times are in April 2022. At the block totalSupply is 1054, paused() is true, unpause() is onlyMultiSigOwner, multisigOwner is 0x57b6194F0a79f83fC13949BBb88861527541fdBc (a contract). whitelistSigner is 0x7f686f9B2740e09469a4A5A0F2eDE2d317D4aeE5, no code, nonce 8.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code calls ECDSA.recover only (line 164); neither isValidSignature selector is in the runtime.
- Ruled out: a way to replace the signer: whitelistSigner is immutable (line 45), set only in the constructor (line 86), embedded in the runtime; no upgradeTo, EIP-1967 slot zero.
- Ruled out: a closed path: paused, but unpause() is onlyMultiSigOwner and multisigOwner is a contract with nonce 1; totalSupply 1054 is below MAX_SUPPLY 5555.
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with all remaining gas, so no fixed gas amount fails.
- Ruled out: a signature another party already acted on: the voucher is checked in the same call that mints (not PQ-15).
- Ruled out: the signer sending the checking call: the hash binds _msgSender() (line 164) and the mint goes to _msgSender() (line 175), so the signer cannot send a minter's mint.
- Ruled out: the minter's direct path: mintPublic sells the same tokens at the same price, capped at 3 per account, without a signature (lines 180-207); the alternative the card states.
- Ruled out: coverage by the vouch: the check runs in the minter's call, not the signer's, and mintWhitelist makes no call to the signer; unfixed third-party.
- Ruled out: an EIP-7702 delegation at the signer: it still recovers; only real code stops the whitelist mint.
- Ruled out: other copies: the dossier lists none; this address alone runs the code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
