---
id: wtforks-97365237-rotate-signer-before-migrating
format: 2
title: WTForks mint signers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer's account takes real code, and the owner can replace both signers
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  name: WTForks
  code: verified
  code_url: https://etherscan.io/address/0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6ac36038ead192483651c89adf0752aa938b4a89'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSignerAddress to replace both stored signers before either signer's account takes real code; an
  EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  file: contracts/WTForks.sol
  line: 263
  has: address hashAddy = hash.toEthSignedMessageHash().recover(signature);
  says: matchMessage recovers the signature with OpenZeppelin ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  file: contracts/WTForks.sol
  lines:
  - 265
  - 268
  has: bool firstCheck = (flip && address(_Uno) == address(hashAddy)); bool secondCheck = (!flip && address(_Duece)
    == address(hashAddy));
  says: the recovered address must equal _Uno when flip is true and _Duece when false
  for:
  - evidence-1
  - what
- id: signer-decl
  source: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  file: contracts/WTForks.sol
  lines:
  - 37
  - 38
  has: address private _Uno = 0x0000000000000000000000000000000000000000; address private _Duece = 0x0000000000000000000000000000000000000000;
  says: _Uno and _Duece are the two stored signer addresses
  for:
  - evidence-1
  - what
- id: open-gate
  source: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  file: contracts/WTForks.sol
  lines:
  - 50
  - 59
  has: 'require(kitchenIsOpen, "Kitchen is not open"); require( matchMessage( flip, flip ? hash : hash2, flip ?
    signature : signature2 ), "Direct mint now allowed" );'
  says: openKitchenCompliance requires the kitchen open and matchMessage to pass
  for:
  - what
- id: presale-gate
  source: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  file: contracts/WTForks.sol
  lines:
  - 88
  - 97
  has: 'require(privateBanquetIsOpen, "WTForks Pre-Sale is not Open"); require( matchMessage( flip, flip ? hash
    : hash2, flip ? signature : signature2 ), "Direct mint now allowed" );'
  says: privateBanquetCompliance requires the presale open and matchMessage to pass
  for:
  - what
- id: private-mint
  source: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  file: contracts/WTForks.sol
  line: 132
  has: privateBanquetCompliance(mH, mOne, mTwo, mFour, mFive)
  says: privateBanquetMint applies the presale signature check
  for:
  - what
- id: open-mint
  source: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  file: contracts/WTForks.sol
  line: 164
  has: openKitchenCompliance(mH, mOne, mTwo, mFour, mFive)
  says: openKitchenMint applies the public sale signature check
  for:
  - what
- id: ecdsa
  source: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 176
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: the recovery calls the ecrecover precompile and treats empty output as invalid
  for:
  - action
  - justification
  - what
- id: ecdsa-throw
  source: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 102
  - 106
  has: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered,
    RecoverError error) = tryRecover(hash, signature); _throwError(error); return recovered; }
  says: an invalid recovery reverts the call
  for:
  - what
- id: set-signer
  source: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  file: contracts/WTForks.sol
  lines:
  - 244
  - 250
  has: function setSignerAddress(address newSigner, address newSigner2) external onlyOwner { _Uno = newSigner; _Duece
    = newSigner2; }
  says: setSignerAddress replaces both stored signers and is onlyOwner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be owner()
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  fn: owner()(address)
  is: '0x6ac36038ead192483651c89adf0752aa938b4a89'
  says: owner() is the account that can call setSignerAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x6ac36038ead192483651c89adf0752aa938b4a89'
  is: empty
  says: the owner account holds no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x6ac36038ead192483651c89adf0752aa938b4a89'
  min: 1
  says: the owner account has sent transactions, so it is a live key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: uno-slot
  storage: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  slot: '0x12'
  is: '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: slot 18 holds the first signer 0xf39fd6e5 at the block
  for:
  - what
- id: duece-slot
  storage: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  slot: '0x13'
  is: '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: slot 19 holds the second signer 0x70997970 at the block
  for:
  - what
- id: signer1-code
  code: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: delegation
  target: '0x8a67b5020ee254ef48e3b6a04927f39baf7e408a'
  says: the first signer account holds an EIP-7702 delegation at the block
  for:
  - evidence-3
  - what
