---
id: usdrf-543e24f1-signed-shortcut-lost
format: 2
title: USDrf holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the off-chain permit signature is lost; approve stays open to the holder and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x543e24f1af89b597f591f411ce360ed1369b679f'
  name: USDrf
  project: realfi
  code: verified
  code_url: https://etherscan.io/address/0xaca5b417b7559aed03e2cea65143e371544f8b44#code
  proxy_of: '0xaca5b417b7559aed03e2cea65143e371544f8b44'
  copies: 6
  family: af4b39568d49743d139f3816eeccf4b5
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to set allowances with a direct approve call, not a permit signature.
evidence_level: source
checks:
- id: impl
  storage: '0x543e24f1af89b597f591f411ce360ed1369b679f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000aca5b417b7559aed03e2cea65143e371544f8b44'
  says: the address is an EIP-1967 proxy whose implementation slot names the token code
  for:
  - what
- id: proxy-code
  code: '0x543e24f1af89b597f591f411ce360ed1369b679f'
  is: contract
  bytes: 170
  says: the address holds a 170-byte contract, the proxy that keeps the token's state
  for:
  - notes
- id: name
  call: '0x543e24f1af89b597f591f411ce360ed1369b679f'
  fn: name()(string)
  is: USDrf
  says: the proxy's own storage holds the token name, so it is initialized
  for:
  - what
- id: permit-guards
  source: '0xaca5b417b7559aed03e2cea65143e371544f8b44'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 56
  - 60
  has: if (block.timestamp > deadline) { revert ERC2612ExpiredSignature(deadline); } bytes32 structHash = keccak256(abi.encode(PERMIT_TYPEHASH,
    owner, spender, value, _useNonce(owner), deadline));
  says: permit checks the signature's deadline and the holder's nonce before recovering
  for:
  - what
- id: permit-recover
  source: '0xaca5b417b7559aed03e2cea65143e371544f8b44'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer,
    owner);
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-asks-account
  call: '0x543e24f1af89b597f591f411ce360ed1369b679f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '0x00000000000000000000000000000000000000b2'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x3333333333333333333333333333333333333333333333333333333333333333'
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'permit refuses a holder whose account answers ERC-1271 with the magic value: it never asks the account'
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0xaca5b417b7559aed03e2cea65143e371544f8b44'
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
- id: eip3009-1271
  source: '0xaca5b417b7559aed03e2cea65143e371544f8b44'
  file: contracts/token/EIP3009Upgradeable.sol
  line: 119
  has: if (!SignatureChecker.isValidSignatureNow(signer, _hashTypedDataV4(structHash), signature)) {
  says: the signed transfers verify through SignatureChecker, not with a bare recovery
  for:
  - notes
- id: checker-code
  source: '0xaca5b417b7559aed03e2cea65143e371544f8b44'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 33
  - 37
  has: if (signer.code.length == 0) { (address recovered, ECDSA.RecoverError err, ) = ECDSA.tryRecover(hash, signature);
    return err == ECDSA.RecoverError.NoError && recovered == signer; } else { return isValidERC1271SignatureNow(signer,
    hash, signature);
  says: SignatureChecker sends an account with code to ERC-1271 instead of ECDSA
  for:
  - notes
- id: eip3009-works
  call: '0x543e24f1af89b597f591f411ce360ed1369b679f'
  fn: transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,bytes)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '0x00000000000000000000000000000000000000b2'
  - 0
  - 0
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: []
  says: a signed transfer from an account that answers ERC-1271 succeeds, so that path keeps working
  for:
  - notes
- id: paused
  call: '0x543e24f1af89b597f591f411ce360ed1369b679f'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: supply
  call: '0x543e24f1af89b597f591f411ce360ed1369b679f'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at this address
  for:
  - what
- id: access-list
  call: '0x543e24f1af89b597f591f411ce360ed1369b679f'
  fn: accessList()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the guarded-launch access list is unset at this address
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: project
  source: '0xaca5b417b7559aed03e2cea65143e371544f8b44'
  file: contracts/USDrf.sol
  line: 8
  has: RealFi's USD stablecoin
  says: the verified source names RealFi as the issuer of this USD token
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-543e24f1, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verified source behind the proxy: permit recovers only through ECDSA.recover and still reverts ERC2612InvalidSigner
    when the owner''s account answers ERC-1271, while approve is ungated and returns true at the block, so a holder
    whose account takes real code loses only the signed route. A fresh permit signature is accepted at the block
    and totalSupply is 0; the EIP-3009 signed transfers go through SignatureChecker and keep working, so permit
    is the only signed path lost. The refuter re-read the permit body, the approve call, the ERC-1271 stub and the
    supply and agreed with no objection. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified permit recovers only with ECDSA and still refuses an ERC-1271 owner, approve is ungated, and the card says the path is live with zero supply and that the EIP-3009 paths keep working."
  claims: "25e3c240797b52a4d9a066f550233b3219ff8c24aa22b5cdd7243d6bb43c2658"
related: []
---

## What happens

USDrf is a USD token: permit approves a spender from an ECDSA signature, and approve does the same by a direct call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The permit path is live and the token is not paused; its supply is zero.

## Evidence

- [permit](https://etherscan.io/address/0xaca5b417b7559aed03e2cea65143e371544f8b44#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xaca5b417b7559aed03e2cea65143e371544f8b44#code) sets the caller's own allowance, with no signature.

## Reviewer notes

### Mechanism

USDrf runs behind an EIP-1967 proxy whose implementation slot names 0xaca5b417b7559aed03e2cea65143e371544f8b44. permit (ERC20PermitUpgradeable.sol, lines 47-70) checks the signature's deadline (line 56), builds the EIP-712 digest with the holder's nonce (line 60), recovers the signer with ECDSA.recover (line 64) and requires it to equal the holder (line 65) before setting the allowance (line 69). It never asks the holder's account: a call with the holder's account holding code that answers ERC-1271 with the magic value still reverts with ERC2612InvalidSigner. Under EIP-8151 the recovery returns no address for an account with real code, so permit reverts for that holder, while a delegation still recovers. approve (ERC20Upgradeable.sol, line 143) sets the caller's own allowance directly. The EIP-3009 signed transfers verify through SignatureChecker (EIP3009Upgradeable.sol, line 119), which sends an account with code to ERC-1271, so that path is not lost. State: paused() is false, the access list is unset, and totalSupply() is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: An ERC-1271 path for permit: none. A call whose owner holds code answering isValidSignature with 0x1626ba7e is refused with ERC2612InvalidSigner, and permit's source has no code check.
- Ruled out: A second signed path that also breaks: the EIP-3009 transfers and cancelAuthorization verify through SignatureChecker, which sends an account with code to ERC-1271; a signed transfer from such an account succeeds.
- Ruled out: A pause or a window on permit: permit is not behind whenNotPaused (only _update is, RealFiTokenCoreNo3009.sol lines 156-160), paused() is false, the access list is unset, and permit's checks are the signature's deadline and the holder's nonce (ERC20PermitUpgradeable.sol lines 56-60).
- Ruled out: A closed or unused address: the address holds the 170-byte proxy, its implementation slot names the verified code, and name() reads USDrf from its own storage; its supply is 0, so no holder's balance is at stake.
- Ruled out: Another signed function left out: the source recovers a signature only in permit and in the EIP-3009 verifier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
