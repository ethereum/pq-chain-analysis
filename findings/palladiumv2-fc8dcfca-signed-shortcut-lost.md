---
id: palladiumv2-fc8dcfca-signed-shortcut-lost
format: 2
title: PLLD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way to approve, by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc8dcfca8a37a855e352098af205b3a537b6b026'
  name: PalladiumV2
  code: verified
  code_url: https://etherscan.io/address/0xd8df5cf70d6bd0e89513acbb922a24bf6b4601ee#code
  proxy_of: '0xd8df5cf70d6bd0e89513acbb922a24bf6b4601ee'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe460ccc5a63b8e77960f83cfa7271a6bc9a056d2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xfc8dcfca8a37a855e352098af205b3a537b6b026'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d8df5cf70d6bd0e89513acbb922a24bf6b4601ee'
  says: the EIP-1967 implementation slot points at the PalladiumV2 code
  for:
  - notes
- id: proxy-code
  code: '0xfc8dcfca8a37a855e352098af205b3a537b6b026'
  is: contract
  bytes: 1167
  says: the address holds its own proxy code, 1,167 bytes
  for:
  - notes
- id: symbol
  call: '0xfc8dcfca8a37a855e352098af205b3a537b6b026'
  fn: symbol()(string)
  is: PLLD
  says: the token's symbol is PLLD
  for:
  - what
- id: supply
  call: '0xfc8dcfca8a37a855e352098af205b3a537b6b026'
  fn: totalSupply()(uint256)
  is: 52643000000000000000000000
  says: 'the token has a supply here: 52,643,000 PLLD'
  for:
  - what
- id: paused
  call: '0xfc8dcfca8a37a855e352098af205b3a537b6b026'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: permit-sel
  selector: '0xd8df5cf70d6bd0e89513acbb922a24bf6b4601ee'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code behind the proxy has the permit function
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0xd8df5cf70d6bd0e89513acbb922a24bf6b4601ee'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xd8df5cf70d6bd0e89513acbb922a24bf6b4601ee'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xd8df5cf70d6bd0e89513acbb922a24bf6b4601ee'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: no-delegatebysig
  selector: '0xd8df5cf70d6bd0e89513acbb922a24bf6b4601ee'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the code has no delegateBySig signed path
  for:
  - notes
- id: no-3009
  selector: '0xd8df5cf70d6bd0e89513acbb922a24bf6b4601ee'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,uint8,bytes32,bytes32)
  absent: true
  says: the code has no ERC-3009 signed transfer
  for:
  - notes
- id: permit-recover
  source: '0xd8df5cf70d6bd0e89513acbb922a24bf6b4601ee'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 65
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) {
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xd8df5cf70d6bd0e89513acbb922a24bf6b4601ee'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 69
  has: _approve(owner, spender, value);
  says: permit then sets the holder's allowance for the spender
  for:
  - evidence-1
- id: ecrecover
  source: '0xd8df5cf70d6bd0e89513acbb922a24bf6b4601ee'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery goes through the ecrecover precompile
  for:
  - what
- id: ecrecover-zero
  source: '0xd8df5cf70d6bd0e89513acbb922a24bf6b4601ee'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0));
  says: an empty recovery makes the library revert instead of returning an address
  for:
  - what
- id: approve-direct
  source: '0xd8df5cf70d6bd0e89513acbb922a24bf6b4601ee'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 145
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's own allowance, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-live
  call: '0xfc8dcfca8a37a855e352098af205b3a537b6b026'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b90161caef746b1660aea6a00283933d80f57ae6b85f1a3857c24c002c3c63190447897671de23611c8e3959c307814c65f49924f6f8502b045aa28dfd95997da'
  is: 0x
  says: a permit signed by an account without code is accepted at the block
  for:
  - notes
- id: impl-name
  call: '0xd8df5cf70d6bd0e89513acbb922a24bf6b4601ee'
  fn: name()(string)
  is: ''
  says: 'the implementation was never initialized: its name is empty'
  for:
  - notes
- id: impl-supply
  call: '0xd8df5cf70d6bd0e89513acbb922a24bf6b4601ee'
  fn: totalSupply()(uint256)
  is: 0
  says: the implementation holds no supply of its own
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fc8dcfca, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PalladiumV2 0xfc8dcfca, an EIP-1967 proxy whose implementation 0xd8df5cf7 has verified source
    read at the block: PLLD, a live token with 52,643,000 in supply and not paused. Its EIP-2612 permit recovers
    the holder with ECDSA and requires the recovered address to be the permit owner, with neither ERC-1271 selector
    in the code, so a holder whose account takes real code loses only the signed route while approve keeps the same
    act open; nothing is locked, so the study''s LOW becomes INFORMATIONAL (PQ-19, impact liveness). A real permit
    returns 0x at the block while a bad one reverts ERC2612InvalidSigner, and approve returns true. One fresh refuter
    read the card, re-ran the checks and added its own, and agreed with no objection.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover (ERC20PermitUpgradeable.sol:64-65), no ERC-1271 path is in the code, and approve (ERC20Upgradeable.sol:143-145) sets the same allowance directly, so PQ-19 fits."
  claims: "4308266d36b91719acd589e75dc004aed9b9fc96d1a19ee70095d6934e60f072"
related: []
---

## What happens

The PLLD token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The token is live, with 52,643,000 PLLD in supply and not paused.

## Evidence

- [permit](https://etherscan.io/address/0xd8df5cf70d6bd0e89513acbb922a24bf6b4601ee#code) recovers the signer with ECDSA and requires it to equal the holder named in the call, then sets that holder's allowance.
- [approve](https://etherscan.io/address/0xd8df5cf70d6bd0e89513acbb922a24bf6b4601ee#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

This address is an EIP-1967 proxy that delegates to PalladiumV2 at 0xd8df5cf70d6bd0e89513acbb922a24bf6b4601ee (implementation slot). The implementation inherits OpenZeppelin's ERC20Permit: permit (ERC20PermitUpgradeable.sol, lines 47-70) hashes the holder, spender, value, the holder's nonce and the deadline into the EIP-712 digest, recovers the signer with ECDSA.recover (line 64) and reverts with ERC2612InvalidSigner unless it equals the holder argument (line 65), then sets the allowance (line 69). ECDSA.recover calls the ecrecover precompile (ECDSA.sol, line 148) and turns an empty answer into a revert (lines 149-150). Under EIP-8151 that precompile returns nothing when the recovered account has real code, so permit stops working for that holder; an EIP-7702 delegation still recovers. The same allowance is set by approve (ERC20Upgradeable.sol, lines 143-147), a direct call from the holder. Nothing on the permit path asks the holder's account: neither ERC-1271 selector is in the code. A permit signed by a key without code is accepted at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with real code: neither isValidSignature selector is in the implementation's code, and permit has no such branch.
- Ruled out: the token being dormant: totalSupply() at this address is 52,643,000 PLLD and it is not paused; the proxy's implementation slot points at the PalladiumV2 code.
- Ruled out: another signed function left out of this card: permit is the only caller of the ECDSA library in the verified source, and no delegateBySig or ERC-3009 selector is in the code.
- Ruled out: the implementation at 0xd8df5cf70d6bd0e89513acbb922a24bf6b4601ee used on its own: it was never initialized (its name is empty and it holds no supply), so it is not a second token; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
