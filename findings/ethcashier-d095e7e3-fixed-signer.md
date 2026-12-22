---
id: ethcashier-d095e7e3-fixed-signer
format: 2
title: HILO claims stop if the fixed cashier owner account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner account takes real code; users submitting its signatures lose and no function
  replaces the key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931'
  name: EthCashier
  code: verified
  code_url: https://etherscan.io/address/0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931#code
  copies: 1
  upgradeable: 'no'
  admin: '0x882f81f8eac1b3c66de05daba195525711388eab'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new cashier with a new owner key before the owner account takes real code; the admin function can
  release held HILO first.
evidence_level: source
checks:
- id: owner
  call: '0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931'
  fn: owner()(address)
  is: '0x882f81f8eac1b3c66de05daba195525711388eab'
  says: the owner stored at the block is 0x882f81f8eac1b3c66de05daba195525711388eab
  for:
  - action
  - evidence-1
  - what
- id: ownercode
  code: '0x882f81f8eac1b3c66de05daba195525711388eab'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x882f81f8eac1b3c66de05daba195525711388eab'
  is: 452
  says: the owner account has sent 452 transactions, so its key is live
  for:
  - evidence-2
  - what
- id: hilo
  call: '0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931'
  fn: hiloToken()(address)
  is: '0xbb9fd9fa4863c03c574007ff3370787b9ce65ff6'
  says: the token the contract releases is 0xbb9fd9fa4863c03c574007ff3370787b9ce65ff6
  for:
  - notes
- id: symbol
  call: '0xbb9fd9fa4863c03c574007ff3370787b9ce65ff6'
  fn: symbol()(string)
  is: HILO
  says: the token's symbol is HILO
  for:
  - evidence-2
  - what
- id: decimals
  call: '0xbb9fd9fa4863c03c574007ff3370787b9ce65ff6'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
  for:
  - evidence-2
  - what
- id: balance
  call: '0xbb9fd9fa4863c03c574007ff3370787b9ce65ff6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931'
  is: '17090203030317732336088'
  says: the contract holds 17,090.203030317732336088 HILO at the block
  for:
  - evidence-2
  - what
- id: ethbalance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931'
  is: '0'
  says: the contract holds 0 ETH at the block
  for:
  - notes
- id: hash
  source: '0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931'
  file: EthCashier.sol
  lines:
  - 747
  - 749
  has: bytes32 hash = keccak256( abi.encodePacked(msg.sender, id, amount) );
  says: the signed hash commits to the caller, the id and the amount
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931'
  file: EthCashier.sol
  line: 751
  has: owner == hash.toEthSignedMessageHash().recover(signature),
  says: the recovered signer must equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931'
  file: EthCashier.sol
  line: 615
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: emptyrecover
  source: '0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931'
  file: EthCashier.sol
  lines:
  - 616
  - 618
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: an empty recovery is an error, not a match
  for:
  - what
- id: revert
  source: '0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931'
  file: EthCashier.sol
  line: 503
  has: 'revert("ECDSA: invalid signature");'
  says: an empty recovery reverts the call
  for:
  - what
- id: unlock
  source: '0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931'
  file: EthCashier.sol
  lines:
  - 771
  - 773
  has: require(!usedIds[id], "ID already used."); // Check if ID is already used validateUsingECDASignature(signature,
    id, amount);
  says: unlockTokens runs the owner signature check
  for:
  - evidence-3
  - what
- id: transfer
  source: '0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931'
  file: EthCashier.sol
  line: 780
  has: hiloToken.transfer(msg.sender, amount),
  says: a passing claim transfers HILO to the caller
  for:
  - evidence-3
  - what
