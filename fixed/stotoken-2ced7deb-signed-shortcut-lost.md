---
id: stotoken-2ced7deb-signed-shortcut-lost
format: 2
title: STO holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  name: STOToken
  code: verified
  code_url: https://etherscan.io/address/0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16#code
  copies: 2
  family: 2fb3f946b698f921640f0b31feefc5e0
  upgradeable: 'no'
  admin: '0xbfd697f71159ed85eb1a7fe3520ad8e5d61017fb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell STO holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: contract
  source: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  file: src/STOToken.sol
  line: 6
  has: contract STOToken is BaseToken, MerkleDistributor {
  says: STOToken inherits BaseToken and MerkleDistributor
  for:
  - what
- id: base
  source: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  file: src/BaseToken.sol
  line: 6
  has: contract BaseToken is ERC20Permit, Ownable {
  says: BaseToken is an ERC-20 permit token with an owner
  for:
  - what
- id: symbol
  call: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  fn: symbol()(string)
  is: STO
  says: the token's symbol is STO
  for:
  - evidence-3
  - what
- id: supply
  call: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  fn: totalSupply()(uint256)
  is: 246000000000000000000000
  says: 246,000 STO are in circulation at the block
  for:
  - evidence-3
  - what
- id: permit-fn
  selector: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the ERC-20 permit function
  for:
  - what
- id: permit-body
  source: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  lines:
  - 49
  - 68
  has: function permit( address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s ) public virtual override {
  says: permit builds the digest, recovers the signer and sets the allowance
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: zero
  source: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 153
  - 155
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: an empty recovery is treated as an invalid signature
  for:
  - evidence-1
  - what
- id: throw
  source: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 26
  - 27
  has: '} else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");'
  says: 'an invalid recovery reverts with ECDSA: invalid signature'
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - evidence-2
  - what
- id: approve-body
  source: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 140
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount); return true; }
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xbfd697f71159ed85eb1a7fe3520ad8e5d61017fb'
  is: true
  says: a contract account calls approve directly and it succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-live
  call: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 2000000000
  - 27
  - '0x8dd0f94c3d4659bf8dcba9a0b5df9f06e3e3a5be591ca2842a23deac0150225c'
  - '0x2e989890f178b466953ceb9af5f0557b1c7fb90c48e5f70763d00d20b4f5e39e'
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  says: a valid ECDSA permit succeeds at the block
  for:
  - what
- id: permit-wrong
  call: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 2000000000
  - 27
  - '0xed1e7fa719fffda103513481991d890380575ea8cd44afc44b4e80b689e35c76'
  - '0x0c09d3004b1772bd5bc58730661b01bd25939e5e8980031401b0fb53cc8eb1c7'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit signed by another key is refused
  for:
  - what
- id: no-1271
  bytecode: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: code
  code: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  is: contract
  bytes: 5843
  says: the address holds the 5,843-byte STOToken contract code at the block
  for:
  - notes
- id: no-proxy
  storage: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: no-upgrade2
  selector: '0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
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
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-2ced7deb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: STOToken at 0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16: verified ERC-20 (symbol STO, 246,000
    STO supply) whose permit recovers the signer with ECDSA/ecrecover and requires signer == holder (ERC20Permit.sol);
    approve sets the caller''s own allowance directly. No ERC-1271 selector exists and the single runtime STATICCALL
    forwards all gas. A valid permit succeeds at the block and a wrong signature reverts ERC20Permit: invalid signature;
    approve from the owner succeeds. A holder whose account takes real code loses permit, while an EIP-7702 delegation
    keeps working and direct approve still works. LOW -> INFORMATIONAL PQ-19, liveness. The contract is not a proxy,
    has no upgrade function, and holds no ETH or STO. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ECDSA and requires equality with the holder, approve sets the caller's allowance directly, no ERC-1271 selector exists, and supply/symbol facts match the node."
  claims: "ad6dedee32e76ec4d2e5522ff46aa82114d2f04e07d2569223fae242ae1b7264"
related: []
---

## What happens

STOToken is the STO token; 246,000 STO are in circulation at the block. A holder can approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16#code) recovers the signer with ECDSA and requires it to equal the holder; the code does not ask the holder's account.
- [approve](https://etherscan.io/address/0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16#code) sets the caller's own allowance without a signature; a contract account can call it at the block.
- [STO](https://etherscan.io/address/0x2ced7debd85fc7b125eed1f6799e6ee7fa000a16#readContract) is the token's symbol; 246,000 STO are in circulation at the block, so holders rely on it.

## Reviewer notes

### Mechanism

STOToken inherits BaseToken (ERC20Permit, Ownable) and MerkleDistributor (STOToken.sol line 6; BaseToken.sol line 6). permit (draft-ERC20Permit.sol lines 49-68) checks the deadline, builds the EIP-712 digest from the owner's nonce and the permit fields, recovers the signer with ECDSA.recover (line 64; ECDSA.sol line 152 calls ecrecover) and requires signer == owner (line 65) before setting the allowance (line 67). ECDSA.tryRecover treats a zero recovered address as InvalidSignature (ECDSA.sol lines 153-155), so ECDSA.recover reverts with 'ECDSA: invalid signature' (lines 26-27). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. approve (ERC20.sol lines 136-140) sets the caller's own allowance through _msgSender(), and a contract account's approve call succeeds at the block. No ERC-1271 path exists: neither isValidSignature selector is in the code. The only guards on permit are the deadline and the signature check; there is no pause, cap or role. At the block the symbol is STO, totalSupply is 246,000 STO, the owner is 0xbfd697f71159ed85eb1a7fe3520ad8e5d61017fb (a contract), the address is not a proxy and has no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No ERC-1271 or code-size branch: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy), and permit only calls ECDSA.recover (permit-body, recover).
- Ruled out: Not a fixed-gas call: the source uses Solidity's ecrecover builtin (ecrecover), so no fixed amount of gas is given to the precompile and nothing breaks at activation for accounts without code.
- Ruled out: Not a stored signer or an own-signature-only exit: the recovered address is compared with the owner named in the permit call (match), not a stored key, and permit only sets an allowance; the holder's balance is never locked (approve-body, approve-call).
- Ruled out: The signature is checked and used in the same call: permit sets the allowance in the call that recovers the signer (permit-body), so it is not a signature another party relied on earlier.
- Ruled out: Not an implementation or unused copy: the address holds the 5,843-byte STOToken contract (code), is not a proxy (no-proxy), has no upgrade function (no-upgrade, no-upgrade2), and has 246,000 STO in circulation at the block (supply).
- Ruled out: Not a fault usable today: a permit needs a valid signature from the named owner (permit-live succeeds, permit-wrong reverts) and approve sets only the caller's own allowance (approve-body).
- Ruled out: Re-rated from the study's LOW to INFORMATIONAL: a migration notice, a signed path beside a direct call, with nothing locked (eip, approve-body, approve-call).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
