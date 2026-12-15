---
id: uniqclaimingbyadmin-24648df4-signed-shortcut-lost
format: 2
title: Owner-signed name checks stop once the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way is lost, and only if the owner moves its account to real code; verifyByAdmin
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24648df47d9015215c8d7851b8e90151a0451d05'
  name: UniqClaimingByAdmin
  code: verified
  code_url: https://etherscan.io/address/0x24648df47d9015215c8d7851b8e90151a0451d05#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5c852791fe774bb41757711b37268f713e1d6559'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Verify users with verifyByAdmin, or hand ownership to another key, before moving the owner's account to
  real code.
evidence_level: source
checks:
- id: match
  source: '0x24648df47d9015215c8d7851b8e90151a0451d05'
  file: contracts/UniqClaimingByAdmin.sol
  line: 612
  has: return recoverSigner(ethSignedMessageHash, _signature) == owner();
  says: the recovered address must equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x24648df47d9015215c8d7851b8e90151a0451d05'
  file: contracts/UniqClaimingByAdmin.sol
  line: 628
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: verify-sets
  source: '0x24648df47d9015215c8d7851b8e90151a0451d05'
  file: contracts/UniqClaimingByAdmin.sol
  lines:
  - 429
  - 431
  has: _isAddressesOwnerVerified[msg.sender] = true;
  says: a valid signature stores the caller's name and sets it verified
  for:
  - what
- id: admin-fn
  source: '0x24648df47d9015215c8d7851b8e90151a0451d05'
  file: contracts/UniqClaimingByAdmin.sol
  lines:
  - 505
  - 512
  has: _isAddressesOwnerVerified[_userAddress] = _isVerifyed;
  says: verifyByAdmin lets the owner set a name and verified flag directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x24648df47d9015215c8d7851b8e90151a0451d05'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 61
  - 64
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and so the signing key, to another address
  for:
  - action
- id: owner
  call: '0x24648df47d9015215c8d7851b8e90151a0451d05'
  fn: owner()(address)
  is: '0x5c852791fe774bb41757711b37268f713e1d6559'
  says: the owner at the block
  for:
  - action
  - what
- id: owner-eoa
  code: '0x5c852791fe774bb41757711b37268f713e1d6559'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
- id: owner-live
  nonce: '0x5c852791fe774bb41757711b37268f713e1d6559'
  is: 360
  says: the owner key has sent 360 transactions
  for:
  - notes
- id: no-1271
  selector: '0x24648df47d9015215c8d7851b8e90151a0451d05'
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes) call
  fn: isValidSignature(bytes32,bytes)
  for:
  - what
- id: no-1271-legacy
  selector: '0x24648df47d9015215c8d7851b8e90151a0451d05'
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes) call
  fn: isValidSignature(bytes,bytes)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-24648df4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: refuter agrees: owner keeps the same act by verifyByAdmin, so PQ-19 INFORMATIONAL'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyOwner requires ecrecover == owner() (UniqClaimingByAdmin.sol:612,628) and verifyByAdmin (505-512) lets the owner, an EOA, set the same name and flag directly."
  claims: "57c7b703aae2fc42aff2e62349470b1006a8b410013eda128223a11c31acfe9a"
related: []
---

## What happens

UniqClaimingByAdmin marks a caller's address as verified under a name when the owner's ECDSA key signed it; the owner can also do this directly with verifyByAdmin. If the owner's account takes real code, signed checks stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [verifyOwner](https://etherscan.io/address/0x24648df47d9015215c8d7851b8e90151a0451d05#code) accepts a signature only when ecrecover returns the owner() address.
- [verifyByAdmin](https://etherscan.io/address/0x24648df47d9015215c8d7851b8e90151a0451d05#code) lets the owner set any address's name and verified flag without a signature.

## Reviewer notes

### Mechanism

verifyOwner(name, nonce, signature) (lines 413-432) builds keccak256(msg.sender, name, nonce), wraps it in the eth_sign prefix and calls verifySignForAuthOwner (lines 600-613), which requires recoverSigner(...) == owner(); recoverSigner (lines 615-629) calls ecrecover directly. On a match it stores the name, sets the caller verified and marks the nonce used. The owner, an account without code at the block (nonce 360), can set the same name and flag for any address with verifyByAdmin (lines 505-512), and can hand ownership to another key with transferOwnership (Ownable, lines 61-64). Under EIP-8151 ecrecover returns nothing for an owner account with real code, so owner-signed verifications are refused; nothing in the code asks the owner's account through ERC-1271.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and verifySignForAuthOwner compares only the recovered address with owner().
- Ruled out: the stored-key notice (rotate signer): the owner keeps the same act by a direct call, verifyByAdmin, so this is the signed-shortcut notice; transferOwnership remains a second remedy.
- Ruled out: an unset or code-holding key: owner() is 0x5c852791fe774bb41757711b37268f713e1d6559, an account with no code and 360 transactions at the block.
- Ruled out: a fixed gas amount: recoverSigner calls ecrecover through Solidity's builtin, which forwards all gas.
- Ruled out: other signed functions: verifyOwner is the only caller of verifySignForAuthOwner and recoverSigner in the source.
- Ruled out: use of the address: the dossier has no study leads on calls or recoveries, so the card states no activity; the contract holds 0 ETH and 0 UNIQ at the block. Whether it holds escrowed NFTs from claimByAdmin was not read and is not claimed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