- id: admin
  source: '0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931'
  file: EthCashier.sol
  lines:
  - 786
  - 790
  has: function unlockTokensAdmin( uint256 amount, address _to ) public onlyOwner {
  says: unlockTokensAdmin is an owner-only payout function
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admintransfer
  source: '0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931'
  file: EthCashier.sol
  line: 798
  has: hiloToken.transfer(_to, amount),
  says: the admin function sends HILO to a chosen address without a signature
  for:
  - action
  - evidence-3
  - what
- id: onlyowner
  source: '0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931'
  file: EthCashier.sol
  line: 727
  has: require(msg.sender == owner, "Only the owner can perform this action.");
  says: the admin function requires the caller to be the owner
  for:
  - evidence-3
  - what
- id: ctor
  source: '0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931'
  file: EthCashier.sol
  lines:
  - 733
  - 740
  has: constructor(address hiloTokenAddress) { require( hiloTokenAddress != address(0), "Hilo token address must
    be valid." ); hiloToken = IHiloToken(hiloTokenAddress); owner = msg.sender; }
  says: the constructor sets the token and owner to the deployer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: whole
  source: '0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931'
  file: EthCashier.sol
  lines:
  - 715
  - 811
  has: contract EthCashier { using ECDSA for bytes32; using Strings for uint256; event TokensUnlocked(address indexed
    user, string id, uint256 amount); event TokensUnlockedAdmin(address indexed user, uint256 amount); IHiloToken
    public hiloToken; address public owner; mapping(string => bool) private usedIds; modifier onlyOwner() { require(msg.sender
    == owner, "Only the owner can perform this action."); _; } event Deposit(uint256 amount, address depositAddress);
    constructor(address hiloTokenAddress) { require( hiloTokenAddress != address(0), "Hilo token address must be
    valid." ); hiloToken = IHiloToken(hiloTokenAddress); owner = msg.sender; } function validateUsingECDASignature(
    bytes calldata signature, string memory id, uint256 amount ) public { bytes32 hash = keccak256( abi.encodePacked(msg.sender,
    id, amount) ); require( owner == hash.toEthSignedMessageHash().recover(signature), "Signer address mismatch."
    ); usedIds[id] = true; // Mark the ID as used } function deposit(uint256 amount) external { require(amount >
    0, "Amount must be greater than zero."); require( hiloToken.transferFrom(msg.sender, address(this), amount),
    "Token transfer failed." ); emit Deposit(amount, msg.sender); } function unlockTokens( bytes calldata signature,
    string memory id, uint256 amount ) public { require(!usedIds[id], "ID already used."); // Check if ID is already
    used validateUsingECDASignature(signature, id, amount); require(amount > 0, "Amount must be greater than zero.");
    require( hiloToken.balanceOf(address(this)) >= amount, "Not enough tokens in the contract." ); require( hiloToken.transfer(msg.sender,
    amount), "Token transfer failed." ); emit TokensUnlocked(msg.sender, id, amount); } function unlockTokensAdmin(
    uint256 amount, address _to ) public onlyOwner { require(amount > 0, "Amount must be greater than zero."); require(
    hiloToken.balanceOf(address(this)) >= amount, "Not enough tokens in the contract." ); require( hiloToken.transfer(_to,
    amount), "Token transfer failed." ); emit TokensUnlockedAdmin(_to, amount); } function handleWithdraw(address
    user, uint256 amount) private { require(amount > 0, "Amount must be greater than zero."); require( hiloToken.balanceOf(address(this))
    >= amount, "Not enough tokens in the contract." ); require(hiloToken.transfer(user, amount), "Token transfer
    failed."); } }
  says: the whole contract has no owner setter, pause or upgrade
  for:
  - action
  - evidence-1
  - justification
  - what
- id: noproxy
  storage: '0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero, so the code is not a proxy
  for:
  - action
- id: noupgrade
  selector: '0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931'
  fn: upgradeTo(address)
  absent: true
  says: the runtime has no upgradeTo(address) function
  for:
  - notes
- id: no1271
  selector: '0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime has no ERC-1271 isValidSignature function
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'EIP-8151: real code makes recovery empty; a delegation still recovers; only the account can vouch'
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d095e7e3, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-200, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EthCashier 0xd095e7e3: HILO claims take an ECDSA signature recovering to the owner fixed in the constructor
    (no setter, no upgrade); the signed hash binds msg.sender, so the owner cannot submit a user''s voucher itself,
    and the owner can still release tokens with its admin function. The path is live at the block and the owner
    account has no code (nonce 452); the contract holds 17,090.2 HILO (unpriced). Migration notice (PQ-17, INFORMATIONAL,
    impact liveness, unfixed third-party): if the owner account takes real code, users submitting its signatures
    lose the claim while the owner loses nothing. Fix: deploy a new cashier with a new owner key before the owner
    account takes real code, after the admin function releases held HILO. Author and refuter agree; no correction.'
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: unlockTokens recovers ecrecover over a hash binding msg.sender to the constructor-fixed owner, no setter, path live; users lose, third-party"
  claims: "91531e5f309744093b3bf7600086ed7b1eb5d1c90a0ec2c3da0e365152e89479"
related: []
---

## What happens

EthCashier pays HILO to a caller with its fixed owner's signature. Real code at the owner account makes the signature recover nothing and claims revert; users submit it themselves and cannot make the owner vouch. The path is live at the block; the owner can still pay out with its admin function.

## Evidence

- [The code](https://etherscan.io/address/0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931#code) recovers the signature with ECDSA and requires the owner set at deployment; the hash includes the caller.
- [The owner](https://etherscan.io/address/0x882f81f8eac1b3c66de05daba195525711388eab) has no code and has sent 452 transactions at the block; the contract holds 17,090.2 HILO.
- [unlockTokens](https://etherscan.io/address/0xd095e7e359ee53fd2c2112dc60c92cda5e3e2931#code) transfers HILO to the caller, and the owner-only admin function can release tokens without a signature.

## Reviewer notes

### Mechanism

EthCashier is verified source (lines 715-811), not a proxy; the EIP-1967 slot is zero. owner (line 723) is set only in the constructor (line 739) to msg.sender; hiloToken (line 722) is HILO. validateUsingECDASignature (lines 742-755) is public: hash = keccak256(abi.encodePacked(msg.sender, id, amount)) (lines 747-749), require owner == hash.toEthSignedMessageHash().recover(signature) (lines 750-752), usedIds[id] = true (line 754). ECDSA.recover calls ecrecover (line 615); empty output returns InvalidSignature (lines 616-618) and reverts 'ECDSA: invalid signature' (line 503). unlockTokens (lines 766-785) requires !usedIds[id] (line 771), calls validate (line 773), checks amount and balance (lines 774-778), and transfers HILO to msg.sender (lines 779-782). deposit (lines 757-764) pulls HILO in. unlockTokensAdmin (lines 786-802) is onlyOwner (lines 726-729) and transfers HILO to _to without a signature. At the block owner is 0x882f..., no code, nonce 452; the contract holds 17,090.2 HILO. No setter exists; only a new deployment changes the owner. Under EIP-8151 real code at the owner makes ecrecover return nothing, so claims revert; an EIP-7702 delegation still recovers. The hash binds msg.sender (line 748), so the owner cannot submit a user's voucher and the user cannot make the owner vouch: unfixed third-party. The path is live at the block; the owner can still release HILO through unlockTokensAdmin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: no isValidSignature selector; only ECDSA.recover (line 751).
- Ruled out: a key setter or upgrade: owner is declared at line 723 and assigned only in the constructor at line 739; the whole contract has no setter, the EIP-1967 slot is zero and the code has no upgrade.
- Ruled out: a break with nobody migrating: ecrecover (line 615) gets all remaining gas; no fixed gas amount.
- Ruled out: a later re-check: the signature is checked in the same unlockTokens call that transfers the tokens (lines 766-785).
- Ruled out: a closed path: the owner has no code and nonce 452, the contract holds 17,090.2 HILO, and usedIds[id] (line 771) blocks only an id already used; no pause or setter exists.
- Ruled out: a user direct call: unlockTokensAdmin is onlyOwner (lines 786-790); the owner can release tokens, a user cannot.
- Ruled out: an EIP-7702 delegation at the owner: it still recovers; only real code stops the claim.
- Ruled out: coverage by the amended vouch: the hash binds msg.sender (line 748), so the owner cannot submit a user's voucher; the user cannot make the owner vouch (third-party).
- Ruled out: other assets: 0 ETH at the block; 17,090.2 HILO; no claim about other tokens.
- Ruled out: whose funds the HILO are: not established without deposit logs, so whose is empty.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
