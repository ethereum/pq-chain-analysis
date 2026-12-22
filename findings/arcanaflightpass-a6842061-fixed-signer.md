---
id: arcanaflightpass-a6842061-fixed-signer
format: 2
title: Allowlist minters lose their mint if the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed allowlist signer takes real code; minters submit its vouchers and cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  name: ArcanaFlightPass
  code: verified
  code_url: https://etherscan.io/address/0xa684206166ae2f52df3ad17031a11e62996eb5ef#code
  copies: 1
  upgradeable: 'no'
  admin: '0x46daf13104a27304552c709513423a14d72a21f1'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code, or deploy a new FlightPass contract with a new signer, before
  the signer migrates.
evidence_level: source
checks:
- id: constructor
  source: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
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
  source: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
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
  source: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  file: ArcanaFlightPass.sol
  lines:
  - 1965
  - 1970
  has: bytes32(uint256(uint160(msg.sender)))
  says: the signed hash is built from the caller's address
  for:
  - justification
  - what
  - whose
- id: sig-recover
  source: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  file: ArcanaFlightPass.sol
  line: 1970
  has: ).recover(signature), "You are not on the allow list.");
  says: a signature that does not recover to the signer reverts the mint
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  file: ArcanaFlightPass.sol
  line: 600
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover recovers the signer with the ecrecover precompile
  for:
  - evidence-3
  - justification
  - what
- id: empty-invalid
  source: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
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
  source: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  file: ArcanaFlightPass.sol
  line: 483
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts the call
  for:
  - what
