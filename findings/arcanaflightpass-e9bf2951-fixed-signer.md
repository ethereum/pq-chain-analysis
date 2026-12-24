---
id: arcanaflightpass-e9bf2951-fixed-signer
format: 2
title: Allowlist minters lose their mint if the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed allowlist signer takes real code; minters submit its vouchers and cannot make it
  vouch.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9"
  name: "ArcanaFlightPass"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x46daf13104a27304552c709513423a14d72a21f1"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code, or deploy a new FlightPass contract with a new signer, before the signer
  migrates.
evidence_level: source
checks:
- id: constructor
  source: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  file: ArcanaFlightPass.sol
  lines:
  - 1943
  - 1945
  has: _signerAddress = signerAddress_;
  says: the constructor sets the allowlist signer once
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-compare
  source: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  file: ArcanaFlightPass.sol
  lines:
  - 1965
  - 1970
  has: require(_signerAddress == keccak256(
  says: safeMint requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: sig-msg
  source: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  file: ArcanaFlightPass.sol
  lines:
  - 1965
  - 1970
  has: bytes32(uint256(uint160(msg.sender)))
  says: the signed hash is built from the caller's address
  for:
  - justification
  - what
- id: sig-recover
  source: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  file: ArcanaFlightPass.sol
  line: 1970
  has: ).recover(signature), "You are not on the allow list.");
  says: a signature that does not recover to the signer reverts the mint
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  file: ArcanaFlightPass.sol
  line: 600
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover recovers the signer with the ecrecover precompile
  for:
  - evidence-3
  - justification
  - what
- id: empty-invalid
  source: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  file: ArcanaFlightPass.sol
  lines:
  - 600
  - 603
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero or empty recovery is an invalid signature
  for:
  - evidence-3
  - justification
  - what
- id: invalid-revert
  source: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  file: ArcanaFlightPass.sol
  line: 483
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts the call
  for:
  - what
- id: sender
  source: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  file: ArcanaFlightPass.sol
  line: 1960
  has: function safeMint(uint256 quantity, bytes calldata signature) public payable {
  says: safeMint is public and payable, so the minter sends the call
  for:
  - justification
  - what
- id: mint-to-caller
  source: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  file: ArcanaFlightPass.sol
  line: 1972
  has: _safeMint(msg.sender, quantity);
  says: the pass is minted to the caller
  for:
  - justification
  - what
- id: edit-window
  source: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  file: ArcanaFlightPass.sol
  lines:
  - 1952
  - 1958
  has: ) external onlyOwner { publicMintOpen = _publicMintOpen; allowListMintOpen = _allowListMintOpen;
  says: only the owner can open the allowlist mint
  for:
  - evidence-2
  - what
- id: public-no-sig
  source: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  file: ArcanaFlightPass.sol
  lines:
  - 1980
  - 1991
  has: function publicMint(uint256 quantity) public payable {
  says: publicMint takes no signature
  for:
  - notes
- id: test-view
  source: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  file: ArcanaFlightPass.sol
  line: 2034
  has: function testSignerRecovery(bytes calldata signature) external view returns (address) {
  says: testSignerRecovery only recovers a signature and is view-only
  for:
  - notes
- id: signer-slot
  storage: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000c'
  is: '0x00000000000000000000000046daf13104a27304552c709513423a14d72a21f1'
  says: slot 12 holds the fixed signer 0x46daf13104a27304552c709513423a14d72a21f1 at the block
  for:
  - action
  - evidence-1
  - what
- id: signer-read
  bytecode: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  has: 600c54
  says: the runtime code loads slot 12 once (PUSH1 0x0c SLOAD)
  for:
  - evidence-1
  - evidence-2
- id: no-write
  bytecode: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  has: 600c55
  absent: true
  says: the runtime code has no store instruction for slot 12 (no PUSH1 0x0c SSTORE)
  for:
  - action
  - evidence-2
  - what
- id: no-set-signer
  selector: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  fn: setSigner(address)
  absent: true
  says: the runtime code has no setSigner function
  for:
  - action
  - evidence-3
  - what
- id: no-upgrade
  selector: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - action
  - evidence-3
  - what
- id: no-1271
  selector: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 signature check
  for:
  - evidence-3
  - what
- id: owner
  call: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  fn: owner()(address)
  is: '0x46daf13104a27304552c709513423a14d72a21f1'
  says: owner() is 0x46daf13104a27304552c709513423a14d72a21f1 at the block
  for:
  - action
  - evidence-1
  - evidence-2
  - what
- id: owner-code
  code: '0x46daf13104a27304552c709513423a14d72a21f1'
  is: empty
  says: the owner and signer account has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x46daf13104a27304552c709513423a14d72a21f1'
  min: 1
  says: the owner account has sent transactions and is live
  for:
  - action
  - evidence-2
  - what
  is: 194
- id: open
  call: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  fn: allowListMintOpen()(bool)
  is: false
  says: the allowlist mint is closed at the block
  for:
  - evidence-2
  - what
- id: public-open
  call: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  fn: publicMintOpen()(bool)
  is: false
  says: the public mint is closed at the block
  for:
  - notes
- id: supply
  call: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  fn: totalSupply()(uint256)
  is: 899
  says: 899 passes exist at the block
  for:
  - evidence-2
  - what
- id: max-supply
  call: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  fn: maxMintSupply()(uint256)
  is: 5555
  says: the supply cap is 5,555 passes
  for:
  - notes
- id: mint-index
  storage: '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000383'
  says: the mint counter is 899 (0x383)
  for:
  - evidence-2
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constructor-set signer, no setter, no upgrade; the minter sends the voucher; the mint is closed at the block and the owner reopens it with one call, so it is dormant, as the card says"
  claims: "767f32072ea3b520d21b18e34526f474df69b3297ad562e14e0dcb827d5f413d"
related:
- arcanaflightpass-a6842061-fixed-signer
---

## What happens

Allowlist mints need a fixed signer's signature. If the signer's account takes real code, minters' vouchers fail; only a new deployment replaces the signer. The allowlist mint is closed, with 899 passes minted; the owner can reopen it. Minters send the call and cannot make the signer vouch.

## Evidence

- [ArcanaFlightPass.sol](https://etherscan.io/address/0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9#code) sets one fixed signer, the same address as the owner, in the constructor and requires each allowlist mint's signature to recover to it.
- [The deployed code](https://etherscan.io/address/0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9#code) reads the stored signer, never writes it, and has the allowlist mint closed with 899 passes minted; the owner can reopen it.
- [The source](https://etherscan.io/address/0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9#code) has no ERC-1271 path, no signer setter and no upgrade function; an EIP-7702 delegation still recovers, and only accounts with real code fail.

## Reviewer notes

### Mechanism

Same code as the card arcanaflightpass-a6842061-fixed-signer; its reading of the code applies unchanged to this copy, which has its own state. Values at the block that differ from that card's: owner-nonce 194; supply 899; mint-index 0x0000000000000000000000000000000000000000000000000000000000000383.

### Checks

- eth_getCode at block 26,690,000: 9,472 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0x46daf13104a27304552c709513423a14d72a21f1
- Sourcify for 0xe9bf295114e836b93df107dccd9b0d1fa8caa0f9: verified, name ArcanaFlightPass
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of arcanaflightpass-a6842061-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: checked by a second reader (#5142).
