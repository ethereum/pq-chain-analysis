---
id: og-f4c96ea0-fixed-signer
format: 2
title: Mint vouchers fail for buyers once the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works while the signer's account has no code; once it takes real code, this contract cannot replace
  the key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4c96ea0dccf9ddf5e2d989f1c9e946e53a797bd'
  name: OG
  code: verified
  code_url: https://etherscan.io/address/0xf4c96ea0dccf9ddf5e2d989f1c9e946e53a797bd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa20a32542ac2c26f0f20a0e41a29f83029afdc03'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the authorizer account free of real code, or deploy a successor whose signer can be replaced.
evidence_level: source
checks:
- id: supply
  call: '0xf4c96ea0dccf9ddf5e2d989f1c9e946e53a797bd'
  fn: totalSupply()(uint256)
  is: 3
  says: three tokens had been minted by the block
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf4c96ea0dccf9ddf5e2d989f1c9e946e53a797bd'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: code-self
  code: '0xf4c96ea0dccf9ddf5e2d989f1c9e946e53a797bd'
  is: contract
  bytes: 15825
  says: the contract runs 15,825 bytes of ordinary code, not a delegation
  for:
  - notes
- id: authorizer-now
  call: '0xf4c96ea0dccf9ddf5e2d989f1c9e946e53a797bd'
  fn: authorizer()(address)
  is: '0xa20a32542ac2c26f0f20a0e41a29f83029afdc03'
  says: authorizer is the owner's account at the block
  for:
  - evidence-2
  - what
- id: owner-now
  call: '0xf4c96ea0dccf9ddf5e2d989f1c9e946e53a797bd'
  fn: owner()(address)
  is: '0xa20a32542ac2c26f0f20a0e41a29f83029afdc03'
  says: owner is the same account as authorizer at the block
  for:
  - notes
- id: signer-plain
  code: '0xa20a32542ac2c26f0f20a0e41a29f83029afdc03'
  is: empty
  says: the authorizer account has no code at the block, so its signatures recover today
  for:
  - action
  - evidence-2
  - justification
  - what
- id: src-decl
  source: '0xf4c96ea0dccf9ddf5e2d989f1c9e946e53a797bd'
  file: OG.sol
  line: 15
  has: address public authorizer;
  says: authorizer is a stored address declared by the contract
  for:
  - what
