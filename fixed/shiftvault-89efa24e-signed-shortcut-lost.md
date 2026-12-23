---
id: shiftvault-89efa24e-signed-shortcut-lost
format: 2
title: ShiftVault share holders whose accounts take real code lose permit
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
  address: '0x89efa24e0ce287cd93fca97331b868e95a85585e'
  name: ShiftVault
  code: verified
  code_url: https://etherscan.io/address/0x89efa24e0ce287cd93fca97331b868e95a85585e#code
  copies: 2
  family: 1d9d60ff9dfd9e58d290f83986325146
  upgradeable: 'no'
  admin: '0x7ff0e92cd454cbe2cbc63b4e703f9fe04ff4c6e5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: executed
checks:
- id: permit-src
  source: '0x89efa24e0ce287cd93fca97331b868e95a85585e'
  file: '@rari-capital/solmate/src/tokens/ERC20.sol'
  line: 116
  has: function permit(
  says: permit is the signed shortcut on the share token
  for:
  - evidence-1
  - what
- id: recover-src
  source: '0x89efa24e0ce287cd93fca97331b868e95a85585e'
  file: '@rari-capital/solmate/src/tokens/ERC20.sol'
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  source: '0x89efa24e0ce287cd93fca97331b868e95a85585e'
  file: '@rari-capital/solmate/src/tokens/ERC20.sol'
  line: 154
  has: recoveredAddress != address(0) && recoveredAddress == owner
  says: the recovered address must be non-zero and equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x89efa24e0ce287cd93fca97331b868e95a85585e'
  file: '@rari-capital/solmate/src/tokens/ERC20.sol'
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x89efa24e0ce287cd93fca97331b868e95a85585e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x89efa24e0ce287cd93fca97331b868e95a85585e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x89efa24e0ce287cd93fca97331b868e95a85585e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x89efa24e0ce287cd93fca97331b868e95a85585e'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-ok
  call: '0x89efa24e0ce287cd93fca97331b868e95a85585e'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bfd56d2a7d60368fff8726e30df86f5b515dce6595394e580b12818ce9889a708172a07f8684ec8803902708e6813d89e3800f4da917b98a24365a7629ef7334c'
  is: 0x
  says: a permit signed by a fresh ECDSA key for its own address succeeds at this block
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0x89efa24e0ce287cd93fca97331b868e95a85585e'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000c100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bfd56d2a7d60368fff8726e30df86f5b515dce6595394e580b12818ce9889a708172a07f8684ec8803902708e6813d89e3800f4da917b98a24365a7629ef7334c'
  reverts_with: INVALID_SIGNER
  says: the same signature over another owner field recovers another address and reverts INVALID_SIGNER
  for:
  - notes
- id: permit-1271
  call: '0x89efa24e0ce287cd93fca97331b868e95a85585e'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000c100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bfd56d2a7d60368fff8726e30df86f5b515dce6595394e580b12818ce9889a708172a07f8684ec8803902708e6813d89e3800f4da917b98a24365a7629ef7334c'
  override:
    '0x00000000000000000000000000000000000000c1':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: INVALID_SIGNER
  says: with code at the owner answering ERC-1271's magic value, permit still reverts INVALID_SIGNER
  for:
  - action
  - evidence-1
  - what
- id: approve-direct
  call: '0x89efa24e0ce287cd93fca97331b868e95a85585e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1000
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: true
  says: approve from the holder's own account succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0x89efa24e0ce287cd93fca97331b868e95a85585e'
  fn: totalSupply()(uint256)
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: the share supply is type(uint256).max at this block
  for:
  - evidence-3
  - what
- id: ctor-max
  source: '0x89efa24e0ce287cd93fca97331b868e95a85585e'
  file: contracts/ShiftVault.sol
  line: 56
  has: totalSupply = type(uint256).max;
  says: the constructor sets totalSupply to type(uint256).max
  for:
  - evidence-3
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x89efa24e0ce287cd93fca97331b868e95a85585e'
  is: 0
  says: the vault holds no ETH at this block
  for:
  - evidence-3
  - what
- id: xai-bal
  call: '0x35e78b3982e87ecfd5b3f3265b601c046cdbe232'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89efa24e0ce287cd93fca97331b868e95a85585e'
  is: 0
  says: the vault holds no XAI at this block
  for:
  - evidence-3
  - what
- id: asset
  call: '0x89efa24e0ce287cd93fca97331b868e95a85585e'
  fn: asset()(address)
  is: '0x35e78b3982e87ecfd5b3f3265b601c046cdbe232'
  says: the vault's underlying asset is the XAI token
  for:
  - what
- id: total-assets
  call: '0x89efa24e0ce287cd93fca97331b868e95a85585e'
  fn: totalAssets()(uint256)
  is: 0
  says: totalAssets reads zero at this block
  for:
  - what
- id: deposit-reverts
  call: '0x89efa24e0ce287cd93fca97331b868e95a85585e'
  fn: deposit(uint256,address)(uint256)
  args:
  - 1
  - '0x00000000000000000000000000000000000000c1'
  from: '0x00000000000000000000000000000000000000c1'
  reverts: true
  says: 'a deposit reverts at this block: the vault is dormant'
  for:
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
- who: r-89efa24e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ShiftVault: solmate ERC20 permit recovers with ecrecover and requires the signer to equal the
    holder (ERC20.sol 130, 154), while approve sets the caller''s allowance directly (68-69). No ERC-1271 selector;
    the vault holds no ETH or XAI, totalSupply is type(uint256).max, totalAssets is 0 and deposit reverts, so it
    is dormant. Re-rated LOW to INFORMATIONAL (PQ-19): only permit stops when a holder''s account takes real code;
    approve remains. Refuter agreed; no corrections.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: ShiftVault's share token permit recovers the signer with ecrecover and compares it to the holder; approve sets the caller's allowance directly; no ERC-1271 selector is present and the vault is dormant at the block."
  claims: "8ff71554488331fdcdb164aa9843db4261868388bee80d9ca9ab969b5c81911e"
related: []
---

## What happens

The ShiftVault share token lets a holder approve a spender by ECDSA-signed permit or direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation still works. At this block the vault holds no ETH or XAI, deposits revert, and supply is the constructor's maximum.

## Evidence

- [permit](https://etherscan.io/address/0x89efa24e0ce287cd93fca97331b868e95a85585e#code) recovers the signer with ecrecover and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x89efa24e0ce287cd93fca97331b868e95a85585e#code) sets the caller's own allowance without a signature.
- [The vault](https://etherscan.io/address/0x89efa24e0ce287cd93fca97331b868e95a85585e#readContract) holds no ETH or XAI at this block, and its share supply is the constructor's maximum.

## Reviewer notes

### Mechanism

ShiftVault (contracts/ShiftVault.sol line 13) inherits Solmate's ERC-4626 and ERC-20 share token and OpenZeppelin Ownable. permit (@rari-capital/solmate/src/tokens/ERC20.sol lines 116-160) builds the EIP-712 digest from the chainid-pinned DOMAIN_SEPARATOR over (owner, spender, value, nonces[owner]++, deadline), recovers the signer with ecrecover (line 130) and requires it to be non-zero and equal to the owner field (line 154), then writes allowance[recoveredAddress][spender] (line 156). approve (lines 68-74) writes allowance[msg.sender][spender] with no signature. Neither ERC-1271 selector is in the runtime code, and a call with an ERC-1271-answering stub at the owner still reverts INVALID_SIGNER, so permit never asks the account. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so permit reverts INVALID_SIGNER for that holder; an EIP-7702 delegation still recovers. At block 26,438,999 totalSupply is type(uint256).max (ShiftVault.sol line 56), totalAssets is 0, the vault holds no ETH or XAI and deposit reverts: the vault is dormant.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and a stub answering the magic value at the owner still reverts INVALID_SIGNER.
- Ruled out: a fixed-gas recovery: permit calls ecrecover with no gas amount, so nothing here fails under the change by itself.
- Ruled out: a second signed function: ecrecover appears only in permit in the whole verified source.
- Ruled out: a wrong-address recovery: the same signature over another owner field reverts INVALID_SIGNER, so the match is enforced.
- Ruled out: another copy: the header records 2 addresses running this code; this card is about this address alone.
- Ruled out: not-affected because unused: the vault holds no ETH or XAI, totalSupply is the constructor's maximum and deposit reverts at the block, but the code is deployed and verified, the row's address is its own vault rather than an implementation or a retired copy, and the card states the dormancy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
