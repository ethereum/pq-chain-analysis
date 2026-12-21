---
id: poolshare-997f71ad-signed-shortcut-lost
format: 2
title: Pool share token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for holders with real code; they can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x997f71adad54fbf76a07fbdbc376b1f6c23a6dc5'
  name: PoolShare
  project: cork
  code: verified
  code_url: https://etherscan.io/address/0x997f71adad54fbf76a07fbdbc376b1f6c23a6dc5#code
  copies: 4
  family: 02429063df34c8fb66b04cdf305a4705
  upgradeable: 'no'
  admin: '0x7cccccccccc0b4c00d01f321035b8e4523ef8448'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: contract-decl
  source: '0x997f71adad54fbf76a07fbdbc376b1f6c23a6dc5'
  file: contracts/core/assets/PoolShare.sol
  line: 38
  has: contract PoolShare is ERC20Burnable, ERC20Permit, Ownable
  says: PoolShare is an ERC-20 token that inherits ERC20Permit
  for:
  - what
- id: team
  source: '0x997f71adad54fbf76a07fbdbc376b1f6c23a6dc5'
  file: contracts/core/assets/PoolShare.sol
  line: 35
  has: /// @author Cork Team
  says: the verified source names Cork Team as the author
  for:
  - project
- id: permit-fn
  selector: '0x997f71adad54fbf76a07fbdbc376b1f6c23a6dc5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - evidence-1
  - what
- id: permit-digest
  source: '0x997f71adad54fbf76a07fbdbc376b1f6c23a6dc5'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 57
  - 61
  has: bytes32 structHash = keccak256(abi.encode(PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline));
    bytes32 hash = _hashTypedDataV4(structHash); address signer = ECDSA.recover(hash, v, r, s);
  says: permit builds the EIP-712 digest from the holder's nonce and recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x997f71adad54fbf76a07fbdbc376b1f6c23a6dc5'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 63
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer,
    owner);
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x997f71adad54fbf76a07fbdbc376b1f6c23a6dc5'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 66
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance to the spender
  for:
  - evidence-1
  - what
- id: permit-live
  call: '0x997f71adad54fbf76a07fbdbc376b1f6c23a6dc5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x47C9412a1CD966fE8453e0C362d07113ea2B2548'
  - '0xccCCcCcCCccCfAE2Ee43F0E727A8c2969d74B9eC'
  - 1
  - 2000000000
  - 28
  - '0x3e4d887529dd403df2b5f277157996ac7b419fbc40943554074f9ac9cd71569e'
  - '0x5d6b681227e609603e371aa4f9000c8839401459403398eee3ff86d11b1932f5'
  says: a valid holder signature is accepted by permit at the block
  is: 0x
  for:
  - what
- id: approve-fn
  selector: '0x997f71adad54fbf76a07fbdbc376b1f6c23a6dc5'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0x997f71adad54fbf76a07fbdbc376b1f6c23a6dc5'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 127
  - 130
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x997f71adad54fbf76a07fbdbc376b1f6c23a6dc5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x997f71adad54fbf76a07fbdbc376b1f6c23a6dc5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-delegate
  selector: '0x997f71adad54fbf76a07fbdbc376b1f6c23a6dc5'
  fn: delegateBySig(address,uint256,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the code has no delegateBySig function
  for:
  - what
- id: supply
  call: '0x997f71adad54fbf76a07fbdbc376b1f6c23a6dc5'
  fn: totalSupply()(uint256)
  is: '5700000000000000000'
  says: the token has a non-zero supply at this address
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x997f71adad54fbf76a07fbdbc376b1f6c23a6dc5'
  fn: symbol()(string)
  is: vbUSDC1cST
  says: the token's symbol is vbUSDC1cST
  for:
  - notes
- id: expired
  call: '0x997f71adad54fbf76a07fbdbc376b1f6c23a6dc5'
  fn: isExpired()(bool)
  is: true
  says: the pool this token belongs to is expired at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-997f71ad, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PoolShare (sUSDe-vbUSDC1cST) is an ERC-20 token in use at the block (supply 5.7e18 units held
    by several accounts). Its permit is inherited from OpenZeppelin ERC20Permit and recovers the signer with ECDSA,
    requiring the holder, with no ERC-1271 path; a holder whose account takes real code loses permit while direct
    approve acts for msg.sender. The pool it belongs to is expired, but neither permit nor approve checks expiry
    and a valid permit succeeds at the block. Migration notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced).
    The fix is a notice: use approve directly once the account takes real code. Corrections to the author''s draft:
    none; the refuter agreed without objection. The shortcut recipe had declined this row for ''no permit'' wrongly:
    the permit selector is present.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is the OpenZeppelin ERC20Permit one (selector 0xd505accf present, ECDSA only, no ERC-1271), approve acts for msg.sender, and a valid permit succeeds at the block with 5.7e18 supply."
  claims: "e7aa0240c0d6e9ea0ea3f0fadc65252beb7a081e134553c65bcb28cfb7a272c8"
related: []
---

## What happens

PoolShare is an ERC-20 token that lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token has a non-zero supply at this address.

## Evidence

- [permit](https://etherscan.io/address/0x997f71adad54fbf76a07fbdbc376b1f6c23a6dc5#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x997f71adad54fbf76a07fbdbc376b1f6c23a6dc5#code) sets the caller's own allowance without a signature.
- [totalSupply](https://etherscan.io/address/0x997f71adad54fbf76a07fbdbc376b1f6c23a6dc5#code) is non-zero at the block.

## Reviewer notes

### Mechanism

PoolShare inherits ERC20Permit (PoolShare.sol line 38). permit (ERC20Permit.sol lines 44-67) checks the signature deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover (line 61), reverts unless the signer equals the holder (lines 62-64), then calls _approve(owner, spender, value) (line 66). ECDSA.recover calls the ecrecover precompile (ECDSA.sol line 148) with all remaining gas; the verified source has no ERC-1271 branch and no other signature recovery. approve (ERC20.sol lines 127-131) calls _approve(_msgSender(), spender, value) with no signature. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. The token has a non-zero supply at the block (5.7e18 units, 18 decimals) and a valid permit from a fresh EOA succeeds at the block. The pool it belongs to is expired at the block, but neither permit nor approve checks expiry. Other addresses run the same code (the header counts 4); this card is about this address alone, whose name is sUSDe-vbUSDC1cST.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and permit has no branch that calls the holder's account.
- Ruled out: another signed function left off this card: the only recovery in the verified source is ECDSA.recover called by permit; there is no delegateBySig.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call in ECDSA.tryRecover that forwards all remaining gas, not a 3,000-gas stipend.
- Ruled out: not in use: the token has a non-zero supply at this address (5.7e18 units, 18 decimals), so it is a live token rather than an unused implementation; the pool it belongs to is expired at the block, but permit and approve do not check expiry and a valid permit succeeds at the block.
- Ruled out: other copies: the header counts 4 addresses running this code; this card is about this address alone, whose name is sUSDe-vbUSDC1cST and whose supply is its own.
- Ruled out: a replay: no replay or transaction is cited; the finding rests on the verified source and reads at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