- id: src-set
  source: '0xf4c96ea0dccf9ddf5e2d989f1c9e946e53a797bd'
  file: OG.sol
  line: 20
  has: authorizer = _owner;
  says: the constructor sets authorizer from its argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: src-mint
  source: '0xf4c96ea0dccf9ddf5e2d989f1c9e946e53a797bd'
  file: OG.sol
  lines:
  - 24
  - 31
  has: function mint(address to, bytes calldata signature) public payable { require(msg.value >= 1 ether, "invalid_amount");
    address signer = keccak256(abi.encodePacked(to)) .toEthSignedMessageHash() .recover(signature); require(signer
    == authorizer, "invalid_signature");
  says: mint requires at least 1 ether, recovers the signer of the buyer's address and requires it to be authorizer
  for:
  - evidence-1
  - what
- id: ecdsa-revert
  source: '0xf4c96ea0dccf9ddf5e2d989f1c9e946e53a797bd'
  file: ECDSA.sol
  lines:
  - 67
  - 68
  has: 'address signer = ecrecover(hash, v, r, s); require(signer != address(0), "ECDSA: invalid signature");'
  says: the recovery reverts when ecrecover gives no address
  for:
  - what
- id: getter
  selector: '0xf4c96ea0dccf9ddf5e2d989f1c9e946e53a797bd'
  fn: authorizer()
  absent: false
  says: the code has the authorizer() getter, so the verified source is the code that runs
  for:
  - what
- id: no-setter
  selector: '0xf4c96ea0dccf9ddf5e2d989f1c9e946e53a797bd'
  fn: setAuthorizer(address)
  absent: true
  says: the code has no setAuthorizer(address)
  for:
  - action
  - justification
  - what
- id: no-setter-owner
  selector: '0xf4c96ea0dccf9ddf5e2d989f1c9e946e53a797bd'
  fn: setOwner(address)
  absent: true
  says: the code has no setOwner(address)
  for:
  - what
- id: no-setter-transfer
  selector: '0xf4c96ea0dccf9ddf5e2d989f1c9e946e53a797bd'
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership(address)
  for:
  - what
- id: no-setter-update
  selector: '0xf4c96ea0dccf9ddf5e2d989f1c9e946e53a797bd'
  fn: updateAuthorizer(address)
  absent: true
  says: the code has no updateAuthorizer(address)
  for:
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
  note: 'kept: OG (verified, not a proxy): mint is public payable and requires at least 1 ETH and an ECDSA signature
    over keccak256(abi.encodePacked(to)) whose recovered address equals authorizer, set once in the constructor
    from the owner argument (no setter, no upgrade, no ERC-1271). Buyers submit the voucher and cannot make the
    key vouch, so unfixed: third-party, whose users, impact liveness. Path live at block: totalSupply 3, authorizer/owner
    0xa20a... has no code; contract holds 0 ETH. Refuter was unsure about what-3''s broad ''a buyer''s transaction
    cannot make it vouch''; reader narrowed it to ''mint calls nothing on that account, so it cannot make it vouch''
    and recorded in notes that users submitting a fixed key''s voucher are third-party under the owner''s ruling;
    corrected draft accepted.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: mint takes at least 1 ETH and requires an ECDSA signature recovering to the constructor-set authorizer; buyers submit it and cannot make the key vouch."
  claims: "d3eb57ed0bd8a0f4bf76a4908c461c0d2348014e4878f543990a7a6dc37112ad"
related: []
---

## What happens

Mint takes at least 1 ETH and a voucher the fixed authorizer key signed for the buyer. No function replaces that key, so it stays the one set at deployment. If that account takes real code, every voucher fails for buyers; mint calls nothing on that account, so it cannot make it vouch.

## Evidence

- [The contract's code page](https://etherscan.io/address/0xf4c96ea0dccf9ddf5e2d989f1c9e946e53a797bd#code): mint, lines 24 to 31, and the constructor that sets the key.
- [The authorizer account](https://etherscan.io/address/0xa20a32542ac2c26f0f20a0e41a29f83029afdc03): an account with no code at the block, so its signatures recover today.

## Reviewer notes

### Mechanism

mint (OG.sol lines 24-31) requires at least 1 ether, recovers the signer of the Ethereum-signed hash of the buyer's address with ECDSA.recover, and requires it to equal authorizer. ECDSA.recover (ECDSA.sol lines 67-68) reverts on a zero address. authorizer is set once, in the constructor (line 20), from the same argument as owner. Nothing else writes it, and owner has no setter. withdraw and withdrawETH are owner-only and check no signature. Owner and authorizer are one account, with no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Upgrade or proxy: none (facts read by the tool); the verified getter is in the code (getter).
- Ruled out: Setters: no setter selector in the code (no-setter and the three others); the source assigns authorizer only in the constructor, all 65 lines read.
- Ruled out: Sender: mint does not check msg.sender; the voucher is checked the same whoever sends it.
- Ruled out: Warm signer: an account with real code recovers nothing whatever its gas, so warming does not help; the vouch needs its own code to run first, and mint calls nothing of it. A buyer could call a vouching wallet first, but the signer has no code at the block and users who submit a fixed key's voucher are third-party under the owner's ruling.
- Ruled out: Key state: authorizer is a nonzero account with no code (authorizer-now, signer-plain); no ERC-1271 branch exists (ecdsa-revert).
- Ruled out: Direct path: mint is the only function that creates a token; the owner's withdraw and withdrawETH check the owner, not a signature.
- Ruled out: Rechecked later: the buyer pays and the check runs in one mint transaction, so nothing is paid before the check; not a PQ-15 case.
- Ruled out: Breaks by itself: with nobody migrating, mint still recovers the key (no gas amount is written in the source). A tight sender gas limit is not claimed: no real transaction is in the dossier.
- Ruled out: Path closed: no pause, end date or cap in the source; open while the key signs. Supply is 3 (supply), so it has been used.
- Ruled out: Value: 0 ETH at the block (eth-bal); no whose claim. Copies: none; one address.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
