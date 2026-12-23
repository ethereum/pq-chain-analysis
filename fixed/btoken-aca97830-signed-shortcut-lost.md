---
id: btoken-aca97830-signed-shortcut-lost
format: 2
title: bToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaca978300e5ff251904a75af4d1ca6e07dde2be5'
  name: bToken
  code: verified
  code_url: https://etherscan.io/address/0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7#code
  proxy_of: '0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with a direct approve call; permit stops
  working for them.
evidence_level: source
checks:
- id: clone
  bytecode: '0xaca978300e5ff251904a75af4d1ca6e07dde2be5'
  has: 363d3d373d3d3d363d7307e91188ce8625bfe25cb4eba8ca6a69d56b8ef75af43d82803e903d91602b57fd5bf3
  says: the address is an EIP-1167 minimal proxy that delegates to the bToken implementation 0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7
  for:
  - notes
- id: impl
  code: '0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7'
  is: contract
  bytes: 8484
  says: the implementation holds the 8,484-byte verified bToken code
  for:
  - notes
- id: permit-fn
  selector: '0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the EIP-2612 permit function
  for:
  - notes
- id: approve-fn
  selector: '0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7'
  fn: approve(address,uint256)
  says: the implementation has the direct approve function
  for:
  - evidence-2
- id: permit
  source: '0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 56
  - 64
  has: function permit(
  says: permit takes the holder, spender, value, deadline and an ECDSA signature
  for:
  - action
  - what
- id: recover
  source: '0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance once the signature matches
  for:
  - notes
- id: ecrecover
  source: '0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the check calls the ecrecover precompile with the call's remaining gas, not a fixed amount
  for:
  - notes
- id: approve-body
  source: '0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7'
  has: 1626ba7e
  absent: true
  says: the implementation bytecode holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7'
  has: 20c13b0b
  absent: true
  says: the implementation bytecode holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xaca978300e5ff251904a75af4d1ca6e07dde2be5'
  fn: totalSupply()(uint256)
  is: 15000000
  says: 15,000,000 units exist at this address
  for:
  - evidence-3
  - what
- id: decimals
  call: '0xaca978300e5ff251904a75af4d1ca6e07dde2be5'
  fn: decimals()(uint8)
  is: 6
  says: the token uses 6 decimals, as USDC does
  for:
  - notes
- id: token
  call: '0xaca978300e5ff251904a75af4d1ca6e07dde2be5'
  fn: TOKEN()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the underlying token is 0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48
  for:
  - what
- id: usdc-symbol
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: symbol()(string)
  is: USDC
  says: the underlying token is USDC
  for:
  - what
- id: owner
  call: '0xaca978300e5ff251904a75af4d1ca6e07dde2be5'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is the zero address, so no owner-only function can run
  for:
  - evidence-3
  - what
- id: init-slot
  storage: '0xaca978300e5ff251904a75af4d1ca6e07dde2be5'
  slot: '0x0'
  is: 1
  says: 'the clone is initialized: initializer version 1 in slot 0'
  for:
  - notes
- id: domain
  call: '0xaca978300e5ff251904a75af4d1ca6e07dde2be5'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xaeded486f10145facd9c4f9b1621efaa3ef9b3985ccbfa9b06044d463f040191'
  says: the EIP-712 domain separator is set, so permit can hash its digest
  for:
  - notes
- id: permit-reverts
  call: '0xaca978300e5ff251904a75af4d1ca6e07dde2be5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 2000000000
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit call with a dummy signature passes the deadline and digest steps and reverts at the holder check
  for:
  - notes
- id: approve-call
  call: '0xaca978300e5ff251904a75af4d1ca6e07dde2be5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: a direct approve call from an ordinary address succeeds
  for:
  - action
  - justification
- id: name-reverts
  call: '0xaca978300e5ff251904a75af4d1ca6e07dde2be5'
  fn: name()(string)
  reverts: true
  says: name() reverts because its override reads owner(), which is the zero address
  for:
  - notes
- id: bridged
  source: '0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7'
  file: contracts/bToken.sol
  lines:
  - 16
  - 21
  has: return string(abi.encodePacked('Bridged ', baseToken.name()));
  says: the token names itself from its underlying token with a Bridged prefix
  for:
  - what
- id: mint
  source: '0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7'
  file: contracts/bToken.sol
  line: 69
  has: function mint(address to, uint256 amount) public onlyOwner
  says: minting is restricted to the owner, which is the zero address
  for:
  - notes
- id: transfer-owner
  source: '0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 74
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: ownership can only be transferred by the current owner, which is the zero address
  for:
  - notes
- id: clone-other-1
  bytecode: '0x6f3f068922827b2c855e749842e92735f2e57fec'
  has: 363d3d373d3d3d363d7307e91188ce8625bfe25cb4eba8ca6a69d56b8ef75af43d82803e903d91602b57fd5bf3
  says: 0x6f3f068922827b2c855e749842e92735f2e57fec is another EIP-1167 clone delegating to the same implementation
  for:
  - notes
- id: clone-other-1-token
  call: '0x6f3f068922827b2c855e749842e92735f2e57fec'
  fn: TOKEN()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: that clone wraps 0xdAC17F958D2ee523a2206206994597C13D831ec7
  for:
  - notes
- id: clone-other-1-supply
  call: '0x6f3f068922827b2c855e749842e92735f2e57fec'
  fn: totalSupply()(uint256)
  is: 8000000
  says: that clone has its own 8,000,000 units of supply
  for:
  - notes
- id: usdt-symbol
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: the underlying token of that clone is USDT
  for:
  - notes
- id: clone-other-2
  bytecode: '0xb65b61f482d98a3308b62b459cf1f0eb43aa5e0f'
  has: 363d3d373d3d3d363d7307e91188ce8625bfe25cb4eba8ca6a69d56b8ef75af43d82803e903d91602b57fd5bf3
  says: 0xb65b61f482d98a3308b62b459cf1f0eb43aa5e0f is another EIP-1167 clone delegating to the same implementation
  for:
  - notes
- id: clone-other-2-supply
  call: '0xb65b61f482d98a3308b62b459cf1f0eb43aa5e0f'
  fn: totalSupply()(uint256)
  is: 0
  says: that clone has no supply at the block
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
- who: r-aca97830, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 INFORMATIONAL notice: EIP-1167 bToken clone (implementation 0x07e91188,
    initialized, USDC 15,000,000 supply, owner zero) permit recovers ECDSA against owner with no ERC-1271 path;
    direct approve sets the same allowance; holder whose account takes real code loses permit; EIP-7702 delegation
    still works. No correction to the draft.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 31 checks reproduce at block 26438999: the EIP-1167 bToken clone is initialized with USDC supply 15,000,000 and zero owner, its permit recovers ECDSA against owner with no ERC-1271 path, and direct approve works; PQ-19 INFORMATIONAL notice is right."
  claims: "d522a8d66d08f70da34e29422985fe590458532a9deffa0ee9c1aa4512ce7308"
related: []
---

## What happens

This bridged USDC token sets an allowance by approve, or by an ECDSA signature to permit that recovers the holder. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation still works. Its owner is the zero address and 15,000,000 units are in supply.

## Evidence

- [permit](https://etherscan.io/address/0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/address/0xaca978300e5ff251904a75af4d1ca6e07dde2be5#readContract) has 15,000,000 units in supply and its owner is the zero address.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone that delegates to the bToken implementation 0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7 (contracts/bToken.sol), an ERC-20 with OpenZeppelin 4.9 ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol, lines 56-75) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSAUpgradeable.recover (ECDSAUpgradeable.sol line 139 calls the ecrecover precompile with the call's remaining gas), requires signer == owner (line 72) and calls _approve(owner, spender, value) (line 74). There is no ERC-1271 branch. approve (ERC20Upgradeable.sol, lines 141-145) calls _approve(_msgSender(), spender, amount) with no signature. At block 26,438,999 the clone is initialized (slot 0 is 1), TOKEN() is USDC, totalSupply() is 15,000,000 units with 6 decimals, owner() is the zero address, and DOMAIN_SEPARATOR() is set; a permit call with a dummy signature reverts 'ERC20Permit: invalid signature', so the signed path reaches the signature check. The bToken overrides of name() and symbol() read owner(), so both revert while the owner is zero; permit does not call them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (lines 56-75), and neither isValidSignature selector is in the implementation bytecode.
- Ruled out: a failure with nobody migrating: the recovery calls ecrecover with the call's remaining gas, not a fixed amount (ECDSAUpgradeable.sol line 139).
- Ruled out: an unused copy: the clone is initialized (slot 0 is 1), TOKEN() is USDC and totalSupply() is 15,000,000 units; owner() is the zero address, which disables owner-only functions such as mint (bToken.sol line 69) and transferOwnership (OwnableUpgradeable.sol line 74), not permit or approve.
- Ruled out: other signed paths: the verified source recovers a signature only in permit, through ECDSAUpgradeable.recover; no other function in the source checks a signature.
- Ruled out: a name()/symbol() revert blocking permit: the overrides read owner(), which is zero, so both revert, but permit hashes its digest from the stored EIP-712 name and a dummy permit call reaches the signature check.
- Ruled out: other addresses running this code: clones 0x6f3f068922827b2c855e749842e92735f2e57fec (USDT, supply 8,000,000) and 0xb65b61f482d98a3308b62b459cf1f0eb43aa5e0f (no supply), and the implementation 0x07e91188ce8625bfe25cb4eba8ca6a69d56b8ef7 (a separate row); this card is about this clone alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