- id: sender
  source: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  file: ArcanaFlightPass.sol
  line: 1960
  has: function safeMint(uint256 quantity, bytes calldata signature) public payable {
  says: safeMint is public and payable, so the minter sends the call
  for:
  - justification
  - what
  - whose
- id: mint-to-caller
  source: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  file: ArcanaFlightPass.sol
  line: 1972
  has: _safeMint(msg.sender, quantity);
  says: the pass is minted to the caller
  for:
  - justification
  - what
  - whose
- id: edit-window
  source: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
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
  source: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  file: ArcanaFlightPass.sol
  lines:
  - 1980
  - 1991
  has: function publicMint(uint256 quantity) public payable {
  says: publicMint takes no signature
  for:
  - notes
- id: test-view
  source: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  file: ArcanaFlightPass.sol
  line: 2034
  has: function testSignerRecovery(bytes calldata signature) external view returns (address) {
  says: testSignerRecovery only recovers a signature and is view-only
  for:
  - notes
- id: signer-slot
  storage: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000c'
  is: '0x00000000000000000000000046daf13104a27304552c709513423a14d72a21f1'
  says: slot 12 holds the fixed signer 0x46daf13104a27304552c709513423a14d72a21f1 at the block
  for:
  - action
  - evidence-1
  - what
- id: signer-read
  bytecode: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  has: 600c54
  says: the runtime code loads slot 12 once (PUSH1 0x0c SLOAD)
  for:
  - evidence-1
  - evidence-2
- id: no-write
  bytecode: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  has: 600c55
  absent: true
  says: the runtime code has no store instruction for slot 12 (no PUSH1 0x0c SSTORE)
  for:
  - action
  - evidence-2
  - what
- id: no-set-signer
  selector: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  fn: setSigner(address)
  absent: true
  says: the runtime code has no setSigner function
  for:
  - action
  - evidence-3
  - what
- id: no-upgrade
  selector: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - action
  - evidence-3
  - what
- id: no-1271
  selector: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 signature check
  for:
  - evidence-3
  - what
- id: owner
  call: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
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
- id: open
  call: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  fn: allowListMintOpen()(bool)
  is: false
  says: the allowlist mint is closed at the block
  for:
  - evidence-2
  - what
- id: public-open
  call: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  fn: publicMintOpen()(bool)
  is: false
  says: the public mint is closed at the block
  for:
  - notes
- id: supply
  call: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  fn: totalSupply()(uint256)
  is: 0
  says: no pass exists at the block
  for:
  - evidence-2
  - what
- id: max-supply
  call: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  fn: maxMintSupply()(uint256)
  is: 5555
  says: the supply cap is 5,555 passes
  for:
  - notes
- id: mint-index
  storage: '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the mint counter is zero, so no pass has been minted
  for:
  - evidence-2
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa684206166ae2f52df3ad17031a11e62996eb5ef'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a6842061, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-198, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ArcanaFlightPass (verified, not a proxy): the allowlist safeMint trusts one fixed signer stored in
    slot 12, the same address as owner(), with no setter or upgrade. PQ-17 fixed-signer, INFORMATIONAL, liveness,
    unfixed: third-party, whose users: minters send safeMint with a signature over their own address and cannot
    make the signer vouch. The allowlist mint is closed at the block (totalSupply 0, mint counter 0) but the live
    owner (nonce 194) can reopen it with editMintWindows; publicMint takes no signature and is also closed. Refuter
    agreed with no objection; no correction by the reader.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card holds: allowlist safeMint needs the fixed signer's ECDSA signature, set once in the constructor with no setter or upgrade; minters cannot make it vouch."
  claims: "8665099853cd7a66f7120c8b5298eeac731a2abaa39125c4c58fdff3878fd80d"
related: []
---

## What happens

Allowlist mints need a fixed signer's signature. If the signer's account takes real code, minters' vouchers fail; only a new deployment replaces the signer. The allowlist mint is closed at this block, no pass minted; the owner can reopen it. Minters send the call and cannot make the signer vouch.

## Evidence

- [ArcanaFlightPass.sol](https://etherscan.io/address/0xa684206166ae2f52df3ad17031a11e62996eb5ef#code) sets one fixed signer, the same address as the owner, in the constructor and requires each allowlist mint's signature to recover to it.
- [The deployed code](https://etherscan.io/address/0xa684206166ae2f52df3ad17031a11e62996eb5ef#code) reads the stored signer, never writes it, and has the allowlist mint closed with no pass minted; the owner can reopen it.
- [The source](https://etherscan.io/address/0xa684206166ae2f52df3ad17031a11e62996eb5ef#code) has no ERC-1271 path, no signer setter and no upgrade function; an EIP-7702 delegation still recovers, and only accounts with real code fail.

## Reviewer notes

### Mechanism

ArcanaFlightPass is a paid ERC-721A mint. The constructor sets _signerAddress once (ArcanaFlightPass.sol 1943-1945) and no function writes it. safeMint (1960-1977) is public payable: it requires allowListMintOpen, payment of at least quantity * mintPrice, the per-user cap of 2 and the 5,555 supply cap, then requires _signerAddress == keccak256("\x19Ethereum Signed Message:\n32" || bytes32(uint256(uint160(msg.sender)))).recover(signature) (1965-1970), and mints to msg.sender (1972). ECDSA.recover calls ecrecover (600) and treats a zero answer as InvalidSignature (601-603), reverting at 483. Under EIP-8151 ecrecover returns nothing once the signer account has real code, so safeMint reverts for every voucher. The stored signer is slot 12 = 0x46daf13104a27304552c709513423a14d72a21f1, the same address as owner(); it has no code and nonce 194 at the block. The runtime code loads slot 12 once in safeMint (byte 0x1035) and never stores to it. Minters send their own call and the signed hash names them, so they cannot make the signer vouch: third-party. At the block allowListMintOpen and publicMintOpen are false, totalSupply is 0, _currentIndex (slot 0) is 0 and _burnCounter (slot 1) is 0; editMintWindows (1952-1958, onlyOwner) can reopen the allowlist mint, and the owner is a live EOA. publicMint (1980-1991) takes no signature; testSignerRecovery (2034-2041) is view-only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the source calls ECDSA.recover directly and the runtime code has no isValidSignature selector, so a signer with real code is never asked.
- Ruled out: A signer setter or upgrade: the source assigns _signerAddress only in the constructor; the runtime code has no SSTORE to slot 12 (no PUSH1 0x0c SSTORE) and no setSigner or upgradeTo selector; the contract is not a proxy (dossier facts: no delegatecall, no upgrade selector).
- Ruled out: Another signed path: publicMint (1980-1991) takes no signature and testSignerRecovery (2034-2041) is view-only; safeMint is the only function that reads _signerAddress.
- Ruled out: Path closed for good: the allowlist mint is closed and no pass was minted at the block, but editMintWindows is onlyOwner and the owner is a live EOA (no code, nonce 194), so the path can reopen.
- Ruled out: Funds locked: the contract holds no ETH at the block (Multicall3 getEthBalance returns 0), no pass exists, and a failed safeMint reverts; nothing is locked.
- Ruled out: Fixed gas: ECDSA.recover calls the ecrecover precompile with all gas; no fixed gas amount is set, so this is not a gas-limit finding.
- Ruled out: Other addresses running this code: the dossier lists none (copies 1); this card is about this address alone.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
