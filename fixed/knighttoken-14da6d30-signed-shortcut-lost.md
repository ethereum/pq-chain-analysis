---
id: knighttoken-14da6d30-signed-shortcut-lost
format: 2
title: Knight Token holders whose accounts take real code lose permit and keep approve
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed permit; a direct approve call sets the same
  allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  name: KnightToken
  code: verified
  code_url: https://etherscan.io/address/0x14da6d30c10ce505a325ed18c8adcb2b2c44627e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders and integrations that permit stops once a holder's account takes real code; a direct approve
  call keeps working.
evidence_level: source
checks:
- id: name
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/KnightToken.sol
  line: 12
  has: ERC20("Knight Token", "KAFT")
  says: the token's name is Knight Token, symbol KAFT
  for:
  - what
- id: inherits
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/KnightToken.sol
  line: 8
  has: contract KnightToken is ERC20Permit, ERC20Burnable {
  says: KnightToken inherits ERC20Permit and ERC20Burnable
  for:
  - notes
- id: mint
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/KnightToken.sol
  lines:
  - 11
  - 18
  has: _mint(treasuryVault, totalSupply);
  says: the constructor mints the supply to a treasury address
  for:
  - notes
- id: version
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/vendor/openzeppelin/token/ERC20/extensions/ERC20Permit.sol
  line: 2
  has: OpenZeppelin Contracts (last updated v5.4.0) (token/ERC20/extensions/ERC20Permit.sol)
  says: the permit code is OpenZeppelin's ERC20Permit as of version 5.4.0
  for:
  - notes
- id: deadline
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/vendor/openzeppelin/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 42
  - 53
  has: bytes32 s ) public virtual { if (block.timestamp > deadline) { revert ERC2612ExpiredSignature(deadline);
    }
  says: permit is open to any caller and its first guard is the signature's own deadline
  for:
  - what
- id: nonce-use
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/vendor/openzeppelin/token/ERC20/extensions/ERC20Permit.sol
  line: 55
  has: _useNonce(owner)
  says: permit consumes the owner's next nonce in the signed hash
  for:
  - notes
- id: nonce-inc
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/vendor/openzeppelin/utils/Nonces.sol
  lines:
  - 28
  - 35
  has: return _nonces[owner]++;
  says: the nonce counts up by one per permit
  for:
  - notes
- id: recover
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/vendor/openzeppelin/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-match
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/vendor/openzeppelin/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 60
  - 64
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); } _approve(owner, spender, value);
  says: the recovered signer must be the holder named in the call, whose allowance is then set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ec-plain
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/vendor/openzeppelin/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's plain ecrecover
  for:
  - evidence-1
  - what
- id: ec-zero
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/vendor/openzeppelin/utils/cryptography/ECDSA.sol
  lines:
  - 149
  - 151
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
  says: a recovery that returns the zero address is reported as an invalid signature
  for:
  - what
- id: ec-revert
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/vendor/openzeppelin/utils/cryptography/ECDSA.sol
  lines:
  - 160
  - 173
  has: '} else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();'
  says: recover reverts on an invalid signature
  for:
  - notes
- id: approve
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/vendor/openzeppelin/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value); return true; }
  says: approve is public, takes no signature and sets the caller's allowance through _approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-write
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/vendor/openzeppelin/token/ERC20/ERC20.sol
  lines:
  - 273
  - 284
  has: _allowances[owner][spender] = value;
  says: _approve, which permit and approve both call, writes the one allowance mapping
  for:
  - evidence-2
  - justification
  - what
- id: msg-sender
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/vendor/openzeppelin/utils/Context.sol
  lines:
  - 17
  - 19
  has: function _msgSender() internal view virtual returns (address) { return msg.sender; }
  says: _msgSender, which approve uses for the owner, returns the caller
  for:
  - evidence-2
- id: spend
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/vendor/openzeppelin/token/ERC20/ERC20.sol
  lines:
  - 142
  - 147
  has: _spendAllowance(from, spender, value);
  says: transferFrom spends an allowance and takes no signature
  for:
  - notes
- id: burn-from
  source: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  file: contracts/utils/ERC20Burnable.sol
  lines:
  - 7
  - 14
  has: _spendAllowance(account, msg.sender, value);
  says: burn and burnFrom take no signature; burnFrom spends an allowance
  for:
  - notes
- id: permit-sel
  selector: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - evidence-3
- id: approve-sel
  selector: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  has: 1626ba7e
  absent: true
  says: the deployed code does not hold the ERC-1271 selector
  for:
  - evidence-3
  - what
- id: no-1271-shifted
  bytecode: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  has: 0b135d3f
  absent: true
  says: the deployed code does not hold the shifted form of the ERC-1271 selector either
  for:
  - evidence-3
  - what
- id: no-paused
  selector: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  fn: paused()
  absent: true
  says: the code has no paused() flag
  for:
  - what