- id: signer2-code
  code: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: delegation
  target: '0x8a67b5020ee254ef48e3b6a04927f39baf7e408a'
  says: the second signer account holds an EIP-7702 delegation at the block
  for:
  - evidence-3
  - what
- id: set-guard
  call: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  fn: setSignerAddress(address,address)
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: setSignerAddress reverts for a caller that is not the owner
  for:
  - evidence-2
  - what
- id: set-ok
  call: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  from: '0x6ac36038ead192483651c89adf0752aa938b4a89'
  reverts: false
  says: setSignerAddress succeeds when the owner calls it
  data: '0x8175e89c000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: kitchen-open
  call: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  fn: kitchenIsOpen()(bool)
  is: true
  says: the public sale flag is open at the block
  for:
  - evidence-3
  - what
- id: presale-open
  call: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  fn: privateBanquetIsOpen()(bool)
  is: true
  says: the presale flag is open at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  fn: totalSupply()(uint256)
  is: 145
  says: total supply is 145 at the block
  for:
  - evidence-3
  - what
- id: supply-90d
  call: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  fn: totalSupply()(uint256)
  at: 25790999
  is: 145
  says: total supply was also 145 at block 25,790,999, 90 days earlier
  for:
  - evidence-3
  - what
- id: supply-reads
  source: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  file: contracts/WTForks.sol
  lines:
  - 232
  - 234
  has: function totalSupply() public view returns (uint256) { return _tokenSupply.current(); }
  says: totalSupply returns the mint counter
  for:
  - what
- id: mint-inc-presale
  source: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  file: contracts/WTForks.sol
  lines:
  - 147
  - 150
  has: for (uint256 i = 0; i < amount; i++) { _tokenSupply.increment(); _safeMint(msg.sender, supply + i); }
  says: each presale token minted increments the supply counter
  for:
  - evidence-3
  - what
- id: mint-inc-open
  source: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  file: contracts/WTForks.sol
  lines:
  - 173
  - 176
  has: for (uint256 i = 0; i < a; i++) { _tokenSupply.increment(); _safeMint(msg.sender, supply + i); }
  says: each public sale token minted increments the supply counter
  for:
  - evidence-3
  - what
- id: mint-inc-house
  source: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  file: contracts/WTForks.sol
  lines:
  - 182
  - 185
  has: for (uint256 i = 0; i < amount; i++) { _tokenSupply.increment(); _safeMint(to, supply + i); }
  says: house mints increment the supply counter too
  for:
  - evidence-3
  - what
- id: max-private
  call: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  fn: maxPrivateBanquetMeals()(uint256)
  is: 6000
  says: the presale cap is 6000, well above supply
  for:
  - notes
- id: max-tokens
  call: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  fn: MAX_TOKENS()(uint256)
  is: 8888
  says: the public sale cap is 8888, well above supply
  for:
  - notes
- id: no-1271
  bytecode: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  has: '0x1626ba7e'
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  has: '0x20c13b0b'
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: guest-noop
  source: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  file: contracts/WTForks.sol
  lines:
  - 72
  - 77
  has: if (_hash.length > 0) { require( true, "I'm just wasting your time. We did this offline. ~Techoshi" ); }
  says: the isGuest modifier's require is always true and gates nothing
  for:
  - notes
- id: not-proxy
  storage: '0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this is not a proxy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-97365237-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WTForks 0x97365237: matchMessage (WTForks.sol 258-271) recovers hash.toEthSignedMessageHash().recover(signature)
    through OpenZeppelin ECDSA (102-106, 173-176) and requires the recovery to equal _Uno (flip true) or _Duece
    (flip false) (265-268); privateBanquetMint applies privateBanquetCompliance (132; 88-97) and openKitchenMint
    applies openKitchenCompliance (164; 50-59). setSignerAddress (244-250) is onlyOwner and writes both; owner()
    is 0x6ac36038ead192483651c89adf0752aa938b4a89 (no code, nonce 50); non-owner call reverts, owner call succeeds.
    At the block _Uno = 0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266 and _Duece = 0x70997970c51812dc3a010c7d01b50e0d17dc79c8,
    both EIP-7702 delegations to 0x8a67b5020ee254ef48e3b6a04927f39baf7e408a; both sales open, supply 145, no mint
    in 90 days, 0 ETH. No ERC-1271 selector. PQ-17 INFORMATIONAL migration notice. Refuter agreed; card check accepted.
    No corrections.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: matchMessage (WTForks.sol 258-271) recovers with OpenZeppelin ECDSA.recover (263; InvalidSignature on address(0)) and requires the recovery to equal _Uno or _Duece (265-268); both mints require it via openKitchenCompliance (50-59) and privateBanquetCompliance (88-97); setSignerAddress (244-250) is onlyOwner behind owner 0x6ac36038... (no code, nonce 50); no ERC-1271 selector; both sales open, supply 145 unchanged in 90 days; both stored signers hold EIP-7702 delegations. Pattern PQ-17 migration notice INFORMATIONAL fits; no other finding for this address."
  claims: "0622b813437c5862246c8d1acd3613656d6f1b2db13a04a96e1c06c958bcb0b9"
related: []
---

## What happens

WTForks presale and public mints need a signature from one of two stored signers. If a signer's account takes real code, its signature recovers nothing and those mints revert until the owner replaces it; an EIP-7702 delegation still works. Both sales are open; no token minted in the last 90 days.

## Evidence

- [matchMessage](https://etherscan.io/address/0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec#code) recovers each mint signature with ECDSA and requires it to equal one of two stored signers.
- [setSignerAddress](https://etherscan.io/address/0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec#code) replaces both stored signers and is owner-only; the owner holds no code and has sent transactions.
- [The contract](https://etherscan.io/address/0x97365237b9eca090d2f01d175ad3ad7a2c3e7eec#code) has both sales open, 145 tokens minted, none in the last 90 days; both signers hold EIP-7702 delegations.

## Reviewer notes

### Mechanism

matchMessage (contracts/WTForks.sol lines 258-271) recovers hash.toEthSignedMessageHash().recover(signature) through OpenZeppelin ECDSA (ECDSA.sol lines 102-106, 173-176: ecrecover returns address(0) on empty output and the library reverts InvalidSignature), then compares the recovered address with _Uno when flip is true and _Duece when flip is false (lines 265-268). Both public mint entry points require it: privateBanquetMint applies privateBanquetCompliance (line 132; requires privateBanquetIsOpen and matchMessage, lines 88-97) and openKitchenMint applies openKitchenCompliance (line 164; requires kitchenIsOpen and matchMessage, lines 50-59). The constructor set _Uno and _Duece (lines 109-110); at block 26,438,999 slot 0x12 holds 0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266 and slot 0x13 holds 0x70997970c51812dc3a010c7d01b50e0d17dc79c8, both EIP-7702 delegations to 0x8a67b5020ee254ef48e3b6a04927f39baf7e408a. setSignerAddress (lines 244-250) is onlyOwner and writes both; owner() is 0x6ac36038ead192483651c89adf0752aa938b4a89, an EOA with no code and nonce 50, and the call succeeds from it. Under EIP-8151 ecrecover returns empty for an account holding real code, so recover reverts and those mints fail until the owner rotates the signer; a 7702 delegation still recovers. Both sale flags are true at the block, and total supply is 145, unchanged at block 25,790,999.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: the runtime code holds neither isValidSignature selector (0x1626ba7e, 0x20c13b0b), and matchMessage compares the ECDSA recovery directly with the stored signers.
- Ruled out: Not a signature re-checked after others relied on it: the signature is used in the same call that mints, and the contract stores no signature or signed state to check later.
- Ruled out: Not a fixed-gas or sender-gas-limit finding: the verified source fixes no gas amount on the recovery, and the dossier holds no transaction or replay of this contract.
- Ruled out: The isGuest modifier gates nothing: its require(true) always passes, and both mint functions still require matchMessage.
- Ruled out: Not an unused implementation: this address is the deployed contract, with no EIP-1967 implementation slot, constructor state set, 145 tokens minted and both sale flags open.
- Ruled out: The owner is live: owner() is 0x6ac36038ead192483651c89adf0752aa938b4a89, no code, nonce 50; setSignerAddress reverts for a non-owner and succeeds from the owner.
- Ruled out: Both signer accounts hold EIP-7702 delegations at the block (target 0x8a67b5020ee254ef48e3b6a04927f39baf7e408a), which EIP-8151 still recovers; only real code would stop them.
- Ruled out: Copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