- id: no-owner
  selector: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  fn: owner()
  absent: true
  says: the code has no owner()
  for:
  - notes
- id: bad-sig
  call: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x000000000000000000000000000000000000beef'
  - 0
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  says: at the block a permit with a wrong signature gets as far as the signer match and reverts there (ERC2612InvalidSigner)
  for:
  - what
- id: supply
  call: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the token has supply at the block, so this address is the token in use
  for:
  - what
- id: gas-tx
  tx: '0x4a6b611d07ae29dbd221b200018eef8a460bd69719d01980feef2b638a1d3549'
  to: '0x14da6d30c10ce505a325ed18c8adcb2b2c44627e'
  ok: true
  says: the permit the gas-limit finding cites was sent to this address and succeeded
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-14da6d30, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Knight Token (OpenZeppelin 5.4 ERC20Permit, no owner, pause or upgrade path): permit accepts
    only an ECDSA signature that recovers to the holder; approve by a direct call stays; permit''s guards are the
    deadline, the nonce and the signer match, and the token has supply, so the path is live. PQ-19 INFORMATIONAL:
    a holder loses permit only by moving its own account to real code. The contract has no admin, so nobody on chain
    can act for holders. The tight gas limit of a real permit is this address''s separate sender-gas-limits card.
    No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only an ECDSA signature recovering to the holder, approve stays; no ERC-1271 in source or code; stated live: no pause or owner; a different issue from the address's gas-limit card"
  claims: "78d75def8d931dc56dcbd4e1ba5d9473bad504a7bbfc395c419853e4125241f2"
related: [knighttoken-14da6d30-sender-gas-limits]
---

## What happens

Knight Token sets an allowance by a signed permit or by a direct approve call. Permit takes only an ECDSA signature of the holder, so a holder whose account takes real code loses permit and keeps approve. An EIP-7702 delegation keeps working. Permit has no pause, and the token has supply.

## Evidence

- [permit](https://etherscan.io/address/0x14da6d30c10ce505a325ed18c8adcb2b2c44627e#code) recovers the signer with ECDSA and reverts unless it is the holder named in the call.
- [approve](https://etherscan.io/address/0x14da6d30c10ce505a325ed18c8adcb2b2c44627e#code) sets the same allowance for the caller and takes no signature.
- The [deployed code](https://etherscan.io/address/0x14da6d30c10ce505a325ed18c8adcb2b2c44627e#code) has permit and no ERC-1271 call for a holder with real code.

## Reviewer notes

### Mechanism

KnightToken (KnightToken.sol line 8) inherits OpenZeppelin 5.4's ERC20Permit and a local ERC20Burnable; its constructor mints the supply (line 17), and the code has no owner() and no paused(). permit (ERC20Permit.sol lines 42-65) is open to any caller: it reverts after the signature's deadline (51-53), consumes the owner's nonce (55; Nonces.sol line 33 only counts up), recovers the signer with ECDSA.recover (59), requires signer == owner (60-62) and calls _approve(owner, spender, value) (64). It calls ECDSA directly, not SignatureChecker, so an owner with code is never asked through ERC-1271. ECDSA.recover (ECDSA.sol lines 160-164) uses Solidity's plain ecrecover (148); an empty answer reads as the zero address and reverts with ECDSAInvalidSignature (149-151, 172-173). Under EIP-8151 an owner with real code gets that revert; an owner with an EIP-7702 delegation still recovers. approve (ERC20.sol lines 120-124) calls the same _approve for msg.sender (Context.sol line 18), which writes _allowances[owner][spender] (line 280). The key is each holder's own: none is stored, so there is none to rotate.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with real code: permit calls ECDSA.recover directly (ERC20Permit.sol line 59); the runtime code holds neither 1626ba7e nor the shifted form 0b135d3f.
- Ruled out: a closed or dormant path: permit's guards are the signature's deadline, the owner's nonce and the signer match (lines 51-62); the code has no paused() and no owner(); at the block a permit with a wrong signature reverts at the signer match, and the token has supply.
- Ruled out: no direct call for the same act: approve is public, takes no signature and writes the same mapping (ERC20.sol lines 120-124, 280).
- Ruled out: a signature checked later: permit uses it in the call that presents it and consumes the nonce (line 55).
- Ruled out: a stored or replaceable key: the recovered address is compared with the owner named in the call.
- Ruled out: other signed paths: ECDSA.sol line 148 is the source's one ecrecover; transfer, transferFrom, burn and burnFrom take no signature (ERC20.sol lines 142-147, ERC20Burnable.sol lines 7-14).
- Ruled out: something that fails with nobody migrating: the code sets no gas amount for the recovery (plain ecrecover). A real permit sent here with a tight gas limit (0x4a6b611d) is a separate, rated issue, filed as knighttoken-14da6d30-sender-gas-limits; it is not folded into this notice.
- Ruled out: the copy 0x2d346f2c that finding names: not read here; this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
